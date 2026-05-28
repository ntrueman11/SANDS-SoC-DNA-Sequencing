// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xhls_fm_search.h"

extern XHls_fm_search_Config XHls_fm_search_ConfigTable[];

#ifdef SDT
XHls_fm_search_Config *XHls_fm_search_LookupConfig(UINTPTR BaseAddress) {
	XHls_fm_search_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XHls_fm_search_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XHls_fm_search_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XHls_fm_search_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XHls_fm_search_Initialize(XHls_fm_search *InstancePtr, UINTPTR BaseAddress) {
	XHls_fm_search_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XHls_fm_search_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XHls_fm_search_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XHls_fm_search_Config *XHls_fm_search_LookupConfig(u16 DeviceId) {
	XHls_fm_search_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XHLS_FM_SEARCH_NUM_INSTANCES; Index++) {
		if (XHls_fm_search_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XHls_fm_search_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XHls_fm_search_Initialize(XHls_fm_search *InstancePtr, u16 DeviceId) {
	XHls_fm_search_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XHls_fm_search_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XHls_fm_search_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

