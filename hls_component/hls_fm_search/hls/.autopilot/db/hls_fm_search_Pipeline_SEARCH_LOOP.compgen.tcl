# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler hls_fm_search_sparsemux_11_3_32_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 26 \
    name local_pattern \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_pattern \
    op interface \
    ports { local_pattern_address0 { O 7 vector } local_pattern_ce0 { O 1 bit } local_pattern_q0 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_pattern'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 17 \
    name i_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_i_2 \
    op interface \
    ports { i_2 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 18 \
    name high_r \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_high_r \
    op interface \
    ports { high_r { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 19 \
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
    id 20 \
    name local_count_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_reload \
    op interface \
    ports { local_count_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 21 \
    name local_count_1_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_1_reload \
    op interface \
    ports { local_count_1_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 22 \
    name local_count_2_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_2_reload \
    op interface \
    ports { local_count_2_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 23 \
    name local_count_3_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_3_reload \
    op interface \
    ports { local_count_3_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 24 \
    name local_count_4_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_count_4_reload \
    op interface \
    ports { local_count_4_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 25 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 64 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 27 \
    name high_1_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_high_1_out \
    op interface \
    ports { high_1_out { O 32 vector } high_1_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 28 \
    name low_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_low_out \
    op interface \
    ports { low_out { O 32 vector } low_out_ap_vld { O 1 bit } } \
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

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -2 \
    name ap_return \
    type ap_return \
    reset_level 1 \
    sync_rst true \
    corename ap_return \
    op interface \
    ports { ap_return { O 1 vector } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -3 \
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
    id -4 \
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


