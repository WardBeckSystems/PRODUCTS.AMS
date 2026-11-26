/*****************************************************/
// 		By: Peter Lo								  //
//		 Desc: 1) Resets Xilinx HD/3GA - SDI core upon// 
//			      reset signal and fifo_full.		  //  
//			   2) Also synchronizes the start of the  //
//				  LRCLK (aud_valid) to the EAV pulse. //
//				  This is neccessary to prevent fifo  //
//				  over flow during release of reset.  //
/*****************************************************/

module hd_mux_reset
  (
		input wire clk,
		input wire fifo_full,
		input wire reset,
		input wire lrclk,
		input wire eav,
		output reg reset_out,
		output reg lrclk_out,
		output reg eav_flag_out
		
  );
  
  reg eav_flag;
  reg [3:0] reset_delay_counter;
  
  always @(posedge clk or posedge reset) begin
		if (reset ==1'b1) begin
			reset_out <=1'b1;
			lrclk_out <= 1'b0;
			eav_flag <= 1'b0;
			eav_flag_out <= eav_flag;
			reset_delay_counter <= 4'b1111;
		end
		else if ( fifo_full ==1'b1) begin
			reset_out <= 1'b1;
			lrclk_out <= 1'b0;
			eav_flag <= 1'b0;
			reset_delay_counter <= 4'b1111;
			eav_flag_out <= eav_flag;
		end
		else begin
			if (reset_delay_counter > 4'b0000) begin
				reset_delay_counter <= reset_delay_counter - 4'b0001;
			end
			else begin
				reset_out <=1'b0;
			end
			
			if (eav == 1'b1) begin
				eav_flag <=1'b1;
			end
			
			if (eav_flag ==1'b1) begin
				lrclk_out <= lrclk;
			end
			eav_flag_out <= eav_flag;
			
		end
  end	
  
endmodule