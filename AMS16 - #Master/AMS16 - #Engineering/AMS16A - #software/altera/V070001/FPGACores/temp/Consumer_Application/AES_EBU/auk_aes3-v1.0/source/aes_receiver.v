module aes_receiver(
                    input clk_rx,                   // receiver’s clock signal
                    input reset_n,                  // receiver’s reset signal
                    input aes_in,                   // AES3/EBU input
                    output rxclk_out,               // recovered clock
                    output [27:0] channel_left,     // recovered audio + control signals (left channel)
                    output [27:0] channel_right,    // recovered audio + control signals (right channel)
                    input [3:0] wrusedw,            // FIFO level
                    output oe,                      // OE enable use to enable the transmit module when ready
                    output reset_fifo,              // Reset fifo when re-synchronisation is in progress
                    output wreq_sig_a,              // Write request signal (left channel) for the FIFO
                    output wreq_sig_b               // Write request signal (right channel) for the FIFO
                    );








wire [7:0]dout;
wire dout_valid;
wire [7:0]dout_align;
wire dout_valid_align;

aes_rxsample inst_gxb_rxsample(
  .clk(clk_rx),                       // 5 oversample x (48KHz x 2 channel x 32 bits)
  .rst(~reset_n),                // Reset
  .din(aes_in),                       // AES signal in  
  .bitslip(),                         // not used
  .dout(dout),                        // Recovered data
  .dout_valid(dout_valid),            // Recovered data valid flag
  .sample_now(rxclk_out),             // Recovered clock
  .sample_error(sample_error)         // error not used
  );

// Synchronise the extracted data with the expected preamble  
aes_word_aligner inst_word_aligner (
  .rst(~reset_n),
  .clk(clk_rx),                     // 5 oversample x (48KHz x 2 channel x 32 bits)
  .din(dout),                       // Word un-aligned data
  .din_valid(dout_valid),           // Recovered data valid flag
  .dout(dout_align),                // Word aligned data
  .dout_valid(dout_valid_align)     // Word aligned valid flag
);

aes_formatter inst_formater(
  .clk(clk_rx),                       // 5 oversample x (48KHz x 2 channel x 32 bits x 2)
  .reset_n(reset_n),
  .data_in(dout_align),               // Word aligned data
  .data_valid(dout_valid_align),      // Word aligned valid flag
  .asb_a(channel_left[3:0]),          // Auxilliary sample bit 
  .asb_b(channel_right[3:0]),         // Auxilliary sample bit
  .asw_a(channel_left[23:4]),         // Audio Sample Word
  .asw_b(channel_right[23:4]),        // Audio Sample Word
  .vb_a(channel_left[24]),            // Validity bit
  .vb_b(channel_right[24]),           // Validity bit
  .udb_a(channel_left[25]),           // User Data Bit
  .udb_b(channel_right[25]),          // User Data Bit
  .csb_a(channel_left[26]),           // Channel Satus Bit
  .csb_b(channel_right[26]),          // Channel Satus Bit
  .pb_a(),                            // Parity Bit chA
  .pb_b(),                            // Parity Bit ChB
  .fifo_level(wrusedw),
  .oe(oe),
  .reset_fifo(reset_fifo),
  .wrreq_sig_a(wreq_sig_a),
  .wrreq_sig_b(wreq_sig_b)
  );

aes_channel_status_block inst_channel_status_block(
  .clk(clk_rx),                                  // 5 oversample x (48KHz x 2 channel x 32 bits x 2)                                       
  .rst(~reset_n),                                // Reset
  .cs_bit_a_valid(wreq_sig_a),                   // CS bit request
  .cs_bit_b_valid(wreq_sig_b),                   // CS bit request
  .cs_bit_a(channel_left[26]),                   // CS bit 
  .cs_bit_b(channel_right[26]),                  // CS bit 
  .channel_block_a(),                            // 192 channel status block outputs 
  .channel_block_b(),                            // 192 channel status block outputs
  .cs_reg_a_valid(),                             // 192 channel status block outputs valid
  .cs_reg_b_valid(),                             // 192 channel status block outputs valid
  .crcc_flag_a(),                                // CRCC check
  .crcc_flag_b()                                 // CRCC check  
  );
endmodule
