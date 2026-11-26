
module vc_272_resetsync
  (
		input wire clk,
		input wire hblanking,
		input wire reset_n,
		output reg reset_out
		
  );
  
  always @(posedge clk or negedge reset_n) begin
		if (reset_n ==1'b0) begin
			reset_out <=1'b0;
		end
		else if ((reset_n==1'b1) && (hblanking ==1'b1)) begin
			reset_out <= 1'b1;
		end
		else begin
			//do nothing
		end
	end
  
endmodule