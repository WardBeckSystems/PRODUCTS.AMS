onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider VC_274M_296MO_SHELL
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/anc_c
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/anc_y
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/video_in_c
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/video_clk
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/video_in_y
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/format
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/reset_n
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/pattern_on
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/pattern
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/p50Hz
add wave -noupdate -divider outputs
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vactive
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/hactive
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/hblanking
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/data_y
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/data_c
add wave -noupdate -format Literal -radix unsigned /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/line
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vanc
add wave -noupdate -divider internals
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/pattern_c
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/pattern_y
add wave -noupdate -divider VC_RP219
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/vactive
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/p4by3
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/hactive
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/format
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/video_clk
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/reset_n
add wave -noupdate -divider outputs
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/y
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/c
add wave -noupdate -divider internals
add wave -noupdate -format Literal -radix unsigned /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/bot_pat_1
add wave -noupdate -format Literal -radix unsigned /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/bot_pat_2
add wave -noupdate -format Literal -radix unsigned /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/bot_pat_3
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/pixel_count
add wave -noupdate -format Literal -radix unsigned /tb_vc_274m_296mo_shell/vc_274m_296mo_shell_inst/vc_rp219_inst/active_line
add wave -noupdate -divider VC_274M_296MI
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/data_c
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/reset_n
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/clk
add wave -noupdate -format Literal -radix hexadecimal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/data_y
add wave -noupdate -divider outputs
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/error
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/progressive
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/timing
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/lock
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/F
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/V
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/H
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/video_data_c
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/video_data_y
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/valid
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/vanc_c
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/vanc_y
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/vanc
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/hanc_c
add wave -noupdate -format Literal /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/hanc_y
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/hanc
add wave -noupdate -format Logic /tb_vc_274m_296mo_shell/vc_274m_296mi_inst/p720p
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {114648900 ps} 0}
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
update
WaveRestoreZoom {0 ps} {2565073400 ps}
