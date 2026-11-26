//
//
//     top level verilog code for M6205ce v4.00
//
//     3G-SDI Embedded Audio Processor with Dolby E/AC-3 Decoding
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module Egress  
  (
   input wire         pclk,
   input wire         reset_n,
   input wire         c,
   input wire         z,
   input wire         sd_hd,
   input wire         h_switch_SD,
   input wire [9:0]   video_data_out,
   input wire [9:0]   c_data_dec_HD,
   input wire [9:0]   y_data_dec_HD,
   input wire         meta_flag,
   input wire         hanc_switch_HD,
   input wire         lrclk, 
  
   //HD
   input wire         lock_720,	       
   input wire 	      fr50_lock,	       
   input wire 	      hblanking_HD,	       
   input wire [10:0]  video_line,    
   //input wire [15:0]  chnl_active_hd,
   input wire [9:0]   audio_hanc_y,   
   //input wire [9:0]   audio_hanc_c,   
   input wire 	      resethd,	       
   input wire 	      hdmuxtp1,	       
   input wire         hdmuxtp2,	       
   input wire 	      hdmuxtp3,   
   // active groups          
   input wire [1:0]   sel_dolby,  
   //SD 
   //input wire         horzontal,
   input wire         PAL_lock,
   input wire [9:0]   video_line_SD,
   //input wire [4:0]   chnl_active_sd,
  // input wire [9:0]   audio_hanc_SD,    
   input wire         sd_fifo_full,  
   input wire         sd_fifo_empty, 
   input wire         sd_out_grp1_det,
   input wire         horizontal,
   
   input wire [23:0]  audio1,
   input wire [23:0]  audio2,  
   input wire [23:0]  audio3,
   input wire [23:0]  audio4,
   input wire [23:0]  audio5,
   input wire [23:0]  audio6,
   input wire [23:0]  audio7,
   input wire [23:0]  audio8,
   input wire [23:0]  audio9,
   input wire [23:0]  audio10,
   input wire [23:0]  audio11,
   input wire [23:0]  audio12,
   input wire [23:0]  audio13,
   input wire [23:0]  audio14,  
   input wire [23:0]  audio15,
   input wire [23:0]  audio16,
   input wire [3:0]	line_std,
   input wire [3:0]  groups_enabled,
   input wire 		  eav_hd,
	
   output reg [9:0]   sd_hd_out_c,
   output reg [9:0]   sd_hd_out_y,
	
	output reg			test1,
	output reg 			test2,
	output reg			test3,
	output reg			test4,
	input wire 			is3G //Ali-Add
   
   );


   wire [9:0]  y_data_out_SD;
   wire [9:0]  c_data_out_SD;
   wire [9:0]  y_data_out_HD;
   wire [9:0]  c_data_out_HD;
   wire [9:0]  audio_hanc_SD;
//   wire [9:0]  audio_hanc_HD;
//   wire [9:0]  video_line_SD;
//   wire        meta_flag;
//   wire [9:0]  y_data_dec_HD;
//   wire [9:0]  c_data_dec_HD;
   wire [9:0]  audio_hanc_c;
//   wire        h_switch;
//   wire        hanc_switch_HD;
//   wire [9:0]  audio_hanc_y;
//   wire [9:0]  audio_hanc_c;
   wire [1:0]  group_enable;
   wire [15:0] chnl_active_hd;
   wire [4:0]  chnl_active_sd;
   
	      
