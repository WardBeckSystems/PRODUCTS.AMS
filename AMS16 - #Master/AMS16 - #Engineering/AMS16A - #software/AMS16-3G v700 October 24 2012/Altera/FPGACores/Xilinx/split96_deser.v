//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: split96_deser.v,v $
//  /   /        Date Last Modified:  $Date: 2008-07-23 10:36:50-06 $
// /___/   /\    Date Created: March 18, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: split96_deser.v,v $
// Revision 1.2  2008-07-23 10:36:50-06  reedt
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
//  This module converts an input stream of audio samples to two parallel streams 
//  at 1/2 the data rate  
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module split96_deser(	
  input              clk,             // clock; synchronous with aud_samp_valid
  input              ce,              // clock enable
  input              in_samp_valid,   // audio sample valid. syhchonous and at least 1 ce long
  input [23:0]       in_samp,         // input audio sample stream in split96 format
  input [3:0]        in_flags,        // input flags V,U,C,Z for stream 1
    
  output reg [23:0]   out_samp_1,     // output audio stream 1
  output [23:0]       out_samp_2,     // output audio stream 2
  output reg [3:0]    out_flags_1,    // output flags V,U,C,Z for stream 1
  output [3:0]        out_flags_2,    // output flags V,U,C,Z for stream 2
  output reg          out_samp_valid  // output sample valid. Active for 1 ce period/sample
);
  reg                  samp_num;      // 0 = first sample.  1 = second sample
  reg                  valid_1;
  wire                 valid_rising;  // rising edge detect for in_samp_valid  
  
  assign              valid_rising = in_samp_valid && ! valid_1;
  assign              out_samp_2 = in_samp;
  assign              out_flags_2 = in_flags;
  
  // valid delay for rising edge detect
  always @ (posedge clk) begin
    if (ce) begin
      valid_1 <= in_samp_valid;
    end
  end
  
  // sample number control
  always @ (posedge clk) begin
    if (ce) begin
      if (valid_rising) begin
        if (in_flags[3])  // Z flag resets samp_num
          samp_num <= 0;
        else
          samp_num <= !samp_num; 
      end  
    end
  end
  
  
  // out_samp_1 register 
  always @ (posedge clk) begin
    if (ce) begin
      if (valid_rising) 
        if (samp_num)  begin
          out_samp_1 <= in_samp; 
          out_flags_1 <= in_flags; 
        end 
    end
  end
  
  // clock enable 
  always @ (posedge clk) begin
    if (ce) begin
        if (samp_num)
          out_samp_valid <= valid_1;
        else
          out_samp_valid <= 0;   
    end
  end
  
endmodule
