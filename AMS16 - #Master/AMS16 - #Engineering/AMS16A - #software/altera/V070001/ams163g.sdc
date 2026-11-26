#3g 6.734
create_clock	-period 6.734 \
					-name RECEIVER_PCLK_PLL_3G \
					[get_ports {RCVR_PCLK}]

#SD clock 37.04
create_clock [get_ports {RCVR_PCLK}] \
				-add \
				-period 37 \
				-name RECEIVER_PCLK_PLL_SD
					
					
					
									 
##### audio clocks 3G-SDI	##########			
		# mclk
create_clock [get_ports {AUDIO_CLOCK}]\
					-period 81.38 \
					-name PLL1705_AUDIO_CLOCK_3G
					
#create_generated_clock [get_ports {AUDIO_CLOCK}] \
		-name PLL1705_AUDIO_CLOCK_3G \
		-source [get_ports {RCVR_PCLK}] \
		-divide_by 12 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_3G}]			
		
		# lrclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|FSYNCH}] \
		-name lrclk_3G \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

		# lrclk IngressVideo group detect
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_audiostatus_inst|FSYNCH}] \
		-name lrclk_groupdet_3G \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

		# sclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|SCLK}] \
		-name sclk_3G \
		-divide_by 4 \
		-source [get_ports {AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

##### audio clocks SD-SDI	##########			
		# mclk
create_clock	[get_ports {AUDIO_CLOCK}]\
					-add \
					-period 81.38 \
					-name PLL1705_AUDIO_CLOCK_SD
					

			
#create_generated_clock [get_ports {AUDIO_CLOCK}] \
		-add \
		-name PLL1705_AUDIO_CLOCK_SD \
		-source [get_ports {RCVR_PCLK}] \
		-divide_by 2 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_SD}]			
		
		# lrclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|FSYNCH}] \
		-add \
		-name lrclk_SD \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		# lrclk IngressVideo Group Detect
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_audiostatus_inst|FSYNCH}] \
		-add \
		-name lrclk_groupdet_SD \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		
		
		# sclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|SCLK}] \
		-add \
		-name sclk_SD \
		-divide_by 4 \
		-source [get_ports {AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		
		# AES lrclk 3G/HD/SD
create_generated_clock [get_nets {inst65|lrclk_out}] \
		-name aes_lrclk_SD \
		-source [get_nets {inst10|i2s_clk_gen_cuz_inst|FSYNCH}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {lrclk_SD}]		
		
		#AES sclk 3G/HD/SD
create_generated_clock [get_ports {DOLBY2_DAC_sclk_9}] \
		-name aes_sclk_SD \
		-source [get_nets {inst10|i2s_clk_gen_cuz_inst|SCLK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {sclk_SD}]
		
		#
		
##### end of audio clocks #######

#Ali-Rem set_clock_groups \
#Ali-Rem 	-exclusive \
#Ali-Rem 	-group [get_clocks {RECEIVER_PCLK_PLL_3G lrclk_3G lrclk_groupdet_3G sclk_3G PLL1705_AUDIO_CLOCK_3G}] \
#Ali-Rem 	-group [get_clocks {RECEIVER_PCLK_PLL_SD lrclk_SD lrclk_groupdet_SD sclk_SD PLL1705_AUDIO_CLOCK_SD}]

#Ali-Add Start
set_clock_groups \
	-exclusive \
	-group [get_clocks {RECEIVER_PCLK_PLL_3G lrclk_3G lrclk_groupdet_3G sclk_3G PLL1705_AUDIO_CLOCK_3G virtual_clk data_clk output_clk}] \
	-group [get_clocks {RECEIVER_PCLK_PLL_SD lrclk_SD lrclk_groupdet_SD sclk_SD PLL1705_AUDIO_CLOCK_SD}]
#Ali-Add End	
				 
# set false path for 3G pclk to sd audio demux block
set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {demux16:inst13*}]

set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {IngressVideo:inst10|sd_demux:sd_demux_inst*}]				

					
#### Ali-Add Start
######################################

## 3G

create_clock -name virtual_clk -period 6.734
#create_clock -name input_clk -period 6.734  [get_ports {RCVR_PCLK}]
create_generated_clock -name data_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
 -phase 300 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[0]}]
#create_generated_clock -name mid_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
# -phase 270 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[1]}]
create_generated_clock -name output_clk -source [get_pins {DDRO|ALTDDIO_OUT_component|auto_generated|ddio_outa[0]|muxsel}] [get_ports {SRL_PCLK}]
 
 
# Max Input Delay Value = Max Data Trace Delay + Max Tco (RCVR) – Min Clock Trace Delay (information from PCB stackup)
#								=            0.312     +      3.700     -        0.238		=     3.774
set_input_delay -max 3.774 -clock [get_clocks virtual_clk] [get_ports {RCVR_DOUT*}]

# Min Input Delay Value = Min Data Trace Delay + Min Tco (RCVR) - Max Clock Trace Delay (information from PCB stackup)
#                       =            0.293     +      1.000     -        0.240      =     1.053
set_input_delay -min 1.053 -clock [get_clocks virtual_clk] [get_ports {RCVR_DOUT*}] -add_delay


