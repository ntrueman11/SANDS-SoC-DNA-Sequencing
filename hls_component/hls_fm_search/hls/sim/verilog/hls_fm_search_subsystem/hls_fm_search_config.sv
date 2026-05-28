//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
//Tool Version Limit: 2025.05
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_FM_SEARCH_CONFIG__SV                        
    `define HLS_FM_SEARCH_CONFIG__SV                    
                                                            
    class hls_fm_search_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        axi_pkg::axi_cfg gmem_idx_cfg;
        axi_pkg::axi_cfg gmem_pat_cfg;
        axi_pkg::axi_cfg control_cfg;

        `uvm_object_utils_begin(hls_fm_search_config)         
        `uvm_field_object(gmem_idx_cfg, UVM_DEFAULT);
        `uvm_field_object(gmem_pat_cfg, UVM_DEFAULT);
        `uvm_field_object(control_cfg, UVM_DEFAULT);
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "hls_fm_search_config");
            super.new(name);                                
        gmem_idx_cfg = axi_pkg::axi_cfg::type_id::create("gmem_idx_cfg");
        gmem_pat_cfg = axi_pkg::axi_cfg::type_id::create("gmem_pat_cfg");
        control_cfg = axi_pkg::axi_cfg::type_id::create("control_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
