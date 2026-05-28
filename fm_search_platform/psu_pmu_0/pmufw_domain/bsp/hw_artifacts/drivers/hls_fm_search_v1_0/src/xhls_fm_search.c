// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xhls_fm_search.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XHls_fm_search_CfgInitialize(XHls_fm_search *InstancePtr, XHls_fm_search_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XHls_fm_search_Start(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL) & 0x80;
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XHls_fm_search_IsDone(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XHls_fm_search_IsIdle(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XHls_fm_search_IsReady(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XHls_fm_search_EnableAutoRestart(XHls_fm_search *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XHls_fm_search_DisableAutoRestart(XHls_fm_search *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_AP_CTRL, 0);
}

void XHls_fm_search_Set_idx_data(XHls_fm_search *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IDX_DATA_DATA, (u32)(Data));
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IDX_DATA_DATA + 4, (u32)(Data >> 32));
}

u64 XHls_fm_search_Get_idx_data(XHls_fm_search *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IDX_DATA_DATA);
    Data += (u64)XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IDX_DATA_DATA + 4) << 32;
    return Data;
}

void XHls_fm_search_Set_pattern(XHls_fm_search *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_DATA, (u32)(Data));
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_DATA + 4, (u32)(Data >> 32));
}

u64 XHls_fm_search_Get_pattern(XHls_fm_search *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_DATA);
    Data += (u64)XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_DATA + 4) << 32;
    return Data;
}

void XHls_fm_search_Set_pattern_len(XHls_fm_search *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_LEN_DATA, Data);
}

u32 XHls_fm_search_Get_pattern_len(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_PATTERN_LEN_DATA);
    return Data;
}

void XHls_fm_search_Set_results(XHls_fm_search *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_RESULTS_DATA, (u32)(Data));
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_RESULTS_DATA + 4, (u32)(Data >> 32));
}

u64 XHls_fm_search_Get_results(XHls_fm_search *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_RESULTS_DATA);
    Data += (u64)XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_RESULTS_DATA + 4) << 32;
    return Data;
}

u32 XHls_fm_search_Get_num_results(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_NUM_RESULTS_DATA);
    return Data;
}

u32 XHls_fm_search_Get_num_results_vld(XHls_fm_search *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_NUM_RESULTS_CTRL);
    return Data & 0x1;
}

void XHls_fm_search_InterruptGlobalEnable(XHls_fm_search *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_GIE, 1);
}

void XHls_fm_search_InterruptGlobalDisable(XHls_fm_search *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_GIE, 0);
}

void XHls_fm_search_InterruptEnable(XHls_fm_search *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IER);
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IER, Register | Mask);
}

void XHls_fm_search_InterruptDisable(XHls_fm_search *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IER);
    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IER, Register & (~Mask));
}

void XHls_fm_search_InterruptClear(XHls_fm_search *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XHls_fm_search_WriteReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_ISR, Mask);
}

u32 XHls_fm_search_InterruptGetEnabled(XHls_fm_search *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_IER);
}

u32 XHls_fm_search_InterruptGetStatus(XHls_fm_search *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XHls_fm_search_ReadReg(InstancePtr->Control_BaseAddress, XHLS_FM_SEARCH_CONTROL_ADDR_ISR);
}

