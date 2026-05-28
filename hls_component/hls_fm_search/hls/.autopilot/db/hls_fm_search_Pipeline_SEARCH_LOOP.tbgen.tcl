set moduleName hls_fm_search_Pipeline_SEARCH_LOOP
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 6
set C_modelName {hls_fm_search_Pipeline_SEARCH_LOOP}
set C_modelType { int 1 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict local_pattern { MEM_WIDTH 8 MEM_SIZE 128 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ i_2 int 32 regular  }
	{ high_r int 32 regular  }
	{ gmem_idx int 32 regular {axi_master 0}  }
	{ local_count_reload int 32 regular  }
	{ local_count_1_reload int 32 regular  }
	{ local_count_2_reload int 32 regular  }
	{ local_count_3_reload int 32 regular  }
	{ local_count_4_reload int 32 regular  }
	{ empty int 64 regular  }
	{ local_pattern int 8 regular {array 128 { 1 3 } 1 1 }  }
	{ high_1_out int 32 regular {pointer 1}  }
	{ low_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "i_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "high_r", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "gmem_idx", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READONLY", "bitSlice":[ {"cElement": [{"cName": "idx_data","offset": { "type": "dynamic","port_name": "idx_data","bundle": "control"},"direction": "READONLY"}]}]} , 
 	{ "Name" : "local_count_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_count_1_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_count_2_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_count_3_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_count_4_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "local_pattern", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "high_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "low_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 1} ]}
# RTL Port declarations: 
set portNum 68
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ i_2 sc_in sc_lv 32 signal 0 } 
	{ high_r sc_in sc_lv 32 signal 1 } 
	{ m_axi_gmem_idx_0_AWVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_AWREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_AWADDR sc_out sc_lv 64 signal 2 } 
	{ m_axi_gmem_idx_0_AWID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_AWLEN sc_out sc_lv 32 signal 2 } 
	{ m_axi_gmem_idx_0_AWSIZE sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem_idx_0_AWBURST sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_AWLOCK sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_AWCACHE sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_AWPROT sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem_idx_0_AWQOS sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_AWREGION sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_AWUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_WVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_WREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_WDATA sc_out sc_lv 32 signal 2 } 
	{ m_axi_gmem_idx_0_WSTRB sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_WLAST sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_WID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_WUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_ARVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_ARREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_ARADDR sc_out sc_lv 64 signal 2 } 
	{ m_axi_gmem_idx_0_ARID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_ARLEN sc_out sc_lv 32 signal 2 } 
	{ m_axi_gmem_idx_0_ARSIZE sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem_idx_0_ARBURST sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_ARLOCK sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_ARCACHE sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_ARPROT sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem_idx_0_ARQOS sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_ARREGION sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem_idx_0_ARUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_RVALID sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_RREADY sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_RDATA sc_in sc_lv 32 signal 2 } 
	{ m_axi_gmem_idx_0_RLAST sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_RID sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_RFIFONUM sc_in sc_lv 9 signal 2 } 
	{ m_axi_gmem_idx_0_RUSER sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_RRESP sc_in sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_BVALID sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_BREADY sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem_idx_0_BRESP sc_in sc_lv 2 signal 2 } 
	{ m_axi_gmem_idx_0_BID sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem_idx_0_BUSER sc_in sc_lv 1 signal 2 } 
	{ local_count_reload sc_in sc_lv 32 signal 3 } 
	{ local_count_1_reload sc_in sc_lv 32 signal 4 } 
	{ local_count_2_reload sc_in sc_lv 32 signal 5 } 
	{ local_count_3_reload sc_in sc_lv 32 signal 6 } 
	{ local_count_4_reload sc_in sc_lv 32 signal 7 } 
	{ empty sc_in sc_lv 64 signal 8 } 
	{ local_pattern_address0 sc_out sc_lv 7 signal 9 } 
	{ local_pattern_ce0 sc_out sc_logic 1 signal 9 } 
	{ local_pattern_q0 sc_in sc_lv 8 signal 9 } 
	{ high_1_out sc_out sc_lv 32 signal 10 } 
	{ high_1_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ low_out sc_out sc_lv 32 signal 11 } 
	{ low_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ ap_return sc_out sc_lv 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "i_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "i_2", "role": "default" }} , 
 	{ "name": "high_r", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "high_r", "role": "default" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWID" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_gmem_idx_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_gmem_idx_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_gmem_idx_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_gmem_idx_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_gmem_idx_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_gmem_idx_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_gmem_idx_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WID" }} , 
 	{ "name": "m_axi_gmem_idx_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARID" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_gmem_idx_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_gmem_idx_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_gmem_idx_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_gmem_idx_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_gmem_idx_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_gmem_idx_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RID" }} , 
 	{ "name": "m_axi_gmem_idx_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_gmem_idx_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_gmem_idx_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_gmem_idx_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_gmem_idx_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_gmem_idx_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_gmem_idx_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_BID" }} , 
 	{ "name": "m_axi_gmem_idx_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "0_BUSER" }} , 
 	{ "name": "local_count_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_count_reload", "role": "default" }} , 
 	{ "name": "local_count_1_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_count_1_reload", "role": "default" }} , 
 	{ "name": "local_count_2_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_count_2_reload", "role": "default" }} , 
 	{ "name": "local_count_3_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_count_3_reload", "role": "default" }} , 
 	{ "name": "local_count_4_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_count_4_reload", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "local_pattern_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "local_pattern", "role": "address0" }} , 
 	{ "name": "local_pattern_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_pattern", "role": "ce0" }} , 
 	{ "name": "local_pattern_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "local_pattern", "role": "q0" }} , 
 	{ "name": "high_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "high_1_out", "role": "default" }} , 
 	{ "name": "high_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "high_1_out", "role": "ap_vld" }} , 
 	{ "name": "low_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "low_out", "role": "default" }} , 
 	{ "name": "low_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "low_out", "role": "ap_vld" }} , 
 	{ "name": "ap_return", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "ap_return", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	hls_fm_search_Pipeline_SEARCH_LOOP {
		i_2 {Type I LastRead 0 FirstWrite -1}
		high_r {Type I LastRead 0 FirstWrite -1}
		gmem_idx {Type I LastRead 13 FirstWrite -1}
		local_count_reload {Type I LastRead 0 FirstWrite -1}
		local_count_1_reload {Type I LastRead 0 FirstWrite -1}
		local_count_2_reload {Type I LastRead 0 FirstWrite -1}
		local_count_3_reload {Type I LastRead 0 FirstWrite -1}
		local_count_4_reload {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		local_pattern {Type I LastRead 1 FirstWrite -1}
		high_1_out {Type O LastRead -1 FirstWrite 2}
		low_out {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	i_2 { ap_none {  { i_2 in_data 0 32 } } }
	high_r { ap_none {  { high_r in_data 0 32 } } }
	 { m_axi {  { m_axi_gmem_idx_0_AWVALID VALID 1 1 }  { m_axi_gmem_idx_0_AWREADY READY 0 1 }  { m_axi_gmem_idx_0_AWADDR ADDR 1 64 }  { m_axi_gmem_idx_0_AWID ID 1 1 }  { m_axi_gmem_idx_0_AWLEN SIZE 1 32 }  { m_axi_gmem_idx_0_AWSIZE BURST 1 3 }  { m_axi_gmem_idx_0_AWBURST LOCK 1 2 }  { m_axi_gmem_idx_0_AWLOCK CACHE 1 2 }  { m_axi_gmem_idx_0_AWCACHE PROT 1 4 }  { m_axi_gmem_idx_0_AWPROT QOS 1 3 }  { m_axi_gmem_idx_0_AWQOS REGION 1 4 }  { m_axi_gmem_idx_0_AWREGION USER 1 4 }  { m_axi_gmem_idx_0_AWUSER DATA 1 1 }  { m_axi_gmem_idx_0_WVALID VALID 1 1 }  { m_axi_gmem_idx_0_WREADY READY 0 1 }  { m_axi_gmem_idx_0_WDATA FIFONUM 1 32 }  { m_axi_gmem_idx_0_WSTRB STRB 1 4 }  { m_axi_gmem_idx_0_WLAST LAST 1 1 }  { m_axi_gmem_idx_0_WID ID 1 1 }  { m_axi_gmem_idx_0_WUSER DATA 1 1 }  { m_axi_gmem_idx_0_ARVALID VALID 1 1 }  { m_axi_gmem_idx_0_ARREADY READY 0 1 }  { m_axi_gmem_idx_0_ARADDR ADDR 1 64 }  { m_axi_gmem_idx_0_ARID ID 1 1 }  { m_axi_gmem_idx_0_ARLEN SIZE 1 32 }  { m_axi_gmem_idx_0_ARSIZE BURST 1 3 }  { m_axi_gmem_idx_0_ARBURST LOCK 1 2 }  { m_axi_gmem_idx_0_ARLOCK CACHE 1 2 }  { m_axi_gmem_idx_0_ARCACHE PROT 1 4 }  { m_axi_gmem_idx_0_ARPROT QOS 1 3 }  { m_axi_gmem_idx_0_ARQOS REGION 1 4 }  { m_axi_gmem_idx_0_ARREGION USER 1 4 }  { m_axi_gmem_idx_0_ARUSER DATA 1 1 }  { m_axi_gmem_idx_0_RVALID VALID 0 1 }  { m_axi_gmem_idx_0_RREADY READY 1 1 }  { m_axi_gmem_idx_0_RDATA FIFONUM 0 32 }  { m_axi_gmem_idx_0_RLAST LAST 0 1 }  { m_axi_gmem_idx_0_RID ID 0 1 }  { m_axi_gmem_idx_0_RFIFONUM LEN 0 9 }  { m_axi_gmem_idx_0_RUSER DATA 0 1 }  { m_axi_gmem_idx_0_RRESP RESP 0 2 }  { m_axi_gmem_idx_0_BVALID VALID 0 1 }  { m_axi_gmem_idx_0_BREADY READY 1 1 }  { m_axi_gmem_idx_0_BRESP RESP 0 2 }  { m_axi_gmem_idx_0_BID ID 0 1 }  { m_axi_gmem_idx_0_BUSER DATA 0 1 } } }
	local_count_reload { ap_none {  { local_count_reload in_data 0 32 } } }
	local_count_1_reload { ap_none {  { local_count_1_reload in_data 0 32 } } }
	local_count_2_reload { ap_none {  { local_count_2_reload in_data 0 32 } } }
	local_count_3_reload { ap_none {  { local_count_3_reload in_data 0 32 } } }
	local_count_4_reload { ap_none {  { local_count_4_reload in_data 0 32 } } }
	empty { ap_none {  { empty in_data 0 64 } } }
	local_pattern { ap_memory {  { local_pattern_address0 mem_address 1 7 }  { local_pattern_ce0 mem_ce 1 1 }  { local_pattern_q0 mem_dout 0 8 } } }
	high_1_out { ap_vld {  { high_1_out out_data 1 32 }  { high_1_out_ap_vld out_vld 1 1 } } }
	low_out { ap_vld {  { low_out out_data 1 32 }  { low_out_ap_vld out_vld 1 1 } } }
}
