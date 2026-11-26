//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: packet_mux.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-11 14:47:12-06 $
// /___/   /\    Date Created: June 12, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: packet_mux.v,v $
// Revision 1.5  2008-03-11 14:47:12-06  reedt
// March 2008 release.
//
// Revision 1.4  2007-10-25 15:27:45-06  reedt
// Initial release.
//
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
//  This module multiplexes audio data packets and audio control packets into
//  the video data stream as ancillary data. There are delay paths to 
//  complenstate for the latency of decoding Ancillary packets, particularly, 
//  audio packets already present in the video stream which may need to be 
//  marked for deletion since they would otherwise confliict with the packets
//  inserted by the reference design.  The delay is done in this module, because
//  the video data bus passes through it. 
//  
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module packet_mux(	
  input             clk,
  input             rst,
  input             ce,
  input   [9:0]     vid_in,
  input             mark_del_did,   // flag - mark DID word with packet delete ID
  input             insert_d_pkt,   //  insert data packet flag
  input             insert_c_pkt,   // insert control packet flag
  input             insert_chksum,  // insert checksum flag
  input             reset_chksum,   // reset the checksum adder
  input   [9:0]     data_pkt,       // audio data packet
  input   [9:0]     contr_pkt,
  
  output reg [9:0]  vid_out, 
  output reg [9:0]  vid_out_dup 
  );
  
  reg  [9:0]  vid_in_1;     // delay registers for video in.  Matches decode delay.
  reg  [9:0]  vid_in_2;     
  reg  [9:0]  vid_in_3;     
  reg  [9:0]  vid_in_4;
  reg  [9:0]  vid_in_5;
  reg  [9:0]  vid_in_6;
  reg         mark_del_did_1;
  reg         mark_del_did_2;
  reg         mark_del_did_3;
  reg         mark_del_did_4;
  reg         mark_del_did_5;
  reg         insert_chksum_1; // delay registers for insert checksum
  reg         insert_chksum_2;                          
  reg         insert_chksum_3;    
  reg         insert_chksum_4;    
  reg         insert_chksum_5;    
  reg         reset_chksum_1;  // delay registers for  checksum reset    
  reg         reset_chksum_2;    
  reg         reset_chksum_3;    
  reg         reset_chksum_4;    
  reg         reset_chksum_5;
  reg         insert_d_pkt_1;
  reg         insert_d_pkt_2; 
  reg         insert_c_pkt_1;
  reg         insert_c_pkt_2;
  reg         insert_c_pkt_3;   
  reg  [9:0]  data_mux;
  reg  [9:0]  chksum_mux;
  
  reg  [8:0]  chksum_adder;
  
//  Input delays
//  
  always @ (posedge clk)begin
    if (ce) begin

      vid_in_1  <=  vid_in  ;
      vid_in_2  <=  vid_in_1;
      vid_in_3  <=  vid_in_2;
      vid_in_4  <=  vid_in_3;
      vid_in_5  <=  vid_in_4;
      vid_in_6  <=  vid_in_5;
      
      insert_chksum_1  <=  insert_chksum  ;
      insert_chksum_2  <=  insert_chksum_1;
      insert_chksum_3  <=  insert_chksum_2;
      insert_chksum_4  <=  insert_chksum_3;
      insert_chksum_5  <=  insert_chksum_4;
      
      reset_chksum_1   <=  reset_chksum  ;
      reset_chksum_2   <=  reset_chksum_1; 
      reset_chksum_3   <=  reset_chksum_2; 
      reset_chksum_4   <=  reset_chksum_3; 
      reset_chksum_5   <=  reset_chksum_4; 
      
      mark_del_did_1  <=   mark_del_did;
      mark_del_did_2  <=   mark_del_did_1;
      mark_del_did_3  <=   mark_del_did_2;
      mark_del_did_4  <=   mark_del_did_3;
      mark_del_did_5  <=   mark_del_did_4;
      
      insert_d_pkt_1  <=  insert_d_pkt;
      insert_d_pkt_2  <=  insert_d_pkt_1;
      
      insert_c_pkt_1  <=  insert_c_pkt;
      insert_c_pkt_2  <=  insert_c_pkt_1;
      insert_c_pkt_3  <=  insert_c_pkt_2;
    end
  end
  
//
//  Checksum Adder
//
  always @(posedge clk) begin
    if (ce) begin
      if (reset_chksum_5)
        chksum_adder <= 0;
      else
        chksum_adder <= chksum_adder + data_mux[8:0];
    end
  end
  
//
//  Video out mux
//    
  always @ * begin
    // data mux
    if (insert_d_pkt_2)
      data_mux = data_pkt;
    else if (insert_c_pkt_2) 
      data_mux = contr_pkt;
    else if (mark_del_did_5)
      data_mux = 10'h180;
    else 
      data_mux = vid_in_6;
      
    // checksum mux
    if (insert_chksum_5)
      chksum_mux = {!chksum_adder[8],chksum_adder};
    else
      chksum_mux = data_mux;
  end // always
  
  
  always @ (posedge clk) begin
    if (ce) begin
      vid_out <= chksum_mux;
      vid_out_dup <= chksum_mux;
    end
  end

endmodule
