//
//
//     parallel select 1 of 8 pairs of parallel audio (4 groups) on the same clock domain 
//      
//     Written by: Thane Brown
//     Date      : nov 15 2010
//

module par_sel_1of8
  (
   
   input wire reset_n,
   input wire pclk,
   input wire [2:0] par_sel,

   input wire [23:0] audio1, 
   input wire [23:0] audio2, 
   input wire [23:0] audio3,  
   input wire [23:0] audio4,  
   input wire [23:0] audio5,  
   input wire [23:0] audio6,  
   input wire [23:0] audio7,  
   input wire [23:0] audio8,  
   input wire [23:0] audio9, 
   input wire [23:0] audio10, 
   input wire [23:0] audio11,
   input wire [23:0] audio12,
   input wire [23:0] audio13,
   input wire [23:0] audio14,
   input wire [23:0] audio15,
   input wire [23:0] audio16,

   output reg [23:0] parAudioA,
   output reg [23:0] parAudioB
   );
      
   always @(posedge pclk or negedge reset_n) begin   // metastable harden the the reset
      if (reset_n == 0) begin             
	 parAudioA    <= 23'h000000;
	 parAudioB    <= 23'h000000;
      end else begin
	 //par_sel_lrclk_out  <= par_sel_lrclk;
	 case (par_sel[2:0])
	   3'b000: begin 
	      parAudioA   <= audio1 ;
	      parAudioB   <= audio2 ;
	   end
	   3'b001: begin 
	      parAudioA   <= audio3 ;
	      parAudioB   <= audio4 ;
	   end
	   3'b010: begin 
	      parAudioA   <= audio5 ;
	      parAudioB   <= audio6 ;
	   end
	   3'b011: begin 
	      parAudioA   <= audio7 ;
	      parAudioB   <= audio8 ; 
	   end
	   3'b100: begin 
	      parAudioA   <= audio9 ;
	      parAudioB   <= audio10 ; 
	   end
	   3'b101: begin 
	      parAudioA   <= audio11 ;
	      parAudioB   <= audio12 ;
	   end
	   3'b110: begin 
	      parAudioA   <= audio13 ;
	      parAudioB   <= audio14 ;
	   end
	   3'b111: begin 
	      parAudioA   <= audio15 ;
	      parAudioB   <= audio16 ;
	   end	 
	 endcase // case(par_sel[2:0])
      end // else: !if(reset_n == 0)
   end // always @ (posedge par_clk or negedge reset_n)
   
endmodule // par_sel_1of8

