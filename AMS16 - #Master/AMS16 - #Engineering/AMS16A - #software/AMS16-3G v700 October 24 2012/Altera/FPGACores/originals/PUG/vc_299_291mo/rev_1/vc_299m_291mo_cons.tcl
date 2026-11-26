source "C:/Program Files/Synplicity/fpga_902/lib/altera/quartus_cons.tcl"
syn_create_and_open_prj vc_299m_291mo
source $::quartus(binpath)/prj_asd_import.tcl
syn_create_and_open_csf vc_299m_291mo
syn_handle_cons vc_299m_291mo
syn_compile_quartus
