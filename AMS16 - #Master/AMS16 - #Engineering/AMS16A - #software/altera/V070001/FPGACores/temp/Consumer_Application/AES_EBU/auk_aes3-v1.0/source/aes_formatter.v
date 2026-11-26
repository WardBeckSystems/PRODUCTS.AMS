//--------------------------------------------------------------------------------------------------
// (c)2003 Altera Corporation. All rights reserved.
//
// Altera products are protected under numerous U.S. and foreign patents,
// maskwork rights, copyrights and other intellectual property laws.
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
// File          : $RCSfile: aes_formatter.v,v $
// Last modified : $Date: 2004/12/22 17:06:57 $
// Export tag    : $Name:  $
//--------------------------------------------------------------------------------------------------
//
// This module reads data from the gxb_rxsample and format the data
//
//--------------------------------------------------------------------------------------------------


module aes_formatter(
              clk,
              reset_n,
              data_in,                      // Data from gxb_rxsample
              data_valid,
              asb_a,                        // Auxilliary sample bit 
              asb_b,                        // Auxilliary sample bit
              asw_a,                        // Audio Sample Word
              asw_b,                        // Audio Sample Word
              vb_a,                         // Validity bit
              vb_b,                         // Validity bit
              udb_a,                        // User Data Bit
              udb_b,                        // User Data Bit
              csb_a,                        // Channel Satus Bit
              csb_b,                        // Channel Satus Bit
              pb_a,                         // Parity Bit
              pb_b,                         // Parity Bit
              fifo_level,
              oe,
              //status_block_valid,         //192 status block register is updated
              reset_fifo,
              wrreq_sig_a,                  // Write request for the FIFO
              wrreq_sig_b                   // Write request for the FIFO
              //channel_left,               // compacted data to be stored in FIFO
              //channel_right               // compacted data to be stored in FIFO
             );
  
input clk;
input reset_n;
input  [7:0] data_in;                // Data from gxb_rxsample
input data_valid;
input [3:0] fifo_level;

output [3:0] asb_a;                  // Auxilliary sample bit 
output [3:0] asb_b;                  // Auxilliary sample bit
output [19:0] asw_a;                 // Audio Sample Word
output [19:0] asw_b;                 // Audio Sample Word
output vb_a;                         // Validity bit
output vb_b;                         // Validity bit
output udb_a;                        // User Data Bit
output udb_b;                        // User Data Bit
output csb_a;                        // Channel Satus Bit
output csb_b;                        // Channel Satus Bit
output pb_a;                         // Parity Bit
output pb_b;                         // Parity Bit
output wrreq_sig_a;                  // Data ready for FIFO
output wrreq_sig_b;                  // Data ready for FIFO
output oe;
output reset_fifo;
//output [27:0]channel_left;
//output [27:0]channel_right;

wire [3:0] asb_a; 
wire [3:0] asb_b; 
wire [19:0] asw_a;  
wire [19:0] asw_b;  
wire vb_a;  
wire vb_b;    
wire udb_a;   
wire udb_b;   
wire csb_a;   
wire csb_b;   
wire pb_a;    
wire pb_b;    




parameter aes_x = 8'b10111000; //01000111
parameter aes_y = 8'b11011000; //00100111
parameter aes_z = 8'b11101000; //00010111


integer cnt;
parameter IDLE    = 3'b000;
parameter STATUS_X  = 3'b001;
parameter STATUS_Y  = 3'b010;
parameter STATUS_Z  = 3'b011;
parameter START     = 3'b100;

reg [2:0] STATE;
reg [27:0] channel_left;      // Also called channel 1 or channel A
reg [27:0] channel_right;     // Also called channel 2 or channel B
reg wrreq_sig_a;
reg wrreq_sig_b;
reg block_start;
reg status_block;
reg oe;
reg reset_fifo;
//reg status_block_valid;
reg parity_check;


assign asb_a = channel_left[3:0];
assign asw_a = channel_left[23:4];
assign vb_a = channel_left[24];
assign udb_a = channel_left[25];
assign csb_a = channel_left[26];
assign pb_a = channel_left[27];

assign asb_b = channel_right[3:0];
assign asw_b = channel_right[23:4];
assign vb_b = channel_right[24];
assign udb_b = channel_right[25];
assign csb_b = channel_right[26];
assign pb_b = channel_right[27];

