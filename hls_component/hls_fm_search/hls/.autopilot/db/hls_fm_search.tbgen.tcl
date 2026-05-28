set moduleName hls_fm_search
set isTopModule 1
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
set C_modelName {hls_fm_search}
set C_modelType { int 64 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gmem_idx int 32 regular {axi_master 0}  }
	{ gmem_pat int 8 regular {axi_master 0}  }
	{ idx_data int 64 regular {axi_slave 0}  }
	{ pattern int 64 regular {axi_slave 0}  }
	{ pattern_len int 32 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem_idx", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READONLY", "bitSlice":[ {"cElement": [{"cName": "idx_data","offset": { "type": "dynamic","port_name": "idx_data","bundle": "control"},"direction": "READONLY"}]}]} , 
 	{ "Name" : "gmem_pat", "interface" : "axi_master", "bitwidth" : 8, "direction" : "READONLY", "bitSlice":[ {"cElement": [{"cName": "pattern","offset": { "type": "dynamic","port_name": "pattern","bundle": "control"},"direction": "READONLY"}]}]} , 
 	{ "Name" : "idx_data", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":39}} , 
 	{ "Name" : "pattern", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":40}, "offset_end" : {"in":51}} , 
 	{ "Name" : "pattern_len", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":52}, "offset_end" : {"in":59}} , 
 	{ "Name" : "ap_return", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "offset" : {"out":16}} ]}
# RTL Port declarations: 
set portNum 110
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ m_axi_gmem_idx_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_idx_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_idx_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_idx_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_idx_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem_idx_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_idx_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_idx_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_idx_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_idx_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_idx_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_gmem_idx_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_idx_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_idx_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_idx_BUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_pat_AWVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_AWREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_AWADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem_pat_AWID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_AWLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_gmem_pat_AWSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem_pat_AWBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_AWLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_AWCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_AWPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem_pat_AWQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_AWREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_AWUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_WVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_WREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_WDATA sc_out sc_lv 32 signal 1 } 
	{ m_axi_gmem_pat_WSTRB sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_WLAST sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_WID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_WUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_ARVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_ARREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_ARADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem_pat_ARID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_ARLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_gmem_pat_ARSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem_pat_ARBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_ARLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_ARCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_ARPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem_pat_ARQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_ARREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem_pat_ARUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_RVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_RREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_RDATA sc_in sc_lv 32 signal 1 } 
	{ m_axi_gmem_pat_RLAST sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_RID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_RUSER sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_RRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_BVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_BREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem_pat_BRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem_pat_BID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem_pat_BUSER sc_in sc_lv 1 signal 1 } 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"hls_fm_search","role":"start","value":"0","valid_bit":"0"},{"name":"hls_fm_search","role":"continue","value":"0","valid_bit":"4"},{"name":"hls_fm_search","role":"auto_start","value":"0","valid_bit":"7"},{"name":"idx_data","role":"data","value":"28"},{"name":"pattern","role":"data","value":"40"},{"name":"pattern_len","role":"data","value":"52"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"hls_fm_search","role":"start","value":"0","valid_bit":"0"},{"name":"hls_fm_search","role":"done","value":"0","valid_bit":"1"},{"name":"hls_fm_search","role":"idle","value":"0","valid_bit":"2"},{"name":"hls_fm_search","role":"ready","value":"0","valid_bit":"3"},{"name":"hls_fm_search","role":"auto_start","value":"0","valid_bit":"7"},{"name":"return","role":"data","value":"16"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_gmem_idx_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem_idx_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem_idx_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem_idx_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem_idx_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem_idx_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem_idx_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem_idx_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem_idx_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem_idx_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem_idx_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem_idx_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem_idx_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem_idx_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem_idx_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem_idx_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem_idx_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem_idx_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem_idx_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WID" }} , 
 	{ "name": "m_axi_gmem_idx_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem_idx_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem_idx_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem_idx_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem_idx_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem_idx_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem_idx_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem_idx_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem_idx_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem_idx_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem_idx_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem_idx_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem_idx_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem_idx_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem_idx_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem_idx_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem_idx_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem_idx_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem_idx_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RID" }} , 
 	{ "name": "m_axi_gmem_idx_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem_idx_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem_idx_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem_idx_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem_idx_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_idx", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem_idx_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "BID" }} , 
 	{ "name": "m_axi_gmem_idx_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_idx", "role": "BUSER" }} , 
 	{ "name": "m_axi_gmem_pat_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem_pat_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem_pat_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem_pat_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem_pat_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem_pat_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem_pat_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem_pat_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem_pat_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem_pat_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem_pat_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem_pat_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem_pat_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem_pat_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem_pat_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem_pat_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem_pat_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem_pat_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem_pat_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WID" }} , 
 	{ "name": "m_axi_gmem_pat_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem_pat_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem_pat_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem_pat_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem_pat_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem_pat_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem_pat_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem_pat_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem_pat_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem_pat_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem_pat_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem_pat_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem_pat_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem_pat_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem_pat_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem_pat_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem_pat_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem_pat_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem_pat_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RID" }} , 
 	{ "name": "m_axi_gmem_pat_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem_pat_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem_pat_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem_pat_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem_pat_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem_pat", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem_pat_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "BID" }} , 
 	{ "name": "m_axi_gmem_pat_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem_pat", "role": "BUSER" }}  ]}

