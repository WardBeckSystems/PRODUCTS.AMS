## Generated SDC file "C3_kit_dual_domains.out.sdc"

## Copyright (C) 1991-2008 Altera Corporation
## Your use of Altera Corporation's design tools, logic functions 
## and other software and tools, and its AMPP partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Altera Program License 
## Subscription Agreement, Altera MegaCore Function License 
## Agreement, or other applicable license agreement, including, 
## without limitation, that your use is for the sole purpose of 
## programming logic devices manufactured by Altera and sold by 
## Altera or its authorized distributors.  Please refer to the 
## applicable agreement for further details.


## VENDOR  "Altera"
## PROGRAM "Quartus II"
## VERSION "Version 8.0 Build 209 04/23/2008 SJ Full Version"

## DATE    "Sun May 25 22:18:20 2008"

##
## DEVICE  "EP3C120F780C7"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {external_clock} -period 40.690 -waveform { 0.000 20.345 } [get_ports {external_clock}]
create_clock -name {altera_tck} -period 50.000 -waveform { 0.000 25.000 } [get_keepers {altera_reserved_tck}]


#**************************************************************
# Create Generated Clock
#**************************************************************

create_generated_clock -name {pll98:pll_src|altpll:altpll_component|_clk0} -source [get_nets {pll_147_160:pll_147_160|altpll:altpll_component|_clk1}] -duty_cycle 50.000 -multiply_by 14 -master_clock {pll_147_160:pll_147_160|altpll:altpll_component|_clk1} [get_pins {pll_src|altpll_component|pll|clk[0]}] 
derive_pll_clocks -use_tan_name


#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************
derive_clock_uncertainty


#**************************************************************
# Set Input Delay
#**************************************************************



#**************************************************************
# Set Output Delay
#**************************************************************



#**************************************************************
# Set Clock Groups
#**************************************************************

set_clock_groups -exclusive -group [get_clocks {pll_147_160:pll_147_160|altpll:altpll_component|_clk0}] -group [get_clocks {pll_147_160:pll_147_160|altpll:altpll_component|_clk1}] 


#**************************************************************
# Set False Path
#**************************************************************

set_false_path  -from  [get_clocks {altera_tck}]  -to  [get_clocks {pll98:pll_src|altpll:altpll_component|_clk0}]
set_false_path  -from  [get_clocks {pll98:pll_src|altpll:altpll_component|_clk0}]  -to  [get_clocks {altera_tck}]


#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************



#**************************************************************
# Set Load
#**************************************************************

