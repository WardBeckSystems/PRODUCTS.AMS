//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aud_data_constr.v,v $
//  /   /        Date Last Modified:  $Date: 2009-04-23 16:31:38-06 $
// /___/   /\    Date Created: May 8, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aud_data_constr.v,v $
// Revision 1.9  2009-04-23 16:31:38-06  reedt
// Changed samples_on_line look up for 720p lines standards @ 30Hz, 25Hz, and 24 Hz.
//
// Revision 1.8  2008-07-23 10:36:49-06  reedt
// Initial release for 3G.
//
//------------------------------------------------------------------------------ 
//
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs exclusively with Xilinx
// products. Xilinx and its licensors make and you receive no warranties or 
// conditions, express, implied, statutory or otherwise, and Xilinx specifically
// disclaims any implied warranties of merchantability, non-infringement, or 
// fitness for a particular purpose. Xilinx does not warrant that the functions
// contained in these designs will meet your requirements, or that the operation
// of these designs will be uninterrupted or error free, or that defects in the 
// Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
// representations regarding use or the results of the use of the designs in 
// terms of correctness, accuracy, reliability, or otherwise. The designs are 
// not covered by any other agreement that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any 
// theory of liability. This limitation will apply even if Xilinx has been 
// advised of the possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited 
// remedies herein.
//------------------------------------------------------------------------------ 
//
//  This module contructs audio data packets for embedding in HD-SDI video data.
//  Audio data packets consist of the following fields:
//  3-Word Ancilary data flag (ADF)
//  1-Word Device identification (DID)
//  1-Word Data block number (DBN)
//  1-Word Data count (DC)
//  2 Words of Audio clock phase data (CLK) as User Data Words (UDW)
//  4-Word AES subframes as UDW, 2 channel pairs
//  6 Words of error correction codes (ECC) as UDWs
//  1-Word Checksum (CS)
//
//  AES subframes consist of:
//  Preamble, 4-bits
//  AUX (or extended audio) data, 4 bits
//  Audio data,  20 bits
//  Sample validity bit (V)
//  User data bit (U)
//  Channel status bit (C)
//  Even parity bit (P)
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module aud_data_constr (	
	input  wire				 clk,			       // input video clock
	input  wire				 rst,			       // async reset
	input  wire				 ce,			       // video clock enable
  input  wire  [1:0] aud_group,      // audio group number 0 = group1, 1= group2 ...
  input  wire  [2:0] sample_rate,    // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
  input  wire  [3:0] line_std,       // video line standard
	input  wire				 eav,			       // assert on last word of EAV
  input  wire        sav,            // SAV
	input  wire [10:0] line_num,			 // current video line
  input  wire        start_insert,   // start inserting packet
  input  wire        insert_d_pkt,   // insert data packet
  input  wire        aud_mux_en,     // enable audio data packet insertion
  input  wire        threeG,         // indicates line standard is a 3G rate
  
	output reg  [9:0]	 data_pkt_out,    // output data packets, timed to video
  output reg         data_pkt_pend,   // data packet ready to be written
    
  input  wire [27:0]  c_p_data,       // Audio clock phase FIFO data
  input  wire [27:0]  ch1_data,       // channel 1 FIFO data
  input  wire [27:0]  ch2_data,       // channel 2 FIFO data
  input  wire [27:0]  ch3_data,       // channel 3 FIFO data
  input  wire [27:0]  ch4_data,       // channel 4 FIFO data
  input  wire          empty,         // fifo flags
  input  wire          underflow,
  input  wire          full,
  input  wire          overflow,
  input  wire [3:0]    level,         // number of locations occupied

  output reg          c_p_fifo_rden ,  // clock FIFO read enable
	output reg	 		  	ch1_fifo_rden ,	// chan 1 FIFO read enable
	output reg	 			  ch2_fifo_rden ,	// chan 2 FIFO read enable
	output reg			    ch3_fifo_rden ,	// chan 3 FIFO read enable
	output reg					ch4_fifo_rden 	  // chan 4 FIFO read enable
);

  localparam MSB_STATE    = 4; 				// MSB of state	number
  localparam DATA_COUNT   = 10'h218;  // Data count constant
  localparam CHAN_MAX_CNT = 3;
  localparam ECC_MAX_CNT  = 5;