assign sd_hd_out_c[9:0] = (sd_hd)?  10'h040 : c_data_out_HD[9:0];
assign sd_hd_out_y[9:0] = (sd_hd)? y_data_out_SD[9:0] : y_data_out_HD[9:0]; // pre 20bit 10bit 
assign y_data_out_SD[9:0] = (h_switch_SD)? audio_hanc_SD[9:0] : video_data_out[9:0]; //pre 20bit 10bit
   

   reg [5:0]	  meta_flag_delay;
   reg [5:0]	  hanc_switch_HD_delay;
   
   always @(posedge pclk or negedge reset_n)begin
      if (reset_n == 0) begin
	 meta_flag_delay[5:0] <= 6'h00;
	 hanc_switch_HD_delay <= 6'h00;
      end else begin
	 meta_flag_delay[0]        <= meta_flag;
	 meta_flag_delay[5:1]      <= meta_flag_delay[4:0];
	 hanc_switch_HD_delay[0]   <= hanc_switch_HD;
	 hanc_switch_HD_delay[5:1] <= hanc_switch_HD_delay[4:0];
      end
   end // always @ (posedge pclk or negedge reset_n)


	/***********************************************************/
	// hd_mux_reset2										   //
	/***********************************************************/
	reg reset_out_node, fifo_full_node;
	
	hd_mux_reset2 hd_mux_reset2_inst
	(
		.clk		(pclk),
		.reset		(reset_n),
		.eav		(eav_hd),
		.fifo_full	(fifo_full_node),
		.reset_out	(reset_out_node),
		.aud_ce_out (aud_ce_out_node),
		.vid_ce_out (vid_ce_out_node),
		.vid_samp_ce (vid_samp_ce_node),
		.eav_flag_out ()
	);
	 
    /***********************************************************/
   // p1080_embaudioverify
   /***********************************************************/
   
	wire [9:0] y_data_p1080;
	wire [9:0] c_data_p1080;
	wire [10:0] emb_linenum;
	wire ok_emb_linenum;
	wire group1_count;
	wire group2_count;
	wire group3_count;
	wire group4_count;
	wire line1;
	wire group1_5fr_count;
	wire group2_5fr_count;
	wire group3_5fr_count;
	wire group4_5fr_count;
	reg [9:0] c_data_in_p1080;
	reg [9:0] y_data_in_p1080;
	wire group1_fr1_count;
	wire group1_fr2_count;
	wire group1_fr3_count;
	wire group1_fr4_count;
	wire group1_fr5_count;
	wire eo5th;
	
	
	p1080_embaudioverify p1080_embaudioverify_inst
	(
		.clock				(pclk),
		.reset				(reset_n),
		.y_data_in			(y_data_in_p1080[9:0]),
		.c_data_in			(c_data_in_p1080[9:0]),
		.y_data_out			(y_data_out_HD[9:0]),
		.c_data_out			(c_data_out_HD[9:0]),
		.emb_linenum		(emb_linenum[10:0]),
		.ok_emb_linenum	(ok_emb_linenum),
		.group1_count		(group1_count),
		.group2_count		(group2_count),
		.group3_count		(group3_count),
		.group4_count		(group4_count),
		.line1				(line1),
		.group1_5fr_count (group1_5fr_count),
		.group2_5fr_count (group2_5fr_count),
		.group3_5fr_count (group3_5fr_count),
		.group4_5fr_count (group4_5fr_count),
		
		.group1_fr1_count (group1_fr1_count),
		.group1_fr2_count (group1_fr2_count),
		.group1_fr3_count (group1_fr3_count),
		.group1_fr4_count (group1_fr4_count),
		.group1_fr5_count (group1_fr5_count),
		
		.eo5th 				(eo5th)
		
	);
	
   /***********************************************************/
   // MUXERS
   /***********************************************************/ 
   /****************************************************/   
