module aes_word_aligner (
  rst,
  clk,
  din,
  din_valid,
  dout,
  dout_valid
  );

input rst;
input clk;
input[7:0] din;
input din_valid;
output [7:0] dout;
output  dout_valid;

parameter the_kcode = 8'b00010111;

reg [15:0] compare_reg;
always @(posedge clk or posedge rst)
  if (rst) compare_reg <= 0;
  else
    begin
      if (din_valid)
        compare_reg <= {din[7:0], compare_reg[15:8]};
    end

reg [7:0] match1;
reg [7:0] match2;
always @ (posedge clk )
if (din_valid)
  begin
    match1[0] <= ((compare_reg[7:0])==the_kcode);
    match1[1] <= ((compare_reg[8:1])==the_kcode);
    match1[2] <= ((compare_reg[9:2])==the_kcode);
    match1[3] <= ((compare_reg[10:3])==the_kcode);
    match1[4] <= ((compare_reg[11:4])==the_kcode);
    match1[5] <= ((compare_reg[12:5])==the_kcode);
    match1[6] <= ((compare_reg[13:6])==the_kcode);
    match1[7] <= ((compare_reg[14:7])==the_kcode);
  
    match2[0] <= ((compare_reg[7:0])==~the_kcode);
    match2[1] <= ((compare_reg[8:1])==~the_kcode);
    match2[2] <= ((compare_reg[9:2])==~the_kcode);
    match2[3] <= ((compare_reg[10:3])==~the_kcode);
    match2[4] <= ((compare_reg[11:4])==~the_kcode);
    match2[5] <= ((compare_reg[12:5])==~the_kcode);
    match2[6] <= ((compare_reg[13:6])==~the_kcode);
    match2[7] <= ((compare_reg[14:7])==~the_kcode);
  end
  
wire [7:0] match = match1 | match2;

reg [2:0] match_pos;
always @ (posedge clk)
begin
  casez (match)
    8'b???????1 : match_pos <= 0;
    8'b??????1? : match_pos <= 1;
    8'b?????1?? : match_pos <= 2;
    8'b????1??? : match_pos <= 3;
    8'b???1???? : match_pos <= 4;
    8'b??1????? : match_pos <= 5;
    8'b?1?????? : match_pos <= 6;
    8'b1??????? : match_pos <= 7;
    
  endcase
end

reg [15:0] shifted;
reg [7:0] dout;
reg dout_valid;
always @ (posedge clk)
begin
  if (din_valid) begin
    shifted = compare_reg;
    if (match_pos[2]) shifted = shifted >> 4;
    if (match_pos[1]) shifted = shifted >> 2;
    if (match_pos[0]) shifted = shifted >> 1;
    dout <= shifted[7:0];
    dout_valid <= 1'b1;
  end
  else
    dout_valid <= 1'b0;
end

endmodule
