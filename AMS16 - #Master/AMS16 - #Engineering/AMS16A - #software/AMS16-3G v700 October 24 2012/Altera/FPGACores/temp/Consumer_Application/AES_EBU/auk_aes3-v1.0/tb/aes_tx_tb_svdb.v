`timescale 1 ns / 1 ps    //<time unit> / <precision>

module aes_tx_tb_svdb();

reg reset_n;
reg aes_clk; //async to clk, half bit clock of aes

initial begin
  reset_n = 0;
  aes_clk = 0;
  #200 reset_n = 1;
end

initial forever #18.5185 aes_clk = ~aes_clk;  // 1/ (3.072 *2) Mbps *2 = internal AES freq

aes_tx_svdb inst_aes_tx_svdb(
  .clk_in (aes_clk),
  .reset_n (reset_n),
  .aes_out(),
  .led()
  );
endmodule
