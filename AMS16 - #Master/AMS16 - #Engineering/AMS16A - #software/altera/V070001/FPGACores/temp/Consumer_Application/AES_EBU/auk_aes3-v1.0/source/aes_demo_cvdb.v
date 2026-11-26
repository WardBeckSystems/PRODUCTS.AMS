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
// File          : $RCSfile: aes_demo_cvdb.v,v $
// Last modified : $Date: 2005/01/17 10:49:28 $
// Export tag    : $Name:  $
//--------------------------------------------------------------------------------------------------
//
// Top level for the AES3/EBU interface
//
//--------------------------------------------------------------------------------------------------



module aes_demo_cvdb(
                      input clk_in,
                      input reset_n,
                      input aes_in,
                      output aes_out,
                      output [7:0] led
                    );


wire [27:0] q_a;
wire [27:0] q_b;
wire [27:0] channel_left;
wire [27:0] channel_right;
wire ld_led;
wire oe;
wire wreq_sig_a;
wire wreq_sig_b;
wire rd_req_a;
wire rd_req_b;
wire Ch_B;
wire [3:0]wrusedw;
wire reset_fifo;
wire rxclk_out;
wire clk_tx;
wire clk_rx;
wire pll_locked;

assign clk_tx = rxclk_out;                       // Clock for AES TX is directly derived from the data recovery block 

reg oe_s1;
reg oe_s2;
always @ (posedge clk_tx)                        // connect OE to the TX clk domain via two register to avoid metastability issue
  begin
    oe_s1 <= oe;
    oe_s2 <= oe_s1;
  end

aes_receiver inst_aes_receiver(
  .clk_rx(clk_rx),                               // 5 oversample x (48KHz x 2 channel x 32 bits)
  .reset_n(system_reset),                        // Reset
  .aes_in(aes_in),                               // AES signal in  
  .rxclk_out(rxclk_out),                         // Recovered clock output
  .channel_left(channel_left),
  .channel_right(channel_right),
  .wrusedw(wrusedw),
  .oe(oe),
  .reset_fifo(reset_fifo),
  .wreq_sig_a(wreq_sig_a),
  .wreq_sig_b(wreq_sig_b)
  );

aes_tx_phy_fifo utx2(           
  .reset_n(system_reset),                        // reset                                         
  .aes_clk(clk_tx),                              // transmit clock                                
  .asb_a(q_a[3:0]),                              // Auxilliary sample bit                         
  .asb_b(q_b[3:0]),                              // Auxilliary sample bit                         
  .asw_a(q_a[23:4]),                             // Audio Sample Word                             
  .asw_b(q_b[23:4]),                             // Audio Sample Word                             
  .vb_a(q_a[24]),                                // Validity bit                                  
  .vb_b(q_b[24]),                                // Validity bit                                  
  .udb_a(q_a[25]),                               // User Data Bit                                 
  .udb_b(q_b[25]),                               // User Data Bit                                 
  .csb_a(q_a[26]),                               // CS bit from fifo                              
  .csb_b(q_b[26]),                               // CS bit from fifo                              
  .csb_reg_a(),                                  // Channel Satus Bit (local)                     
  .csb_reg_b(),                                  // Channel Satus Bit (local)                     
  .local_ctrl(1'b1),                             // "1" read from fifo "0" read form local ctrl   
  .oe(oe_s2),                                       // enable Tx block when data are ready           
  .rd_req_a(rd_req_a),                           // Read request from the FIFO                    
  .rd_req_b(rd_req_b),                           // Read request from the FIFO                    
  .aes_out(aes_out),                             // AES output                                    
  .Ch_B(Ch_B)                                    // Channel left or right                         
  );

fifo  fifo_inst1 (
  .data ( channel_left ),
  .wrreq ( wreq_sig_a ),
  .rdreq ( rd_req_a ),
  .rdclk ( clk_tx ),
  .wrclk ( clk_rx ),
  .aclr ( reset_fifo ),
  .rdfull (led[1]),
  .rdempty (led[2]),
  .rdusedw (),
  .wrfull (led[3]),
  .wrempty (),
  .wrusedw (wrusedw ),
  .q ( q_a )
  );
  

fifo  fifo_inst2 (
  .data ( channel_right ),
  .wrreq ( wreq_sig_b ),
  .rdreq ( rd_req_b ),
  .rdclk ( clk_tx ),
  .wrclk ( clk_rx ),
  .aclr ( reset_fifo ),
  .rdfull (  ),
  .rdempty (  ),
  .rdusedw (  ),
  .wrfull (  ),
  .wrempty ( ),
  .wrusedw (  ),
  .q ( q_b )
  );

led inst_led (
  .clk(clk_tx),
  .reset_n(system_reset),
  .led(led[0])
  );
  

cyclone_aes_pll inst_cyclone_aes_pll( 
  .inclk0 ( clk_in ),                            // Input clock 27 MHz
  .areset ( ~reset_n ),
  .pllena (1'b1),
  .c0 ( clk_rx ),                                // PLL lock 5 time oversample 30.72 Mhz
  .locked ( pll_lock )
  //.e0 (  )                                     // Monitor PLL output
  );
  
aes_reset inst_reset(
  .reset_n(reset_n),
  .pll_lock(pll_lock),
  .system_reset(system_reset)
  );
  

endmodule