//
// State machine state assignments
//
  localparam [MSB_STATE:0]
    STATE_WAIT_EMPTY    = 5'd0,                 //0
	  STATE_READ		      = STATE_WAIT_EMPTY + 1,
	  STATE_ADF1		      = STATE_READ       + 1,
	  STATE_ADF2		      = STATE_ADF1       + 1,
	  STATE_ADF3		      = STATE_ADF2       + 1, // 4
	  STATE_DID	   	      = STATE_ADF3       + 1,
	  STATE_DBN	  	      = STATE_DID        + 1,
	  STATE_DC		        = STATE_DBN        + 1,
    STATE_CLK1          = STATE_DC         + 1, // 8
    STATE_CLK2          = STATE_CLK1       + 1,
	  STATE_CH1   	      = STATE_CLK2       + 1,
	  STATE_CH2   	      = STATE_CH1        + 1,
	  STATE_CH3   	      = STATE_CH2        + 1, // 12
	  STATE_CH4   	      = STATE_CH3        + 1,
    STATE_ECC_RD        = STATE_CH4        + 1,
	  STATE_CS_RD		      = STATE_ECC_RD      + 1,
    STATE_ADF1_RPT      = STATE_CS_RD      + 1, // 16
    STATE_ECC_EMPTY     = STATE_ADF1_RPT   + 1, 
    STATE_CS_EMPTY      = STATE_ECC_EMPTY  + 1  // 18
  ;
  //
  // Data packet mux select values
  //
  localparam [3:0]
	  SEL_ALL_1		= 4'd0,
	  SEL_ALL_0		= 4'd1,
    SEL_DID     = 4'd2,
	  SEL_DBN			= 4'd3,
	  SEL_DC			= 4'd4,
    SEL_CLK_1   = 4'd5,
    SEL_CLK_2   = 4'd6,
    SEL_CH_1    = 4'd7,
    SEL_CH_2    = 4'd8,
    SEL_CH_3    = 4'd9,
    SEL_CH_4    = 4'd10,
    SEL_ECC     = 4'd11
  ; 
  
  //
  // Video Line Standard Codes
  //
  localparam [3:0]
    LS_1035i_30     = 0,      // 0000: SMPTE 260M 1035i           30Hz
    LS_1080i_25     = 1,      // 0001: SMPTE 295M 1080i           25Hz
    LS_1080i_30     = 2,      // 0010: SMPTE 274M 1080i or 1080sF 30Hz
    LS_1080i_25_274 = 3,      // 0011: SMPTE 274M 1080i or 1080sF 25Hz
    LS_1080p_30     = 4,      // 0100: SMPTE 274M 1080p           30Hz
    LS_1080p_25     = 5,      // 0101: SMPTE 274M 1080p           25Hz
    LS_1080p_24     = 6,      // 0110: SMPTE 274M 1080p           24Hz
    LS_720p_60      = 7,      // 0111: SMPTE 296M 720p            60Hz
    LS_1080sf_24    = 8,      // 1000: SMPTE 274M 1080sF          24Hz
    LS_720p_50      = 9,      // 1001: SMPTE 296M 720p            50Hz
    LS_720p_30      = 10,     // 1010: SMPTE 296M 720p            30Hz
    LS_720p_25      = 11,     // 1011: SMPTE 296M 720p            25Hz
    LS_720p_24      = 12      // 1100: SMPTE 296M 720p            24Hz   
  ;  
  
  //
  // Sample Rate Codes
  //
   localparam[1:0]
     AUD_SR_48       = 0,
     AUD_SR_441      = 1,
     AUD_SR_32       = 2,
     AUD_SR_96       = 4
   ;
    
  
