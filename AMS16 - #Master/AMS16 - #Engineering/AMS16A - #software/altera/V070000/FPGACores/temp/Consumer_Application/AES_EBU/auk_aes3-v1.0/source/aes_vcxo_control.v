//--------------------------------------------------------------------------------------------------
// (c)2003 Altera Corporation. All rights reserved.
//
// Altera products are protected under numerous U.S. and foreign patents,
// maskwork rights, copyrights and other intellectual property laws.
//
// This reference design file, and your use thereof, is subject to and governed
// by the terms and conditions of the applicable Altera Reference Design License
// Agreement (either as signed by you or found at www.altera.com).  By using
// this reference design file, you indicate your acceptance of such terms and
// conditions between you and Altera Corporation.  In the event that you do not
// agree with such terms and conditions, you may not use the reference design
// file and please promptly destroy any copies you have made.
//
// This reference design file is being provided on an “as-is” basis and as an
// accommodation and therefore all warranties, representations or guarantees of
// any kind (whether express, implied or statutory) including, without
// limitation, warranties of merchantability, non-infringement, or fitness for
// a particular purpose, are specifically disclaimed.  By making this reference
// design file available, Altera expressly does not recommend, suggest or
// require that this reference design file be used in combination with any
// other product not provided by Altera.
//--------------------------------------------------------------------------------------------------
// File          : $RCSfile: aes_vcxo_control.v,v $
// Last modified : $Date: 2004/12/29 13:45:10 $
// Export tag    : $Name:  $
//--------------------------------------------------------------------------------------------------
//
// Control the divider ratio for the VCXO on the SVDB/CVDB board
//
//--------------------------------------------------------------------------------------------------
module aes_vcxo_control(
    input clk,
    input reset_n,
    input mk2069_ld,
    output reg ld_led,
    output reg mk2069_clrn,
    output  [11:0]mk2069_rv,
    output  [11:0]mk2069_fv,
    output  [1:0]mk2069_sv,
    output  [3:0]ics660_sel
  );
  

assign mk2069_rv = 12'd254;
assign mk2069_fv = 12'd1123;
assign mk2069_sv = 2'b11;
assign ics660_sel = 4'b0100;

always@(posedge clk or negedge reset_n)
  if(!reset_n)
    begin
    ld_led <= 1'b0;
    mk2069_clrn <= 0;
    end
  
  else if (mk2069_ld)
    begin
      ld_led <= 1'b0;
    end
  
  else
    begin
        ld_led <= 1'b1;
        mk2069_clrn <= 1;
    end
  
      
  
endmodule
      