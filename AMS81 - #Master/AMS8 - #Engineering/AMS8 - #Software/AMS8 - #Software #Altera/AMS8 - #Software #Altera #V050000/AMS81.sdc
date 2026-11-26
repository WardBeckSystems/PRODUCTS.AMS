#************************************************************
# THIS IS A WIZARD-GENERATED FILE.                           
#
# Version 11.1 Build 173 11/01/2011 SJ Web Edition
#
#************************************************************

# Copyright (C) 1991-2011 Altera Corporation
# Your use of Altera Corporation's design tools, logic functions 
# and other software and tools, and its AMPP partner logic 
# functions, and any output files from any of the foregoing 
# (including device programming or simulation files), and any 
# associated documentation or information are expressly subject 
# to the terms and conditions of the Altera Program License 
# Subscription Agreement, Altera MegaCore Function License 
# Agreement, or other applicable license agreement, including, 
# without limitation, that your use is for the sole purpose of 
# programming logic devices manufactured by Altera and sold by 
# Altera or its authorized distributors.  Please refer to the 
# applicable agreement for further details.



# Clock constraints

create_clock -name "cs8416ref_12M288" -period 81.380ns [get_ports {AES5_REF_MCLK}]
create_clock -name "dspref_12M288" -period 81.380ns [get_ports {DSPCLK1}]


#================ generated clocks ==========================#

#PLL1 OUTPUT 12M288 TO 98M304 AES5REF
create_generated_clock [get_pins {inst59|altpll_component|auto_generated|pll1|clk[0]}] \
		-name cs8416pllout_98M304 \
		-source [get_ports {AES5_REF_MCLK}] \
		-multiply_by 8 \
		-duty_cycle 50 \
		-master_clock [get_clocks {cs8416ref_12M288}]		

#PLL2 OUTPUT 12M288 TO 98M304 DSPREF
create_generated_clock [get_pins {inst60|altpll_component|auto_generated|pll1|clk[0]}] \
		-name dsppllout_98M304 \
		-source [get_ports {DSPCLK1}] \
		-multiply_by 8 \
		-duty_cycle 50 \
		-master_clock [get_clocks {dspref_12M288}]

#clkdiv_98M304_to_12M288 AES5REF
create_generated_clock [get_registers {clkdiv_98M304_to_12M288:inst68|clk_div8}] \
		-name clkdivout_cs8416_12M288 \
		-source [get_pins {inst59|altpll_component|auto_generated|pll1|clk[0]}] \
		-divide_by 8 \
		-duty_cycle 50 \
		-master_clock [get_clocks {cs8416pllout_98M304}]	

#clkdiv_98M304_to_12M288 DSPREF
create_generated_clock [get_registers {clkdiv_98M304_to_12M288:inst69|clk_div8}] \
		-name clkdivout_dsp_12M288 \
		-source [get_pins {inst60|altpll_component|auto_generated|pll1|clk[0]}] \
		-divide_by 8 \
		-duty_cycle 50 \
		-master_clock [get_clocks {dsppllout_98M304}]

# input_selector8 output at 98M304 from PLL outs
create_generated_clock  [get_nets {inst61|out1}]\
		-name selout_98M304 \
		-source [get_pins {inst59|altpll_component|auto_generated|pll1|clk[0]}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {cs8416pllout_98M304}]

#======== AES RX and SRC converter core ================
# SRC LRCLK output !!!!!!! CLOCK LOCATION COULD BE WRONG!
create_generated_clock [get_pins {inst66|src_core|i2s_tx|i2s_ws|clk inst66|src_core|i2s_tx|i2s_ws~clkctrl|outclk}] \
		-name lrm \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]

# SRC SCLK output
create_generated_clock [get_pins {inst66|src_core|i2s_tx|i2s_sclk|clk}] \
		-name sclkm \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]

# AESRX0 lrclk out
create_generated_clock [get_pins {inst66|u[0].aes2i2s|i2s_ws|clk}] \
		-name aes3rx_i2s_lrclk0 \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]
		
# AESRX1 lrclk out
create_generated_clock [get_pins {inst66|u[1].aes2i2s|i2s_ws|clk}] \
		-name aes3rx_i2s_lrclk1 \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]

# AESRX2 lrclk out
create_generated_clock [get_pins {inst66|u[2].aes2i2s|i2s_ws|clk}] \
		-name aes3rx_i2s_lrclk2 \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]	

# AESRX3 lrclk out
create_generated_clock [get_pins {inst66|u[3].aes2i2s|i2s_ws|clk}] \
		-name aes3rx_i2s_lrclk3 \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]	

# AESRX0 sclk out
create_generated_clock [get_pins {inst66|u[0].aes2i2s|i2s_sclk|clk}] \
		-name aes3rx_i2s_sclk0 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]	
# AESRX1 sclk out
create_generated_clock [get_pins {inst66|u[1].aes2i2s|i2s_sclk|clk}] \
		-name aes3rx_i2s_sclk1 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]
# AESRX2 sclk out
create_generated_clock [get_pins {inst66|u[2].aes2i2s|i2s_sclk|clk}] \
		-name aes3rx_i2s_sclk2 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]
# AESRX3 sclk out
create_generated_clock [get_pins {inst66|u[3].aes2i2s|i2s_sclk|clk}] \
		-name aes3rx_i2s_sclk3 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]	
		
#=========================================================		
# router - src_mclk output
create_generated_clock [get_ports {RCLK0}] \
		-name src_mclkx \
		-source [get_registers {clkdiv_98M304_to_12M288:inst69|clk_div8}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {clkdivout_dsp_12M288}]
		

		
# Automatically calculate clock uncertainty to jitter and other effects.
derive_clock_uncertainty

# tsu/th constraints

# tco constraints

# tpd constraints

