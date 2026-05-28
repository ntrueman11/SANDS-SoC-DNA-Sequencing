#include <iostream>
#include <string>
#include <cstring>
#include <cstdio>
#include <cctype>
#include <vector>
#include <algorithm>
#include "sleep.h"

// Wrap Xilinx C headers
extern "C" {
    #include "xhls_fm_search.h"
    #include "xparameters.h"
    #include "xil_printf.h"
    #include "xstatus.h"
    #include "ff.h"
    #include "xil_cache.h" 

    #include "xhls_fm_search.c" 
}

#include "tcp_server.hpp"

// Bulletproof AArch64 Hardware Timer
inline uint64_t get_hw_timer_ticks() {
    uint64_t timer_val;
    __asm__ __volatile__("mrs %0, cntpct_el0" : "=r" (timer_val));
    return timer_val;
}

// Hardware constants
constexpr uint32_t MAX_BWT_LEN = 50000000;
constexpr uint32_t ALPHABET_SIZE = 5;   
constexpr uint32_t MAX_PATTERN_LEN = 128; 

struct __attribute__((packed)) HwFMIndexData {
    uint32_t length;
    uint32_t count[ALPHABET_SIZE];
    uint32_t occTable[MAX_BWT_LEN][ALPHABET_SIZE]; 
};

FATFS fs;
FIL file;

// Align the pattern buffer for clean AXI DMA transfers
char pattern_buffer[MAX_PATTERN_LEN] __attribute__((aligned(32))); 

