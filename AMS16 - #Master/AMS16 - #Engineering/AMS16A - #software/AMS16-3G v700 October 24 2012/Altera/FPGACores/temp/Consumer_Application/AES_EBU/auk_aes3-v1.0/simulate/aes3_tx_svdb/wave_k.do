onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider ramp
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/clk
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/audio_a
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/audio_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/reset_n
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/rd_req_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/rd_req_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/inst_ramp/n
add wave -noupdate -divider utx1
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/reset_n
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/aes_clk
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/asb_a
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/asb_b
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/asw_a
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/asw_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/vb_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/vb_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/udb_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/udb_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_b
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_reg_a
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_reg_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/local_ctrl
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/oe
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/rd_req_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/rd_req_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/aes_out
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/Ch_B
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/aux_data
add wave -noupdate -format Literal -radix hexadecimal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/sub_data
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/status_bit
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/validity_bit
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/user_data_bit
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/div2clk
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/sm_aes_tx
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/parity
add wave -noupdate -format Literal -radix unsigned /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/frame_count
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/preamble_pulses
add wave -noupdate -format Literal -radix unsigned /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/nn
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/cnt_crcc_a
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/cnt_crcc_b
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/crcc_a
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/crcc_b
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_crcc_a
add wave -noupdate -format Literal /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/csb_crcc_b
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/feedback_a
add wave -noupdate -format Logic /aes_tx_tb_svdb/inst_aes_tx_svdb/utx1/feedback_b
add wave -noupdate -divider reset
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {983064 ps} 0} {{Cursor 2} {14950283843 ps} 0} {{Cursor 3} {683804627 ps} 0} {{Cursor 4} {19975728398 ps} 0}
WaveRestoreZoom {0 ps} {7489797 ps}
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
