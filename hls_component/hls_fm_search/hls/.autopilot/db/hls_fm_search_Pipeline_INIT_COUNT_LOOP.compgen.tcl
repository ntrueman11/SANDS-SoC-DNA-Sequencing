# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1 \
    name gmem_idx \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gmem_idx \
    op interface \
    ports { m_axi_gmem_idx_0_AWVALID { O 1 bit } m_axi_gmem_idx_0_AWREADY { I 1 bit } m_axi_gmem_idx_0_AWADDR { O 64 vector } m_axi_gmem_idx_0_AWID { O 1 vector } m_axi_gmem_idx_0_AWLEN { O 32 vector } m_axi_gmem_idx_0_AWSIZE { O 3 vector } m_axi_gmem_idx_0_AWBURST { O 2 vector } m_axi_gmem_idx_0_AWLOCK { O 2 vector } m_axi_gmem_idx_0_AWCACHE { O 4 vector } m_axi_gmem_idx_0_AWPROT { O 3 vector } m_axi_gmem_idx_0_AWQOS { O 4 vector } m_axi_gmem_idx_0_AWREGION { O 4 vector } m_axi_gmem_idx_0_AWUSER { O 1 vector } m_axi_gmem_idx_0_WVALID { O 1 bit } m_axi_gmem_idx_0_WREADY { I 1 bit } m_axi_gmem_idx_0_WDATA { O 32 vector } m_axi_gmem_idx_0_WSTRB { O 4 vector } m_axi_gmem_idx_0_WLAST { O 1 bit } m_axi_gmem_idx_0_WID { O 1 vector } m_axi_gmem_idx_0_WUSER { O 1 vector } m_axi_gmem_idx_0_ARVALID { O 1 bit } m_axi_gmem_idx_0_ARREADY { I 1 bit } m_axi_gmem_idx_0_ARADDR { O 64 vector } m_axi_gmem_idx_0_ARID { O 1 vector } m_axi_gmem_idx_0_ARLEN { O 32 vector } m_axi_gmem_idx_0_ARSIZE { O 3 vector } m_axi_gmem_idx_0_ARBURST { O 2 vector } m_axi_gmem_idx_0_ARLOCK { O 2 vector } m_axi_gmem_idx_0_ARCACHE { O 4 vector } m_axi_gmem_idx_0_ARPROT { O 3 vector } m_axi_gmem_idx_0_ARQOS { O 4 vector } m_axi_gmem_idx_0_ARREGION { O 4 vector } m_axi_gmem_idx_0_ARUSER { O 1 vector } m_axi_gmem_idx_0_RVALID { I 1 bit } m_axi_gmem_idx_0_RREADY { O 1 bit } m_axi_gmem_idx_0_RDATA { I 32 vector } m_axi_gmem_idx_0_RLAST { I 1 bit } m_axi_gmem_idx_0_RID { I 1 vector } m_axi_gmem_idx_0_RFIFONUM { I 9 vector } m_axi_gmem_idx_0_RUSER { I 1 vector } m_axi_gmem_idx_0_RRESP { I 2 vector } m_axi_gmem_idx_0_BVALID { I 1 bit } m_axi_gmem_idx_0_BREADY { O 1 bit } m_axi_gmem_idx_0_BRESP { I 2 vector } m_axi_gmem_idx_0_BID { I 1 vector } m_axi_gmem_idx_0_BUSER { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 2 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 2 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 3 \
    name zext_ln28 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_zext_ln28 \
    op interface \
    ports { zext_ln28 { I 5 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 4 \
    name add_ln28 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_add_ln28 \
    op interface \
    ports { add_ln28 { I 64 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 5 \
    name p_cast25 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_cast25 \
    op interface \
    ports { p_cast25 { I 2 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 6 \
    name local_count_4_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_4_out \
    op interface \
    ports { local_count_4_out { O 32 vector } local_count_4_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 7 \
    name local_count_3_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_3_out \
    op interface \
    ports { local_count_3_out { O 32 vector } local_count_3_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 8 \
    name local_count_2_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_2_out \
    op interface \
    ports { local_count_2_out { O 32 vector } local_count_2_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 9 \
    name local_count_1_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_1_out \
    op interface \
    ports { local_count_1_out { O 32 vector } local_count_1_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 10 \
    name local_count_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_out \
    op interface \
    ports { local_count_out { O 32 vector } local_count_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName hls_fm_search_flow_control_loop_pipe_sequential_init_U
set CompName hls_fm_search_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix hls_fm_search_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


