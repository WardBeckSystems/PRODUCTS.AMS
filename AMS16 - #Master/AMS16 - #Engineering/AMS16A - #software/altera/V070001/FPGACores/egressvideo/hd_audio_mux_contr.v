//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_mux_contr.v,v $
//  /   /        Date Last Modified:  $Date: 2008-07-23 10:36:49-06 $
// /___/   /\    Date Created: Mar 5, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_mux_contr.v,v $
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
//   This is the  module/entity for multiplexing audio control packets on HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module hd_audio_mux_contr (	
	input  wire				 vid_clk,		  // input video clock
	input  wire				 rst,			    // async reset
	input  wire				 vid_ce,		   // video clock enable
  input  wire        contr_pkt_en,// enable audio control packets, 1 = iembed contr. packets
  input  wire [1:0]  aud_group,   // audio group number: 0 = group1, 1= group2 ...
  input  wire [3:0]  chan_valid,  // channel valid bits, denotes active channels
  input  wire [2:0]  sample_rate, // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
  input  wire        asx,         // synchronous flag 0 = sync audio, 1 = asynchronous
  input  wire [25:0] delay_1_2,   // audio processing delay, pos: video leads
  input  wire        delay_1_2_val, // processing delay valid for channels 1 & 2
  input  wire [25:0] delay_3_4,   // audio proc. delay for channels 3 and 4
  input  wire        delay_3_4_val,
  input  wire [3:0]  line_std,     // video line standard
	input  wire [9:0]  vid_in,		   // input video stream to be modified
  input  wire        ovw_en,       // overwrite enable
  input              ext_ln_en,    // enable external line #.  0 = use line # from vid stream 
  input  [10:0]      ext_ln,       // external line number

	output wire [9:0]  vid_out,   // output video stream modified w/ audio
	output wire [9:0]  vid_out_dup // duplicate output video stream Cb, Cr + audio
);  
  
  wire      [9:0]    contr_pkt;
  wire               contr_pkt_pend;
  
  wire               eav;
  wire               sav;
  wire               mark_del_did; 
  wire               start_insert;
  wire               insert_c_pkt; 
  wire               reset_chksum; 
  wire               insert_chksum;
  wire       [10:0]  line_num;  

  anc_det anc_det(
    .clk            (vid_clk      ),
    .rst            (rst          ),
    .ce             (vid_ce       ),
    .std            (line_std     ),
    .aud_mux_en     (1'b0         ),
    .contr_pkt_en   (contr_pkt_en ),
    .aud_group      (aud_group    ),
    .vid_in         (vid_in     ),
    .data_pkt_pend  (1'b0),
    .contr_pkt_pend (contr_pkt_pend),
    .ovw_en         (ovw_en),
    .ext_ln_en      (ext_ln_en),
    .ext_ln         (ext_ln),
    
    .eav            (eav          ),
    .sav            (sav          ),
    .mark_del_did   (mark_del_did ),
    .start_insert   (start_insert ),
    .insert_d_pkt   (),
    .insert_c_pkt   (insert_c_pkt ),
    .reset_chksum   (reset_chksum ),
    .insert_chksum  (insert_chksum),
    .line_num       (line_num     )
  );
  
  packet_mux packet_mux(
    .clk            (vid_clk      ),
    .rst            (rst          ),
    .ce             (vid_ce       ),
    .vid_in         (vid_in     ),
    .mark_del_did   (mark_del_did ),
    .insert_d_pkt   (1'b0),
    .insert_c_pkt   (insert_c_pkt ),
    .insert_chksum  (insert_chksum),
    .reset_chksum   (reset_chksum ),
    .data_pkt       (10'b0),
    .contr_pkt      (contr_pkt    ),
    
    .vid_out        (vid_out    ),
    .vid_out_dup    (vid_out_dup)
    
  );
  
  aud_contr_constr aud_contr_constr(
    .clk		    	           (vid_clk	     ),
    .rst			               (rst			     ),
    .ce			  	             (vid_ce		   ),
    .contr_pkt_en           (contr_pkt_en  ),
    .aud_group              (aud_group     ),
    .audio_frame            (9'h000        ),  // no frame sequencing
    .sample_rate            (sample_rate   ),
    .asx                    (asx           ),
    .chan_valid            (chan_valid     ),
    .delay_1_2              (delay_1_2     ),
    .delay_1_2_val          (delay_1_2_val ),
    .delay_3_4              (delay_3_4     ),
    .delay_3_4_val          (delay_3_4_val ),
    .start_insert           (start_insert  ),
    .insert_c_pkt           (insert_c_pkt  ),
    .eav                    (eav           ),

    .contr_pkt_out         (contr_pkt      ),
    .contr_pkt_pend        (contr_pkt_pend )
  );  

endmodule
