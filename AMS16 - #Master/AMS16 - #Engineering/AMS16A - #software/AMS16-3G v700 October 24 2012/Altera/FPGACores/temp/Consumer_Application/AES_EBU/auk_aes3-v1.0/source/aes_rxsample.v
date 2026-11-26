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
// Generic receiver 
// 
// The logic first looks for transitions in the input stream. These transitions identify where the
// boundaries of the data bits are. The ideal position at which to extract the data is centred
// between these transition points. When there are no transitions in the incoming stream, the logic
// uses a knowledge of the input bit rate to continue sampling at a regular interval. Any mismatch
// between expected and actual bit rate is accomodated by resetting the sample alignment whenever a
// transition is seen.
//
// To allow for alignment of the output data at word boundaries, a bit slip feature is provided.
// Assertion of the bitslip input forces one data bit from the received stream to be dropped. This
// results in a single bit shift in the alignment of the output parallel data.
//
//--------------------------------------------------------------------------------------------------

module aes_rxsample (
  clk,
  rst,
  din,
  bitslip,
  dout,
  dout_valid,
  sample_now,
  sample_error
  );


output sample_now;

parameter OVERSAMPLE = 1;
parameter DIN_WIDTH = 1;            // Width of din
parameter DOUT_WIDTH = 8;           // Width of dout
parameter DOUT_POS_WIDTH = 3;       // Width of dout bit pointer (counts 0 to 9 for 10 bit data)
parameter MAX_SAMPLES_PER_WORD = 1; // Maximum expected transitions per din word

//parameter SAMPLE_INTERVAL = 31;   // Sample repeat period in absence of transitions
//parameter [SAMPLE_INTERVAL-1:0] SAMPLE_MASK = 31'b0000000000000001000000000000000;  // Position of sample point(s) wrt transition
//parameter SAMPLE_INTERVAL = 15;
//parameter [SAMPLE_INTERVAL-1:0] SAMPLE_MASK = 15'b000000010000000;  

//parameter SAMPLE_INTERVAL = 21;   // Sample repeat period in absence of transitions
//parameter [SAMPLE_INTERVAL-1:0] SAMPLE_MASK = 21'b000000000010000000000;  // Position of sample point(s) wrt transition

parameter SAMPLE_INTERVAL = 5;
parameter [SAMPLE_INTERVAL-1:0] SAMPLE_MASK = 5'b00100;



input clk;                          // Local clock running at sample rate / data width
input rst;                          // Active high reset
input [DIN_WIDTH-1:0]  din;         // Parallel sample data from transceiver
input bitslip;                      // Assert to slip alignment of output data
output [DOUT_WIDTH-1:0] dout;       // Parallel extracted data
output dout_valid;                  // Asserted for one clock cycle for each valid dout word
output sample_error;                // Active high error flag - asserted if too many samples per
                                    // word (e.g. data rate higher than expected)

//--------------------------------------------------------------------------------------------------
//A bit of "transition" is set to 1 when the corresponding bit in "din_d1" is different to the
// preceding bit (processed lsb first). e.g. if din_d1 contains 1100000111 then transition will be
// 0100001000. in this particular instance din = 1
//--------------------------------------------------------------------------------------------------
reg [DIN_WIDTH-1:0] din_d1;
reg [DIN_WIDTH-1:0] transition;
integer k;
always @ (posedge clk or posedge rst)
begin
  if (rst) begin
    din_d1 <= 0;
    transition <= 0;
  end
  else if (OVERSAMPLE) begin
    for (k=0; k<DIN_WIDTH; k=k+1) begin
      if (k==0)
        transition[0] <= (din[0]!=din_d1[DIN_WIDTH-1]);
      else
        transition[k] <= (din[k]!=din[k-1]);

      din_d1[k] <= din[k];
    end
  end
end

