//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
//Tool Version Limit: 2025.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef HLS_FM_SEARCH_REFERENCE_MODEL_SV
`define HLS_FM_SEARCH_REFERENCE_MODEL_SV
typedef class hls_fm_search_reference_model;
class memaccess_axi_state_cbs extends axi_pkg::axi_state_cbs;
    hls_fm_search_reference_model refm;
    string memid;
    //function new(string name="memaccess_axi_state_cbs");
    //    super.new(name);
    //endfunction
    virtual function void memmodel_read_fromar(ref logic[7:0] data[$], input longint addr, input longint len);
        if(memid=="gmem_idx") refm.mem_blk_pages_gmem_idx.read_elems_pipepage(data, addr, len);
        if(memid=="gmem_pat") refm.mem_blk_pages_gmem_pat.read_elems_pipepage(data, addr, len);
    endfunction
endclass

class hls_fm_search_reference_model extends uvm_component;
`define TV_IN_gmem_idx "../tv/cdatafile/c.hls_fm_search.autotvin_gmem_idx.dat"
`define TV_OUT_gmem_idx "../tv/rtldatafile/rtl.hls_fm_search.autotvout_gmem_idx.dat"
`define TV_IN_OFFSET_idx_data "../tv/cdatafile/c.hls_fm_search.autotvin_idx_data.dat"
`define TV_IN_gmem_pat "../tv/cdatafile/c.hls_fm_search.autotvin_gmem_pat.dat"
`define TV_OUT_gmem_pat "../tv/rtldatafile/rtl.hls_fm_search.autotvout_gmem_pat.dat"
`define TV_IN_OFFSET_pattern "../tv/cdatafile/c.hls_fm_search.autotvin_pattern.dat"
`define TV_IN_idx_data "../tv/cdatafile/c.hls_fm_search.autotvin_idx_data.dat"
`define TV_OUT_idx_data ""
`define TV_IN_pattern "../tv/cdatafile/c.hls_fm_search.autotvin_pattern.dat"
`define TV_OUT_pattern ""
`define TV_IN_pattern_len "../tv/cdatafile/c.hls_fm_search.autotvin_pattern_len.dat"
`define TV_OUT_pattern_len ""
`define TV_IN_ap_return ""
`define TV_OUT_ap_return "../tv/rtldatafile/rtl.hls_fm_search.autotvout_ap_return.dat"
    bit  read_data_finish_control;
    bit  write_data_finish_control;
    event allaxilite_read_data_finish;
    event allaxilite_read_one_transaction_finish;
    event allaxilite_write_data_finish;
    event allaxilite_write_one_transaction_finish;
    event write_start_finish;
    int trans_num_total = 1;
    int trans_num_idx;
    int ap_done_cnt=1;
    event dut2tb_ap_ready;
    event dut2tb_ap_done;
    event ap_ready_for_nexttrans;
    event ap_done_for_nexttrans;
    event finish;
    hls_fm_search_config hls_fm_search_cfg;
    virtual interface misc_interface misc_if;

    mem_model_pages_with_diffofst#(32,8) mem_blk_pages_gmem_idx;
    int blk_id_gmem_idx = 0;
    memaccess_axi_state_cbs axi_memaccess_cb_gmem_idx;

    mem_model_pages_with_diffofst#(8,8) mem_blk_pages_gmem_pat;
    int blk_id_gmem_pat = 0;
    memaccess_axi_state_cbs axi_memaccess_cb_gmem_pat;

    mem_model_pages#(32,8) mem_blk_pages_control_pattern_len;
    mem_model_pages#(64,8) mem_blk_pages_control_ap_return;
    
    `uvm_component_utils_begin(hls_fm_search_reference_model)
        `uvm_field_int (trans_num_idx, UVM_DEFAULT)
    `uvm_component_utils_end

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual misc_interface)::get(this, "", "misc_if", misc_if))
            `uvm_fatal(this.get_full_name(), "No misc_if from high level")
        axi_memaccess_cb_gmem_idx = new;
        axi_memaccess_cb_gmem_idx.refm = this;
        axi_memaccess_cb_gmem_idx.memid = "gmem_idx";
        axi_memaccess_cb_gmem_pat = new;
        axi_memaccess_cb_gmem_pat.refm = this;
        axi_memaccess_cb_gmem_pat.memid = "gmem_pat";
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new (name, parent);
        trans_num_idx= 0;
    endfunction

    virtual task run_phase(uvm_phase phase);
        string fpath[$];
misc_if.dut2tb_ap_done = 0;

        fpath.push_back(`TV_IN_pattern_len);
        mem_blk_pages_control_pattern_len = mem_model_pages#(32,8)::type_id::create("mem_blk_pages_control_pattern_len");
        mem_blk_pages_control_pattern_len.tvinload_pagechk_atinit(fpath, 1*((32+7)/8), 0, 52, "");
        fpath.delete;


        mem_blk_pages_control_ap_return = mem_model_pages#(64,8)::type_id::create("mem_blk_pages_control_ap_return");
        mem_blk_pages_control_ap_return.init_pages(trans_num_total, 1*((64+7)/8), 16);
        mem_blk_pages_control_ap_return.tvoutdump_atinit(`TV_OUT_ap_return);

        fpath.push_back(`TV_IN_gmem_idx);
        mem_blk_pages_gmem_idx = mem_model_pages_with_diffofst#(32,8)::type_id::create("mem_blk_pages_gmem_idx");
        mem_blk_pages_gmem_idx.whole_page_size=1000000088;
        mem_blk_pages_gmem_idx.maxi_bundlevar_fpath["idx_data"]=`TV_IN_OFFSET_idx_data;
        mem_blk_pages_gmem_idx.set_binary(1);
        mem_blk_pages_gmem_idx.tvinload_pagechk_atinit(fpath, 250000006*((32+7)/8), 0, 0, "");
        fpath.delete();

        fpath.push_back(`TV_IN_gmem_pat);
        mem_blk_pages_gmem_pat = mem_model_pages_with_diffofst#(8,8)::type_id::create("mem_blk_pages_gmem_pat");
        mem_blk_pages_gmem_pat.whole_page_size=144;
        mem_blk_pages_gmem_pat.maxi_bundlevar_fpath["pattern"]=`TV_IN_OFFSET_pattern;
        mem_blk_pages_gmem_pat.set_binary(1);
        mem_blk_pages_gmem_pat.tvinload_pagechk_atinit(fpath, 128*((8+7)/8), 0, 0, "");
        fpath.delete();

        fork
            forever begin
                wait(write_data_finish_control);
                `uvm_info("", "trigger_allaxilite_data_write_finish", UVM_LOW)
                @(posedge misc_if.clock);
                write_data_finish_control = 0;
                -> allaxilite_write_data_finish;
            end
            forever begin
                wait(read_data_finish_control);
                `uvm_info("", "trigger_allaxilite_data_read_finish", UVM_LOW)
                @(posedge misc_if.clock);
                read_data_finish_control = 0;
                -> allaxilite_read_data_finish;
            end
            forever begin
                //this is non-pipeline case
                forever begin
                    @(negedge misc_if.clock);
                    if(misc_if.dut2tb_ap_done===1) break;
                end
                @(posedge misc_if.clock);
                @allaxilite_read_data_finish;
                @(posedge misc_if.clock);
                @allaxilite_write_data_finish;
                @(posedge misc_if.clock);
                -> ap_ready_for_nexttrans;
                `uvm_info(this.get_full_name(), "trigger event ap_ready_for_nexttrans", UVM_LOW)
                fork
                    begin
                        misc_if.ap_ready_for_nexttrans = 1;
                        @(posedge misc_if.clock);
                        misc_if.ap_ready_for_nexttrans = 0;
                    end
                join_none
            end
            forever begin
                forever begin
                    @(negedge misc_if.clock);
                    if(misc_if.dut2tb_ap_done===1) break;
                end
                @(posedge misc_if.clock);
                fork
                    begin
                        @(negedge misc_if.clock);
                        -> misc_if.dut2tb_ap_done_evt;
                        #0;
                        -> misc_if.dut2tb_ap_ready_evt;
                    end
                join_none
                @allaxilite_read_data_finish;
                @(posedge misc_if.clock);
                -> ap_done_for_nexttrans;
                `uvm_info(this.get_full_name(), "trigger event ap_done_for_nexttrans", UVM_LOW)
                fork
                    begin
                        misc_if.ap_done_for_nexttrans = 1;
                        @(posedge misc_if.clock);
                        misc_if.ap_done_for_nexttrans = 0;
                    end
                join_none
            end

            for(int i=1; i<1; i++) begin
                @dut2tb_ap_ready;
                mem_blk_pages_gmem_idx.incr_rd_page_idx() ;
                mem_blk_pages_gmem_pat.incr_rd_page_idx() ;
            end
            forever begin
                forever begin
                    @(negedge misc_if.clock);
                    if (misc_if.dut2tb_ap_ready === 1)   break;
                end
                @(posedge misc_if.clock);
                `uvm_info(this.get_full_name(), "trigger event DUT2TB_AP_READY", UVM_LOW)
                -> dut2tb_ap_ready;
                 misc_if.tb2dut_ap_start = 0;
            end
        join
    endtask

    virtual function void write_axi_wtr_gmem_idx(axi_pkg::axi_transfer tr);
        mem_blk_pages_gmem_idx.write_elems_pipepage(tr.data,tr.byte_addr);
    endfunction

    virtual function void write_axi_rtr_gmem_idx(axi_pkg::axi_transfer tr);
    endfunction

    virtual function void write_axi_wtr_gmem_pat(axi_pkg::axi_transfer tr);
        mem_blk_pages_gmem_pat.write_elems_pipepage(tr.data,tr.byte_addr);
    endfunction

    virtual function void write_axi_rtr_gmem_pat(axi_pkg::axi_transfer tr);
    endfunction

    virtual function void write_axi_wtr_control(axi_pkg::axi_transfer tr);
        if(tr.addr == 0 && tr.len == 0 && tr.data[0][0]==1) begin //addr 0 and bit 0 are parameter
            -> write_start_finish;
            misc_if.tb2dut_ap_start = 1;
        end
    endfunction
    virtual function void write_axi_rtr_control(axi_pkg::axi_transfer tr);
            `uvm_info("receive axi read data", tr.sprint(), UVM_HIGH)
        if(tr.addr == 0 && tr.len == 0) begin
            if(tr.data[0][1]==1) begin  //bit 1 is parameter
                `uvm_info("status polling", "ap_done is polled", UVM_LOW);
                fork
                    begin
                        misc_if.dut2tb_ap_done = 1;
                        @(posedge misc_if.clock);
                        #0;
                        misc_if.dut2tb_ap_done = 0;
                        misc_if.tb2dut_ap_continue = 0;
                        -> dut2tb_ap_done;
                    end
                join_none
            end
            begin
                misc_if.dut2tb_ap_idle = tr.data[0][2];
            end
        end else begin
            mem_blk_pages_control_ap_return.write_elems_frontpage(tr.data, tr.byte_addr);
        end
    endfunction
endclass
`endif
