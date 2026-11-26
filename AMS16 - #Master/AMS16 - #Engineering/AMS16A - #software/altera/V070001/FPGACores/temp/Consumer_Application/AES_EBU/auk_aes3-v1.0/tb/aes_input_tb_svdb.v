`timescale 1 ns / 1 ps    //<time unit> / <precision>

module aes_input_tb_svdb();

reg reset_n;
reg reset1_n;
reg clk;
reg aes_clk; //async to clk, half bit clock of aes
reg oe;
reg sys_clk;
reg link;
reg system_reset;
initial begin
  reset_n = 0;
  reset1_n = 0;
  system_reset =0;
  clk = 0;
  aes_clk = 0;
  sys_clk =0;
  oe = 0;
  
  #200 reset_n =1;
  #50 reset1_n = 1;
  #400 oe = 1;
  
  end

initial forever #81.1380 aes_clk = ~aes_clk;  // 1/ (3.072 *2) Mbps *2 = internal AES freq
initial forever #18.5185 sys_clk = ~sys_clk;  //27Mhz system clock

wire [19:0] audio_left;
wire [19:0] audio_right;
wire [7:0] led;

aes_demo_svdb inst_aes(
            .clk_in(sys_clk),
            .reset_n(reset_n),
            .aes_in(aes),
            .aes_out(),
            .clk_rx(),                          // VCXO not used for simulation
            .rxclk_out(),                       // VCXO not used for simulation
            .mk2069_rv(),                       // VCXO not used for simulation
            .mk2069_clrn(),                     // VCXO not used for simulation
            .mk2069_fv(),                       // VCXO not used for simulation
            .mk2069_sv(),                       // VCXO not used for simulation
            .mk2069_ld(),                       // VCXO not used for simulation
            .ics660_sel(),                      // VCXO not used for simulation
            .ddr_clk_fb_in(sys_clk),            //clock from the VCXO directly connected in the test bench
            .ddr_clk_fb_out(),                  // not used for simulation
            .vcxo_out(),                        // VCXO not used for simulation
            .pll_locked(),
            .led()
        );




ramp inst_ramp(
  .clk(aes_clk),
  .audio_a (audio_left),
  .audio_b (audio_right),
  .reset_n (reset1_n),
  .rd_req_a (rd_a),
  .rd_req_b (rd_b)
);


aes_tx_phy_fifo utx1(
  .reset_n(reset1_n),                        // reset                                           
  .aes_clk(aes_clk),                        // transmit clock                                   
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
  .aes_out(aes),                            // AES output                                       
  .Ch_B(Ch_B)                               // Channel left or right                            
);



  
  
endmodule