//------------------------------------------------------------------------------
// Internal	signal definitions
//
  // Audio signals
  wire [23:0]	  ch1_audio;		  // chan 1 audio
  wire 			    ch1_z;			    // chan 1 z flag
  wire			  	ch1_c;			    // chan 1 channel status data
  wire			  	ch1_u;			    // chan 1 user data
  wire			  	ch1_v;			    // chan 1 valid bit
  wire          ch1_p;          // parity

  wire [23:0]	  ch2_audio;	   	// chan 2 audio
  wire 		   	  ch2_z;			    // chan 2 z flag
  wire				  ch2_c;			    // chan 2 channel status data
  wire				  ch2_u;			    // chan 2 user data
  wire				  ch2_v;			    // chan 2 valid bit
  wire          ch2_p;           // parity

  wire [23:0]	  ch3_audio;	  	// chan 3 audio
  wire 			    ch3_z;			    // chan 3 z flag
  wire				  ch3_c;			    // chan 3 channel status data
  wire				  ch3_u;			    // chan 3 user data
  wire				  ch3_v;			    // chan 3 valid bit
  wire          ch3_p;          // parity

  wire [23:0]	  ch4_audio;	    // chan 4 audio
  wire 			    ch4_z;			    // chan 4 z flag
  wire				  ch4_c;			    // chan 4 channel status data
  wire				  ch4_u;			    // chan 4 user data
  wire				  ch4_v;			    // chan 4 valid bit
  wire          ch4_p;          // parity
  

  // FSM state registers
  reg	 [MSB_STATE:0]	current_state;		// FSM current state
  reg	 [MSB_STATE:0]	next_state;				// FSM next	state
  reg  [2:0]          word_counter;     // Word counter for channel pair and ECC
  reg                 rst_word_cnt;     // reset for word counter
  
  // State machine outputs
  reg				     	read_fifo;
  reg  [3:0]			data_pkt_mux_sel;
  reg					    inc_dbn;				// increments dbn
  reg					    insert_parity;  // insert generated parity for bits 9:8
  reg					    data_val;       // new audio packet has been read
  reg             set_data_val;   // set signal for data_val
  reg             start_prot;     // start of ECC protected words
  reg             clr_sample;     // clear the samples/line counter
  reg             inc_sample;     // increment the samples/line counter
  
  // ECC generator output
  wire [7:0]      ecc_word;       // output word from error correction logic
  wire            ecc_val;        // valid flag for ECC word

  reg  [2:0]			sample = 0;			// sample counter
  wire			    	sample_tc;			// sample counter terminal count

  reg	 [7:0]			dbn = 0; 				// data block number counter
  reg  [2:0]      samples_on_line;// maximum number of audio samples per video line
  reg  [10:0]     line_prev;      // previous line  takes on SAV
  reg  [10:0]     line_2_prev;    // line number of the line 2 previous.
  wire            samp_is_cur;    // the next samples in the FIFOs are on current line 

  wire [12:0]     samp_tim_pix;   // audio sample timing in pixels 
  wire [10:0]     samp_tim_line;  // audio sample timing in lines
  wire            mpf;            // clock phase flag. Means aud. samp is from 2 lines prev.
  
  reg	 [9:0]			data_pkt_mux;
  wire				    data_pkt_parity;
  reg  [9:0]      data_pkt_reg;
  wire [9:0]      ecc_mux;        // muxed data for error correction codes
  reg             ecc_mux_sel;
  reg             ecc_mux_sel_1;
  reg             insert_parity_1;
  
  wire             set_data_pkt_pend;
  reg             empty_1;     // delay regs for empty flag.  Insures that data_pkt_pend
  reg             empty_2;     // data_pkt_pend is set for last data in fifo.    
