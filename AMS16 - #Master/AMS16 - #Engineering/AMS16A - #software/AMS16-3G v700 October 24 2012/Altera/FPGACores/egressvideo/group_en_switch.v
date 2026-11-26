// By Peter Lo


module group_en_switch
(
	input wire clk,
	input wire [3:0] group_en,
	output reg [3:0] group1_en,
	output reg [3:0] group2_en,
	output reg [3:0] group3_en,
	output reg [3:0] group4_en
	
);

always @(posedge clk)begin
	//group 1 enable
	if (group_en[0] == 1'b1) begin
		group1_en <= 4'b1111;
	end
	else begin
		group1_en <=4'b0000;
	end
	
	// group2 enable
	if (group_en[1] == 1'b1) begin
		group2_en <= 4'b1111;
	end
	else begin
		group2_en <=4'b0000;
	end
	
	// group3 enable
	if (group_en[2] == 1'b1) begin
		group3_en <= 4'b1111;
	end
	else begin
		group3_en <=4'b0000;
	end
	
	// group 4 enable
	if (group_en[3] == 1'b1) begin
		group4_en <= 4'b1111;
	end
	else begin
		group4_en <=4'b0000;
	end
end


endmodule