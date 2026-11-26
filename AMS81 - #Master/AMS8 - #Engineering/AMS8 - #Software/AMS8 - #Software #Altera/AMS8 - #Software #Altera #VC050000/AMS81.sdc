# Clock constraints

create_clock -name "cs8416ref_12M288" -period 81.380ns [get_ports {AES5_REF_MCLK}]
create_clock -name "dspref_12M288" -period 81.380ns [get_ports {DSPCLK1}]
#create_clock -name {ARCH_REF_12M288} -period 81.380ns -waveform { 0.000 0.500 } [get_ports {ARCH_MCLK_PIN}]
#create_clock -name {ARCH_FSYNC_48K} -period 20833.33ns -waveform { 0.000 0.500 } [get_ports {ARCH_FSYNC_PIN}]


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

# input_selector8 output at 98M304 from PLL outs
create_generated_clock  [get_nets {inst61|out1}]\
		-name selout_98M304_2 \
		-source [get_pins {inst60|altpll_component|auto_generated|pll1|clk[0]}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {dsppllout_98M304}] \
		-add

#PLL0 OUTPUT 12M288 TO 3M072 SCLK								
#create_generated_clock  -name {ARCH_SCLK_3M072} \
								-source [get_pins {inst39|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-divide_by 4 \
								-phase 180 \
								-master_clock {ARCH_REF_12M288} \
								[get_pins {inst39|altpll_component|auto_generated|pll1|clk[0]}] 

#PLL0 OUTPUT 12M288 TO 48K FSYNC								
#create_generated_clock  -name {ARCH_LRCLK_48K} \
								-source [get_pins {inst39|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-divide_by 256 \
								-phase 180 \
								-master_clock {ARCH_REF_12M288} \
								[get_pins {inst39|altpll_component|auto_generated|pll1|clk[1]}] 

#PLL0 OUTPUT 12M288 TO 24M576 MCLK								
#create_generated_clock  -name {ARCH_MCLK_24M576} \

#create_generated_clock  -name {ARCH_98M304} \
								-source [get_pins {inst39|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-multiply_by 8 \
								-phase 180 \
								-master_clock {ARCH_REF_12M288} \
								[get_pins {inst39|altpll_component|auto_generated|pll1|clk[2]}] 

#======== AES RX and SRC converter core ================
# SRC LRCLK output !!!!!!! CLOCK LOCATION COULD BE WRONG!
create_generated_clock [get_registers {inst66|src_core|i2s_tx|i2s_ws}] \
		-name lrm \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]

create_generated_clock [get_registers {inst66|src_core|i2s_tx|i2s_ws}] \
		-name lrm2 \
		-source [get_nets {inst61|out1}] \
		-divide_by 2048 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304_2}] \
		-add

# SRC SCLK output
create_generated_clock [get_registers {inst66|src_core|i2s_tx|i2s_sclk}] \
		-name sclkm1 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304}]

create_generated_clock [get_registers {inst66|src_core|i2s_tx|i2s_sclk}] \
		-name sclkm2 \
		-source [get_nets {inst61|out1}] \
		-divide_by 32 \
		-duty_cycle 50 \
		-master_clock [get_clocks {selout_98M304_2}] \
		-add

set_clock_groups \
	-exclusive \
	-group [get_clocks {cs8416ref_12M288 cs8416pllout_98M304 clkdivout_cs8416_12M288 selout_98M304 lrm sclkm1}] \
	-group [get_clocks {dspref_12M288 dsppllout_98M304 clkdivout_dsp_12M288 selout_98M304_2 lrm2 sclkm2}] 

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