# Max Output Delay Value = Max Data Trace Delay + Tsu (SRL) - Min Clock Trace Delay
#								 =           0.424      +   1.200   -           0.328       =      1.296
set_output_delay -max 1.296 -clock [get_clocks output_clk] [get_ports {SRL_DIN*}]

# Min Output Delay Value = Min Data Trace Delay – Th (SRL) - Max Clock Trace Delay  ()information from PCB stackup)
#                        =           0.409      -   0.800  -          0.330         =     -0.721  
set_output_delay -min -0.721 -clock [get_clocks output_clk] [get_ports {SRL_DIN*}] -add_delay

#set_multicycle_path -setup -end -rise_from [get_clocks virtual_clk] -rise_to [get_clocks data_clk] 0

#set_multicycle_path -setup -end -rise_from [get_clocks data_clk] -rise_to [get_clocks output_clk] 0

set_false_path -rise_from [get_clocks virtual_clk] -rise_to [get_clocks RECEIVER_PCLK_PLL_SD]
set_false_path -rise_from [get_clocks RECEIVER_PCLK_PLL_SD] -rise_to [get_clocks virtual_clk]

derive_clock_uncertainty

######################################

## HD
#create_clock -name virtual_clk -period 13.468
#create_clock -name input_clk -period 13.468  [get_ports {RCVR_PCLK}]
#create_generated_clock -name data_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
# -phase 300 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[0]}]
#create_generated_clock -name mid_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
# -phase 270 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[1]}]
#create_generated_clock -name output_clk -source [get_pins {DDRO|ALTDDIO_OUT_component|auto_generated|ddio_outa[0]|muxsel}] [get_ports {SRL_PCLK}]

# Max Input Delay Value = Max Data Trace Delay + Max Tco (RCVR) – Min Clock Trace Delay (information from PCB stackup)
#								=            0.312     +      3.700     -        0.238		=     3.774
#set_input_delay -max 3.774 -clock [get_clocks virtual_clk] [get_ports {RCVR_DOUT*}]

# Min Input Delay Value = Min Data Trace Delay + Min Tco (RCVR) - Max Clock Trace Delay (information from PCB stackup)
#                       =            0.293     +      1.000     -        0.240      =     1.053
#set_input_delay -min 1.053 -clock [get_clocks virtual_clk] [get_ports {RCVR_DOUT*}] -add_delay


# Max Output Delay Value = Max Data Trace Delay + Tsu (SRL) - Min Clock Trace Delay (information from PCB stackup)
#								 =           0.424      +   1.200   -           0.328       =      1.296
#set_output_delay -max 1.296 -clock [get_clocks output_clk] [get_ports {SRL_DIN*}]

# Min Output Delay Value = Min Data Trace Delay – Th (SRL) - Max Clock Trace Delay  (information from PCB stackup)
#                        =           0.409      -   0.800  -          0.330         =     -0.721  
#set_output_delay -min -0.721 -clock [get_clocks output_clk] [get_ports {SRL_DIN*}] -add_delay

#derive_clock_uncertainty

######################################

## SD
#create_clock -name virtual_clk -period 37.037
#create_clock -name input_clk -period 37.037  [get_ports {CLK_IN}]
#create_generated_clock -name data_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
 -phase 300 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[0]}]
#create_generated_clock -name mid_clk -source [get_pins {PLL|altpll_component|auto_generated|pll1|inclk[0]}] \
# -phase 270 [get_pins {PLL|altpll_component|auto_generated|pll1|clk[1]}]
#create_generated_clock -name output_clk -source [get_pins {DDRO|ALTDDIO_OUT_component|auto_generated|ddio_outa[0]|muxsel}] [get_ports {CLK_OUT}]

# Max Input Delay Value = Max Data Trace Delay + Max Tco (RCVR) – Min Clock Trace Delay (information from PCB stackup)
#								=            0.312     +      22.200    -        0.238		=     22.274
#set_input_delay -max 22.274 -clock [get_clocks virtual_clk] [get_ports {DATA_IN*}]

# Min Input Delay Value = Min Data Trace Delay + Min Tco (RCVR) - Max Clock Trace Delay (information from PCB stackup)
#                       =            0.293     +     19.400   -        0.240           =     19.453
#set_input_delay -min 19.453 -clock [get_clocks virtual_clk] [get_ports {DATA_IN*}] -add_delay

# Max Output Delay Value = Max Data Trace Delay + Tsu (SRL) - Min Clock Trace Delay (information from PCB stackup)
#								 =           0.424      +   1.200   -           0.328       =      1.296
#set_output_delay -max 1.296 -clock [get_clocks output_clk] [get_ports {DATA_OUT*}]

# Min Output Delay Value = Min Data Trace Delay – Th (SRL) - Max Clock Trace Delay (information from PCB stackup)
#                        =           0.409      -   0.800  -          0.330         =     -0.721  
#set_output_delay -min -0.721 -clock [get_clocks output_clk] [get_ports {DATA_OUT*}] -add_delay

#derive_clock_uncertainty

#### Ali-Add End