module aes_reset(
  input reset_n,
  input pll_lock,
  output reg system_reset
  );
  
always @ (negedge reset_n or posedge pll_lock)
  if(~reset_n)
    begin
      system_reset <= 0;
    end
  else if(pll_lock)
    begin
      system_reset <= 1;
    end
  else if(~pll_lock)
    begin
      system_reset <= 0;
    end
  else
    begin
      system_reset <= system_reset;
    end

endmodule