int main()
{
    sleep(1);
    
    XHls_fm_search core_0;
    TcpServer server;
    char msg[1024];
    char reply_msg[256];
    int len;
    
    xil_printf("\n\r====================================\n\r");
    xil_printf("Starting SANDS FM-Index Search \n\r");
    xil_printf("====================================\n\r");
    
    if (server.start() != 0) {
        xil_printf("Failed to start TCP server\r\n");
        return -1;
    }

    HwFMIndexData* data_indexstruct = new (std::nothrow) HwFMIndexData();
    if (data_indexstruct == nullptr) {
        xil_printf("Err: Failed to allocate memory\n\r");
        return -1;
    }

    FRESULT res;
    UINT bytes_read;
    res = f_mount(&fs, "0:/", 1);
    if (res != FR_OK) {
        xil_printf("SD Card mount failed with error code: %d\n\r", res);
        return -1;
    }

    xil_printf("Opening data.bin...\n\r");
    res = f_open(&file, "0:/data.bin", FA_READ); 
    if (res != FR_OK) {
        xil_printf("File open failed\n\r");
        return -1;
    }

    xil_printf("Reading from SD Card ...\n\r");
    f_read(&file, data_indexstruct, sizeof(HwFMIndexData), &bytes_read);
    xil_printf("Read %u bytes into index struct\n\r", bytes_read);
    f_close(&file);

    // Flush index to physical DDR so the HLS IP can see it
    xil_printf("Flushing index cache to physical DDR...\n\r");
    Xil_DCacheFlushRange((INTPTR)data_indexstruct, sizeof(HwFMIndexData));

    // Initialize HLS Core 
    xil_printf("Initializing Hardware...\n\r");
    core_0.Control_BaseAddress = XPAR_HLS_FM_SEARCH_0_BASEADDR;
    core_0.IsReady = XIL_COMPONENT_IS_READY;
    XHls_fm_search_Set_idx_data(&core_0, (u64)(INTPTR)data_indexstruct);

    xil_printf("\n\rSystem Ready, Waiting for DNA sequences from host...\n\r");


    std::vector<std::string> sequence_queue;
    sequence_queue.reserve(100); 

    while (1) {
        len = server.getMessage(msg, sizeof(msg));

        if (len > 0) {

            // Strip trailing newlines or carriage returns 
            while (len > 0 && (msg[len-1] == '\n' || msg[len-1] == '\r')) {
                msg[len-1] = '\0';
                len--;
            }

            // Check for shutdown command
            if (std::strcmp(msg, "CLOSE") == 0) {
                server.sendMessage("Shutting down SANDS hardware node...\n");
                server.close();
                break;
            }

            // "GO" command to start queued reads
            if (std::strcmp(msg, "GO") == 0) {
                if (sequence_queue.empty()) {
                    server.sendMessage("ERROR: Queue is empty. Send sequences first.\n");
                    continue;
                }

                server.sendMessage("Starting Batch Execution...\n");
                
                // start timer
                uint64_t tStart = get_hw_timer_ticks();

                for (size_t i = 0; i < sequence_queue.size(); i++) {
                    
                    uint32_t pat_len = sequence_queue[i].length();
                    if (pat_len >= MAX_PATTERN_LEN) pat_len = MAX_PATTERN_LEN - 1;

                    // Load buffer and flush cache
                    std::memset(pattern_buffer, 0, MAX_PATTERN_LEN);
                    std::strncpy(pattern_buffer, sequence_queue[i].c_str(), pat_len);
                    Xil_DCacheFlushRange((INTPTR)pattern_buffer, MAX_PATTERN_LEN);

                    // Execute Hardware Search on Core 0
                    XHls_fm_search_Set_pattern(&core_0, (u64)(INTPTR)pattern_buffer);
                    XHls_fm_search_Set_pattern_len(&core_0, pat_len);
                    
                    XHls_fm_search_Start(&core_0);
                    while(!XHls_fm_search_IsDone(&core_0));

                    // Extract Results
                    u64 result_value = XHls_fm_search_Get_return(&core_0); 
                    uint32_t diff = (uint32_t)(result_value >> 32);
                    uint32_t low = (uint32_t)(result_value & 0xFFFFFFFF);

                    // Stream result back to host 
                    std::snprintf(reply_msg, sizeof(reply_msg), "SEQ_%u|Count:%u,LOW:%u\n", (uint32_t)i, diff, low);
                    server.sendMessage(reply_msg);

                    usleep(1000);
                }

                // stop timer
                uint64_t tEnd = get_hw_timer_ticks();
                
                uint32_t    elapsed_us = (uint32_t)((tEnd - tStart) / 100);
                
                // Convert to seconds
                uint32_t sec = elapsed_us / 1000000;
                uint32_t frac = elapsed_us % 1000000;

                // Send benchmark stats to host
                std::snprintf(reply_msg, sizeof(reply_msg), "BATCH_COMPLETE|Time_seconds:%u.%06u|Total_Seqs:%u\n", sec, frac, (uint32_t)sequence_queue.size());
                server.sendMessage(reply_msg);
                
                xil_printf("Batch of %u short-reads processed in %u.%06u s\n\r", (uint32_t)sequence_queue.size(), sec, frac);

                // Clear the queue for the next batch
                sequence_queue.clear();
                continue;
            }

            // If it's not CLOSE or GO, treat it as a DNA sequence to queue.
            bool is_valid = true;
            for (int i = 0; i < len; i++) {
                msg[i] = static_cast<char>(std::toupper(static_cast<unsigned char>(msg[i])));
                
                if (msg[i] == 'N') {
                    msg[i] = 'A'; 
                } else if (msg[i] != 'A' && msg[i] != 'C' && msg[i] != 'G' && msg[i] != 'T') {
                    is_valid = false;
                    break;
                }
            }

            if (!is_valid) {
                server.sendMessage("ERROR: Invalid sequence rejected.\n");
                continue; 
            }

            // Add to queue and acknowledge
            sequence_queue.push_back(std::string(msg));
            std::snprintf(reply_msg, sizeof(reply_msg), "Reads Queued: %u\n", (uint32_t)sequence_queue.size());
            server.sendMessage(reply_msg);
        }
    }

    delete data_indexstruct;
    return 0;
}