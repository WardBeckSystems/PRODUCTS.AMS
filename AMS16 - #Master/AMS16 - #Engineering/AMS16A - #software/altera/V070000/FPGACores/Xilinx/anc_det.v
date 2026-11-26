//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: anc_det.v,v $
//  /   /        Date Last Modified:  $Date: 2009-04-23 16:34:05-06 $
// /___/   /\    Date Created: June 21, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: anc_det.v,v $
// Revision 1.12  2009-04-23 16:34:05-06  reedt
// Expanded HANC registers and wires for large HANC spaces on  720p lines standards
//  @ 30Hz, 25Hz, and 24 Hz.
//
// Revision 1.11  2008-07-23 10:36:49-06  reedt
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
//  This module monitors the incoming data stream, checking for EAV, SAV, and 
//  ancillary data packets.  In particular, it looks for the end of the ancillary
//  data where audio packets may be inserted.  Also, it looks for audio packets
//  in the same data group that is being inserted.  These packets must be marked 
//  for deletion. 
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module anc_det(	
  input             clk,
  input             rst,
  input             ce,
  input   [3:0]     std,               // video line standard
  input             aud_mux_en,        // audio mux enable. 1 =  embed audio
  input             contr_pkt_en,      // control packet enable. 1 = embed control pkts 
  input   [1:0]     aud_group,         // audio group number for audio muxing
  input   [9:0]     vid_in,            // video stream
  input             data_pkt_pend,     // an audio packet for this line is waiting
  input             contr_pkt_pend,    // a control packet is waiting.
  input             ovw_en,            // overwrite enable. 1 = overwrite packets
  input             ext_ln_en,         // enable external line #.  0 = use line # from vid stream 
  input  [10:0]     ext_ln,            // external line number
    
//  output   [4:0]    cs_anc_det ,       // chipscope diagnostic port
    
  output reg        eav,               // EAV flag
  output reg        sav,               // SAV flag
  output reg        mark_del_did,      // flag - mark DID word with packet delete ID
  output reg        start_insert,      // signals start of inserting a data or control pkt
  output reg        insert_d_pkt,      // insert the pending data packet into the video 
  output reg        insert_c_pkt,      // insert pending control packet 
  output reg        reset_chksum,      // reset the checksum adder
  output reg        insert_chksum,     // insert the checksum word from the checksum adder
  output reg [10:0] line_num           // line number
  );
  
  localparam END_MARK = 10'h284; 					//Data ID of end marker
  
// State machine state assignments
//
  localparam [4:0]
	  STATE_WAIT		     = 5'h00,                  // 0
	  STATE_EAV0		     = 5'h01,
	  STATE_EAV1		     = 5'h02,
	  STATE_EAV2		     = 5'h03,
	  STATE_EAV_XYZ	     = 5'h04, // 4
    STATE_SAV_XYZ      = 5'h05,
	  STATE_LN0	  	     = 5'h06,
	  STATE_LN1		       = 5'h07,
    STATE_CRC          = 5'h08, // 8
    STATE_ADF0         = 5'h09,
	  STATE_ADF1   	     = 5'h0a,
	  STATE_DID   	     = 5'h0c, // 12
	  STATE_DBN   	     = 5'h0d,
    STATE_DC           = 5'h0e,
    STATE_COUNT_WORDS  = 5'h0f,
    STATE_INSERT       = 5'h13,
    STATE_OPTIONS      = 5'h14, // 20
    STATE_DELETE       = 5'h15,
    STATE_DELETE_WAIT  = 5'h16,
    STATE_INS_CTL      = 5'h17 
  ;                       //                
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
   
  (* SAFE_IMPLEMENTATION = "yes" *)                                                                               
  reg   [4:0] state;            //  state variable                                           
  reg   [4:0] next_state;       // Next state variable
  reg   [7:0]         word_cnt;         // video word counter
  reg   [7:0]         max_cnt = 8'h1F;  // maximum count for word counter
  reg                 word_cnt_rst;
  reg                 tcnt;             // terminal count
  reg                 contr_line;       // flag - line for inserting control packet
  reg                 empty_line;       // flag - line after switching point has no audio
  reg   [9:0]         did_reg;          // the DID value picked off of the ADF2 reg
  reg   [9:0]         data_did;         // DID value for data packets in the group
  reg   [9:0]         contr_did;        // DID valude for control packets in the group
  reg   [6:0]         line_num_lsbs;    // temporary storaga for LSB of line number
  reg                 nxt_space_occ;    // flag. means the next ancillary spacae is occupied
  reg   [11:0]        hanc_width;       // store the width of the HANC in units of video samples
  reg   [11:0]        hanc_count;     // counts the position in the HANC
  reg                 data_space;        // HANC space available for a data packet
  reg                 contr_space;      // HANC space available for a control packet
  wire [11:0]         hanc_avail;       // current HANC space available for audio
  reg                 go_to_wait;       // flag to tell state machine to go to wait state
  wire                data_pkt_req;     // data packet request:  there is a packet avail
                                        // and a valid place to put it
  wire                contr_pkt_req;    // control packet request:  there is a packet avail
                                        // and a valid place to put it
  reg                 hanc;             // delineates the HANC interval.
  
