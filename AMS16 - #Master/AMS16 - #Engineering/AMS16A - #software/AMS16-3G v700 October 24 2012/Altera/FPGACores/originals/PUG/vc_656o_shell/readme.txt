vc_656o_shell release contains:

tb_656o_shell.v : testbench for vc_656o_shell showing how to connect it and simulate it
vc_656o_shell.v : top-level file for vc_656o encoder + pattern generators
vc_656o.v	: ITU-R 656-4 Encoder
vc_eg1.v	: SMPTE EG-1 Color Bars
vc_rp178.v	: SMPTE RP 178 pattern
vc_yccbg_sd.v	: EBU Color Bars with Black for reference
vc_656o_DS_v1.0.pdf : vc_656o Datasheet
cyclone_II	: directory with run of the vc_656o_shell as a complete FPGA, shows that it can run at 134.16 MHz.
vc_656o_shell.jpg : JPG of the vc_656o shell as presented by the Quartus II 7.1 tool.

check the vc_656o_shell.v file for how to set pattern[1:0].