// --------------------------------------------------------------------------------
// instantiate ECC generator
//
  ecc_encode ecc_encode(	
	  .clk        (clk       ),	 // input video clock
	  .rst        (rst       ),	 // async reset
    .clk_en     (ce    ),      // clock enable
    .start_prot (start_prot),  // start of protected words for ECC generation
    .prot_word  (data_pkt_reg[7:0]),   // ECC protected word input  (no parity)
    
	  .ecc_word   (ecc_word  ),   // ecc words        (no parity)
    .ecc_val    (ecc_val   )    // ecc word valid
);


  assign samp_tim_pix  = c_p_data[12:0];
  assign samp_tim_line = c_p_data[23:13];
  assign mpf = (samp_tim_line == line_2_prev);  // mpf set if samp is 2 lines prev.
  assign ecc_mux = ecc_mux_sel_1? ecc_word: data_pkt_reg;
    
  assign ch1_audio = ch1_data[23:0];
  assign ch1_v     = ch1_data[24];		
  assign ch1_u     = ch1_data[25];		
  assign ch1_c     = ch1_data[26];			
  assign ch1_z     = ch1_data[27];
  assign ch1_p     = ^ch1_data[26:0];	 //  Z is not included in parity		
  
  assign ch2_audio = ch2_data[23:0];
  assign ch2_v     = ch2_data[24];				
  assign ch2_u     = ch2_data[25];				
  assign ch2_c     = ch2_data[26];				
  assign ch2_z     = ch2_data[27];
  assign ch2_p     = ^ch2_data[26:0];			
  
  assign ch3_audio = ch3_data[23:0];
  assign ch3_v     = ch3_data[24];				
  assign ch3_u     = ch3_data[25];				
  assign ch3_c     = ch3_data[26];				
  assign ch3_z     = ch3_data[27];				
  assign ch3_p     = ^ch3_data[26:0];		
  
  assign ch4_audio = ch4_data[23:0];
  assign ch4_v     = ch4_data[24];				
  assign ch4_u     = ch4_data[25];				
  assign ch4_c     = ch4_data[26];				
  assign ch4_z     = ch4_data[27];				
  assign ch4_p     = ^ch4_data[26:0];		
  
  assign samp_is_cur=  (samp_tim_line == line_num);
  assign set_data_pkt_pend = !samp_is_cur && !sample_tc && !data_pkt_pend && data_val; 
