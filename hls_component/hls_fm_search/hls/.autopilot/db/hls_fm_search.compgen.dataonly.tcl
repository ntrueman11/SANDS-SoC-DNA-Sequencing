# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
ap_return { 
	dir o
	width 64
	depth 1
	mode ap_ctrl_hs
	offset 16
	offset_end 0
}
idx_data { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 28
	offset_end 39
}
pattern { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 40
	offset_end 51
}
pattern_len { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 52
	offset_end 59
}
interrupt {
}
}
dict set axilite_register_dict control $port_control


