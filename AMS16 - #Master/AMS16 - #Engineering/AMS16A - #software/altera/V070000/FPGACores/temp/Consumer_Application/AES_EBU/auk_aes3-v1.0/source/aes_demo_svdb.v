//------------------------------------------------------------------------------------------------------------------------------------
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
//------------------------------------------------------------------------------------------------------------------------------------
// File          : $RCSfile: aes_demo_svdb.v,v $
// Last modified : $Date: 2005/01/17 10:59:54 $
// Export tag    : $Name:  $
//------------------------------------------------------------------------------------------------------------------------------------
//
//                              Top level for the AES3/EBU interface for SVDB
//
//----------------------------------------------------------------------------------------------------------------------------------//
//                                           LED CONFIGURATION  SVDB                                                                //
//  LED0 (D6)      LED1(D7)        LED2(D8)        LED3(D9)          LED4(D10)        LED5(D11)            LED6(D12)      LED7(D13) //
// vcxo locked   PLL_RX locked   PLL_TX_locked   FIFO read full   FIFO read empty  FIFO write full..  FIFO write empty     flashing //
//    "ON"          "OFF"           "OFF"           "ON"                "ON"           "ON"                 "ON"           "ON/OFF" //
//----------------------------------------------------------------------------------------------------------------------------------//

module aes_demo_svdb(
            clk_in,
            reset_n,
            aes_in,
            aes_out,
            clk_rx,
            rxclk_out,                       //extracted clock from rxsample
            mk2069_rv,
            mk2069_clrn,
            mk2069_fv,
            mk2069_sv,
            mk2069_ld,
            ics660_sel,
            ddr_clk_fb_in,
            ddr_clk_fb_out,
            vcxo_out,
            pll_locked,
            led
        );

input clk_in;
input vcxo_out;                             //recovered clock after vcxo
input reset_n;
input aes_in;
input ddr_clk_fb_in;




output ddr_clk_fb_out;
output aes_out;
output clk_rx;  
//output clk_tx;                           // to sync the scope

output mk2069_clrn;
output [11:0]mk2069_rv;
output [11:0]mk2069_fv;
output [1:0]mk2069_sv;
input mk2069_ld;
output rxclk_out;
output [3:0]ics660_sel;
output pll_locked;
output [7:0] led;


wire [13:0] address_sig;                   // RAM Addresses 
wire clk_in;
wire reset_n;
wire aes_clk_out;

wire [19:0] asw_a;                        // Audio content
wire [3:0] asb_a;
wire vb_a;
wire udb_a;
wire csb_a;

wire [19:0] asw_b;
wire [3:0] asb_b;
wire vb_b;
wire udb_b;
wire csb_b;
wire aes_bit_data;


wire sample_error;
wire clock_formater;
wire [7:0]dout;
wire dout_valid;
wire [7:0]dout_align;
wire dout_valid_align;

wire [26:0] q_a;
wire [26:0] q_b;

wire [26:0]audio_a;
wire [26:0]audio_b;
wire [27:0] channel_left;
wire [27:0] channel_right;

wire [11:0]mk2069_rv;
wire [11:0]mk2069_fv;
wire [1:0]mk2069_sv;
wire ld_led;
wire mk2069_ld;

wire oe;
wire wreq_sig_a;
wire wreq_sig_b;
wire rd_req_a;
wire rd_req_b;
wire Ch_B;
wire clk_formater;
wire locked_sig;
wire [3:0]wrusedw;
wire clk_tx;

wire pll_lock1;
wire pll_lock2;
wire pll_lock;

assign pll_lock = led[1] & led[2];
//SVDB constraint to allow the use of an enhanced PLL
assign ddr_clk_fb_out = vcxo_out;

//Connect clk_tx to the rxclk_out directly bypassing the VCXO and the second PLL
//assign clk_tx = rxclk_out;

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
  .local_ctrl(1'b1),                           // "1" read from fifo "0" read form local ctrl       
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
  .rdfull ( led[3] ),
  .rdempty ( led[4] ),
  .rdusedw (  ),
  .wrfull ( led[5] ),
  .wrempty ( led[6] ),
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

// Signal controlling the dividing ratios of the VCXO
aes_vcxo_control inst_vcxo_control(
   .clk(clk_rx),
   .reset_n(system_reset),
   .ld_led(led[0]), 
   .mk2069_clrn(mk2069_clrn),                                                 
   .mk2069_rv(mk2069_rv),
   .mk2069_fv(mk2069_fv),
   .mk2069_ld(mk2069_ld),                        //  Lock output drives the LED[0]
   .mk2069_sv(mk2069_sv),
   .ics660_sel(ics660_sel)
  );

led inst_led (                                   // Make an LED flash to make sure clk_tx is present
  .clk(clk_tx),
  .reset_n(system_reset),
  .led(led[7])                                   // LED D13 on the SVDB should be flashing
  );
  

aes_pll aes_pll_inst (
  .inclk0 ( clk_in ),                            // Input clock 27 MHz
  .areset ( ~reset_n ),
  .pllena ( 1 ),
  .c0 ( clk_rx ),                                // PLL lock 5 time oversample 30.72 Mhz
  .c1 (  ),                                      // AES tx 6.144 MHz
  .locked (led[1] )
  //.e0 (  )                                     // Monitor PLL output
  );

 
pll_tx pll_tx_inst (
  .inclk0 (ddr_clk_fb_in),            //ddr_clk_fb_in clk_in
  .areset(~reset_n),
  .c0 (clk_tx),
  .locked (led[2])
  //.e0 (  )                          // Monitor PLL output
  );

  
aes_reset inst_reset(
  .reset_n(reset_n),
  .pll_lock(pll_lock),
  .system_reset(system_reset)
  );
  

endmodule