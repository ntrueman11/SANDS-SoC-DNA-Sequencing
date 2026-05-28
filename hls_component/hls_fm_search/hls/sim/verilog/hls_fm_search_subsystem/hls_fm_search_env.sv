//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
//Tool Version Limit: 2025.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_FM_SEARCH_ENV__SV                                                                                   
    `define HLS_FM_SEARCH_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class hls_fm_search_env extends uvm_env;                                                                          
                                                                                                                    
        hls_fm_search_virtual_sequencer hls_fm_search_virtual_sqr;                                                      
        hls_fm_search_config hls_fm_search_cfg;                                                                         
                                                                                                                    
        axi_pkg::axi_env#(64,4,8,3,1) axi_master_gmem_idx;
        axi_pkg::axi_env#(64,4,8,3,1) axi_master_gmem_pat;
        axi_pkg::axi_env#(6,4,4,3,1) axi_lite_control;
                                                                                                                    
        hls_fm_search_reference_model   refm;                                                                         
                                                                                                                    
        hls_fm_search_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(hls_fm_search_env)                                                                 
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (hls_fm_search_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (hls_fm_search_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "hls_fm_search_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void hls_fm_search_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        hls_fm_search_cfg = hls_fm_search_config::type_id::create("hls_fm_search_cfg", this);                           
                                                                                                                    

        hls_fm_search_cfg.gmem_idx_cfg.set_default();
        hls_fm_search_cfg.gmem_idx_cfg.drv_type = axi_pkg::SLAVE;
        hls_fm_search_cfg.gmem_idx_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        hls_fm_search_cfg.gmem_idx_cfg.write_latency_mode = TRANSACTION_FIRST;
        hls_fm_search_cfg.gmem_idx_cfg.read_latency_mode = TRANSACTION_FIRST;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_master_gmem_idx*", "cfg", hls_fm_search_cfg.gmem_idx_cfg);
        axi_master_gmem_idx = axi_pkg::axi_env#(64,4,8,3,1)::type_id::create("axi_master_gmem_idx", this);

        hls_fm_search_cfg.gmem_pat_cfg.set_default();
        hls_fm_search_cfg.gmem_pat_cfg.drv_type = axi_pkg::SLAVE;
        hls_fm_search_cfg.gmem_pat_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        hls_fm_search_cfg.gmem_pat_cfg.write_latency_mode = TRANSACTION_FIRST;
        hls_fm_search_cfg.gmem_pat_cfg.read_latency_mode = TRANSACTION_FIRST;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_master_gmem_pat*", "cfg", hls_fm_search_cfg.gmem_pat_cfg);
        axi_master_gmem_pat = axi_pkg::axi_env#(64,4,8,3,1)::type_id::create("axi_master_gmem_pat", this);

        hls_fm_search_cfg.control_cfg.set_default();
        hls_fm_search_cfg.control_cfg.drv_type = axi_pkg::MASTER;
        hls_fm_search_cfg.control_cfg.reset_level = axi_pkg::RESET_LEVEL_LOW;
        uvm_config_db#(axi_pkg::axi_cfg)::set(this, "axi_lite_control*", "cfg", hls_fm_search_cfg.control_cfg);
        axi_lite_control = axi_pkg::axi_env#(6,4,4,3,1)::type_id::create("axi_lite_control", this);



        refm = hls_fm_search_reference_model::type_id::create("refm", this);


        uvm_config_db#(hls_fm_search_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = hls_fm_search_subsystem_monitor::type_id::create("subsys_mon", this);


        hls_fm_search_virtual_sqr = hls_fm_search_virtual_sequencer::type_id::create("hls_fm_search_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void hls_fm_search_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        if(hls_fm_search_cfg.gmem_idx_cfg.drv_type==axi_pkg::MASTER ||hls_fm_search_cfg.gmem_idx_cfg.drv_type==axi_pkg::SLAVE)
            hls_fm_search_virtual_sqr.gmem_idx_sqr = axi_master_gmem_idx.vsqr;
        axi_master_gmem_idx.item_wtr_port.connect(subsys_mon.gmem_idx_wtr_imp);
        axi_master_gmem_idx.item_rtr_port.connect(subsys_mon.gmem_idx_rtr_imp);
        uvm_callbacks#(axi_pkg::axi_state, axi_pkg::axi_state_cbs)::add(axi_master_gmem_idx.state, refm.axi_memaccess_cb_gmem_idx);
        if(hls_fm_search_cfg.gmem_pat_cfg.drv_type==axi_pkg::MASTER ||hls_fm_search_cfg.gmem_pat_cfg.drv_type==axi_pkg::SLAVE)
            hls_fm_search_virtual_sqr.gmem_pat_sqr = axi_master_gmem_pat.vsqr;
        axi_master_gmem_pat.item_wtr_port.connect(subsys_mon.gmem_pat_wtr_imp);
        axi_master_gmem_pat.item_rtr_port.connect(subsys_mon.gmem_pat_rtr_imp);
        uvm_callbacks#(axi_pkg::axi_state, axi_pkg::axi_state_cbs)::add(axi_master_gmem_pat.state, refm.axi_memaccess_cb_gmem_pat);
        if(hls_fm_search_cfg.control_cfg.drv_type==axi_pkg::MASTER ||hls_fm_search_cfg.control_cfg.drv_type==axi_pkg::SLAVE)
            hls_fm_search_virtual_sqr.control_sqr = axi_lite_control.vsqr;
        axi_lite_control.item_wtr_port.connect(subsys_mon.control_wtr_imp);
        axi_lite_control.item_rtr_port.connect(subsys_mon.control_rtr_imp);
        refm.hls_fm_search_cfg = hls_fm_search_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task hls_fm_search_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "hls_fm_search_env is running", UVM_LOW)
    endtask


`endif
