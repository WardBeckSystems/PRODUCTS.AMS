/*****************************************************/
// 		By: Peter Lo								  //
//		 Desc: 1) Resets Xilinx HD/3GA - SDI core upon// 
//			      reset signal.		  				  //  
//			   2) Also synchronizes the enabling of   //
//				  all clocks to the 16th EAV pulse.  //
//				  This is neccessary to prevent fifo  //
//				  over flow during release of reset.  //
/*****************************************************/

module hd_mux_reset2
  (
		input wire clk,
		input wire reset,
		input wire eav,
		input wire fifo_full,
		output reg reset_out,
		output reg aud_ce_out,
		output reg vid_ce_out,
		output reg vid_samp_ce,
		output reg eav_flag_out,
		output reg fifo_full_flag_out
		
  );
  
  reg eav_flag, fifo_full_flag;
  reg [3:0] reset_delay_counter, eav_counter;
  
  always @(posedge clk or negedge reset or posedge fifo_full_flag) begin
		if ((reset ==1'b0) || (fifo_full_flag ==1'b1)) begin
			reset_out <=1'b0;
			eav_flag <= 1'b0;
			fifo_full_flag <= 1'b0;
			eav_flag_out <= eav_flag;
			
			reset_delay_counter <= 4'b1111; // hd_embed core release of reset and clock enable utputs are	
											// delayed by 16 clocks cycles after reset input is deasserted
			
			aud_ce_out <= 1'b0; // disable all clocks going into xilinx hd embedding core upon reset
			vid_ce_out <= 1'b0; // "
			vid_samp_ce <= 1'b0; // "
			eav_counter <=4'b1111;
			
		end
		else begin
			if (reset_delay_counter > 4'b0000) begin
				reset_delay_counter <= reset_delay_counter - 4'b0001;
				vid_ce_out <= 1'b1; // clear fifos
			end
			else begin
				reset_out <=1'b1;
				
				if ((eav == 1'b1) && (eav_counter > 4'b0000)) begin
					eav_counter <= eav_counter - 4'b0001;
				end
				if (eav_counter == 4'b0000)  begin
					aud_ce_out <= 1'b1; // enable all clocks going into xilinx hd embedding core
					vid_ce_out <= 1'b1; // once first EAV is detected.
					vid_samp_ce <= 1'b1; // "
					eav_flag_out <= 1'b1;
					
					if (fifo_full == 1'b1) begin
						fifo_full_flag <= 1'b1;
						fifo_full_flag_out <= 1'b1;
					end
				end
			
				//eav_flag_out <= eav_flag;
			end	
		end
  end	
  
endmodule