//--------------------------------------------------------------------------------------------------
// Sample data. Each bit of the received parallel word is processed in turn, lsb first. If the bit
// is a transition bit, then sample_pos is reset. sample_pos increments for non-transition bits,
// wrapping at the parameterized boundary which corresponds to the bit rate. Data is extracted when
// sample_pos is at a value corresponding to the centre sample of the incoming bit. Extracted data
// is pushed in to a shift register (with valid flag) for subsequent processing.
//--------------------------------------------------------------------------------------------------
reg [SAMPLE_INTERVAL-1:0]      sample_pos;        // A shift register rather than count is used for speed
reg [MAX_SAMPLES_PER_WORD-1:0] samples;           // Extracted data shift register
reg [MAX_SAMPLES_PER_WORD-1:0] samples_valid;     // and valid flag
reg [MAX_SAMPLES_PER_WORD-1:0] t_samples;         // Temp versions
reg [MAX_SAMPLES_PER_WORD-1:0] t_samples_valid;
reg sample_now;                                   // Asserted when sample_pos indicates data should be extracted
reg sample_error;                                 // Too many samples taken from current word (shouldn't happen)
integer i;                                        // Loop variables
integer m;

always @ (posedge clk or posedge rst)
begin
  if (rst) begin
    sample_pos    = 0;
    samples     = 0;
    samples_valid = 0;
    sample_error <= 1'b0;
  end
  else if (OVERSAMPLE) begin

    t_samples       = 0;
    t_samples_valid = 0;
    sample_error   <= 1'b0;

    // Process each bit of the incoming word
    for (i=0; i<DIN_WIDTH; i=i+1) begin

      // Reset sample position tracker on transition
      if (transition[i]) begin
        sample_pos = 1;
      end

      // Sample data points defined in mask
      sample_now = 1'b0;
      for (m=0; m<SAMPLE_INTERVAL; m=m+1) begin
        if (SAMPLE_MASK[m] & sample_pos[m])
          sample_now = 1'b1;
      end

      // Store extracted samples in shift register
      if (sample_now) begin

        if (t_samples_valid[MAX_SAMPLES_PER_WORD-1]) begin
          sample_error <= 1'b1;
          $display("Error - Too many samples per word");
        end

        t_samples = {t_samples, din_d1[i]};
        t_samples_valid = {t_samples_valid, 1'b1};

      end

      // Increment sample tracker, wrapping at SAMPLE_INTERVAL
      sample_pos = {sample_pos[SAMPLE_INTERVAL-2:0], sample_pos[SAMPLE_INTERVAL-1]};

    end

    samples <= t_samples;
    samples_valid <= t_samples_valid;

  end
end


//--------------------------------------------------------------------------------------------------
// Convert sampled data into output words. Extracted data samples are removed from the shift
// register and loaded into a parallel word. Once the word is complete, it is output with a valid
// flag. Assertion of bitslip causes one extracted data sample to be deleted.
//--------------------------------------------------------------------------------------------------
reg [DOUT_WIDTH-1:0] t_dout;
reg [DOUT_WIDTH-1:0] dout;
reg       dout_valid;
reg [DOUT_POS_WIDTH-1:0] dout_pos;
integer j;
reg [MAX_SAMPLES_PER_WORD-1:0] p_samples;
reg [MAX_SAMPLES_PER_WORD-1:0] p_samples_valid;
reg bitslip_d1;
reg slip;

always @ (posedge clk or posedge rst)
begin
  if (rst) begin
    t_dout = 0;
    dout <= 0;
    dout_valid <= 1'b0;
    dout_pos = 0;
    slip = 1'b0;
    bitslip_d1 = 1'b0;
  end
  else if (OVERSAMPLE) begin

    // Default
    dout_valid <= 1'b0;

    // Process each bit from extracted sample shift register
    for (j=0; j<MAX_SAMPLES_PER_WORD; j=j+1) begin
      if (samples_valid[MAX_SAMPLES_PER_WORD-j-1]) begin
        // Bitslip causes one bit to be lost
        if (slip)
          slip = 1'b0;
        else begin
          //t_dout[dout_pos] = samples[MAX_SAMPLES_PER_WORD-j-1];
          t_dout = {samples[MAX_SAMPLES_PER_WORD-j-1], t_dout[DOUT_WIDTH-1:1]};
          if (dout_pos==DOUT_WIDTH-1) begin
            dout <= t_dout;
            dout_valid <= 1'b1;
            dout_pos = 0;
          end
          else
            dout_pos = dout_pos + 1;
        end
      end
    end

    // Catch assertion of bitslip
    bitslip_d1 <= bitslip;
    if (bitslip & ~bitslip_d1)
      slip = 1'b1;

  end
  else begin
    dout_valid <= 1'b1;
    dout <= din;
  end
end

endmodule