/* Ali-Rem Start   HD_mux MUXERS1
     (		
		.pclk           (pclk         ),
		.reset          (reset_n ),
		.lrclk          (lrclk        ),
		.c              (c            ),
		.z              (z            ),
		
		.HD1_           (audio1[23:0] ),
		.HD2_           (audio2[23:0] ),
		.HD3_           (audio3[23:0] ),
		.HD4_           (audio4[23:0] ),
		.HD5_           (audio5[23:0] ),
		.HD6_           (audio6[23:0] ),
		.HD7_           (audio7[23:0] ),
		.HD8_           (audio8[23:0] ),
		.HD9_           (audio9[23:0] ),
		.HD10_          (audio10[23:0]),
		.HD11_          (audio11[23:0]),
		.HD12_          (audio12[23:0]),
		.HD13_          (audio13[23:0]),
		.HD14_          (audio14[23:0]),
		.HD15_          (audio15[23:0]),
		.HD16_          (audio16[23:0]),
		
		.p720           (lock_720),	       
		.p50hz          (fr50_lock),	       
		.hblanking      (hblanking_HD),	       
		.line           (video_line[10:0]),    
		.active_chnls   (chnl_active_hd[15:0]),
		
		.anc_data_y     (audio_hanc_y[9:0]),   
		.anc_data_c     (audio_hanc_c[9:0]),   
		.resethd        (resethd),	       
		.packets        (hdmuxtp1),	       
		.packets_empty  (hdmuxtp2),	       
		.packets_full   (hdmuxtp3)              
		
		);*/
   
   
   /****************************************************/   

	mux_active_groups MUXERS2  			     
     (
      .group_enable    (groups_enabled[3:0]),  //(J1[31:30]),
      .chnl_active_hd  (chnl_active_hd[15:0]),
      .chnl_active_sd  (chnl_active_sd[4:0])
      
      );
   
	
   /****************************************************/   
	/* no longer neccessary as this has been implemented inside vc_272_291mo
	reg reset_out;
	vc_272_resetsync	vc_272_resetsync_inst
		(
		.clk				(pclk),
		.hblanking		(horizontal),
		.reset_n			(reset_n),
		.reset_out		(reset_out)
		);*/
	/*****************************************************/
	
	SD_mux MUXERS3 
     (		
		.pclk_in          (pclk  ),
		.reset            (reset_n ),
		.audio_clock      (lrclk          ),
		.z                (z              ),
		.h_blanking       (horizontal     ),
		.pal_lock         (PAL_lock       ),
		.line             (video_line_SD[9:0]  ),
		.active_chnls     (chnl_active_sd[4:0] ),
		.p24bit           (1'b0           ),
		
		.ch1sd             (audio1[23:0]),
		.ch2sd             (audio2[23:0]),
		.ch3sd             (audio3[23:0]),
		.ch4sd             (audio4[23:0]),
		.ch5sd             (audio5[23:0]),
		.ch6sd             (audio6[23:0]),
		.ch7sd             (audio7[23:0]),
		.ch8sd             (audio8[23:0]),
		.ch9sd             (audio9[23:0]),
		.ch10sd            (audio10[23:0]),
		.ch11sd            (audio11[23:0]),
		.ch12sd            (audio12[23:0]),
		.ch13sd            (audio13[23:0]),
		.ch14sd            (audio14[23:0]),
		.ch15sd            (audio15[23:0]),
		.ch16sd            (audio16[23:0]),	

		.ancillary_data   (audio_hanc_SD[9:0]),
		.fifo_full        (sd_fifo_full),  
		.fifo_empty       (sd_fifo_empty), 
		.group1_det       (sd_out_grp1_det)

		);  //Ali-Rem End 

   
//Ali-Add Start	
	
	wire reset_n_inv;
	wire audio_valid;
	wire [9:0] y_data_1;
	wire [9:0] c_data_1;
	wire [9:0] y_data_2;
	wire [9:0] c_data_2;
	wire [9:0] y_data_3;
	wire [9:0] c_data_3;

/*	sync_one_shot sync1
	(	
    .clk   (pclk),
    .rst   (reset_n_inv),
    .ce    (1),
    .in1   (lrclk),
    .out1  (audio_valid)
   );*/ // removed by plo

   
   reg [3:0] group1_en, group2_en, group3_en, group4_en;
/*	
	group_en_switch group_en_switch_inst
	(
		.clk 			(pclk),
		.group_en	(groups_enabled[3:0]),
		.group1_en	(group1_en[3:0]),
		.group2_en	(group2_en[3:0]),
		.group3_en	(group3_en[3:0]),
		.group4_en	(group4_en[3:0]),
	);*/
	
	
	
	assign test1 = lrclk;
   assign test2 = audio_valid;	
	assign reset_n_inv = ~(reset_out_node);
//assign y_data_out_HD[9:0] = (meta_flag_delay[5])?  10'b0001000000 : y_data_dec_HD[9:0];
   
	
	/*group1_en[3:0] <= groups_enabled[0]? 4'b1111 : 4'b0000;
	group2_en[3:0] <= groups_enabled[1]? 4'b1111 : 4'b0000;
	group3_en[3:0] <= groups_enabled[2]? 4'b1111 : 4'b0000;
	group4_en[3:0] <= groups_enabled[3]? 4'b1111 : 4'b0000;*/
	
	
	hd_audio_mux_top MUX4 
	(	
	  .vid_clk				(pclk),		  // input video clock
     .aud_clk				(pclk),     // input audio clock
	  .rst					(reset_n_inv),			    // async reset
	  .vid_ce            (vid_ce_out_node),		   // video clock enable
     .vid_samp_ce			(vid_samp_ce_node), // video sample rate clock enable
     .aud_ce				(aud_ce_out_node),      // audio clock enable
     .aud_mux_en			(groups_enabled[0]),  // enable audio data packets 1 = embed data packets 
     .contr_pkt_en		(1'b1),// enable audio control packets, 1 = iembed contr. packets
     .aud_group			(2'b00),   // audio group number: 0 = group1, 1= group2 ...
     .chan_valid		   (4'b1111),  // channel valid bits, denotes active channels 
	  .sample_rate			(3'b000), // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
     .asx					(1'b0),         // synchronous flag 0 = sync audio, 1 = asynchronous
     .delay_1_2         (26'h0),   // audio processing delay, pos: video leads
     .delay_1_2_val		(1'b0), // processing delay valid for channels 1 & 2
     .delay_3_4			(26'h0),   // audio proc. delay for channels 3 and 4
     .delay_3_4_val		(1'b0),
     .line_std				(line_std[3:0]),    // video line standard
	  .vid_y_in				(y_data_dec_HD[9:0]),		// input video stream to be modified
	  .vid_c_in				(c_data_dec_HD[9:0]),		// input video stream to be modified
     .ovw_en				(1'b1),      // overwrite enable
     .ext_ln_en			(1'b0),   // enable external line #.  0 = use line # from vid stream 
     .ext_ln				(video_line[10:0]),      // external line number
     .threeG				(is3G),      // indicates line standard is a 3G rate
   
	  .vid_y_out			(y_data_1[9:0]),//y_data_in_p1080[9:0]),   // output video stream modified w/ audio/
	  .vid_c_out			(c_data_1[9:0]),//c_data_in_p1080[9:0]),   // output video stream modified w/ audio
//	  .vid_c_out_dup, // duplicate output video stream Cb, Cr + audio
	 .fifo_full			(fifo_full_node),
     .aud_valid			(lrclk), // audio valid strobe
	  .ch1_audio			(audio1[23:0]),	// chan 1 audio
	  .ch1_z					(z),			// chan 1 z flag
	  .ch1_c					(c),			// chan 1 channel status data
	  .ch1_u					(1'b0),			// chan 1 user data
	  .ch1_v					(1'b0),			// chan 1 valid bit

	  .ch2_audio			(audio2[23:0]),	// chan 2 audio
	  .ch2_z					(z),			// chan 2 z flag
	  .ch2_c					(c),			// chan 2 channel status data
	  .ch2_u					(1'b0),			// chan 2 user data
	  .ch2_v					(1'b0),			// chan 2 valid bit

	  .ch3_audio			(audio3[23:0]),	// chan 3 audio
	  .ch3_z					(z),			// chan 3 z flag
	  .ch3_c					(c),			// chan 3 channel status data
	  .ch3_u					(1'b0),			// chan 3 user data
	  .ch3_v					(1'b0),			// chan 3 valid bit

	  .ch4_audio			(audio4[23:0]),	// chan 4 audio
	  .ch4_z					(z),			// chan 4 z flag
	  .ch4_c					(c),			// chan 4 channel status data
	  .ch4_u					(1'b0),			// chan 4 user data
	  .ch4_v					(1'b0)// chan 4 valid bit
  );

	hd_audio_mux_top MUX5 
	(	
	  .vid_clk				(pclk),		  // input video clock
     .aud_clk				(pclk),     // input audio clock
	  .rst					(reset_n_inv),			    // async reset
	  .vid_ce            (vid_ce_out_node),		   // video clock enable
     .vid_samp_ce			(vid_samp_ce_node), // video sample rate clock enable
     .aud_ce				(aud_ce_out_node),      // audio clock enable
     .aud_mux_en			(groups_enabled[1]),  // enable audio data packets 1 = embed data packets 
     .contr_pkt_en		(1'b1),// enable audio control packets, 1 = iembed contr. packets
     .aud_group			(2'b01),   // audio group number: 0 = group1, 1= group2 ...
     .chan_valid			(4'b1111),  // channel valid bits, denotes active channels
     .sample_rate			(3'b000), // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
     .asx					(1'b0),         // synchronous flag 0 = sync audio, 1 = asynchronous
     .delay_1_2         (26'h0),   // audio processing delay, pos: video leads
     .delay_1_2_val		(1'b0), // processing delay valid for channels 1 & 2
     .delay_3_4			(26'h0),   // audio proc. delay for channels 3 and 4
     .delay_3_4_val		(1'b0),
     .line_std				(line_std[3:0]),    // video line standard
	  .vid_y_in				(y_data_1[9:0]),		// input video stream to be modified
	  .vid_c_in				(c_data_1[9:0]),		// input video stream to be modified
     .ovw_en				(1'b1),      // overwrite enable
     .ext_ln_en			(1'b0),   // enable external line #.  0 = use line # from vid stream 
     .ext_ln				(video_line[10:0]),      // external line number
     .threeG				(is3G),      // indicates line standard is a 3G rate
   
	  .vid_y_out			(y_data_2[9:0]),   // output video stream modified w/ audio/
	  .vid_c_out			(c_data_2[9:0]),   // output video stream modified w/ audio
//	  .vid_c_out_dup, // duplicate output video stream Cb, Cr + audio
	 .fifo_full			(),
     .aud_valid			(lrclk), // audio valid strobe
	  .ch1_audio			(audio5[23:0]),	// chan 1 audio
	  .ch1_z					(z),			// chan 1 z flag
	  .ch1_c					(c),			// chan 1 channel status data
	  .ch1_u					(1'b0),			// chan 1 user data
	  .ch1_v					(1'b0),			// chan 1 valid bit

	  .ch2_audio			(audio6[23:0]),	// chan 2 audio
	  .ch2_z					(z),			// chan 2 z flag
	  .ch2_c					(c),			// chan 2 channel status data
	  .ch2_u					(1'b0),			// chan 2 user data
	  .ch2_v					(1'b0),			// chan 2 valid bit

	  .ch3_audio			(audio7[23:0]),	// chan 3 audio
	  .ch3_z					(z),			// chan 3 z flag
	  .ch3_c					(c),			// chan 3 channel status data
	  .ch3_u					(1'b0),			// chan 3 user data
	  .ch3_v					(1'b0),			// chan 3 valid bit

	  .ch4_audio			(audio8[23:0]),	// chan 4 audio
	  .ch4_z					(z),			// chan 4 z flag
	  .ch4_c					(c),			// chan 4 channel status data
	  .ch4_u					(1'b0),			// chan 4 user data
	  .ch4_v					(1'b0)// chan 4 valid bit
  );

  	hd_audio_mux_top MUX6 
	(	
	  .vid_clk				(pclk),		  // input video clock
     .aud_clk				(pclk),     // input audio clock
	  .rst					(reset_n_inv),			    // async reset
	  .vid_ce            (vid_ce_out_node),		   // video clock enable
     .vid_samp_ce			(vid_samp_ce_node), // video sample rate clock enable
     .aud_ce				(aud_ce_out_node),      // audio clock enable
     .aud_mux_en			(groups_enabled[2]),  // enable audio data packets 1 = embed data packets 
     .contr_pkt_en		(1'b1),// enable audio control packets, 1 = iembed contr. packets
     .aud_group			(2'b10),   // audio group number: 0 = group1, 1= group2 ...
     .chan_valid			(4'b1111),  // channel valid bits, denotes active channels
     .sample_rate			(3'b000), // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
     .asx					(1'b0),         // synchronous flag 0 = sync audio, 1 = asynchronous
     .delay_1_2         (26'h0),   // audio processing delay, pos: video leads
     .delay_1_2_val		(1'b0), // processing delay valid for channels 1 & 2
     .delay_3_4			(26'h0),   // audio proc. delay for channels 3 and 4
     .delay_3_4_val		(1'b0),
     .line_std				(line_std[3:0]),    // video line standard
	  .vid_y_in				(y_data_2[9:0]),		// input video stream to be modified
	  .vid_c_in				(c_data_2[9:0]),		// input video stream to be modified
     .ovw_en				(1'b1),      // overwrite enable
     .ext_ln_en			(1'b0),   // enable external line #.  0 = use line # from vid stream 
     .ext_ln				(video_line[10:0]),      // external line number
     .threeG				(is3G),      // indicates line standard is a 3G rate
   
	  .vid_y_out			(y_data_3[9:0]),   // output video stream modified w/ audio/
	  .vid_c_out			(c_data_3[9:0]),   // output video stream modified w/ audio
//	  .vid_c_out_dup, // duplicate output video stream Cb, Cr + audio
	 .fifo_full			(),
     .aud_valid			(lrclk), // audio valid strobe
	  .ch1_audio			(audio9[23:0]),	// chan 1 audio
	  .ch1_z					(z),			// chan 1 z flag
	  .ch1_c					(c),			// chan 1 channel status data
	  .ch1_u					(1'b0),			// chan 1 user data
	  .ch1_v					(1'b0),			// chan 1 valid bit

	  .ch2_audio			(audio10[23:0]),	// chan 2 audio
	  .ch2_z					(z),			// chan 2 z flag
	  .ch2_c					(c),			// chan 2 channel status data
	  .ch2_u					(1'b0),			// chan 2 user data
	  .ch2_v					(1'b0),			// chan 2 valid bit

	  .ch3_audio			(audio11[23:0]),	// chan 3 audio
	  .ch3_z					(z),			// chan 3 z flag
	  .ch3_c					(c),			// chan 3 channel status data
	  .ch3_u					(1'b0),			// chan 3 user data
	  .ch3_v					(1'b0),			// chan 3 valid bit

	  .ch4_audio			(audio12[23:0]),	// chan 4 audio
	  .ch4_z					(z),			// chan 4 z flag
	  .ch4_c					(c),			// chan 4 channel status data
	  .ch4_u					(1'b0),			// chan 4 user data
	  .ch4_v					(1'b0)// chan 4 valid bit
  );
  	hd_audio_mux_top MUX7 
	(	
	  .vid_clk				(pclk),		  // input video clock
     .aud_clk				(pclk),     // input audio clock
	  .rst					(reset_n_inv),			    // async reset
	  .vid_ce            (vid_ce_out_node),		   // video clock enable
     .vid_samp_ce			(vid_samp_ce_node), // video sample rate clock enable
     .aud_ce				(aud_ce_out_node),      // audio clock enable
     .aud_mux_en			(groups_enabled[3]),  // enable audio data packets 1 = embed data packets 
     .contr_pkt_en		(1'b1),// enable audio control packets, 1 = iembed contr. packets
     .aud_group			(2'b11),   // audio group number: 0 = group1, 1= group2 ...
     .chan_valid			(4'b1111),  // channel valid bits, denotes active channels
     .sample_rate			(3'b000), // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
     .asx					(1'b0),         // synchronous flag 0 = sync audio, 1 = asynchronous
     .delay_1_2         (26'h0),   // audio processing delay, pos: video leads
     .delay_1_2_val		(1'b0), // processing delay valid for channels 1 & 2
     .delay_3_4			(26'h0),   // audio proc. delay for channels 3 and 4
     .delay_3_4_val		(1'b0),
     .line_std				(line_std[3:0]),    // video line standard
	  .vid_y_in				(y_data_3[9:0]),		// input video stream to be modified
	  .vid_c_in				(c_data_3[9:0]),		// input video stream to be modified
     .ovw_en				(1'b1),      // overwrite enable
     .ext_ln_en			(1'b0),   // enable external line #.  0 = use line # from vid stream 
     .ext_ln				(video_line[10:0]),      // external line number
     .threeG				(is3G),      // indicates line standard is a 3G rate
   
	  .vid_y_out			(y_data_in_p1080[9:0]), //uncomment plo // y_data_out_HD[9:0]),   // output video stream modified w/ audio/
	  .vid_c_out			(c_data_in_p1080[9:0]), // uncomment plo c_data_out_HD[9:0]),   // output video stream modified w/ audio
//	  .vid_c_out_dup, // duplicate output video stream Cb, Cr + audio
	 .fifo_full			(),
     .aud_valid			(lrclk), // audio valid strobe
	  .ch1_audio			(audio13[23:0]),	// chan 1 audio
	  .ch1_z					(z),			// chan 1 z flag
	  .ch1_c					(c),			// chan 1 channel status data
	  .ch1_u					(1'b0),			// chan 1 user data
	  .ch1_v					(1'b0),			// chan 1 valid bit

	  .ch2_audio			(audio14[23:0]),	// chan 2 audio
	  .ch2_z					(z),			// chan 2 z flag
	  .ch2_c					(c),			// chan 2 channel status data
	  .ch2_u					(1'b0),			// chan 2 user data
	  .ch2_v					(1'b0),			// chan 2 valid bit

	  .ch3_audio			(audio15[23:0]),	// chan 3 audio
	  .ch3_z					(z),			// chan 3 z flag
	  .ch3_c					(c),			// chan 3 channel status data
	  .ch3_u					(1'b0),			// chan 3 user data
	  .ch3_v					(1'b0),			// chan 3 valid bit

	  .ch4_audio			(audio16[23:0]),	// chan 4 audio
	  .ch4_z					(z),			// chan 4 z flag
	  .ch4_c					(c),			// chan 4 channel status data
	  .ch4_u					(1'b0),			// chan 4 user data
	  .ch4_v					(1'b0)// chan 4 valid bit
  );
//Ali-Add End
  
endmodule // m6205c
