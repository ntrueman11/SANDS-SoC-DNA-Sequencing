//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
//Tool Version Limit: 2025.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef HLS_FM_SEARCH_SUBSYSTEM_MONITOR_SV
`define HLS_FM_SEARCH_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_axi_wtr_gmem_idx)
`uvm_analysis_imp_decl(_axi_rtr_gmem_idx)
`uvm_analysis_imp_decl(_axi_wtr_gmem_pat)
`uvm_analysis_imp_decl(_axi_rtr_gmem_pat)
`uvm_analysis_imp_decl(_axi_wtr_control)
`uvm_analysis_imp_decl(_axi_rtr_control)

class hls_fm_search_subsystem_monitor extends uvm_component;

    hls_fm_search_reference_model refm;
    hls_fm_search_scoreboard scbd;

    `uvm_component_utils_begin(hls_fm_search_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_axi_wtr_gmem_idx#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) gmem_idx_wtr_imp;
    uvm_analysis_imp_axi_rtr_gmem_idx#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) gmem_idx_rtr_imp;
    uvm_analysis_imp_axi_wtr_gmem_pat#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) gmem_pat_wtr_imp;
    uvm_analysis_imp_axi_rtr_gmem_pat#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) gmem_pat_rtr_imp;
    uvm_analysis_imp_axi_wtr_control#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) control_wtr_imp;
    uvm_analysis_imp_axi_rtr_control#(axi_pkg::axi_transfer, hls_fm_search_subsystem_monitor) control_rtr_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(hls_fm_search_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = hls_fm_search_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        gmem_idx_wtr_imp = new("gmem_idx_wtr_imp", this);
        gmem_idx_rtr_imp = new("gmem_idx_rtr_imp", this);
        gmem_pat_wtr_imp = new("gmem_pat_wtr_imp", this);
        gmem_pat_rtr_imp = new("gmem_pat_rtr_imp", this);
        control_wtr_imp = new("control_wtr_imp", this);
        control_rtr_imp = new("control_rtr_imp", this);
    endfunction

    virtual function void write_axi_wtr_gmem_idx(axi_transfer tr);
        refm.write_axi_wtr_gmem_idx(tr);
        scbd.write_axi_wtr_gmem_idx(tr);
    endfunction

    virtual function void write_axi_rtr_gmem_idx(axi_transfer tr);
        refm.write_axi_rtr_gmem_idx(tr);
        scbd.write_axi_rtr_gmem_idx(tr);
    endfunction

    virtual function void write_axi_wtr_gmem_pat(axi_transfer tr);
        refm.write_axi_wtr_gmem_pat(tr);
        scbd.write_axi_wtr_gmem_pat(tr);
    endfunction

    virtual function void write_axi_rtr_gmem_pat(axi_transfer tr);
        refm.write_axi_rtr_gmem_pat(tr);
        scbd.write_axi_rtr_gmem_pat(tr);
    endfunction

    virtual function void write_axi_wtr_control(axi_transfer tr);
        refm.write_axi_wtr_control(tr);
        scbd.write_axi_wtr_control(tr);
    endfunction

    virtual function void write_axi_rtr_control(axi_transfer tr);
        refm.write_axi_rtr_control(tr);
        scbd.write_axi_rtr_control(tr);
    endfunction
endclass
`endif
