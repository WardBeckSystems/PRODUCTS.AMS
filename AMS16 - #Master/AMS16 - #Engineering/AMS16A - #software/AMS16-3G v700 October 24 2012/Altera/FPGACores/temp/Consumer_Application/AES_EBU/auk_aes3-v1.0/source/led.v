module led(
			clk,
			led,
			reset_n
			);
input clk;
input reset_n;
output led;
reg led;
reg reset;
reg [23:0] count;
			
			
always @ (posedge clk)
begin
  if (!reset_n)
    count <= 23'h7FFFFF;
  else if (count==0)
	begin
          led <= ~led;
           count <= 23'h3FFFFF;
	end
  else
    count <= count - 1;
end
endmodule
               
             