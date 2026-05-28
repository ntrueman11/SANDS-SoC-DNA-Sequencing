//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
//Tool Version Limit: 2025.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SV_MODULE_TOP_SV
`define SV_MODULE_TOP_SV


`timescale 1ns/1ps


`include "uvm_macros.svh"
import uvm_pkg::*;
import file_agent_pkg::*;
import hls_fm_search_subsystem_pkg::*;
`include "hls_fm_search_subsys_test_sequence_lib.sv"
`include "hls_fm_search_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_hls_fm_search_top.AESL_clock), .reset(apatb_hls_fm_search_top.AESL_reset) );
    assign misc_if.dut2tb_ap_ready = apatb_hls_fm_search_top.AESL_inst_hls_fm_search.ap_ready;
    assign misc_if.dut2tb_ap_done_kernel = apatb_hls_fm_search_top.AESL_inst_hls_fm_search.ap_done;
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    axi_if #(64,4,8,3,1)  axi_gmem_idx_if (.clk  (apatb_hls_fm_search_top.AESL_clock), .rst(apatb_hls_fm_search_top.AESL_reset));
    assign axi_gmem_idx_if.AWVALID = apatb_hls_fm_search_top.gmem_idx_AWVALID;
    assign apatb_hls_fm_search_top.gmem_idx_AWREADY = axi_gmem_idx_if.AWREADY;
    assign axi_gmem_idx_if.AWADDR = apatb_hls_fm_search_top.gmem_idx_AWADDR;
    assign axi_gmem_idx_if.AWID = apatb_hls_fm_search_top.gmem_idx_AWID;
    assign axi_gmem_idx_if.AWLEN = apatb_hls_fm_search_top.gmem_idx_AWLEN;
    assign axi_gmem_idx_if.AWSIZE = apatb_hls_fm_search_top.gmem_idx_AWSIZE;
    assign axi_gmem_idx_if.AWBURST = apatb_hls_fm_search_top.gmem_idx_AWBURST;
    assign axi_gmem_idx_if.AWLOCK = apatb_hls_fm_search_top.gmem_idx_AWLOCK;
    assign axi_gmem_idx_if.AWCACHE = apatb_hls_fm_search_top.gmem_idx_AWCACHE;
    assign axi_gmem_idx_if.AWPROT = apatb_hls_fm_search_top.gmem_idx_AWPROT;
    assign axi_gmem_idx_if.AWQOS = apatb_hls_fm_search_top.gmem_idx_AWQOS;
    assign axi_gmem_idx_if.AWREGION = apatb_hls_fm_search_top.gmem_idx_AWREGION;
    assign axi_gmem_idx_if.AWUSER = apatb_hls_fm_search_top.gmem_idx_AWUSER;
    assign axi_gmem_idx_if.WVALID = apatb_hls_fm_search_top.gmem_idx_WVALID;
    assign apatb_hls_fm_search_top.gmem_idx_WREADY = axi_gmem_idx_if.WREADY;
    assign axi_gmem_idx_if.WDATA = apatb_hls_fm_search_top.gmem_idx_WDATA;
    assign axi_gmem_idx_if.WSTRB = apatb_hls_fm_search_top.gmem_idx_WSTRB;
    assign axi_gmem_idx_if.WLAST = apatb_hls_fm_search_top.gmem_idx_WLAST;
    assign axi_gmem_idx_if.WID = apatb_hls_fm_search_top.gmem_idx_WID;
    assign axi_gmem_idx_if.WUSER = apatb_hls_fm_search_top.gmem_idx_WUSER;
    assign axi_gmem_idx_if.ARVALID = apatb_hls_fm_search_top.gmem_idx_ARVALID;
    assign apatb_hls_fm_search_top.gmem_idx_ARREADY = axi_gmem_idx_if.ARREADY;
    assign axi_gmem_idx_if.ARADDR = apatb_hls_fm_search_top.gmem_idx_ARADDR;
    assign axi_gmem_idx_if.ARID = apatb_hls_fm_search_top.gmem_idx_ARID;
    assign axi_gmem_idx_if.ARLEN = apatb_hls_fm_search_top.gmem_idx_ARLEN;
    assign axi_gmem_idx_if.ARSIZE = apatb_hls_fm_search_top.gmem_idx_ARSIZE;
    assign axi_gmem_idx_if.ARBURST = apatb_hls_fm_search_top.gmem_idx_ARBURST;
    assign axi_gmem_idx_if.ARLOCK = apatb_hls_fm_search_top.gmem_idx_ARLOCK;
    assign axi_gmem_idx_if.ARCACHE = apatb_hls_fm_search_top.gmem_idx_ARCACHE;
    assign axi_gmem_idx_if.ARPROT = apatb_hls_fm_search_top.gmem_idx_ARPROT;
    assign axi_gmem_idx_if.ARQOS = apatb_hls_fm_search_top.gmem_idx_ARQOS;
    assign axi_gmem_idx_if.ARREGION = apatb_hls_fm_search_top.gmem_idx_ARREGION;
    assign axi_gmem_idx_if.ARUSER = apatb_hls_fm_search_top.gmem_idx_ARUSER;
    assign apatb_hls_fm_search_top.gmem_idx_RVALID = axi_gmem_idx_if.RVALID;
    assign axi_gmem_idx_if.RREADY = apatb_hls_fm_search_top.gmem_idx_RREADY;
    assign apatb_hls_fm_search_top.gmem_idx_RDATA = axi_gmem_idx_if.RDATA;
    assign apatb_hls_fm_search_top.gmem_idx_RLAST = axi_gmem_idx_if.RLAST;
    assign apatb_hls_fm_search_top.gmem_idx_RID = axi_gmem_idx_if.RID;
    assign apatb_hls_fm_search_top.gmem_idx_RUSER = axi_gmem_idx_if.RUSER;
    assign apatb_hls_fm_search_top.gmem_idx_RRESP = axi_gmem_idx_if.RRESP;
    assign apatb_hls_fm_search_top.gmem_idx_BVALID = axi_gmem_idx_if.BVALID;
    assign axi_gmem_idx_if.BREADY = apatb_hls_fm_search_top.gmem_idx_BREADY;
    assign apatb_hls_fm_search_top.gmem_idx_BRESP = axi_gmem_idx_if.BRESP;
    assign apatb_hls_fm_search_top.gmem_idx_BID = axi_gmem_idx_if.BID;
    assign apatb_hls_fm_search_top.gmem_idx_BUSER = axi_gmem_idx_if.BUSER;
    initial begin
        uvm_config_db #( virtual axi_if#(64,4,8,3,1) )::set(null, "uvm_test_top.top_env.axi_master_gmem_idx.*", "vif", axi_gmem_idx_if);
    end


    axi_if #(64,4,8,3,1)  axi_gmem_pat_if (.clk  (apatb_hls_fm_search_top.AESL_clock), .rst(apatb_hls_fm_search_top.AESL_reset));
    assign axi_gmem_pat_if.AWVALID = apatb_hls_fm_search_top.gmem_pat_AWVALID;
    assign apatb_hls_fm_search_top.gmem_pat_AWREADY = axi_gmem_pat_if.AWREADY;
    assign axi_gmem_pat_if.AWADDR = apatb_hls_fm_search_top.gmem_pat_AWADDR;
    assign axi_gmem_pat_if.AWID = apatb_hls_fm_search_top.gmem_pat_AWID;
    assign axi_gmem_pat_if.AWLEN = apatb_hls_fm_search_top.gmem_pat_AWLEN;
    assign axi_gmem_pat_if.AWSIZE = apatb_hls_fm_search_top.gmem_pat_AWSIZE;
    assign axi_gmem_pat_if.AWBURST = apatb_hls_fm_search_top.gmem_pat_AWBURST;
    assign axi_gmem_pat_if.AWLOCK = apatb_hls_fm_search_top.gmem_pat_AWLOCK;
    assign axi_gmem_pat_if.AWCACHE = apatb_hls_fm_search_top.gmem_pat_AWCACHE;
    assign axi_gmem_pat_if.AWPROT = apatb_hls_fm_search_top.gmem_pat_AWPROT;
    assign axi_gmem_pat_if.AWQOS = apatb_hls_fm_search_top.gmem_pat_AWQOS;
    assign axi_gmem_pat_if.AWREGION = apatb_hls_fm_search_top.gmem_pat_AWREGION;
    assign axi_gmem_pat_if.AWUSER = apatb_hls_fm_search_top.gmem_pat_AWUSER;
    assign axi_gmem_pat_if.WVALID = apatb_hls_fm_search_top.gmem_pat_WVALID;
    assign apatb_hls_fm_search_top.gmem_pat_WREADY = axi_gmem_pat_if.WREADY;
    assign axi_gmem_pat_if.WDATA = apatb_hls_fm_search_top.gmem_pat_WDATA;
    assign axi_gmem_pat_if.WSTRB = apatb_hls_fm_search_top.gmem_pat_WSTRB;
    assign axi_gmem_pat_if.WLAST = apatb_hls_fm_search_top.gmem_pat_WLAST;
    assign axi_gmem_pat_if.WID = apatb_hls_fm_search_top.gmem_pat_WID;
    assign axi_gmem_pat_if.WUSER = apatb_hls_fm_search_top.gmem_pat_WUSER;
    assign axi_gmem_pat_if.ARVALID = apatb_hls_fm_search_top.gmem_pat_ARVALID;
    assign apatb_hls_fm_search_top.gmem_pat_ARREADY = axi_gmem_pat_if.ARREADY;
    assign axi_gmem_pat_if.ARADDR = apatb_hls_fm_search_top.gmem_pat_ARADDR;
    assign axi_gmem_pat_if.ARID = apatb_hls_fm_search_top.gmem_pat_ARID;
    assign axi_gmem_pat_if.ARLEN = apatb_hls_fm_search_top.gmem_pat_ARLEN;
    assign axi_gmem_pat_if.ARSIZE = apatb_hls_fm_search_top.gmem_pat_ARSIZE;
    assign axi_gmem_pat_if.ARBURST = apatb_hls_fm_search_top.gmem_pat_ARBURST;
    assign axi_gmem_pat_if.ARLOCK = apatb_hls_fm_search_top.gmem_pat_ARLOCK;
    assign axi_gmem_pat_if.ARCACHE = apatb_hls_fm_search_top.gmem_pat_ARCACHE;
    assign axi_gmem_pat_if.ARPROT = apatb_hls_fm_search_top.gmem_pat_ARPROT;
    assign axi_gmem_pat_if.ARQOS = apatb_hls_fm_search_top.gmem_pat_ARQOS;
    assign axi_gmem_pat_if.ARREGION = apatb_hls_fm_search_top.gmem_pat_ARREGION;
    assign axi_gmem_pat_if.ARUSER = apatb_hls_fm_search_top.gmem_pat_ARUSER;
    assign apatb_hls_fm_search_top.gmem_pat_RVALID = axi_gmem_pat_if.RVALID;
    assign axi_gmem_pat_if.RREADY = apatb_hls_fm_search_top.gmem_pat_RREADY;
    assign apatb_hls_fm_search_top.gmem_pat_RDATA = axi_gmem_pat_if.RDATA;
    assign apatb_hls_fm_search_top.gmem_pat_RLAST = axi_gmem_pat_if.RLAST;
    assign apatb_hls_fm_search_top.gmem_pat_RID = axi_gmem_pat_if.RID;
    assign apatb_hls_fm_search_top.gmem_pat_RUSER = axi_gmem_pat_if.RUSER;
    assign apatb_hls_fm_search_top.gmem_pat_RRESP = axi_gmem_pat_if.RRESP;
    assign apatb_hls_fm_search_top.gmem_pat_BVALID = axi_gmem_pat_if.BVALID;
    assign axi_gmem_pat_if.BREADY = apatb_hls_fm_search_top.gmem_pat_BREADY;
    assign apatb_hls_fm_search_top.gmem_pat_BRESP = axi_gmem_pat_if.BRESP;
    assign apatb_hls_fm_search_top.gmem_pat_BID = axi_gmem_pat_if.BID;
    assign apatb_hls_fm_search_top.gmem_pat_BUSER = axi_gmem_pat_if.BUSER;
    initial begin
        uvm_config_db #( virtual axi_if#(64,4,8,3,1) )::set(null, "uvm_test_top.top_env.axi_master_gmem_pat.*", "vif", axi_gmem_pat_if);
    end


    axi_if #(6,4,4,3,1)  axi_control_if (.clk  (apatb_hls_fm_search_top.AESL_clock), .rst(apatb_hls_fm_search_top.AESL_reset));
    assign apatb_hls_fm_search_top.control_AWADDR = axi_control_if.AWADDR;
    assign apatb_hls_fm_search_top.control_AWVALID = axi_control_if.AWVALID;
    assign axi_control_if.AWREADY = apatb_hls_fm_search_top.control_AWREADY;
    assign apatb_hls_fm_search_top.control_WVALID = axi_control_if.WVALID;
    assign axi_control_if.WREADY = apatb_hls_fm_search_top.control_WREADY;
    assign apatb_hls_fm_search_top.control_WDATA = axi_control_if.WDATA;
    assign apatb_hls_fm_search_top.control_WSTRB = axi_control_if.WSTRB;
    assign apatb_hls_fm_search_top.control_ARADDR = axi_control_if.ARADDR;
    assign apatb_hls_fm_search_top.control_ARVALID = axi_control_if.ARVALID;
    assign axi_control_if.ARREADY = apatb_hls_fm_search_top.control_ARREADY;
    assign axi_control_if.RVALID = apatb_hls_fm_search_top.control_RVALID;
    assign apatb_hls_fm_search_top.control_RREADY = axi_control_if.RREADY;
    assign axi_control_if.RDATA = apatb_hls_fm_search_top.control_RDATA;
    assign axi_control_if.RRESP = apatb_hls_fm_search_top.control_RRESP;
    assign axi_control_if.BVALID = apatb_hls_fm_search_top.control_BVALID;
    assign apatb_hls_fm_search_top.control_BREADY = axi_control_if.BREADY;
    assign axi_control_if.BRESP = apatb_hls_fm_search_top.control_BRESP;
    assign axi_control_if.BID = 0;
    assign axi_control_if.RID = 0;
    assign axi_control_if.RLAST = 1;
    initial begin
        uvm_config_db #( virtual axi_if#(6,4,4,3,1) )::set(null, "uvm_test_top.top_env.axi_lite_control.*", "vif", axi_control_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
