onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider ramp
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/inst_ramp/audio_a
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/inst_ramp/audio_b
add wave -noupdate -divider utx1
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/aes_clk
add wave -noupdate -format Literal /aes_input_tb_svdb/utx1/asb_a
add wave -noupdate -format Literal /aes_input_tb_svdb/utx1/asb_b
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/utx1/asw_a
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/utx1/asw_b
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/vb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/vb_b
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/udb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/udb_b
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/csb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/csb_b
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/utx1/csb_reg_a
add wave -noupdate -format Literal -radix hexadecimal /aes_input_tb_svdb/utx1/csb_reg_b
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/local_ctrl
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/oe
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/rd_req_a
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/rd_req_b
add wave -noupdate -format Logic /aes_input_tb_svdb/utx1/aes_out
add wave -noupdate -divider rx
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/reset_n
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/aes_in
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/rxclk_out
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/inst_aes_receiver/channel_left
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/inst_aes_receiver/channel_right
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/inst_aes_receiver/wrusedw
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/oe
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/reset_fifo
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/wreq_sig_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_aes_receiver/wreq_sig_b
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/inst_aes_receiver/dout
add wave -noupdate -divider utx2
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/asb_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/asb_b
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/asw_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/asw_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/vb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/vb_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/udb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/udb_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/csb_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/csb_b
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/csb_reg_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/csb_reg_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/local_ctrl
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/oe
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/rd_req_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/rd_req_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/aes_out
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/cnt_crcc_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/cnt_crcc_b
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/crcc_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/crcc_b
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/csb_crcc_a
add wave -noupdate -format Literal /aes_input_tb_svdb/inst_aes/utx2/csb_crcc_b
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/feedback_a
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/utx2/feedback_b
add wave -noupdate -divider reset
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_reset/reset_n
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_reset/pll_lock
add wave -noupdate -format Logic /aes_input_tb_svdb/inst_aes/inst_reset/system_reset
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {983064 ps} 0} {{Cursor 2} {14950283843 ps} 0} {{Cursor 3} {683804627 ps} 0} {{Cursor 4} {19975728398 ps} 0}
WaveRestoreZoom {37405260 ps} {82848106 ps}
configure wave -namecolwidth 489
configure wave -valuecolwidth 108
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0

