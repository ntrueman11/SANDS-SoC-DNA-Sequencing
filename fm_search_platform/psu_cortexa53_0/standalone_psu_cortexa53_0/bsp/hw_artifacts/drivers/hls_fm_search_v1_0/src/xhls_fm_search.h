// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XHLS_FM_SEARCH_H
#define XHLS_FM_SEARCH_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xhls_fm_search_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XHls_fm_search_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XHls_fm_search;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XHls_fm_search_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XHls_fm_search_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XHls_fm_search_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XHls_fm_search_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XHls_fm_search_Initialize(XHls_fm_search *InstancePtr, UINTPTR BaseAddress);
XHls_fm_search_Config* XHls_fm_search_LookupConfig(UINTPTR BaseAddress);
#else
int XHls_fm_search_Initialize(XHls_fm_search *InstancePtr, u16 DeviceId);
XHls_fm_search_Config* XHls_fm_search_LookupConfig(u16 DeviceId);
#endif
int XHls_fm_search_CfgInitialize(XHls_fm_search *InstancePtr, XHls_fm_search_Config *ConfigPtr);
#else
int XHls_fm_search_Initialize(XHls_fm_search *InstancePtr, const char* InstanceName);
int XHls_fm_search_Release(XHls_fm_search *InstancePtr);
#endif

void XHls_fm_search_Start(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_IsDone(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_IsIdle(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_IsReady(XHls_fm_search *InstancePtr);
void XHls_fm_search_EnableAutoRestart(XHls_fm_search *InstancePtr);
void XHls_fm_search_DisableAutoRestart(XHls_fm_search *InstancePtr);

void XHls_fm_search_Set_idx_data(XHls_fm_search *InstancePtr, u64 Data);
u64 XHls_fm_search_Get_idx_data(XHls_fm_search *InstancePtr);
void XHls_fm_search_Set_pattern(XHls_fm_search *InstancePtr, u64 Data);
u64 XHls_fm_search_Get_pattern(XHls_fm_search *InstancePtr);
void XHls_fm_search_Set_pattern_len(XHls_fm_search *InstancePtr, u32 Data);
u32 XHls_fm_search_Get_pattern_len(XHls_fm_search *InstancePtr);
void XHls_fm_search_Set_results(XHls_fm_search *InstancePtr, u64 Data);
u64 XHls_fm_search_Get_results(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_Get_num_results(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_Get_num_results_vld(XHls_fm_search *InstancePtr);

void XHls_fm_search_InterruptGlobalEnable(XHls_fm_search *InstancePtr);
void XHls_fm_search_InterruptGlobalDisable(XHls_fm_search *InstancePtr);
void XHls_fm_search_InterruptEnable(XHls_fm_search *InstancePtr, u32 Mask);
void XHls_fm_search_InterruptDisable(XHls_fm_search *InstancePtr, u32 Mask);
void XHls_fm_search_InterruptClear(XHls_fm_search *InstancePtr, u32 Mask);
u32 XHls_fm_search_InterruptGetEnabled(XHls_fm_search *InstancePtr);
u32 XHls_fm_search_InterruptGetStatus(XHls_fm_search *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
