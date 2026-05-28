set ModuleHierarchy {[{
"Name" : "hls_fm_search", "RefName" : "hls_fm_search","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_hls_fm_search_Pipeline_INIT_COUNT_LOOP_fu_218", "RefName" : "hls_fm_search_Pipeline_INIT_COUNT_LOOP","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "INIT_COUNT_LOOP","RefName" : "INIT_COUNT_LOOP","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_hls_fm_search_Pipeline_INIT_PAT_LOOP_fu_233", "RefName" : "hls_fm_search_Pipeline_INIT_PAT_LOOP","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "INIT_PAT_LOOP","RefName" : "INIT_PAT_LOOP","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_hls_fm_search_Pipeline_SEARCH_LOOP_fu_242", "RefName" : "hls_fm_search_Pipeline_SEARCH_LOOP","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "SEARCH_LOOP","RefName" : "SEARCH_LOOP","ID" : "6","Type" : "pipeline"},]},]
}]}