always @ (posedge clk or negedge reset_n)
  if (! reset_n)
   begin
     channel_left <=0;
       channel_right <=0;
       cnt <= 0;
       oe <= 0;
       reset_fifo <=1'b1;
       parity_check <=0;
       STATE <= START;
     end
  else 
   begin
     STATE <= STATE;
     wrreq_sig_a <= 0;
     wrreq_sig_b <= 0;
     block_start <= 0;
              
    case (STATE)
    
    START:
        begin
          if (data_valid)
            begin
              cnt <= 0;
              reset_fifo <= 1'b1;
              oe <= 0;
              if(data_in == aes_z || data_in == ~aes_z)
                begin
                  STATE <= STATUS_Z;
                end
            end
          else
            begin
              STATE <= START;
              channel_left <=0;
              channel_right <=0;
              cnt <= 0;
              oe <=0;
            end
        end
    IDLE:
        begin
          if (data_valid)
            begin
              cnt <= 0;
              if(data_in == aes_z || data_in == ~aes_z)
                begin
                  parity_check <= (^ channel_right[26:0]) ~^ channel_right[27];           //calculate parity and compare it with received parity
                  wrreq_sig_b <= 1;                     
                  STATE <= STATUS_Z;
                  //status_block_valid <= 1;
                end
              else if (data_in == aes_y || data_in == ~aes_y)
                begin
                  //preamble_Y writing previous value from preamble Z 
                  parity_check <= (^channel_left[26:0]) ~^ channel_left[27];          
                  wrreq_sig_a <= 1;
                  STATE <= STATUS_Y;
                end
              else if (data_in == aes_x || data_in == ~aes_x)     
                begin
                //preamble_X 
                parity_check <= (^channel_right[26:0]) ~^ channel_right[27];  
                wrreq_sig_b <= 1;
                STATE <= STATUS_X;
                end
              else
                begin
                STATE <= START;     //only occurs when AES INPUT is unplugged
              end
            end
          else
            begin
              STATE <= IDLE;
            end
        end       
            
    STATUS_Z: // Decode channel status 24 x 8 bit register
        begin
          if (data_valid)
            begin
              if (cnt < 6)
                begin
                  channel_left <= {data_in[7] ^ data_in[6], data_in[5] ^ data_in[4], data_in[3] ^ data_in[2], data_in[1] ^ data_in[0], channel_left[27:4]};
                  cnt <= cnt + 1;
                end
              else
                begin
                  channel_left <= {data_in[7] ^ data_in[6], data_in[5] ^ data_in[4], data_in[3] ^ data_in[2], data_in[1] ^ data_in[0], channel_left[27:4]};
                  STATE <= IDLE;
                  block_start <= 1;               //new audio block (192 frames)
                  reset_fifo <= 1'b0;
                  parity_check <= 0;
                end
            end
        end
            
    STATUS_Y: // Decode channel B channel right
        begin
          if (data_valid)
            begin
              if (cnt < 6)        // Professional Channel Status register block (24 register of 8 bit = 192)
                begin
                  channel_right <= {data_in[7] ^ data_in[6],data_in[5] ^ data_in[4],data_in[3] ^ data_in[2],data_in[1] ^ data_in[0],channel_right[27:4]};
                  cnt <= cnt + 1;
                end
              else
                begin
                  channel_right <= {data_in[7] ^ data_in[6],data_in[5] ^ data_in[4],data_in[3] ^ data_in[2],data_in[1] ^ data_in[0],channel_right[27:4]};
                  STATE <= IDLE;
                  parity_check <=0;
                  if (fifo_level[3])
                    begin
                      oe <= 1;
                    end
                  else oe <= oe;
                end
            end
        end

    STATUS_X: // Decode channel A channel left
        begin
          if (data_valid)
            begin
              if (cnt < 6)        
                begin
                  channel_left <= {data_in[7] ^ data_in[6], data_in[5] ^ data_in[4], data_in[3] ^ data_in[2], data_in[1] ^ data_in[0], channel_left[27:4]};
                  cnt <= cnt + 1;
                end
              else
                begin
                  channel_left <= {data_in[7] ^ data_in[6], data_in[5] ^ data_in[4], data_in[3] ^ data_in[2], data_in[1] ^ data_in[0], channel_left[27:4]};
                  STATE <= IDLE;
                  parity_check <=0;
                end
            end
        end
       
    endcase
    end
    

    
endmodule   
      
