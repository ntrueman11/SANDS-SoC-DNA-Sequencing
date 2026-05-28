set SynModuleInfo {
  {SRCNAME hls_fm_search_Pipeline_INIT_COUNT_LOOP MODELNAME hls_fm_search_Pipeline_INIT_COUNT_LOOP RTLNAME hls_fm_search_hls_fm_search_Pipeline_INIT_COUNT_LOOP
    SUBMODULES {
      {MODELNAME hls_fm_search_flow_control_loop_pipe_sequential_init RTLNAME hls_fm_search_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME hls_fm_search_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME hls_fm_search_Pipeline_INIT_PAT_LOOP MODELNAME hls_fm_search_Pipeline_INIT_PAT_LOOP RTLNAME hls_fm_search_hls_fm_search_Pipeline_INIT_PAT_LOOP}
  {SRCNAME hls_fm_search_Pipeline_SEARCH_LOOP MODELNAME hls_fm_search_Pipeline_SEARCH_LOOP RTLNAME hls_fm_search_hls_fm_search_Pipeline_SEARCH_LOOP
    SUBMODULES {
      {MODELNAME hls_fm_search_sparsemux_11_3_32_1_1 RTLNAME hls_fm_search_sparsemux_11_3_32_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME hls_fm_search MODELNAME hls_fm_search RTLNAME hls_fm_search IS_TOP 1
    SUBMODULES {
      {MODELNAME hls_fm_search_local_pattern_RAM_AUTO_1R1W RTLNAME hls_fm_search_local_pattern_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME hls_fm_search_gmem_idx_m_axi RTLNAME hls_fm_search_gmem_idx_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME hls_fm_search_gmem_pat_m_axi RTLNAME hls_fm_search_gmem_pat_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME hls_fm_search_control_s_axi RTLNAME hls_fm_search_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
