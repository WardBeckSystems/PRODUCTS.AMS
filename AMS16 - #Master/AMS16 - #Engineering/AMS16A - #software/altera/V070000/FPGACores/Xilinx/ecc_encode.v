//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: ecc_encode.v,v $
//  /   /        Date Last Modified:  $Date: 2007-10-25 15:27:44-06 $
// /___/   /\    Date Created: May 25, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: ecc_encode.v,v $
// Revision 1.4  2007-10-25 15:27:44-06  reedt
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
//  This module contructs error correction codes for the audio data packets of 
//  for embedding in HD-SDI video data.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module ecc_encode(	
	input  wire				clk,			     // input video clock
	input  wire				rst,			     // async reset
  input  wire       clk_en,        // clock enable
  input  wire       start_prot,    // start of protected words for ECC generation
  input  wire [7:0] prot_word,     // ECC protected word input  (no parity)
  
	output reg  [7:0]	ecc_word,     // ecc words        (no parity)
  output reg        ecc_val       // ecc word valid  
);

//------------------------------------------------------------------------------
// Internal	signal definitions
//

// ECC FFs
reg  [7:0]    ff0;       // Flip flop 0, ECC0, x^5
reg  [7:0]    ff1;       // Flip flop 1, ECC1, x^4
reg  [7:0]    ff2;       // Flip flop 2, ECC2, x^3
reg  [7:0]    ff3;       // Flip flop 3, ECC3, x^2
reg  [7:0]    ff4;       // Flip flop 4, ECC4, x^1
reg  [7:0]    ff5;       // Flip flop 5, ECC5, x^0
wire [7:0]    quot;      // Quotient bit
 
reg  [5:0]    word_cnt;  // counter for input protected words 

assign  quot = prot_word ^ ff0;


  always @ * begin
    case (word_cnt)
      24: ecc_word = ff0;
      25: ecc_word = ff1;
      26: ecc_word = ff2;
      27: ecc_word = ff3;
      28: ecc_word = ff4;
      29: ecc_word = ff5;
      default:
         ecc_word = ff0;
    endcase    
  end //always  
//
// ECC encoder
//
  always @ (posedge clk) begin
    if (clk_en) begin
	    if (start_prot) begin
        ff0 <= 0;
        ff1 <= 0;
        ff2 <= 0;
        ff3 <= 0;
        ff4 <= 0;
        ff5 <= 0;      
	    end
      else if (word_cnt <=23) begin
        ff0 <= ff1 ^ quot;
        ff1 <= ff2;
        ff2 <= ff3 ^ quot;
        ff3 <= ff4 ^ quot;
        ff4 <= ff5 ^ quot;
        ff5 <= quot;
      end
    end
  end // always
//
// ECC Sequencer
//
  always @ (posedge clk) begin
    if (clk_en) begin
      ecc_val <= 0;  // default
      
      if (word_cnt > 23) 
        ecc_val <= 1;
    end
  end 
//
// Protected word Sequencer
//
  always @ (posedge clk) begin
    if (clk_en) begin
      if (start_prot)
        word_cnt <= 0;
      else 
        word_cnt <= word_cnt + 1;
    end
  end // always
  

endmodule