// assign cs_anc_det =  state; 
             
  assign data_pkt_req  = aud_mux_en && data_pkt_pend && data_space && !empty_line;
  assign contr_pkt_req  =  contr_pkt_en && contr_pkt_pend && contr_space && contr_line;
  //
  // Assign Divice IDs based on Audio Group
  //
  always @ * begin
    case (aud_group)
      0: begin        // Group 1
        data_did =10'h2E7;
        contr_did = 10'h1E3;
      end
      1: begin        // Group 2
        data_did =10'h1E6;
        contr_did = 10'h2E2;
      end
      2: begin        // Group 3
        data_did =10'h1E5;
        contr_did = 10'h2E1;
      end
      3: begin        // Group 4
        data_did =10'h2E4;
        contr_did = 10'h1E0;
      end
      default: begin
        data_did =10'h2E7;
        contr_did = 10'h1E3;
      end
    endcase
  end //always
  //
  // assign empty lines and control lines per line standard
  //
  always @ * begin 
    case (std)
      LS_1035i_30,
      LS_1080i_25,
      LS_1080i_30,
      LS_1080i_25_274: begin
        empty_line = (line_num == 8) || (line_num == 570);
        contr_line = (line_num == 9) || (line_num == 571);
      end
      default: begin
        empty_line = (line_num == 8);
        contr_line = (line_num == 9);
      end
    endcase
  end 
    
  always @ *  begin
    if (go_to_wait)
      next_state = STATE_WAIT;
    else  begin
      case (state)       
        STATE_WAIT:
          if ( vid_in == 10'h3FF)
            next_state = STATE_EAV0;
           else
             next_state = STATE_WAIT;
          
        STATE_EAV0:
          if (vid_in == 10'h000)
       	    next_state = STATE_EAV1;
          else
            next_state = STATE_WAIT;
        	    
        STATE_EAV1:		   
          if (vid_in == 10'h000)
       	    next_state = STATE_EAV2;
          else
            next_state = STATE_WAIT;
        	    
        STATE_EAV2:	
          if (vid_in[6]) 
            next_state = STATE_EAV_XYZ;
          else
            next_state = STATE_SAV_XYZ;
        STATE_EAV_XYZ:	
          next_state = STATE_LN0;
        STATE_SAV_XYZ:
          next_state = STATE_WAIT;            	   
        STATE_LN0:
          next_state = STATE_LN1;	  	   
        STATE_LN1:
          next_state = STATE_CRC;
      		      
        STATE_CRC:
          if (word_cnt == 1) 
              next_state = STATE_ADF0;
          else
            next_state = STATE_CRC;
              
        STATE_ADF0:
            next_state = STATE_ADF1;
                
        STATE_ADF1:
            next_state = STATE_OPTIONS;

        STATE_DID:
          next_state = STATE_DBN; 
        	    
        STATE_DBN:  
     	    next_state = STATE_DC;
    
        STATE_DC:  
     	    next_state = STATE_COUNT_WORDS;
          
        STATE_COUNT_WORDS:
          if (tcnt)
            next_state = STATE_CRC;
          else
            next_state = STATE_COUNT_WORDS;
        
            
        STATE_INSERT:
          if (tcnt)
            next_state = STATE_OPTIONS;
          else
            next_state = STATE_INSERT;
          
        STATE_OPTIONS:
          if (contr_pkt_req &&
               (!nxt_space_occ || ((vid_in == contr_did || vid_in == END_MARK) && ovw_en))
             )
            next_state = STATE_INS_CTL;
          else if (data_pkt_req &&
               (!nxt_space_occ || ((vid_in == data_did || vid_in == END_MARK) && ovw_en) )
                  )
            next_state = STATE_INSERT;
          else if (nxt_space_occ & 
            (
              (vid_in == data_did && (!ovw_en || !data_pkt_req))
              || (vid_in == contr_did && (!ovw_en || !contr_pkt_req))
              || (vid_in == END_MARK && !ovw_en && (data_pkt_req || contr_pkt_req) )
            ))
              next_state = STATE_DELETE;
            else if (nxt_space_occ)
              next_state = STATE_DID;
            else 
              next_state = STATE_WAIT;
          
        STATE_DELETE: 
          next_state = STATE_DELETE_WAIT;
    
        STATE_DELETE_WAIT:
          if (tcnt) 
           next_state = STATE_OPTIONS;
          else
           next_state = STATE_DELETE_WAIT;
    
        STATE_INS_CTL: begin
          if (tcnt)
            next_state = STATE_OPTIONS;
          else 
            next_state = STATE_INS_CTL;
        end
            
        default:
          next_state = STATE_WAIT;
      endcase
    end  // not go_to_wait
  end   //always
    
  always @ (posedge clk) begin
    if (ce) begin
      state <= next_state; 
      
      // default  states
      mark_del_did   <= 0;
      start_insert   <= 0;
      insert_d_pkt   <= 0;
      insert_c_pkt   <= 0;
      reset_chksum   <= 0;
      insert_chksum  <= 0;
      word_cnt_rst   <= 1;
      eav            <= 0;
      sav            <= 0;
                     
      case(next_state)
        STATE_WAIT: begin end		   
        STATE_EAV0: begin end		   
        STATE_EAV1: begin end		   
        STATE_EAV2: begin end		   
        STATE_EAV_XYZ	:
             eav <= 1'b1;
        STATE_SAV_XYZ	:
             sav <= 1'b1; 	   
        STATE_LN0	:
          line_num_lsbs <=  vid_in[8:2]; 	   
        STATE_LN1	:	
          line_num <= ext_ln_en? ext_ln: {vid_in[5:2], line_num_lsbs};     
        STATE_CRC : begin
            word_cnt_rst <= 0;
            max_cnt <= 1;            
        end
                
        STATE_ADF0: begin end      
        STATE_ADF1: begin end   	   
        STATE_DID : begin 
          did_reg <= vid_in;
        end 
         	   
        STATE_DBN : begin end
            
        STATE_DC : begin
          max_cnt <= vid_in[7:0]-3; 
        end
        
        STATE_COUNT_WORDS: begin
          word_cnt_rst <= 0;
		    end
 
        STATE_INSERT: begin
          word_cnt_rst <= 0;
          
          max_cnt <= 8'h1c;                //31 words total -2 - checksum = 28
          insert_d_pkt <= 1;
          if (word_cnt == 0)start_insert <= 1; 
          if (word_cnt == 8'h1A)insert_chksum <= 1;
        end  
         
        STATE_OPTIONS: begin
          reset_chksum <= 1; 
		    end
          
        STATE_DELETE:  begin
           mark_del_did <= 1;
          did_reg <= vid_in;
        end                                     
        STATE_DELETE_WAIT: begin
          word_cnt_rst <= 0;
          if (did_reg == contr_did) begin
            max_cnt <= 8'h0e; 
            if (word_cnt == 8'hc)
              insert_chksum <= 1;
          end
          else begin
            max_cnt <= 8'h1b;
            if (word_cnt == 8'h19)
              insert_chksum <= 1;
          end
        end
        
        STATE_INS_CTL: begin     
          word_cnt_rst <= 0;          
          max_cnt <= 8'h0F;         // 18 words -2 - options state = 15
          insert_c_pkt <= 1;
          if (word_cnt == 0)start_insert <= 1; 
          if (word_cnt == 8'h0D) insert_chksum <= 1;
        end 
         
        default:  begin end
      endcase 
      
      // word counter
      if (word_cnt_rst | tcnt)
        word_cnt <= 0;
      else 
        word_cnt <= word_cnt + 1;
        
      tcnt <= (word_cnt == max_cnt);
         
        
    end  // if ce
  end // always  

//  
// Calculate available HANC space for packets, and if next space is occupied  
//
  assign hanc_avail = hanc_width - hanc_count; 
  // HANC counter
  always @ (posedge clk) begin
    if (ce) begin
      if (eav) begin
        hanc_count <= 0;
        hanc <= 1;
      end
      else  begin
        if (hanc)
          hanc_count <= hanc_count + 1;      
        if (sav) begin
          hanc_width <= hanc_count;
          hanc <= 0;
        end
      end
      data_space <= hanc_avail >= 38;      // allow 7 states for SAV itself 
      contr_space <= hanc_avail >= 25;
      nxt_space_occ <= vid_in == 10'h3FF; // if next state occupied ADF word 1 is present   

      go_to_wait <= hanc && hanc_count > 5 && hanc_avail == 7;
    end                                     // the state before STATE_OPTIONS
  end  
  

endmodule