//--------------------------------------------------------------------------------
// packet pending formation
//  


  always @ (posedge clk) begin
    if (ce) begin
      if (set_data_val)
        data_val <= 1;
      else if  (data_pkt_pend)
        data_val <= 0;
  
      if ( rst | (start_insert && insert_d_pkt))
        data_pkt_pend <= 0;
      else if (set_data_pkt_pend)
        data_pkt_pend <= 1; 
    end // if ce
  end
  
  
  //------------------------------------------------------------------------------
  // Finite state	machine
  //

  //
  // Current state register: The current state register normally loads with
  // the next_state value	every clock	cycle (when	ce is asserted). On	reset, the
  // register	loads with STATE_IDLE.
  //
  always @ (posedge clk or posedge rst)
	  if (rst)
		  current_state <=  STATE_WAIT_EMPTY;
	  else if	(ce)
		  current_state <= next_state;

  //
  // Next	state logic: For each possible state, determine	what the next state. 
  //
  always @ * begin
    rst_word_cnt = 0;     // default
    
	  case (current_state)

		  STATE_WAIT_EMPTY:			// wait	for	data in	ring buffer
			  if ( !empty && aud_mux_en)
				  next_state = STATE_READ;
			  else 
				  next_state = STATE_WAIT_EMPTY;
          
      STATE_READ:
        next_state = STATE_ADF1;

		  STATE_ADF1:		  // insert first ADF word
        if (start_insert && insert_d_pkt)  // wait for response from data parsing section
			    next_state = STATE_ADF2;  
        else
          next_state = STATE_ADF1;
      
		  STATE_ADF2:			// insert second ADF word
			     next_state = STATE_ADF3;

		  STATE_ADF3:			// insert third ADF word
			  next_state = STATE_DID;

		  STATE_DID:			// insert DID word
			  next_state = STATE_DBN;

		  STATE_DBN:			// insert DBN word
			  next_state = STATE_DC;

		  STATE_DC:			// insert DC word
			  next_state = STATE_CLK1;
        
		  STATE_CLK1:			// insert first CLK word
			  next_state = STATE_CLK2;

		  STATE_CLK2:	begin		// insert second CLK word  
			  next_state = STATE_CH1;
        rst_word_cnt = 1;
      end
      
		  STATE_CH1:			// insert AES1 Chan 1
        if (word_counter == CHAN_MAX_CNT)begin
		      next_state = STATE_CH2; 
          rst_word_cnt = 1;
		  end
        else
          next_state = STATE_CH1;

		  STATE_CH2:			// insert AES1 Chan 2
        if (word_counter == CHAN_MAX_CNT) begin
  			  next_state = STATE_CH3;
          rst_word_cnt = 1;
			 end
        else
           next_state = STATE_CH2;

		  STATE_CH3:			// insert AES2 Chan 1
        if (word_counter == CHAN_MAX_CNT) begin
  			  next_state = STATE_CH4;
          rst_word_cnt = 1;
		  end
        else
           next_state = STATE_CH3;

		  STATE_CH4:			// insert AES2 Chan 2
        if (word_counter == CHAN_MAX_CNT) begin
          if (empty)
            next_state = STATE_ECC_EMPTY;
          else
            next_state = STATE_ECC_RD;         
          rst_word_cnt = 1;
        end
        else
           next_state = STATE_CH4;
        
		  STATE_ECC_RD:			// insert Error Correction Codes
        if (word_counter == ECC_MAX_CNT)
          next_state = STATE_CS_RD;
        else
          next_state = STATE_ECC_RD;
        
		  STATE_CS_RD:			// insert checksum word
        next_state = STATE_ADF1_RPT;

		  STATE_ADF1_RPT:			// ADF word 1 for repeat
        if (start_insert && insert_d_pkt)
        next_state = STATE_ADF2;
        else
          next_state = STATE_ADF1;

		  STATE_ECC_EMPTY:			// insert Error Correction Codes
        if (word_counter == ECC_MAX_CNT) 
          next_state = STATE_CS_EMPTY;
        else
          next_state = STATE_ECC_EMPTY;
        
		  STATE_CS_EMPTY:			// insert checksum word
          next_state = STATE_WAIT_EMPTY;

		  default:	
			  next_state = STATE_WAIT_EMPTY;
	  endcase
  end
  //
  // Output signal decoder: All outputs are given	a default value	which can
  // overridden in any state.
  //
  always @ (posedge clk) begin
    if (ce) begin
	    read_fifo			      <= 1'b0;
	    data_pkt_mux_sel	<= SEL_ALL_0;
	    inc_dbn				      <= 1'b0;
	    insert_parity	     	<= 1'b0;
	    set_data_val	        	<= 1'b0;
      start_prot          <= 1'b0;
      c_p_fifo_rden       <= 1'b0;
      ch1_fifo_rden       <= 1'b0;
      ch2_fifo_rden       <= 1'b0;
      ch3_fifo_rden       <= 1'b0;
      ch4_fifo_rden       <= 1'b0;
      inc_sample          <= 1'b0;
      ecc_mux_sel         <= 1'b0;

	    case (next_state)
		
		  STATE_WAIT_EMPTY: begin  // do nothing
		  end
		  
        STATE_READ: begin
          c_p_fifo_rden       <= 1'b1;
          ch1_fifo_rden       <= 1'b1;
          ch2_fifo_rden       <= 1'b1;
          ch3_fifo_rden       <= 1'b1;
          ch4_fifo_rden       <= 1'b1;
          set_data_val        <= 1'b1;
        end
          
		    STATE_ADF1:
			    begin
				    data_pkt_mux_sel	<= SEL_ALL_0;
            start_prot    <= 1'b1;
			    end

		    STATE_ADF2: begin
			    data_pkt_mux_sel		<= SEL_ALL_1;
			  end
      
		    STATE_ADF3: begin
			    data_pkt_mux_sel		<= SEL_ALL_1;
			  end
      
		    STATE_DID: begin
		     data_pkt_mux_sel	<= SEL_DID;
         inc_sample    <= 1'b1;
			  end

		    STATE_DBN: begin
				  data_pkt_mux_sel	<= SEL_DBN;
          inc_dbn      <= 1;
				  insert_parity		<= 1'b1;
		    end

		    STATE_DC: begin
				  data_pkt_mux_sel	<= SEL_DC;
				  insert_parity		<= 1'b1;
        end
      
		    STATE_CLK1: begin
	 	      data_pkt_mux_sel	<= SEL_CLK_1;
				  insert_parity		<= 1'b1;
        end
      
		    STATE_CLK2: begin
			    data_pkt_mux_sel <= SEL_CLK_2;
				  insert_parity		<= 1'b1;
        end 
        
        STATE_CH1: begin
          data_pkt_mux_sel <= SEL_CH_1;         
				  insert_parity		<= 1'b1;
        end
          
        STATE_CH2: begin
          data_pkt_mux_sel <= SEL_CH_2;
				  insert_parity		<= 1'b1;
        end   
          
        STATE_CH3: begin
          data_pkt_mux_sel <= SEL_CH_3;
				  insert_parity		<= 1'b1;
        end         

        STATE_CH4: begin
          data_pkt_mux_sel <= SEL_CH_4;
				  insert_parity		<= 1'b1;
        end
          
        STATE_ECC_RD: begin    
          data_pkt_mux_sel <= SEL_ECC;
          ecc_mux_sel     <= 1;
				  insert_parity		<= 1'b1;
          if (word_counter == 0)  begin
            c_p_fifo_rden       <= 1'b1;
            ch1_fifo_rden       <= 1'b1;
            ch2_fifo_rden       <= 1'b1;
            ch3_fifo_rden       <= 1'b1;
            ch4_fifo_rden       <= 1'b1;         
          end  
          if (word_counter == 2)    //delay data_val for clk phase date to update
            set_data_val        <= 1'b1;    
        end
          
		    STATE_CS_RD: begin
			    data_pkt_mux_sel		<= SEL_ALL_1; // this will be replaced in packet_mux
			  end
          
		    STATE_ADF1_RPT:
			    begin
				    data_pkt_mux_sel	<= SEL_ALL_0;
            start_prot    <= 1'b1;
			    end

        STATE_ECC_EMPTY: begin    
          data_pkt_mux_sel <= SEL_ECC;
          ecc_mux_sel     <= 1;
				  insert_parity		<= 1'b1;
        end
          
		    STATE_CS_EMPTY:
			    data_pkt_mux_sel		<= SEL_ALL_1; // this data will be replaced in packet_mux
          
	    endcase
    end   // if (ce)
  end     // always
  
  //
  // word counter
  //
  always @ (posedge clk)    begin
    if (ce) begin
      if (rst_word_cnt)
        word_counter <= 0;
      else 
        word_counter <= word_counter + 1;
    end
  end // always
  
  //
 //
 // line number registers and sample.per line count reset
 //  
  always @ (posedge clk) begin
    if (ce) begin
      clr_sample <= 0;    // default
      if (sav) begin
        clr_sample <= 1; 
      end
      if (eav) begin
          line_prev   <= line_num;    // take line_num immediately before it changes
          line_2_prev <= line_prev;   
      end
    end
  end
 //
 // number of audio samples per video line
 //
 always @ *
 		 case (sample_rate)
       AUD_SR_32:
         if (threeG)
           samples_on_line = 1;
         else
           case (line_std)
             LS_720p_60,
             LS_720p_50,
             LS_1080i_30,
             LS_1080p_30,
             LS_1035i_30:
               samples_on_line = 1;
             default:
               samples_on_line = 2;
           endcase
        
       AUD_SR_441: 
         if (threeG)
           samples_on_line = 1;
         else
           case (line_std) 
             LS_720p_60:
               samples_on_line = 1;
             LS_720p_25,
             LS_720p_24:
               samples_on_line = 3;
             default:
               samples_on_line = 2;
           endcase    
        
        AUD_SR_48:
          if (threeG)
            samples_on_line = 1;
          else
            case(line_std)
             LS_720p_30,
             LS_720p_25,
             LS_720p_24:
               samples_on_line = 3;
             default:
               samples_on_line = 2;
            endcase
            
        AUD_SR_96:
          if (threeG)
            samples_on_line = 2;
          else
            case(line_std)
             LS_720p_30,
             LS_720p_25,
             LS_720p_24:
               samples_on_line = 6;
             default:
               samples_on_line = 4;
           endcase 
       default:
         samples_on_line = 2;

     endcase
  //
  // Sample counter
  //
  always @ (posedge clk)
	  if (ce) begin
		  if (clr_sample)
			  sample <= 0;
		  else if (inc_sample)
			  sample <= sample + 1;
	  end

  assign sample_tc = (sample >= (samples_on_line));

  //
  // DBN counter
  //
  always @ (posedge clk)
	  if (ce & inc_dbn) begin
		  if (dbn == 8'd255)
			  dbn <= 8'd1;
		  else
			  dbn <= dbn + 1;
	  end

  //
  // Packet data mux
  //
  always @ *   begin
	
	  case(data_pkt_mux_sel)      
		  SEL_CH_1:	begin
        case (word_counter)
          0:  data_pkt_mux = {2'b00, ch1_audio[3:0], ch1_z, 3'b000};
          1:  data_pkt_mux = {2'b00, ch1_audio[11:4]};
          2:  data_pkt_mux = {2'b00, ch1_audio[19:12]};
          3:  data_pkt_mux = {2'b00, ch1_p,ch1_c, ch1_u, ch1_v, ch1_audio[23:20]};
          default: data_pkt_mux = 0;
        endcase
      end	
      
		  SEL_CH_2: begin
        case (word_counter)
          0:  data_pkt_mux = {2'b00, ch2_audio[3:0],  4'b000};
          1:  data_pkt_mux = {2'b00, ch2_audio[11:4]};
          2:  data_pkt_mux = {2'b00, ch2_audio[19:12]};
          3:  data_pkt_mux = {2'b00, ch2_p,ch2_c, ch2_u, ch2_v, ch2_audio[23:20]};
          default: data_pkt_mux = 10'h000;
        endcase
      end	
		  SEL_CH_3:	begin
        case (word_counter)
          0:  data_pkt_mux = {2'b00, ch3_audio[3:0], ch3_z, 3'b000};
          1:  data_pkt_mux = {2'b00, ch3_audio[11:4]};
          2:  data_pkt_mux = {2'b00, ch3_audio[19:12]};
          3:  data_pkt_mux = {2'b00, ch3_p,ch3_c, ch3_u, ch3_v, ch3_audio[23:20]};
          default: data_pkt_mux = 10'h000;
        endcase
      end	
      SEL_CH_4: begin
        case (word_counter)
          0:  data_pkt_mux = {2'b00, ch4_audio[3:0],  4'b000};
          1:  data_pkt_mux = {2'b00, ch4_audio[11:4]};
          2:  data_pkt_mux = {2'b00, ch4_audio[19:12]};
          3:  data_pkt_mux = {2'b00, ch4_p,ch4_c, ch4_u, ch4_v, ch4_audio[23:20]};
          default: data_pkt_mux = 10'h000;
        endcase
      end
		  SEL_DBN:		  data_pkt_mux	= {2'b00, dbn};
		  SEL_DC:			  data_pkt_mux = {DATA_COUNT};
		  SEL_ALL_1:		data_pkt_mux = 10'h3ff;
		  SEL_ALL_0:		data_pkt_mux = 10'h000;
		  SEL_DID:  begin
        case(aud_group)
          0:  data_pkt_mux = 10'h2E7;
          1:  data_pkt_mux = 10'h1E6;
          2:  data_pkt_mux = 10'h1E5;
          3:  data_pkt_mux = 10'h2E4;
          default: 
            data_pkt_mux = 10'h2E7;
        endcase
      end
      SEL_CLK_1:    data_pkt_mux = {2'b00, samp_tim_pix[7:0]};
      SEL_CLK_2:    data_pkt_mux = {4'b0000, samp_tim_pix[12],mpf,samp_tim_pix[11:8]};
      SEL_ECC:      data_pkt_mux = 10'h000;   // overwritten by ECC values 
		  default:		  data_pkt_mux = 10'h000;
	  endcase
  end   //always
  
  //
  // Pipeline to mux in ECC and parity.
  //
  assign data_pkt_parity = ^ecc_mux[7:0];
  always @ (posedge clk) begin
    if  (ce) begin
      data_pkt_reg    <= data_pkt_mux;
      ecc_mux_sel_1   <= ecc_mux_sel;
      insert_parity_1 <= insert_parity;
      empty_1         <= empty;
      empty_2         <= empty_1;
      data_pkt_out    <= insert_parity_1 ? 
					   {~data_pkt_parity, data_pkt_parity, ecc_mux[7:0]} :
					   ecc_mux;
    end
  end
 
endmodule
