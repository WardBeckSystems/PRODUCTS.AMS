`timescale 1 ns / 100 ps 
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
// File          : $RCSfile: aes_tx_phy_fifo.v,v $
// Last modified : $Date: 2004/12/22 17:06:59 $
// Export tag    : $Name:  $
//--------------------------------------------------------------------------------------------------
//
// reconstruct the AES word
//
//--------------------------------------------------------------------------------------------------

//========================================================================
module aes_tx_phy_fifo (        
  input reset_n,                       // reset                                             
  input aes_clk,                       // transmit clock                                    
  input [3:0]  asb_a,                  // Auxilliary sample bit                             
  input [3:0]  asb_b,                  // Auxilliary sample bit                             
  input [19:0] asw_a,                  // Audio Sample Word                                 
  input [19:0] asw_b,                  // Audio Sample Word                                 
  input vb_a,                          // Validity bit                                      
  input vb_b,                          // Validity bit                                      
  input udb_a,                         // User Data Bit                                     
  input udb_b,                         // User Data Bit                                     
  input csb_a,                         // CS bit from fifo                                  
  input csb_b,                         // CS bit from fifo                                  
  input [191:0]csb_reg_a,              // Channel Satus Bit (local)                         
  input [191:0]csb_reg_b,              // Channel Satus Bit (local)                         
  input local_ctrl,                    // "1" read from fifo "0" read form local ctrl       
  input oe,                            // enable Tx block when data are ready               
  output reg rd_req_a,                 // Read request from the FIFO                        
  output reg rd_req_b,                 // Read request from the FIFO                        
  output reg aes_out,                  // AES output                                        
  output reg Ch_B                      // Channel left or right                             
);

parameter aes_x = 8'b10111000;         //01000111
parameter aes_y = 8'b11011000;         //00100111
parameter aes_z = 8'b11101000;         //00010111

parameter st_aes_preamble_start = 0;
parameter st_aes_preamble       = 1;
parameter st_aes_aux            = 2;
parameter st_aes_audio          = 3;
parameter st_aes_validity_bit   = 4;
parameter st_aes_user_data_bit  = 5;
parameter st_aes_status_bit     = 6;
parameter st_aes_parity         = 7;

reg [3:0] aux_data;
reg [19:0] sub_data;
reg status_bit;
reg validity_bit;
reg user_data_bit;

reg div2clk;
reg [3:0] sm_aes_tx;
reg parity;
reg [7:0]frame_count;
reg [7:0]preamble_pulses;
reg [6:0] nn;
reg [2:0] cnt_crcc_a;                          //count CRCC bits
reg [2:0] cnt_crcc_b;                          //count CRCC bits

reg [7:0]crcc_a;
reg [7:0]crcc_b;
reg [7:0]csb_crcc_a;
reg [7:0]csb_crcc_b;


wire feedback_a;
assign feedback_a = local_ctrl ? (csb_a ^ crcc_a[7])  : csb_reg_a[frame_count] ^ crcc_a[7];

wire feedback_b;
assign feedback_b = local_ctrl ? (csb_b ^ crcc_b[7])  : csb_reg_b[frame_count] ^ crcc_b[7];




always @ (posedge aes_clk or negedge reset_n)
  if (!reset_n) 
    begin
      div2clk <= 0;
      sm_aes_tx <= st_aes_preamble_start;
      parity <= 0;
      aes_out <=0;
      frame_count <= 0;
      Ch_B <= 0;
      preamble_pulses <= aes_z;
      rd_req_a <= 0;
      rd_req_b <= 0;
      sub_data <= 0;
      nn <= 0;
      cnt_crcc_a <= 0;
      cnt_crcc_b <= 0;
      crcc_a <= 8'hFF;
      crcc_b <= 8'hFF;
    end
  else if (!oe)
    begin
      div2clk <= 0;
      sm_aes_tx <= st_aes_preamble_start;
      parity <= 0;
      aes_out <=0;
      frame_count <= 0;
      Ch_B <= 0;
      preamble_pulses <= aes_z;
      sub_data <= 0;
      rd_req_a <= 0;
      rd_req_b <= 0;
      nn <= 0;
      cnt_crcc_a <= 0;
      cnt_crcc_b <= 0;
    end
        
  else
    begin
      div2clk <= ~div2clk;
      rd_req_a <=0;
      rd_req_b <=0;
      aes_out <= aes_out;
      case (sm_aes_tx)
      
      st_aes_preamble_start : 
        begin
          aes_out <= ~aes_out;      
          if (!aes_out)
            begin
              preamble_pulses <= ~preamble_pulses;
            end
          nn <= 1;
          sm_aes_tx <= st_aes_preamble;
          if (~Ch_B)    // 0 => left; 1 => right
            begin
              rd_req_a <= 1;
            end
          else 
            begin
              rd_req_b <= 1;
            end
        end
  
      st_aes_preamble : 
        begin
          aes_out <= preamble_pulses[nn];
          if (nn==7)
            begin
              sm_aes_tx <= st_aes_aux;
              parity <= 0;
              nn <= 0;
              if (~Ch_B)    // 0 => left; 1 => right
                begin 
                  aux_data <= asb_a;
                  sub_data <= asw_a;
                  validity_bit <= vb_a;
                  user_data_bit <= udb_a;
                  crcc_a[0] <= feedback_a;
                  crcc_a[1] <= crcc_a[0];
                  crcc_a[2] <= crcc_a[1] ^ feedback_a;
                  crcc_a[3] <= crcc_a[2] ^ feedback_a;
                  crcc_a[4] <= crcc_a[3] ^ feedback_a;
                  crcc_a[5] <= crcc_a[4];
                  crcc_a[6] <= crcc_a[5];
                  crcc_a[7] <= crcc_a[6];

                  if(frame_count == 184)
                    begin
                      csb_crcc_a <= crcc_a;
                      status_bit <= crcc_a[7];
                      cnt_crcc_a <= 3'd6;
                    end
                  else if(frame_count > 184)
                    begin
                      if (cnt_crcc_a >= 0)
                        begin
                          status_bit <= csb_crcc_a[cnt_crcc_a];
                          cnt_crcc_a <= cnt_crcc_a - 1;
                        end
                    end
                  else
                    begin
                      if(~local_ctrl)
                        status_bit <= csb_reg_a[frame_count];
                      else status_bit <= csb_a;
                    end
                end           
              else 
                begin
                  aux_data <= asb_b;
                  sub_data <= asw_b;
                  validity_bit <= vb_b;
                  user_data_bit <= udb_b;
                  crcc_b[0] <= feedback_b;
                  crcc_b[1] <= crcc_b[0];
                  crcc_b[2] <= crcc_b[1] ^ feedback_b;
                  crcc_b[3] <= crcc_b[2] ^ feedback_b;
                  crcc_b[4] <= crcc_b[3] ^ feedback_b;
                  crcc_b[5] <= crcc_b[4];
                  crcc_b[6] <= crcc_b[5];
                  crcc_b[7] <= crcc_b[6];
                  if(frame_count == 184)
                    begin
                      csb_crcc_b <= crcc_b;
                      status_bit <= crcc_b[7];
                      cnt_crcc_b <= 6;
                    end
                  else if(frame_count > 184)
                    begin
                      if (cnt_crcc_b >=0 )
                        begin
                          status_bit <= csb_crcc_b[cnt_crcc_b];
                          cnt_crcc_b <= cnt_crcc_b - 1;
                        end
                    end
                  else
                    begin
                      if(~local_ctrl)
                        status_bit <= csb_reg_b[frame_count];
                      else status_bit <= csb_b;
                    end
                end
            end
          else
            begin
             nn <= nn + 1;
             sm_aes_tx <= st_aes_preamble;
            end
        end
      
      st_aes_aux :
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (aux_data[nn])
                begin
                  aes_out <= ~aes_out;
                end
              parity <= parity ^ aux_data[nn];
              if (nn==3)
                begin
                  sm_aes_tx <= st_aes_audio;
                  nn <= 0;
                end 
              else
                begin
                  nn <= nn + 1;
                  sm_aes_tx <= st_aes_aux;
                end
            end
        end
        
      st_aes_audio :
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (sub_data[nn])
                begin
                  aes_out <= ~aes_out;
                end
              parity <= parity ^ sub_data[nn];
              if (nn==19)
                begin
                  sm_aes_tx <= st_aes_validity_bit;
                end 
              else
                begin
                  nn <= nn + 1;
                  sm_aes_tx <= st_aes_audio;
                end
            end
        end
        
      st_aes_validity_bit:
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (validity_bit)
                begin
                  aes_out <= ~aes_out;
                end
              parity <= parity ^ validity_bit;
              sm_aes_tx <= st_aes_user_data_bit;
              nn <= 0;
            end
        end
      
      
      st_aes_user_data_bit:
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (user_data_bit)
                begin
                  aes_out <= ~aes_out;
                end
              parity <= parity ^ user_data_bit;
              sm_aes_tx <= st_aes_status_bit;
              nn <= 0;
            end
        end
  
      st_aes_status_bit:
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (status_bit)
                begin
                  aes_out <= ~aes_out;
                end
              parity <= parity ^ status_bit;
              sm_aes_tx <= st_aes_parity;
              nn <= 0;
            end
        end
      
        
      st_aes_parity :
        begin
          if (~div2clk)
            begin
              aes_out <= ~aes_out;
            end
          else
            begin
              if (parity)
                begin
                  aes_out <= ~aes_out;
                end
              sm_aes_tx <= st_aes_preamble_start; 
            
              // Set up for next subframe
              if (~Ch_B)
                begin
                  Ch_B <= 1;
                  preamble_pulses <= aes_y;
                end
              else
                begin
                  Ch_B <= 0;
                  if (frame_count==191)   
                    begin
                      frame_count <= 0;
                      preamble_pulses <= aes_z;
                      crcc_a <= 8'hFF;
                      crcc_b <= 8'hFF;
                      cnt_crcc_a <=0;
                      cnt_crcc_b <=0;
                    end
                  else
                    begin
                      preamble_pulses <= aes_x;
                      frame_count <= frame_count +1;
                    end
                end
            end
        end
      
        endcase
    
    end

endmodule