//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_mux_data.v,v $
//  /   /        Date Last Modified:  $Date: 2008-07-23 10:36:49-06 $
// /___/   /\    Date Created: March 5,2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_mux_data.v,v $
// Revision 1.2  2008-07-23 10:36:49-06  reedt
// Initial release for 3G.
//
//------------------------------------------------------------------------------ 
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs. Xilinx and its licensors make 
// and you receive no warranties or conditions, express, implied, statutory or 
// otherwise, and Xilinx specifically disclaims any implied warranties of merch-
// antability, non-infringement, or fitness for a particular purpose. Xilinx 
// does not warrant that the functions contained in these designs will meet your 
// requirements, or that the operation of these designs will be uninterrupted or 
// error free, or that defects in the Designs will be corrected. Furthermore, 
// Xilinx does not warrant or make any representations regarding use or the 
// results of the use of the designs in terms of correctness, accuracy, 
// reliability, or otherwise. The designs are not covered by any other agreement 
// that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any  
// theory of liability. This limitation will apply even if Xilinx has been  
// advised ofthe possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited remedies 
// herein.
//------------------------------------------------------------------------------ 
//
//  This is the  module/entity for multiplexing audio data packets on HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module hd_audio_mux_data (	
	input  wire				 vid_clk,		  // input video clock
  input  wire        aud_clk,     // input audio clock
	input  wire				 rst,			    // async reset
	input  wire				 vid_ce,		   // video clock enable
  input  wire        vid_samp_ce, // video sample rate clock enable
  input  wire        aud_ce,      // audio clock enable
  input  wire        aud_mux_en,  // enable audio data packets 1 = embed data packets 
  input  wire [1:0]  aud_group,   // audio group number: 0 = group1, 1= group2 ...
  input  wire [2:0]  sample_rate, // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
  input  wire [3:0]  line_std,    // video line standard
	input  wire [9:0]  vid_in,		  // input video stream to be modified
  input  wire        ovw_en,      // overwrite enable
  input  wire        ext_ln_en,   // enable external line #.  0 = use line # from vid stream 
  input  wire [10:0] ext_ln,      // external line number
  input  wire        threeG,      // indicates line standard is a 3G rate

	output wire [9:0]  vid_out,   // output video stream modified w/ audio
	output wire [9:0]  vid_out_dup, // duplicate output video stream Cb, Cr + audio
	output wire 	 fifo_full,
	
  input  wire        aud_valid, // audio valid strobe
	input  wire [23:0] ch1_audio,	// chan 1 audio
	input  wire 			 ch1_z,			// chan 1 z flag
	input  wire				 ch1_c,			// chan 1 channel status data
	input  wire				 ch1_u,			// chan 1 user data
	input  wire				 ch1_v,			// chan 1 valid bit

	input  wire [23:0] ch2_audio,	// chan 2 audio
	input  wire 			 ch2_z,			// chan 2 z flag
	input  wire				 ch2_c,			// chan 2 channel status data
	input  wire				 ch2_u,			// chan 2 user data
	input  wire				 ch2_v,			// chan 2 valid bit

	input  wire [23:0] ch3_audio,	// chan 3 audio
	input  wire 			 ch3_z,			// chan 3 z flag
	input  wire				 ch3_c,			// chan 3 channel status data
	input  wire				 ch3_u,			// chan 3 user data
	input  wire				 ch3_v,			// chan 3 valid bit

	input  wire [23:0] ch4_audio,	// chan 4 audio
	input  wire 			 ch4_z,			// chan 4 z flag
	input  wire				 ch4_c,			// chan 4 channel status data
	input  wire				 ch4_u,			// chan 4 user data
	input  wire				 ch4_v			// chan 4 valid bit
	
  );
  
  wire      [9:0]    data_pkt;
  wire               data_pkt_pend;
  wire               c_p_fifo_rden;
  wire               ch1_fifo_rden;
  wire               ch2_fifo_rden;
  wire               ch3_fifo_rden;
  wire               ch4_fifo_rden;
  
  wire               eav;
  wire               sav;
  wire               mark_del_did; 
  wire               start_insert;
  wire               insert_d_pkt; 
  wire               reset_chksum; 
  wire               insert_chksum;
  wire       [10:0]  line_num;  
