// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// control
// 0x00 : Control signals
//        bit 0  - ap_start (Read/Write/COH)
//        bit 1  - ap_done (Read/COR)
//        bit 2  - ap_idle (Read)
//        bit 3  - ap_ready (Read/COR)
//        bit 7  - auto_restart (Read/Write)
//        bit 9  - interrupt (Read)
//        others - reserved
// 0x04 : Global Interrupt Enable Register
//        bit 0  - Global Interrupt Enable (Read/Write)
//        others - reserved
// 0x08 : IP Interrupt Enable Register (Read/Write)
//        bit 0 - enable ap_done interrupt (Read/Write)
//        bit 1 - enable ap_ready interrupt (Read/Write)
//        others - reserved
// 0x0c : IP Interrupt Status Register (Read/TOW)
//        bit 0 - ap_done (Read/TOW)
//        bit 1 - ap_ready (Read/TOW)
//        others - reserved
// 0x10 : Data signal of idx_data
//        bit 31~0 - idx_data[31:0] (Read/Write)
// 0x14 : Data signal of idx_data
//        bit 31~0 - idx_data[63:32] (Read/Write)
// 0x18 : reserved
// 0x1c : Data signal of pattern
//        bit 31~0 - pattern[31:0] (Read/Write)
// 0x20 : Data signal of pattern
//        bit 31~0 - pattern[63:32] (Read/Write)
// 0x24 : reserved
// 0x28 : Data signal of pattern_len
//        bit 31~0 - pattern_len[31:0] (Read/Write)
// 0x2c : reserved
// 0x30 : Data signal of results
//        bit 31~0 - results[31:0] (Read/Write)
// 0x34 : Data signal of results
//        bit 31~0 - results[63:32] (Read/Write)
// 0x38 : reserved
// 0x3c : Data signal of num_results
//        bit 31~0 - num_results[31:0] (Read)
// 0x40 : Control signal of num_results
//        bit 0  - num_results_ap_vld (Read/COR)
//        others - reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL          0x00
#define XHLS_FM_SEARCH_CONTROL_ADDR_GIE              0x04
#define XHLS_FM_SEARCH_CONTROL_ADDR_IER              0x08
#define XHLS_FM_SEARCH_CONTROL_ADDR_ISR              0x0c
#define XHLS_FM_SEARCH_CONTROL_ADDR_IDX_DATA_DATA    0x10
#define XHLS_FM_SEARCH_CONTROL_BITS_IDX_DATA_DATA    64
#define XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_DATA     0x1c
#define XHLS_FM_SEARCH_CONTROL_BITS_PATTERN_DATA     64
#define XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_LEN_DATA 0x28
#define XHLS_FM_SEARCH_CONTROL_BITS_PATTERN_LEN_DATA 32
#define XHLS_FM_SEARCH_CONTROL_ADDR_RESULTS_DATA     0x30
#define XHLS_FM_SEARCH_CONTROL_BITS_RESULTS_DATA     64
#define XHLS_FM_SEARCH_CONTROL_ADDR_NUM_RESULTS_DATA 0x3c
#define XHLS_FM_SEARCH_CONTROL_BITS_NUM_RESULTS_DATA 32
#define XHLS_FM_SEARCH_CONTROL_ADDR_NUM_RESULTS_CTRL 0x40

