//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_mux_top.v,v $
//  /   /        Date Last Modified:  $Date: 2008-07-23 10:36:49-06 $
// /___/   /\    Date Created: February 28, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_mux_top.v,v $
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
//  This is the top level wrapper module/entity for audio multiplexing on HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module hd_audio_mux_top (	
	input  wire				 vid_clk,		  // input video clock
  input  wire        aud_clk,     // input audio clock
	input  wire				 rst,			    // async reset
	input  wire				 vid_ce,		   // video clock enable
  input  wire        vid_samp_ce, // video sample rate clock enable
  input  wire        aud_ce,      // audio clock enable
  input  wire        aud_mux_en,  // enable audio data packets 1 = embed data packets 
  input  wire        contr_pkt_en,// enable audio control packets, 1 = iembed contr. packets
  input  wire [1:0]  aud_group,   // audio group number: 0 = group1, 1= group2 ...
  input  wire [3:0]  chan_valid,  // channel valid bits, denotes active channels
  input  wire [2:0]  sample_rate, // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
  input  wire        asx,         // synchronous flag 0 = sync audio, 1 = asynchronous
  input  wire [25:0] delay_1_2,   // audio processing delay, pos: video leads
  input  wire        delay_1_2_val, // processing delay valid for channels 1 & 2
  input  wire [25:0] delay_3_4,   // audio proc. delay for channels 3 and 4
  input  wire        delay_3_4_val,
  input  wire [3:0]  line_std,    // video line standard
	input  wire [9:0]  vid_y_in,		// input video stream to be modified
	input  wire [9:0]  vid_c_in,		// input video stream to be modified
  input  wire        ovw_en,      // overwrite enable
  input  wire        ext_ln_en,   // enable external line #.  0 = use line # from vid stream 
  input  wire [10:0] ext_ln,      // external line number
  input  wire        threeG,      // indicates line standard is a 3G rate
   
	output wire [9:0]  vid_y_out,   // output video stream modified w/ audio
	output wire [9:0]  vid_c_out,   // output video stream modified w/ audio
	output wire [9:0]  vid_c_out_dup, // duplicate output video stream Cb, Cr + audio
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
    
 hd_audio_mux_data hd_audio_mux_data (	
   .vid_clk			     (vid_clk			   ),
   .aud_clk          (aud_clk        ),
   .rst			         (rst			       ),
   .vid_ce		       (vid_ce	       ),
   .vid_samp_ce      (vid_samp_ce    ),  
   .aud_ce           (aud_ce         ),
   .aud_mux_en       (aud_mux_en     ),
   .aud_group        (aud_group      ),
   .sample_rate      (sample_rate    ),   //audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
   .line_std         (line_std       ),
   .vid_in	         (vid_c_in	     ),
   .ovw_en           (ovw_en         ), 
   .ext_ln_en        (ext_ln_en      ),
   .ext_ln           (ext_ln         ),
   .threeG           (threeG         ),
     
   .vid_out          (vid_c_out    ),
   .vid_out_dup      (vid_c_out_dup),
   .fifo_full		(fifo_full),
   
   .aud_valid      (aud_valid ),    
   .ch1_audio      (ch1_audio ),
   .ch1_z		       (ch1_z		  ),
   .ch1_c		       (ch1_c		  ),
   .ch1_u		       (ch1_u		  ), 
   .ch1_v		       (ch1_v		  ), 
   .ch2_audio      (ch2_audio ),
   .ch2_z			     (ch2_z			),  
   .ch2_c			     (ch2_c			),
   .ch2_u			     (ch2_u			),  
   .ch2_v			     (ch2_v			),  
   .ch3_audio      (ch3_audio ),    
   .ch3_z			     (ch3_z			),
   .ch3_c			     (ch3_c			),
   .ch3_u			     (ch3_u			),
   .ch3_v			     (ch3_v			),
   .ch4_audio      (ch4_audio ),
   .ch4_z		       (ch4_z		  ),
   .ch4_c		       (ch4_c		  ),
   .ch4_u		       (ch4_u		  ),
   .ch4_v		       (ch4_v		  )
  );
  
 hd_audio_mux_contr hd_audio_mux_contr (	
   .vid_clk			     (vid_clk			   ),
   .rst			         (rst			       ),
   .vid_ce		       (vid_ce	       ),
   .contr_pkt_en     (contr_pkt_en   ),
   .aud_group        (aud_group      ),
   .chan_valid       (chan_valid     ),
   .sample_rate      (sample_rate    ),   //audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
   .asx              (asx            ),       //
   .delay_1_2        (delay_1_2      ),
   .delay_1_2_val    (delay_1_2_val  ),
   .delay_3_4        (delay_3_4      ),
   .delay_3_4_val    (delay_3_4_val  ),
   .line_std         (line_std       ),
   .vid_in	         (vid_y_in	   ),
   .ovw_en           (ovw_en         ),
   .ext_ln_en        (ext_ln_en),
   .ext_ln           (ext_ln),
      
   .vid_out      (vid_y_out    ),
   .vid_out_dup  ()
);

endmodule