// clock phase signals     
  wire               wr_en_c_p;
  wire   [27:0]      c_p_data;
  wire   [27:0]      af_din_c_p;
  wire   [27:0]      af_din_1;
  wire   [27:0]      af_din_2;
  wire   [27:0]      af_din_3;
  wire   [27:0]      af_din_4;
  wire   [27:0]      af_dout_c_p;
  wire   [27:0]      af_dout_1;  
  wire   [27:0]      af_dout_2;  
  wire   [27:0]      af_dout_3;  
  wire   [27:0]      af_dout_4; 
   
  wire               af_empty;   
  wire               af_underflow;
  wire               af_full;
  wire               af_overflow;
  wire   [3:0]       af_level;  
  
  assign af_din_c_p = {4'b0,c_p_data};

  assign af_din_1 =  {ch1_z, ch1_c, ch1_u, ch1_v, ch1_audio};
  assign af_din_2 =  {ch2_z, ch2_c, ch2_u, ch2_v, ch2_audio};
  assign af_din_3 =  {ch3_z, ch3_c, ch3_u, ch3_v, ch3_audio};
  assign af_din_4 =  {ch4_z, ch4_c, ch4_u, ch4_v, ch4_audio};
  
  
  
 // added by peter lo to fix problems with fifo over flow and reset
 assign fifo_full = af_full; 
/* reg rst_out;
 reg lrclk_out;
 
 hd_mux_reset hd_mux_reset_inst(
	.clk				(vid_clk),
	.reset				(rst),
	.fifo_full			(af_full),
	.lrclk				(aud_valid),
	.eav				(eav ),
	.reset_out			(rst_out),
	.lrclk_out			(lrclk_out)
 );*/
 assign lrclk_out=aud_valid; // remove if using hd_mux_reset core
 assign rst_out = rst;
 
 anc_det anc_det(
    .clk            (vid_clk      ),
    .rst            (rst_out),
    .ce             (vid_ce       ),
    .std            (line_std     ),
    .aud_mux_en     (aud_mux_en   ),
    .contr_pkt_en   (1'b0 ),
    .aud_group      (aud_group    ),
    .vid_in         (vid_in     ),
    .data_pkt_pend  (data_pkt_pend),
    .contr_pkt_pend  (),
    .ovw_en         (ovw_en),
    .ext_ln_en      (ext_ln_en),
    .ext_ln         (ext_ln),
    
    .eav            (eav          ),
    .sav            (sav          ),
    .mark_del_did   (mark_del_did ),
    .start_insert   (start_insert ),
    .insert_d_pkt   (insert_d_pkt ),
    .insert_c_pkt   (),
    .reset_chksum   (reset_chksum ),
    .insert_chksum  (insert_chksum),
    .line_num       (line_num     )
  );
  
  packet_mux packet_mux(
    .clk            (vid_clk      ),
    .rst            (rst_out        ),
    .ce             (vid_ce       ),
    .vid_in       (vid_in     ),
    .mark_del_did   (mark_del_did ),
    .insert_d_pkt   (insert_d_pkt ),
    .insert_c_pkt   (1'b0 ),
    .insert_chksum  (insert_chksum),
    .reset_chksum   (reset_chksum ),
    .data_pkt       (data_pkt     ),
    .contr_pkt      (10'b0    ),
    
    .vid_out      (vid_out    ),
    .vid_out_dup  (vid_out_dup)
    
  );
  
  clock_phase clock_phase(
    .vid_clk         (vid_clk  ),
    .vid_ce          (vid_samp_ce),  // clock phase is based on video sample rate.
    .rst             (rst_out   ),
    //.aud_valid       (aud_valid), // commented by peter lo
    .aud_valid       (lrclk_out),   // added by peter lo
    .line_num        (line_num ),
  
    .wr_en_c_p       (wr_en_c_p),
    .c_p_data        (c_p_data )
  
  );
  
  aud_fifos aud_fifos(
    .wr_clk        (aud_clk   ),
    .rd_clk        (vid_clk   ),
    .rst           (rst_out       ),
    .sync_en       (1'b1      ),     // asynchronous FIFO //Ali-Changed to 1
    .wr_ce         (aud_ce    ),
    .rd_ce         (vid_ce    ),      
    //.aud_valid     (aud_valid ), //commented by peter lo
    .aud_valid     (lrclk_out ),   // added by peter lo 
    .wr_en_c_p     (wr_en_c_p ),
    .rd_en_c_p     (c_p_fifo_rden),
    .rd_en_1       (ch1_fifo_rden),
    .rd_en_2       (ch2_fifo_rden),
    .rd_en_3       (ch3_fifo_rden),
    .rd_en_4       (ch4_fifo_rden),
    .din_c_p       (af_din_c_p ),
    .din_1         (af_din_1   ),
    .din_2         (af_din_2   ),
    .din_3         (af_din_3   ),
    .din_4         (af_din_4   ),
    
    .dout_c_p      (af_dout_c_p),
    .dout_1        (af_dout_1  ),
    .dout_2        (af_dout_2  ),
    .dout_3        (af_dout_3  ),
    .dout_4        (af_dout_4  ),
    .empty         (af_empty   ),
    .underflow     (af_underflow),
    .full          (af_full    ),
    .overflow      (af_overflow),
    .level         (af_level   )
  );

  aud_data_constr aud_data_constr(	
	  .clk             (vid_clk      ),			
	  .rst             (rst_out         ),			
	  .ce              (vid_ce       ),				
    .aud_group       (aud_group    ),
    .sample_rate     (sample_rate  ),
    .line_std        (line_std     ),
	  .eav             (eav          ),
    .sav             (sav          ),			
	  .line_num        (line_num     ),
    .start_insert    (start_insert ),	
    .insert_d_pkt    (insert_d_pkt ),
    .aud_mux_en      (aud_mux_en   ),
    .threeG          (threeG       ),
    
	  .data_pkt_out    (data_pkt     ),		 
    .data_pkt_pend   (data_pkt_pend),

    .c_p_data        (af_dout_c_p),
    .ch1_data        (af_dout_1  ),
	  .ch2_data        (af_dout_2  ),	   
	  .ch3_data        (af_dout_3  ),		 
	  .ch4_data        (af_dout_4  ),
    .empty           (af_empty   ),
    .underflow       (af_underflow),	
    .full            (af_full    ),
    .overflow        (af_overflow),
    .level   	       (af_level   ),
    
    .c_p_fifo_rden   (c_p_fifo_rden),
    .ch1_fifo_rden	 (ch1_fifo_rden),
    .ch2_fifo_rden	 (ch2_fifo_rden),
    .ch3_fifo_rden	 (ch3_fifo_rden),
    .ch4_fifo_rden	 (ch4_fifo_rden)
  );	
endmodule
