#include <iostream>
#include <cstring>
#include <string>
#include <vector>
#include <algorithm>
#include "fm_index_hls.h"

// Software helper to map ASCII to 0-4 index
uint32_t get_alpha_idx_sw(unsigned char c) {
    if (c == '$') return 0;
    if (c == 'A') return 1;
    if (c == 'C') return 2;
    if (c == 'G') return 3;
    if (c == 'T') return 4;
    return 0;
}

// Builds the index strictly for the C-Simulation environment
void build_test_index(HwFMIndexData *idx, const std::string& ref) {
    std::string text = ref + "$";
    idx->length = text.length();

    // Safety check for the HLS buffer size
    if (idx->length > MAX_BWT_LEN) {
        std::cerr << "Error: Reference length exceeds MAX_BWT_LEN limit of " << MAX_BWT_LEN << "\n";
        return;
    }

    // Build Suffix Array
    std::vector<int> sa(idx->length);
    for (int i = 0; i < idx->length; i++) sa[i] = i;
    std::sort(sa.begin(), sa.end(), [&text](int a, int b) { 
        return text.substr(a) < text.substr(b); 
    });

    // Build BWT
    std::string bwt(idx->length, ' ');
    for (int i = 0; i < idx->length; i++) {
        bwt[i] = (sa[i] == 0) ? '$' : text[sa[i] - 1];
    }

    // Build Count Array 
    std::memset(idx->count, 0, sizeof(idx->count));
    uint32_t freq[ALPHABET_SIZE] = {0};
    for (char c : bwt) {
        freq[get_alpha_idx_sw(c)]++;
    }
    
    uint32_t prefixSum = 0;
    for (int i = 0; i < ALPHABET_SIZE; i++) {
        idx->count[i] = prefixSum;
        prefixSum += freq[i];
    }

    // Build Occurrence Table 
    std::memset(idx->occTable, 0, sizeof(idx->occTable));
    for (int c = 0; c < ALPHABET_SIZE; c++) {
        char target_char = '$';
        if (c == 1) target_char = 'A';
        if (c == 2) target_char = 'C';
        if (c == 3) target_char = 'G';
        if (c == 4) target_char = 'T';

        uint32_t occCount = 0;
        for (int i = 0; i < idx->length; i++) {
            if (bwt[i] == target_char) occCount++;
            idx->occTable[i][c] = occCount; 
        }
    }
}

int main() {

    HwFMIndexData* idx_data = new HwFMIndexData();
    
    std::string reference = "ATGCATGC";
    build_test_index(idx_data, reference);

    const char* pattern = "ATG";
    uint32_t pattern_len = std::strlen(pattern);

    std::cout << "====================================\n";
    std::cout << "Reference: " << reference << "\n";
    std::cout << "Pattern:   " << pattern << "\n";
    std::cout << "Running HLS C-Simulation...\n";
    std::cout << "====================================\n";
    

    uint64_t hw_result = hls_fm_search(idx_data, pattern, pattern_len);

    uint32_t diff = (uint32_t)(hw_result >> 32);       // Top 32 bits
    uint32_t low  = (uint32_t)(hw_result & 0xFFFFFFFF); // Bottom 32 bits

    std::cout << "Matches found (diff): " << diff << "\n";
    if (diff > 0) {
        std::cout << "Match block starts at SA index (low): " << low << "\n";
    }

    
    delete idx_data; 

    std::cout << "====================================\n";

    // tb specific
    if (diff == 2) {
        std::cout << ">> TEST PASSED!\n";
        return 0; 
    } else {
        std::cout << ">> TEST FAILED! Expected 2, got " << diff << "\n";
        return 1; 
    }
}