module aes_tx_svdb(
                   input clk_in,
                   input reset_n,
                   output aes_out,
                   output led
                   );

                   
wire [19:0] audio_left;
wire [19:0] audio_right;


ramp inst_ramp(
  .clk(clk_tx),
  .audio_a (audio_left),
  .audio_b (audio_right),
  .reset_n (system_reset),
  .rd_req_a (rd_a),
  .rd_req_b (rd_b)
);


aes_tx_phy_fifo utx1(
  .reset_n(system_reset),                   // reset                                            
  .aes_clk(clk_tx),                         // transmit clock                                   
  .asb_a(4'h0),                             // Auxilliary sample bit                            
  .asb_b(4'hf),                             // Auxilliary sample bit                            
  .asw_a(audio_left),                       // Audio Sample Word                                
  .asw_b(audio_right),                      // Audio Sample Word                                
  .vb_a(1'b0),                              // Validity bit                                     
  .vb_b(1'b0),                              // Validity bit                                     
  .udb_a(1'b0),                             // User Data Bit                                    
  .udb_b(1'b0),                             // User Data Bit                                    
  .csb_a(),                                 // CS bit from fifo                                 
  .csb_b(),                                 // CS bit from fifo                                 
  .csb_reg_a(192'h0),                       // Channel Satus Bit (local)                        
  .csb_reg_b(192'h1),                       // Channel Satus Bit (local)                        
  .local_ctrl(1'b0),                        // "1" read from fifo "0" read form local ctrl      
  .oe(1'b1),                                // enable Tx block when data are ready              
  .rd_req_a(rd_a),                          // Read request from the FIFO                       
  .rd_req_b(rd_b),                          // Read request from the FIFO                       
  .aes_out(aes_out),                        // AES output                                       
  .Ch_B(Ch_B)                               // Channel left or right                            
);

pll_tx pll_tx_inst (
  .inclk0 (clk_in),                         //ddr_clk_fb_in clk_in
  .areset(~reset_n),
  .c0 (clk_tx),
  .locked (pll_lock)
  //.e0 (  )                                // Monitor PLL output
  );
  
aes_reset inst_reset(
  .reset_n(reset_n),
  .pll_lock(pll_lock),
  .system_reset(system_reset)
  );

led inst_led (                              // Make an LED flash to make sure clk_tx is present
  .clk(clk_tx),
  .reset_n(system_reset),
  .led(led)                              // LED D13 on the SVDB should be flashing
  );

endmodule
