########################################################
# create work directory
#######################################################
# In verilog everything goes in the same library work






#create library work
vlib work

#map library work
vmap work work

# Compile the test-bench and all the modules below it into the library work
vlog ./../../tb/aes_input_tb_cvdb.v ./../../source/aes_receiver.v ./../../source/aes_rxsample.v ./../../source/aes_formatter.v ./../../source/fifo.v ./../../source/aes_word_aligner.v 
vlog ./../../source/ramp.v ./../../source/aes_reset.v ./../../source/aes_demo_cvdb.v
vlog ./../../source/aes_tx_phy_fifo.v  ./../../source/aes_channel_status_block.v ./../../source/led.v ./../../source/cyclone_aes_pll.v

#compile altera's lpm in work ONLY USED FOR SE version of Modelsim
#vlog $env(QUARTUS_ROOTDIR)/eda/sim_lib/altera_mf.v
#vlog $env(QUARTUS_ROOTDIR)/eda/sim_lib/220model.v

#vlog C:/altera/quartus42/eda/sim_lib/altera_mf.v
#vlog C:/altera/quartus42/eda/sim_lib/220model.v

##########
# Simulate
##########

#if using SE remove -L altera_mf_ver
#vsim -t ps work.aes_input_tb_cvdb
vsim -t ps -L altera_mf_ver work.aes_input_tb_cvdb
do wave_k.do
#do wave_top_level.do


#virtual type {{0b11101000 Z0} {0b00010111 Z1} {0b11011000 Y0} {0b00100111 Y1} {0b10111000 X0} {0b01000111 X1}} preamble_type
#virtual function {(preamble_type)/aes_input_tb/utx2/preamble_pulses} myconvertedsignal


#virtual type {{0b11101000 Z0} {0b00010111 Z1} {0b11011000 Y0} {0b00100111 Y1} {0b10111000 X0} {0b01000111 X1} {default data}} preamble
#virtual function {(preamble)/aes_input_tb/inst_gxb_rxsample/dout} extracted_data

#add wave /aes_input_tb/utx2/myconvertedsignal
#add wave /aes_input_tb/inst_gxb_rxsample/extracted_data


run 3ms








