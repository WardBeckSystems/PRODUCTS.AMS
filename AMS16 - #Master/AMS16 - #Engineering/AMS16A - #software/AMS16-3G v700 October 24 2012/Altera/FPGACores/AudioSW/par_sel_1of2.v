//
//
//     Par select 1 of 4 PAR streams (2 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : Oct 20 2010
//

module par_sel_1of2
  (
   
   input wire reset_n,
   input wire pclk,
   input wire sel,
   
   input wire [23:0] audio1,
   input wire [23:0] audio2,
   input wire [23:0] audio3,
   input wire [23:0] audio4,
   
   output reg [23:0] audioA,
   output reg [23:0] audioB
   );
   
   always @(posedge pclk or negedge reset_n) begin   // metastable harden the the reset
      if (reset_n == 0) begin             
	 audioA  <= 24'h000000;
	 audioB  <= 24'h000000;
      end else begin
	 case (sel)
	   1'b0: begin 
	      audioA  <= audio1;
	      audioB  <= audio2;
	   end
	   1'b1: begin 
	      audioA  <= audio3;
	      audioB  <= audio4;
	   end	  
	 endcase // case(sel)
      end // else: !if(reset_n == 0)
   end // always @ (posedge par_clk or negedge reset_n)
   
endmodule // par_sel_1of4

