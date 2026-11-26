//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aud_contr_constr.v,v $
//  /   /        Date Last Modified:  $Date: 2008-07-23 10:36:49-06 $
// /___/   /\    Date Created: May 8, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aud_contr_constr.v,v $
// Revision 1.6  2008-07-23 10:36:49-06  reedt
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
//  This module contructs audio control packets for embedding in HD-SDI video data.
//  Audio control packets consist of the following fields:
//  3-Word Ancilary data flag (ADF)
//  1-Word Device identification (DID)
//  1-Word Data block number (DBN), 0x200
//  1-Word Data count (DC) 0x10B
//  10 User Data Words (UDW)
//  1-Word Checksum (CS)
//
//  The UDWs consist of the following fields:
//  1-Word Audio frame number (AF)
//  1-Word Sampling rate (RATE)
//  1-Word Active channel flags (ACT)
//  3-Word Accumulated audio processing delay for channels 1,2 (DEL1-2)
//  3-Word Accumulated audio processing delay for channels 3,4 (DEL3-4)
//  2 Reserved words(RSRV), all zeros
//
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module aud_contr_constr (	
	input  wire				 clk,		    	  // input video clock
	input  wire				 rst,			      // async reset
	input  wire				 ce,			  	  // video clock enable
  input  wire        contr_pkt_en,  // enable control packet insertion
  input  wire [1:0]  aud_group,     // Group number 0 = group1, ... 3 = group4
  input  wire [8:0]  audio_frame,   // frame sequence number 0 = no frame sequencing
  input  wire [2:0]  sample_rate,   // audio sample rate:  0 = 48 Khz, 1=44.1, 2 = 32
  input  wire        asx,           // synchronous flag 0 = sync audio
  input  wire [3:0]  chan_valid,    // active channels
  input  wire [25:0] delay_1_2,     // audio processing delay, pos: video leads
  input  wire        delay_1_2_val, // processing delay valid for channels 1 & 2
  input  wire [25:0] delay_3_4,     // audio proc. delay for channels 3 and 4
  input  wire        delay_3_4_val,
  input  wire        start_insert,  // start inserting packet
  input  wire        insert_c_pkt,  // insert control packet
  input  wire        eav,           // end active video flag
  
	output reg  [9:0]	 contr_pkt_out, // output control packets, timed to video
  output reg         contr_pkt_pend // output packet valid 
  
  );
  localparam MSB_STATE = 3; 					// MSB of state	number

  localparam [MSB_STATE:0] 
    STATE_WAIT         = 0,                  // 0
	  STATE_ADF1		     = STATE_WAIT     + 1,       
	  STATE_ADF2		     = STATE_ADF1		  + 1,   
	  STATE_ADF3		     = STATE_ADF2		  + 1, 
	  STATE_DID	   	     = STATE_ADF3		  + 1, // 4  
	  STATE_DBN	  	     = STATE_DID	    + 1,   
	  STATE_DC		       = STATE_DBN	    + 1,    
    STATE_AF           = STATE_DC		    + 1,	   
    STATE_RATE         = STATE_AF       + 1, // 8
	  STATE_ACT   	     = STATE_RATE     + 1,   
	  STATE_DEL_1_2   	 = STATE_ACT   	  + 1,        
	  STATE_DEL_3_4   	 = STATE_DEL_1_2  + 1,        
	  STATE_RSRV   	     = STATE_DEL_3_4  + 1, // 12 
    STATE_CS           = STATE_RSRV     + 1 
  ;                                      
                     
  // FSM state registers
  reg	 [MSB_STATE:0]	current_state;		 // FSM current state
  reg	 [MSB_STATE:0]	next_state;				 // FSM next	state
  reg  [2:0]          word_counter;      // Word counter for channel pair and ECC
  reg  [2:0]          nxt_wrd_cnt;       // combinatorial next word_counter value
  reg                 rst_word_cnt;      // reset for word counter
  reg                 insert_parity;     // parity control flag
  wire                 contr_pkt_parity; // control packet parity
  reg  [9:0]          contr_pkt;         // intermediate control packet storage
  
  
  
  //////////////////////////////////////////////////////////////////////////////
  // Current state register: The current state register normally loads with
  // the next_state value	every clock	cycle (when	ce is asserted). On	reset, the
  // register	loads with STATE_IDLE.
  // word_counter works in a similar fashion; the combinatorial nxt_word_cnt is
  // transferred to next_word.
  //
  always @ (posedge clk or posedge rst) begin
	  if (rst) 
		  current_state <=  STATE_WAIT;
	  else if	(ce) begin
		  current_state <= next_state;
      word_counter <= nxt_wrd_cnt;
    end
  end  //always
  
  //
  // Next state logic:
  //
  always @ * begin
    rst_word_cnt = 0;   // default
  
    case (current_state)
      STATE_WAIT : begin		
        if (start_insert && insert_c_pkt && contr_pkt_en)
          next_state = STATE_ADF1;
        else 
          next_state = STATE_WAIT;
      end 
      STATE_ADF1 : next_state = STATE_ADF2; 
      STATE_ADF2 : next_state = STATE_ADF3;		
      STATE_ADF3 : next_state = STATE_DID;		
      STATE_DID	 : next_state = STATE_DBN; 	
      STATE_DBN	 : next_state = STATE_DC;	
      STATE_DC	 : next_state = STATE_AF;	  
      STATE_AF   : next_state = STATE_RATE;  
      STATE_RATE : next_state = STATE_ACT;  
      STATE_ACT  : begin
        next_state = STATE_DEL_1_2;
        rst_word_cnt = 1;
      end
      STATE_DEL_1_2 : begin
        if (word_counter == 2) begin
           next_state = STATE_DEL_3_4;
           rst_word_cnt = 1;
        end
        else
          next_state = STATE_DEL_1_2;
      end
      STATE_DEL_3_4 : begin
        if (word_counter == 2) begin
           next_state = STATE_RSRV;
           rst_word_cnt = 1;
        end
        else
          next_state = STATE_DEL_3_4;
      end
      STATE_RSRV  :  begin
        if (word_counter == 1) 
          next_state = STATE_CS;
        else
          next_state = STATE_RSRV;
      end     	
      STATE_CS    :  next_state = STATE_WAIT;
      default:       next_state = STATE_WAIT;
    endcase
    
  end
  
  //
  // Ouput signal decoder.  Assign control signals and data ouputs to be asserted during
  // each state
  //  
  always @ (posedge clk) begin
    if (ce) begin
      contr_pkt <= 0;
      insert_parity <= 0;
      case (next_state) 
        STATE_WAIT :
          contr_pkt <= 10'h200;
        STATE_ADF1 :	
          contr_pkt <= 10'h000;	
        STATE_ADF2 :		
          contr_pkt <= 10'h3ff;	
        STATE_ADF3 :		
          contr_pkt <= 10'h3ff;	
        STATE_DID	 : begin 	
          case (aud_group)
            0:  contr_pkt <= 10'h1E3;
            1:  contr_pkt <= 10'h2E2;
            2:  contr_pkt <= 10'h2E1;
            3:	contr_pkt <= 10'h1E0;
          endcase
        end
        STATE_DBN	 : 
          contr_pkt <= 10'h200;	
        STATE_DC	 :
          contr_pkt <= 10'h10B;	 
        STATE_AF   : 
          contr_pkt <={!audio_frame[8], audio_frame[8:0]};     
        STATE_RATE : 
          contr_pkt <= {6'b100000,sample_rate,asx};  
        STATE_ACT  : begin
          insert_parity <= 1; 	
          contr_pkt <= {6'h0,chan_valid}; 
        end
        STATE_DEL_1_2 : begin
          case (nxt_wrd_cnt)
            0:
              contr_pkt <= {!delay_1_2[7], delay_1_2[7:0],delay_1_2_val};
            1:
              contr_pkt <= {!delay_1_2[16], delay_1_2[16:8]};
            2:
              contr_pkt <= {!delay_1_2[25], delay_1_2[25:17]};
            default:
              contr_pkt <= 10'h000;
          endcase
        end
        STATE_DEL_3_4 : begin
          case (nxt_wrd_cnt)
            0:
              contr_pkt <= {!delay_3_4[7], delay_3_4[7:0],delay_3_4_val};
            1:
              contr_pkt <= {!delay_3_4[16], delay_3_4[16:8]};
            2:
              contr_pkt <= {!delay_3_4[25], delay_3_4[25:17]};
            default:
              contr_pkt <= 10'h000;
          endcase        
        end
        STATE_RSRV  : 
          contr_pkt <= 10'h200;	    
        STATE_CS    :
          contr_pkt <= 10'h0ff;  // checksum is inserted by packet_mux  
        default: begin end
      endcase 
    end // if ce
  end //always
  	
  //
  // word counter
  //
  always @ *    begin
    if (rst_word_cnt)
      nxt_wrd_cnt = 0;
    else 
      nxt_wrd_cnt = word_counter + 1;
  end // always
  
  //
  // Pipeline to mux in ECC and parity.
  //
  assign contr_pkt_parity = ^contr_pkt[7:0];
  
  always @ (posedge clk) begin
    if  (ce) begin
      contr_pkt_out <= insert_parity? 
        {~contr_pkt_parity, contr_pkt_parity, contr_pkt[7:0]} :
        contr_pkt;
    end
  end

//
//  control packet pending logic
//
  always @ (posedge clk) begin
    if  (ce) begin
     if (eav) 
       contr_pkt_pend <= contr_pkt_en;
     else if (insert_c_pkt)
       contr_pkt_pend <= 0;   // packet pending de-asserts when serviced 
    end
  end
  
endmodule
