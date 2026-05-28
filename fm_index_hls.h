#ifndef FM_INDEX_HLS_H
#define FM_INDEX_HLS_H

#include <stdint.h> 

#define MAX_BWT_LEN 50000000
#define ALPHABET_SIZE 5   
#define MAX_PATTERN_LEN 128

typedef struct __attribute__((packed)) {
    uint32_t length;
    uint32_t count[ALPHABET_SIZE];
    uint32_t occTable[MAX_BWT_LEN][ALPHABET_SIZE]; 
} HwFMIndexData;

extern "C" {
    uint64_t hls_fm_search(
        const HwFMIndexData *idx_data, 
        const char *pattern,           
        uint32_t pattern_len               
    );
}

#endif // FM_INDEX_HLS_H