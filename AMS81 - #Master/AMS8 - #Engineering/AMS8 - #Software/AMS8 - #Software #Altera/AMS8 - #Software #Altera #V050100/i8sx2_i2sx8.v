module i8sx2_i2sx8 
(	
	input wire			input_mclk, 			//12.288 MHz input clock
	input wire 			input_fsync,			//48 KHz input fsync
	input wire			input_data1,			//i8s input streams
	input wire			input_data2,			//i8s input streams

	input wire 			output_sclk,			//3.072 MHz output clock
	input wire 			output_lrclk,			//48 KHz output fsync
	
	output reg			i2s_1_out,				//i2s output streams
	output reg			i2s_2_out,				//i2s output streams
	output reg			i2s_3_out,				//i2s output streams
	output reg			i2s_4_out,				//i2s output streams

	output reg			i2s_5_out,				//i2s output streams
	output reg			i2s_6_out,				//i2s output streams
	output reg			i2s_7_out,				//i2s output streams
	output reg			i2s_8_out				//i2s output streams
);

	reg [255:0] 	input_i8s1_reg;			//Serial input registers
	reg [255:0] 	input_i8s2_reg;			//Serial input registers
	reg [255:0] 	input_i8s1_buffer;		//Serial input buffers
	reg [255:0] 	input_i8s2_buffer;		//Serial input buffers
	
	reg [63:0] 		output_i2s1_reg;			//Serial output buffers
	reg [63:0] 		output_i2s2_reg;			//Serial output buffers
	reg [63:0] 		output_i2s3_reg;			//Serial output buffers
	reg [63:0] 		output_i2s4_reg;			//Serial output buffers

	reg [63:0] 		output_i2s5_reg;			//Serial output buffers
	reg [63:0] 		output_i2s6_reg;			//Serial output buffers
	reg [63:0] 		output_i2s7_reg;			//Serial output buffers
	reg [63:0] 		output_i2s8_reg;			//Serial output buffers

	wire				input_fsync_oneshot;		//1 input_mclk period wide, synced to input_fsync				
	wire				output_lrclk_oneshot;	//1 output_sclk period wide, synced to output_lrclk
	

	//Input shift registers. record every bit.
	always @(posedge input_mclk)
	begin
		input_i8s1_reg[255:1] <= input_i8s1_reg[254:0];
		input_i8s1_reg[0] <= input_data1;

		input_i8s2_reg[255:1] <= input_i8s2_reg[254:0];
		input_i8s2_reg[0] <= input_data2;
	end

	//Input buffer. every sample period copy 256 bits until next sample
	always @(posedge input_mclk)
		if (input_fsync_oneshot)
		begin
			input_i8s1_buffer[255:0] <= input_i8s1_reg[255:0];		
			input_i8s2_buffer[255:0] <= input_i8s2_reg[255:0];		
		end
		
	//load pulse for input buffer, synced to input_fsync, 1 input_mclk period wide
	sync_one_shot sos_input_fsync
	(
		.clk_in(input_mclk),
		.pulse_in(input_fsync),
		.pulse_out(input_fsync_oneshot)
	);

	//output shift registers
	always @(negedge output_sclk)
	begin
		if (output_lrclk_oneshot) //New Sample
		begin
			output_i2s1_reg[63:0] <= input_i8s1_buffer[255:192];
			output_i2s2_reg[63:0] <= input_i8s1_buffer[191:128];
			output_i2s3_reg[63:0] <= input_i8s1_buffer[127:64];
			output_i2s4_reg[63:0] <= input_i8s1_buffer[63:0];
			
			output_i2s5_reg[63:0] <= input_i8s2_buffer[255:192];
			output_i2s6_reg[63:0] <= input_i8s2_buffer[191:128];
			output_i2s7_reg[63:0] <= input_i8s2_buffer[127:64];
			output_i2s8_reg[63:0] <= input_i8s2_buffer[63:0];
		end
		else //Shift Out
		begin
			output_i2s1_reg[63:1] <= output_i2s1_reg[62:0];
			output_i2s2_reg[63:1] <= output_i2s2_reg[62:0];
			output_i2s3_reg[63:1] <= output_i2s3_reg[62:0];
			output_i2s4_reg[63:1] <= output_i2s4_reg[62:0];
			
			output_i2s5_reg[63:1] <= output_i2s5_reg[62:0];
			output_i2s6_reg[63:1] <= output_i2s6_reg[62:0];
			output_i2s7_reg[63:1] <= output_i2s7_reg[62:0];
			output_i2s8_reg[63:1] <= output_i2s8_reg[62:0];
		end		
	end
	
	//load pulse for output buffer, synced to output_lrclk, 1 output_sclk period wide
	sync_one_shot sos_output_lrclk
	(
		.clk_in(~output_sclk),
		.pulse_in(~output_lrclk),
		.pulse_out(output_lrclk_oneshot)
	);

	//assign outputs
	assign i2s_1_out = output_i2s1_reg[63];
	assign i2s_2_out = output_i2s2_reg[63];
	assign i2s_3_out = output_i2s3_reg[63];
	assign i2s_4_out = output_i2s4_reg[63];
	assign i2s_5_out = output_i2s5_reg[63];
	assign i2s_6_out = output_i2s6_reg[63];
	assign i2s_7_out = output_i2s7_reg[63];
	assign i2s_8_out = output_i2s8_reg[63];

endmodule
