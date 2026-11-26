//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: clock_phase.v,v $
//  /   /        Date Last Modified:  $Date: 2007-10-25 15:27:44-06 $
// /___/   /\    Date Created: June 12, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: clock_phase.v,v $
// Revision 1.5  2007-10-25 15:27:44-06  reedt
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
//  This module determines the clock phase of audio relative to the video lines
//  and pixels.  The clock phase data is stored with the Audio data in a FIFO
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module clock_phase(	
  input              vid_clk,
  input              vid_ce,
  input              rst,
  input              aud_valid,
  input [10:0]       line_num,
  
  output reg         wr_en_c_p,    // write enable for clock phase
  output wire [27:0] c_p_data      // clock phase data  line = 23:13, pixel = 12:0]
);
  wire            en_store_phase;
  reg  [10:0]     line_1;
  reg  [10:0]     line_c_p;
  reg  [12:0]     pixel_cnt;
  reg  [12:0]     pixel_c_p;
  
  
  // instantiate one shot
  sync_one_shot sync_one_shot(	
    .clk   (vid_clk),
    .rst   (rst),
    .ce    (vid_ce),
    .in1   (aud_valid),
    .out1  (en_store_phase)
  );

  assign c_p_data = {4'h0,line_c_p, pixel_c_p};

  always @ (posedge vid_clk) begin
    if (vid_ce) begin
      wr_en_c_p <= en_store_phase;     //delay register
      
      //clock counter *****************
      line_1 <= line_num;
      if (line_1 != line_num)
        pixel_cnt <= 0;
      else
        pixel_cnt <= pixel_cnt + 1;
      //********************************
   
      if (en_store_phase) begin
        line_c_p <= line_1;
        pixel_c_p <= pixel_cnt;
      end
    end
        
  end //always

endmodule
