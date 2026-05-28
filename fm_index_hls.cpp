#include "fm_index_hls.h"

inline uint32_t get_alpha_idx(unsigned char c) {
    if (c == '$') return 0;
    if (c == 'A') return 1;
    if (c == 'C') return 2;
    if (c == 'G') return 3;
    if (c == 'T') return 4;
    return 0; 
}

extern "C" {

uint64_t hls_fm_search(
    const HwFMIndexData *idx_data, 
    const char *pattern,           
    uint32_t pattern_len) 
{
    #pragma HLS INTERFACE m_axi port=idx_data bundle=gmem_idx depth=1
    #pragma HLS INTERFACE m_axi port=pattern bundle=gmem_pat depth=128

    #pragma HLS INTERFACE s_axilite port=pattern_len bundle=control
    #pragma HLS INTERFACE s_axilite port=return bundle=control

    uint32_t local_count[ALPHABET_SIZE];
    #pragma HLS ARRAY_PARTITION variable=local_count complete dim=1
    
    INIT_COUNT_LOOP: for (int i = 0; i < ALPHABET_SIZE; i++) {
        #pragma HLS PIPELINE II=1
        local_count[i] = idx_data->count[i];
    }

    // uint32_t local_occ[MAX_BWT_LEN][ALPHABET_SIZE];
    
    // INIT_OCC_LOOP_OUTER: for (int j = 0; j < MAX_BWT_LEN; j++) {
    //     #pragma HLS PIPELINE II=1
    //     INIT_OCC_LOOP_INNER: for (int i = 0; i < ALPHABET_SIZE; i++) {
    //         local_occ[j][i] = idx_data->occTable[j][i];
    //     }
    // }

    char local_pattern[MAX_PATTERN_LEN];
    INIT_PAT_LOOP: for (uint32_t i = 0; i < pattern_len; i++) {
        #pragma HLS PIPELINE II=1
        local_pattern[i] = pattern[i];
    }

    uint32_t low = 0;
    uint32_t high = idx_data->length - 1;

    SEARCH_LOOP: for (int i = (int)pattern_len - 1; i >= 0; i--) {
        #pragma HLS PIPELINE II=3
        
        unsigned char c = local_pattern[i];
        uint32_t a_idx = get_alpha_idx(c); 

        uint32_t occ_low = (low == 0) ? 0 : idx_data->occTable[low - 1][a_idx];
        uint32_t occ_high = idx_data->occTable[high][a_idx];

        low = local_count[a_idx] + occ_low;
        high = local_count[a_idx] + occ_high - 1;

        if (low > high) {
            return 0; 
        }
    }

    uint64_t diff = (high - low + 1);
    
    uint64_t results = (diff << 32) | low;

    return results;
}

} // extern "C"