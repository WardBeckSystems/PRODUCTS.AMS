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
// File          : $RCSfile: aes_channel_status_block.v,v $
// Last modified : $Date: 2004/12/22 17:06:56 $
// Export tag    : $Name:  $
//--------------------------------------------------------------------------------------------------
//
// reconstruct the channel status block after 192 frames
//
//--------------------------------------------------------------------------------------------------




module aes_channel_status_block(
                            input clk,
                            input rst,
                            input cs_bit_a_valid,
                            input cs_bit_b_valid,
                            input cs_bit_a,
                            input cs_bit_b,
                            output reg [191:0] channel_block_a,
                            output reg [191:0] channel_block_b,
                            output reg cs_reg_a_valid,
                            output reg cs_reg_b_valid,
                            output reg crcc_flag_a,
                            output reg crcc_flag_b
                            
                            );
                            

reg [7:0] crcc_a;
reg [7:0] crcc_b;
reg [6:0] cnt_a;
reg [6:0] cnt_b;

wire feedback_a;
assign feedback_a = cs_bit_a ^ crcc_a[7];

wire feedback_b;
assign feedback_b = cs_bit_b ^ crcc_b[7];

always @ (posedge clk or posedge rst)
  if(rst)
    begin
      channel_block_a <= 0;
      cs_reg_a_valid <= 0;
      channel_block_b <= 0;
      cs_reg_b_valid <= 0;
      cnt_a <= 0;
      cnt_b <= 0;
      crcc_a <= 8'hFF;
      crcc_b <= 8'hFF;
      crcc_flag_a <= 0;
      crcc_flag_b <= 0;

     end
  else if (cs_bit_a_valid)
    begin
      channel_block_a <= {cs_bit_a,channel_block_a[191:1]};
      
      if (cnt_a == 191)
        begin
          cs_reg_a_valid <= 1;
          cnt_a <= 0;
          crcc_a <= 8'hFF; 
          if (crcc_a == 0) 
            crcc_flag_a <= 1;
          else 
            crcc_flag_a <= 0;
        end
      else
        begin
          cs_reg_a_valid <= 0;
          cnt_a <= cnt_a + 1;
          cs_reg_a_valid <= 0;
          crcc_a[0] <= feedback_a;
          crcc_a[1] <= crcc_a[0];
          crcc_a[2] <= crcc_a[1] ^ feedback_a;
          crcc_a[3] <= crcc_a[2] ^ feedback_a;
          crcc_a[4] <= crcc_a[3] ^ feedback_a;
          crcc_a[5] <= crcc_a[4];
          crcc_a[6] <= crcc_a[5];
          crcc_a[7] <= crcc_a[6];
        end
    end
   else if (cs_bit_b_valid)
    begin
      channel_block_b <= {cs_bit_b,channel_block_b[191:1]};
      if (cnt_b == 191)
        begin
          cs_reg_b_valid <= 1;
          if (crcc_b == 0)
            crcc_flag_b <= 1;
          else
            crcc_flag_b <= 0;
          cnt_b <= 0;
          crcc_a <= 8'hFF; 
        end
      else
        begin
          cnt_b <= cnt_b + 1;
          cs_reg_b_valid <= 0;
          crcc_b[0] <= feedback_b;
          crcc_b[1] <= crcc_b[0];
          crcc_b[2] <= crcc_b[1] ^ feedback_b;
          crcc_b[3] <= crcc_b[2] ^ feedback_b;
          crcc_b[4] <= crcc_b[3] ^ feedback_b;
          crcc_b[5] <= crcc_b[4];
          crcc_b[6] <= crcc_b[5];
          crcc_b[7] <= crcc_b[6];
        end
    end



endmodule           
      