set ArgLastReadFirstWriteLatency {
	hls_fm_search {
		gmem_idx {Type I LastRead 13 FirstWrite -1}
		gmem_pat {Type I LastRead 2 FirstWrite -1}
		idx_data {Type I LastRead 0 FirstWrite -1}
		pattern {Type I LastRead 0 FirstWrite -1}
		pattern_len {Type I LastRead 0 FirstWrite -1}}
	hls_fm_search_Pipeline_INIT_COUNT_LOOP {
		gmem_idx {Type I LastRead 10 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		zext_ln28 {Type I LastRead 0 FirstWrite -1}
		add_ln28 {Type I LastRead 0 FirstWrite -1}
		p_cast25 {Type I LastRead 0 FirstWrite -1}
		local_count_4_out {Type O LastRead -1 FirstWrite 9}
		local_count_3_out {Type O LastRead -1 FirstWrite 9}
		local_count_2_out {Type O LastRead -1 FirstWrite 9}
		local_count_1_out {Type O LastRead -1 FirstWrite 9}
		local_count_out {Type O LastRead -1 FirstWrite 9}}
	hls_fm_search_Pipeline_INIT_PAT_LOOP {
		gmem_pat {Type I LastRead 1 FirstWrite -1}
		pattern_len {Type I LastRead 0 FirstWrite -1}
		pattern {Type I LastRead 0 FirstWrite -1}
		local_pattern {Type O LastRead -1 FirstWrite 2}}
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
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	gmem_idx { m_axi {  { m_axi_gmem_idx_AWVALID VALID 1 1 }  { m_axi_gmem_idx_AWREADY READY 0 1 }  { m_axi_gmem_idx_AWADDR ADDR 1 64 }  { m_axi_gmem_idx_AWID ID 1 1 }  { m_axi_gmem_idx_AWLEN SIZE 1 8 }  { m_axi_gmem_idx_AWSIZE BURST 1 3 }  { m_axi_gmem_idx_AWBURST LOCK 1 2 }  { m_axi_gmem_idx_AWLOCK CACHE 1 2 }  { m_axi_gmem_idx_AWCACHE PROT 1 4 }  { m_axi_gmem_idx_AWPROT QOS 1 3 }  { m_axi_gmem_idx_AWQOS REGION 1 4 }  { m_axi_gmem_idx_AWREGION USER 1 4 }  { m_axi_gmem_idx_AWUSER DATA 1 1 }  { m_axi_gmem_idx_WVALID VALID 1 1 }  { m_axi_gmem_idx_WREADY READY 0 1 }  { m_axi_gmem_idx_WDATA FIFONUM 1 32 }  { m_axi_gmem_idx_WSTRB STRB 1 4 }  { m_axi_gmem_idx_WLAST LAST 1 1 }  { m_axi_gmem_idx_WID ID 1 1 }  { m_axi_gmem_idx_WUSER DATA 1 1 }  { m_axi_gmem_idx_ARVALID VALID 1 1 }  { m_axi_gmem_idx_ARREADY READY 0 1 }  { m_axi_gmem_idx_ARADDR ADDR 1 64 }  { m_axi_gmem_idx_ARID ID 1 1 }  { m_axi_gmem_idx_ARLEN SIZE 1 8 }  { m_axi_gmem_idx_ARSIZE BURST 1 3 }  { m_axi_gmem_idx_ARBURST LOCK 1 2 }  { m_axi_gmem_idx_ARLOCK CACHE 1 2 }  { m_axi_gmem_idx_ARCACHE PROT 1 4 }  { m_axi_gmem_idx_ARPROT QOS 1 3 }  { m_axi_gmem_idx_ARQOS REGION 1 4 }  { m_axi_gmem_idx_ARREGION USER 1 4 }  { m_axi_gmem_idx_ARUSER DATA 1 1 }  { m_axi_gmem_idx_RVALID VALID 0 1 }  { m_axi_gmem_idx_RREADY READY 1 1 }  { m_axi_gmem_idx_RDATA FIFONUM 0 32 }  { m_axi_gmem_idx_RLAST LAST 0 1 }  { m_axi_gmem_idx_RID ID 0 1 }  { m_axi_gmem_idx_RUSER DATA 0 1 }  { m_axi_gmem_idx_RRESP RESP 0 2 }  { m_axi_gmem_idx_BVALID VALID 0 1 }  { m_axi_gmem_idx_BREADY READY 1 1 }  { m_axi_gmem_idx_BRESP RESP 0 2 }  { m_axi_gmem_idx_BID ID 0 1 }  { m_axi_gmem_idx_BUSER DATA 0 1 } } }
	gmem_pat { m_axi {  { m_axi_gmem_pat_AWVALID VALID 1 1 }  { m_axi_gmem_pat_AWREADY READY 0 1 }  { m_axi_gmem_pat_AWADDR ADDR 1 64 }  { m_axi_gmem_pat_AWID ID 1 1 }  { m_axi_gmem_pat_AWLEN SIZE 1 8 }  { m_axi_gmem_pat_AWSIZE BURST 1 3 }  { m_axi_gmem_pat_AWBURST LOCK 1 2 }  { m_axi_gmem_pat_AWLOCK CACHE 1 2 }  { m_axi_gmem_pat_AWCACHE PROT 1 4 }  { m_axi_gmem_pat_AWPROT QOS 1 3 }  { m_axi_gmem_pat_AWQOS REGION 1 4 }  { m_axi_gmem_pat_AWREGION USER 1 4 }  { m_axi_gmem_pat_AWUSER DATA 1 1 }  { m_axi_gmem_pat_WVALID VALID 1 1 }  { m_axi_gmem_pat_WREADY READY 0 1 }  { m_axi_gmem_pat_WDATA FIFONUM 1 32 }  { m_axi_gmem_pat_WSTRB STRB 1 4 }  { m_axi_gmem_pat_WLAST LAST 1 1 }  { m_axi_gmem_pat_WID ID 1 1 }  { m_axi_gmem_pat_WUSER DATA 1 1 }  { m_axi_gmem_pat_ARVALID VALID 1 1 }  { m_axi_gmem_pat_ARREADY READY 0 1 }  { m_axi_gmem_pat_ARADDR ADDR 1 64 }  { m_axi_gmem_pat_ARID ID 1 1 }  { m_axi_gmem_pat_ARLEN SIZE 1 8 }  { m_axi_gmem_pat_ARSIZE BURST 1 3 }  { m_axi_gmem_pat_ARBURST LOCK 1 2 }  { m_axi_gmem_pat_ARLOCK CACHE 1 2 }  { m_axi_gmem_pat_ARCACHE PROT 1 4 }  { m_axi_gmem_pat_ARPROT QOS 1 3 }  { m_axi_gmem_pat_ARQOS REGION 1 4 }  { m_axi_gmem_pat_ARREGION USER 1 4 }  { m_axi_gmem_pat_ARUSER DATA 1 1 }  { m_axi_gmem_pat_RVALID VALID 0 1 }  { m_axi_gmem_pat_RREADY READY 1 1 }  { m_axi_gmem_pat_RDATA FIFONUM 0 32 }  { m_axi_gmem_pat_RLAST LAST 0 1 }  { m_axi_gmem_pat_RID ID 0 1 }  { m_axi_gmem_pat_RUSER DATA 0 1 }  { m_axi_gmem_pat_RRESP RESP 0 2 }  { m_axi_gmem_pat_BVALID VALID 0 1 }  { m_axi_gmem_pat_BREADY READY 1 1 }  { m_axi_gmem_pat_BRESP RESP 0 2 }  { m_axi_gmem_pat_BID ID 0 1 }  { m_axi_gmem_pat_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict gmem_idx { CHANNEL_NUM 0 BUNDLE gmem_idx NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_ONLY}
dict set maxi_interface_dict gmem_pat { CHANNEL_NUM 0 BUNDLE gmem_pat NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_ONLY}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ gmem_idx 1 }
	{ gmem_pat 1 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ gmem_idx 1 }
	{ gmem_pat 1 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
