
module ramp (
  input clk,
  output reg [19:0] audio_a,
  output reg [19:0] audio_b,
  input reset_n,
  input rd_req_a,
  input rd_req_b
);


reg n;


always @ (posedge clk or negedge reset_n)
  if (!reset_n)
    begin
      audio_a <= 19'h0;
      audio_b <= 19'h0;
      n <= 0;
      
  end
  else if (rd_req_a )
    begin
      n <= n+1;
      if (n)
        begin
          audio_a <= audio_a + 4800;
          audio_b <= audio_b;
        end
      else
        begin
          audio_a <= audio_a + 4800;
          audio_b <= audio_b;
        end
      
    end
  else if (rd_req_b )
    begin
      if (n)
        begin
          audio_b <= audio_b + 4800;
          audio_a <= audio_a;
        end
      else
        begin
          audio_a <= audio_a;
          audio_b <= audio_b + 4800;
        end
    end
   
  else 
    begin
      audio_a <= audio_a;
      audio_b <= audio_b;
    end
       
    
 endmodule