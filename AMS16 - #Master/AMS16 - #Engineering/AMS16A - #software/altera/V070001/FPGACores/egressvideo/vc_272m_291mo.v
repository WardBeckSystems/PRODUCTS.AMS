// vc_272m_291mo.v
// SMPTE 272M/291M encoder core
// BY: Raul Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// DESCRIPTION:  This core takes in a 24-bit digital audio signal sampled at 
//               48 KHz and converts it to 291M formatter 10-bit data words 
//               at 27 MHz for inclusion in an ITU-R 656-4 10-bit component 
//               parallel stream as its HANC ancillary data.
// DATE OF CREATION: March 2, 2007
// NOTES:
//   ///////////////////////////////////////////////////////
//   MAJOR REDESIGN : packing up to four samples per packet
//   ///////////////////////////////////////////////////////
// ADF DONE
// DID DONE
// DBN DONE
// DC  DONE
// UDW DONE
// 8 channels, 2 groups OK, no output on switching lines, no vc_656i errors,
//  data aligned OK with vc_656o : DONE
// 4 channels, 1 group OK, ch5_fifo overflows, don't write to FIFOs when 
//      there are no readers, data aligned OK with vc_656o : DONE
// 12 channels, 3 groups OK, data aligned OK with vc_656o, no vc_656i errors
// : DONE
// 16 channels, 4 groups OK, data aligned OK with vc_656o, no vc_656i errors
// : DONE
// FIXING PATTERN per FRAME:
// - PAL : 3 samples per packet except on lines: 14*N (n=1 to n=44) and 625
// Put blanking on hanc period after CS and on lines without packets.
// ToDo:
// - channel on 24-bit when transitioning between AUDIO and AUX packets
// 
// $Log: vc_272m_291mo.v,v $
// Revision 1.38  2008/01/25 03:33:24  raul
// Cleaned up some comments
//
// Revision 1.37  2008/01/25 03:16:07  raul
// Cleaned up some comments
//
// Revision 1.36  2007/10/30 02:05:00  raul
// Reset mini fifos, without this the FIFOs are out of sync
//
// Revision 1.35  2007/10/29 16:31:37  raul
// Fix single pulses for mini_fifo_rds and reading all samples during AUX time.
//
// Revision 1.34  2007/10/26 09:58:59  raul
// Added remaining mini-fifos for Cyclone II, still need to update SPARTAN_3 and XP FIFOs
//
// 
//`define NO_PACKETS_ON_SOME_LINES
`define CYCLONE_II
`define VARIABLE_PATTERN
//`define SPARTAN_3
//`define XP
module vc_272m_291mo(
    //input wire reset_n,     // asynchronous reset
    // audio
    
	 input wire resetsync_n, // asynchronous reset in to synchronizing reset module
	 input wire audio_clk,   // 48 KHz clock
                            // 8008/5 samples/frame for 30/1.001 frame/sec video
                            // 1920/1 samples/frame for 25 frames/sec video
    input wire [4:0] active_channels,   // number of active channels
                                        // minimum two
                                        // first active channel is ch1
    input wire [23:0] ch1,  // sixteen 48 KHz audio channel inputs
    input wire ch1_V,       // AES V bit
    input wire ch1_U,       // AES U bit
    input wire ch1_C,       // AES C bit
    input wire ch1_Z,       // AES Z bit
    input wire [23:0] ch2,
    input wire ch2_V,
    input wire ch2_U,
    input wire ch2_C,
    input wire ch2_Z,
    input wire [23:0] ch3,
    input wire ch3_V,
    input wire ch3_U,
    input wire ch3_C,
    input wire ch3_Z,
    input wire [23:0] ch4,
    input wire ch4_V,
    input wire ch4_U,
    input wire ch4_C,
    input wire ch4_Z,
    input wire [23:0] ch5,
    input wire ch5_V,
    input wire ch5_U,
    input wire ch5_C,
    input wire ch5_Z,
    input wire [23:0] ch6,
    input wire ch6_V,
    input wire ch6_U,
    input wire ch6_C,
    input wire ch6_Z,
    input wire [23:0] ch7,
    input wire ch7_V,
    input wire ch7_U,
    input wire ch7_C,
    input wire ch7_Z,
    input wire [23:0] ch8,
    input wire ch8_V,
    input wire ch8_U,
    input wire ch8_C,
    input wire ch8_Z,
    input wire [23:0] ch9,
    input wire ch9_V,
    input wire ch9_U,
    input wire ch9_C,
    input wire ch9_Z,
    input wire [23:0] ch10,
    input wire ch10_V,
    input wire ch10_U,
    input wire ch10_C,
    input wire ch10_Z,
    input wire [23:0] ch11,
    input wire ch11_V,
    input wire ch11_U,
    input wire ch11_C,
    input wire ch11_Z,
    input wire [23:0] ch12,
    input wire ch12_V,
    input wire ch12_U,
    input wire ch12_C,
    input wire ch12_Z,
    input wire [23:0] ch13,
    input wire ch13_V,
    input wire ch13_U,
    input wire ch13_C,
    input wire ch13_Z,
    input wire [23:0] ch14,
    input wire ch14_V,
    input wire ch14_U,
    input wire ch14_C,
    input wire ch14_Z,
    input wire [23:0] ch15,
    input wire ch15_V,
    input wire ch15_U,
    input wire ch15_C,
    input wire ch15_Z,
    input wire [23:0] ch16,
    input wire ch16_V,
    input wire ch16_U,
    input wire ch16_C,
    input wire ch16_Z,
    // video
    input wire video_clk,   // 27 MHz video clock
    // configuration
    input wire p625,        // 0=525, 1=625 lines/frame
    input wire p24bit,      // 0=20-bit, 1=24-bit audio
    // from 656-4 encoder
    input wire hblanking,   // hblanking period is about to start
    input wire [9:0] line,  // current encoder line
    // to 656-4 encoder
    output reg [9:0] ancillary_data, // SMPTE 291M-formatted data
    // debugging
    output wire audio_fifos_or_full,
    output wire mini_fifos_or_full,
    output wire audio_fifos_and_empty,
    output wire mini_fifos_and_empty,
    output reg [4:0] packet_state,          // state machine, 0-31
    output reg output_packet_on_this_line,  // this line is OK for outputting 
                                            // a packet
	 output reg test1_flag,
	 output reg test2_flag,
	 output reg test3_flag,
	 output reg test4_flag,
	 output reg [3:0] ch1_fifo_d
	 
														  
);

	/*********************************************/
	// description: reset sync'd to hblanking		//
	// 			by: Peter Lo							//
	//			 Date: Feb. 10, 2011						//
	/*********************************************/
  
  reg reset_n;
  
  always @(posedge video_clk or negedge resetsync_n) begin
		if (resetsync_n ==1'b0) begin
			reset_n <=1'b0;
		end
		else if (ch1_fifo_full ==1'b1) begin
			reset_n <=1'b0;
		end
		else if ((resetsync_n==1'b1) && (hblanking ==1'b1)) begin
			reset_n <= 1'b1;
		end
		else begin
			//do nothing
		end
	end



// blanking generation
reg [9:0] blanking_data;
reg hblanking_reg;
reg [8:0] hblanking_reg_count;  // 0-511
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        blanking_data <= 10'h000;
    end
    else
    begin
        if (hblanking_reg==1'b1)
        begin
            if (hblanking_reg_count[0]==1'b0)
            begin
                blanking_data <= 10'h040;
            end
            else
            begin
                blanking_data <= 10'h200;
            end
        end // if_hblanking_reg_eq_1
        else
        begin
            blanking_data <= 10'h200;
        end
    end // else reset_n
// debugging outputs
wire ch1_fifo_full;
wire ch2_fifo_full;
wire ch3_fifo_full;
wire ch4_fifo_full;
wire ch5_fifo_full;
wire ch6_fifo_full;
wire ch7_fifo_full;
wire ch8_fifo_full;
wire ch9_fifo_full;
wire ch10_fifo_full;
wire ch11_fifo_full;
wire ch12_fifo_full;
wire ch13_fifo_full;
wire ch14_fifo_full;
wire ch15_fifo_full;
wire ch16_fifo_full;
wire ch1_fifo_empty;
wire ch2_fifo_empty;
wire ch3_fifo_empty;
wire ch4_fifo_empty;
wire ch5_fifo_empty;
wire ch6_fifo_empty;
wire ch7_fifo_empty;
wire ch8_fifo_empty;
wire ch9_fifo_empty;
wire ch10_fifo_empty;
wire ch11_fifo_empty;
wire ch12_fifo_empty;
wire ch13_fifo_empty;
wire ch14_fifo_empty;
wire ch15_fifo_empty;
wire ch16_fifo_empty;
wire mini_ch1_fifo_full;
wire mini_ch2_fifo_full;
wire mini_ch3_fifo_full;
wire mini_ch4_fifo_full;
wire mini_ch5_fifo_full;
wire mini_ch6_fifo_full;
wire mini_ch7_fifo_full;
wire mini_ch8_fifo_full;
wire mini_ch9_fifo_full;
wire mini_ch10_fifo_full;
wire mini_ch11_fifo_full;
wire mini_ch12_fifo_full;
wire mini_ch13_fifo_full;
wire mini_ch14_fifo_full;
wire mini_ch15_fifo_full;
wire mini_ch16_fifo_full;
wire mini_ch1_fifo_empty;
wire mini_ch2_fifo_empty;
wire mini_ch3_fifo_empty;
wire mini_ch4_fifo_empty;
wire mini_ch5_fifo_empty;
wire mini_ch6_fifo_empty;
wire mini_ch7_fifo_empty;
wire mini_ch8_fifo_empty;
wire mini_ch9_fifo_empty;
wire mini_ch10_fifo_empty;
wire mini_ch11_fifo_empty;
wire mini_ch12_fifo_empty;
wire mini_ch13_fifo_empty;
wire mini_ch14_fifo_empty;
wire mini_ch15_fifo_empty;
wire mini_ch16_fifo_empty;
assign audio_fifos_or_full = ch1_fifo_full | ch2_fifo_full | ch3_fifo_full
    | ch4_fifo_full | ch5_fifo_full | ch6_fifo_full | ch7_fifo_full
    | ch8_fifo_full | ch9_fifo_full | ch10_fifo_full | ch11_fifo_full
    | ch12_fifo_full| ch13_fifo_full| ch14_fifo_full| ch15_fifo_full
    | ch16_fifo_full;
assign mini_fifos_or_full = mini_ch1_fifo_full | mini_ch2_fifo_full | mini_ch3_fifo_full
    | mini_ch4_fifo_full | mini_ch5_fifo_full | mini_ch6_fifo_full | mini_ch7_fifo_full
    | mini_ch8_fifo_full | mini_ch9_fifo_full | mini_ch10_fifo_full | mini_ch11_fifo_full
    | mini_ch12_fifo_full| mini_ch13_fifo_full| mini_ch14_fifo_full| mini_ch15_fifo_full
    | mini_ch16_fifo_full;
assign audio_fifos_and_empty = ch1_fifo_empty & ch2_fifo_empty & ch3_fifo_empty
    & ch4_fifo_empty & ch5_fifo_empty & ch6_fifo_empty & ch7_fifo_empty
    & ch8_fifo_empty & ch9_fifo_empty & ch10_fifo_empty & ch11_fifo_empty
    & ch12_fifo_empty& ch13_fifo_empty& ch14_fifo_empty& ch15_fifo_empty
    & ch16_fifo_empty;
assign mini_fifos_and_empty = mini_ch1_fifo_empty & mini_ch2_fifo_empty & mini_ch3_fifo_empty
    & mini_ch4_fifo_empty & mini_ch5_fifo_empty & mini_ch6_fifo_empty & mini_ch7_fifo_empty
    & mini_ch8_fifo_empty & mini_ch9_fifo_empty & mini_ch10_fifo_empty & mini_ch11_fifo_empty
    & mini_ch12_fifo_empty& mini_ch13_fifo_empty& mini_ch14_fifo_empty& mini_ch15_fifo_empty
    & mini_ch16_fifo_empty;
// detect audio_clk edge for deriving sampling pulse
reg audio_clk_reg, audio_clk_1_reg, audio_clk_2_reg, audio_clk_3_reg;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        audio_clk_reg <= 1'b0;
        audio_clk_1_reg <= 1'b0;
        audio_clk_2_reg <= 1'b0;
        audio_clk_3_reg <= 1'b0;
    end
    else
    begin
        audio_clk_reg <= audio_clk;
        audio_clk_1_reg <= audio_clk_reg;
        audio_clk_2_reg <= audio_clk_1_reg;
        audio_clk_3_reg <= audio_clk_2_reg;
    end
    
reg sample_audio_reg; // 27 MHz pulse for when to sample 48 KHz input channels
reg sample_audio_reg_1; // Delayed one clock
reg [15:0] sample_count; // for debugging
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        sample_audio_reg <= 1'b0;
        sample_audio_reg_1 <= 1'b0;
        sample_count <= 16'd0;
    end
    else
    begin
        if (sample_audio_reg==1'b1)
        begin
            sample_count <= sample_count + 16'd1;
        end
        
        sample_audio_reg_1 <= sample_audio_reg;
        // sample on posedge of audio clk
        // audio_clk_reg and audio_clk_1_reg are used as buffers from
        // metastability when sampling audio_clk
        if ((audio_clk_2_reg==1'b1) && (audio_clk_3_reg==1'b0))
        begin
            sample_audio_reg <= 1'b1;
        end
        else
        begin
            sample_audio_reg <= 1'b0;
        end
    end

// register audio inputs at 27 MHz
reg [23:0] ch1_reg,ch2_reg,ch3_reg,ch4_reg,ch5_reg,ch6_reg,ch7_reg,ch8_reg;
reg [23:0] ch9_reg,ch10_reg,ch11_reg,ch12_reg,ch13_reg,ch14_reg,ch15_reg,ch16_reg;
reg ch1_V_reg,ch2_V_reg,ch3_V_reg,ch4_V_reg,ch5_V_reg,ch6_V_reg,ch7_V_reg,ch8_V_reg;
reg ch9_V_reg,ch10_V_reg,ch11_V_reg,ch12_V_reg,ch13_V_reg,ch14_V_reg,ch15_V_reg,ch16_V_reg;
reg ch1_U_reg,ch2_U_reg,ch3_U_reg,ch4_U_reg,ch5_U_reg,ch6_U_reg,ch7_U_reg,ch8_U_reg;
reg ch9_U_reg,ch10_U_reg,ch11_U_reg,ch12_U_reg,ch13_U_reg,ch14_U_reg,ch15_U_reg,ch16_U_reg;
reg ch1_C_reg,ch2_C_reg,ch3_C_reg,ch4_C_reg,ch5_C_reg,ch6_C_reg,ch7_C_reg,ch8_C_reg;
reg ch9_C_reg,ch10_C_reg,ch11_C_reg,ch12_C_reg,ch13_C_reg,ch14_C_reg,ch15_C_reg,ch16_C_reg;
reg ch1_Z_reg,ch2_Z_reg,ch3_Z_reg,ch4_Z_reg,ch5_Z_reg,ch6_Z_reg,ch7_Z_reg,ch8_Z_reg;
reg ch9_Z_reg,ch10_Z_reg,ch11_Z_reg,ch12_Z_reg,ch13_Z_reg,ch14_Z_reg,ch15_Z_reg,ch16_Z_reg;
// internal versions for group loop
reg [23:0] ich1_reg,ich2_reg,ich3_reg,ich4_reg;
reg ich1_V_reg,ich2_V_reg,ich3_V_reg,ich4_V_reg;
reg ich1_U_reg,ich2_U_reg,ich3_U_reg,ich4_U_reg;
reg ich1_C_reg,ich2_C_reg,ich3_C_reg,ich4_C_reg;
reg ich1_Z_reg,ich2_Z_reg,ich3_Z_reg,ich4_Z_reg;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        ch1_reg <= 24'd0;
        ch2_reg <= 24'd0;
        ch3_reg <= 24'd0;
        ch4_reg <= 24'd0;
        ch5_reg <= 24'd0;
        ch6_reg <= 24'd0;
        ch7_reg <= 24'd0;
        ch8_reg <= 24'd0;
        ch9_reg <= 24'd0;
        ch10_reg <= 24'd0;
        ch11_reg <= 24'd0;
        ch12_reg <= 24'd0;
        ch13_reg <= 24'd0;
        ch14_reg <= 24'd0;
        ch15_reg <= 24'd0;
        ch16_reg <= 24'd0;
        ch1_V_reg <= 1'b0;
        ch2_V_reg <= 1'b0;
        ch3_V_reg <= 1'b0;
        ch4_V_reg <= 1'b0;
        ch5_V_reg <= 1'b0;
        ch6_V_reg <= 1'b0;
        ch7_V_reg <= 1'b0;
        ch8_V_reg <= 1'b0;
        ch9_V_reg <= 1'b0;
        ch10_V_reg <= 1'b0;
        ch11_V_reg <= 1'b0;
        ch12_V_reg <= 1'b0;
        ch13_V_reg <= 1'b0;
        ch14_V_reg <= 1'b0;
        ch15_V_reg <= 1'b0;
        ch16_V_reg <= 1'b0;
        ch1_U_reg <= 1'b0;
        ch2_U_reg <= 1'b0;
        ch3_U_reg <= 1'b0;
        ch4_U_reg <= 1'b0;
        ch5_U_reg <= 1'b0;
        ch6_U_reg <= 1'b0;
        ch7_U_reg <= 1'b0;
        ch8_U_reg <= 1'b0;
        ch9_U_reg <= 1'b0;
        ch10_U_reg <= 1'b0;
        ch11_U_reg <= 1'b0;
        ch12_U_reg <= 1'b0;
        ch13_U_reg <= 1'b0;
        ch14_U_reg <= 1'b0;
        ch15_U_reg <= 1'b0;
        ch16_U_reg <= 1'b0;
        ch1_C_reg <= 1'b0;
        ch2_C_reg <= 1'b0;
        ch3_C_reg <= 1'b0;
        ch4_C_reg <= 1'b0;
        ch5_C_reg <= 1'b0;
        ch6_C_reg <= 1'b0;
        ch7_C_reg <= 1'b0;
        ch8_C_reg <= 1'b0;
        ch9_C_reg <= 1'b0;
        ch10_C_reg <= 1'b0;
        ch11_C_reg <= 1'b0;
        ch12_C_reg <= 1'b0;
        ch13_C_reg <= 1'b0;
        ch14_C_reg <= 1'b0;
        ch15_C_reg <= 1'b0;
        ch16_C_reg <= 1'b0;
        ch1_Z_reg <= 1'b0;
        ch2_Z_reg <= 1'b0;
        ch3_Z_reg <= 1'b0;
        ch4_Z_reg <= 1'b0;
        ch5_Z_reg <= 1'b0;
        ch6_Z_reg <= 1'b0;
        ch7_Z_reg <= 1'b0;
        ch8_Z_reg <= 1'b0;
        ch9_Z_reg <= 1'b0;
        ch10_Z_reg <= 1'b0;
        ch11_Z_reg <= 1'b0;
        ch12_Z_reg <= 1'b0;
        ch13_Z_reg <= 1'b0;
        ch14_Z_reg <= 1'b0;
        ch15_Z_reg <= 1'b0;
        ch16_Z_reg <= 1'b0;
    end
    else
    begin
        // sample only when a stable control signal in the 27 MHz clock
        // domain is available
        if (sample_audio_reg==1'b1)
        begin
            ch1_reg <= ch1;
            ch2_reg <= ch2;
            ch3_reg <= ch3;
            ch4_reg <= ch4;
            ch5_reg <= ch5;
            ch6_reg <= ch6;
            ch7_reg <= ch7;
            ch8_reg <= ch8;
            ch9_reg <= ch9;
            ch10_reg <= ch10;
            ch11_reg <= ch11;
            ch12_reg <= ch12;
            ch13_reg <= ch13;
            ch14_reg <= ch14;
            ch15_reg <= ch15;
            ch16_reg <= ch16;
            ch1_V_reg <= ch1_V;
            ch2_V_reg <= ch2_V;
            ch3_V_reg <= ch3_V;
            ch4_V_reg <= ch4_V;
            ch5_V_reg <= ch5_V;
            ch6_V_reg <= ch6_V;
            ch7_V_reg <= ch7_V;
            ch8_V_reg <= ch8_V;
            ch9_V_reg <= ch9_V;
            ch10_V_reg <= ch10_V;
            ch11_V_reg <= ch11_V;
            ch12_V_reg <= ch12_V;
            ch13_V_reg <= ch13_V;
            ch14_V_reg <= ch14_V;
            ch15_V_reg <= ch15_V;
            ch16_V_reg <= ch16_V;
            ch1_U_reg <= ch1_U;
            ch2_U_reg <= ch2_U;
            ch3_U_reg <= ch3_U;
            ch4_U_reg <= ch4_U;
            ch5_U_reg <= ch5_U;
            ch6_U_reg <= ch6_U;
            ch7_U_reg <= ch7_U;
            ch8_U_reg <= ch8_U;
            ch9_U_reg <= ch9_U;
            ch10_U_reg <= ch10_U;
            ch11_U_reg <= ch11_U;
            ch12_U_reg <= ch12_U;
            ch13_U_reg <= ch13_U;
            ch14_U_reg <= ch14_U;
            ch15_U_reg <= ch15_U;
            ch16_U_reg <= ch16_U;
            ch1_C_reg <= ch1_C;
            ch2_C_reg <= ch2_C;
            ch3_C_reg <= ch3_C;
            ch4_C_reg <= ch4_C;
            ch5_C_reg <= ch5_C;
            ch6_C_reg <= ch6_C;
            ch7_C_reg <= ch7_C;
            ch8_C_reg <= ch8_C;
            ch9_C_reg <= ch9_C;
            ch10_C_reg <= ch10_C;
            ch11_C_reg <= ch11_C;
            ch12_C_reg <= ch12_C;
            ch13_C_reg <= ch13_C;
            ch14_C_reg <= ch14_C;
            ch15_C_reg <= ch15_C;
            ch16_C_reg <= ch16_C;
            ch1_Z_reg <= ch1_Z;
            ch2_Z_reg <= ch2_Z;
            ch3_Z_reg <= ch3_Z;
            ch4_Z_reg <= ch4_Z;
            ch5_Z_reg <= ch5_Z;
            ch6_Z_reg <= ch6_Z;
            ch7_Z_reg <= ch7_Z;
            ch8_Z_reg <= ch8_Z;
            ch9_Z_reg <= ch9_Z;
            ch10_Z_reg <= ch10_Z;
            ch11_Z_reg <= ch11_Z;
            ch12_Z_reg <= ch12_Z;
            ch13_Z_reg <= ch13_Z;
            ch14_Z_reg <= ch14_Z;
            ch15_Z_reg <= ch15_Z;
            ch16_Z_reg <= ch16_Z;
        end
    end

// register hblanking and line signals from 656-4 encoder to improve timing
// remember, though, that one clock is missed from the time to provide
// the output data to the ancillary_data port
reg hblanking_reg_1;    // delayed by 1 clock for edge detection
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        hblanking_reg <= 1'b0;
        hblanking_reg_1 <= 1'b0;
    end
    else
    begin
        hblanking_reg <= hblanking;
        hblanking_reg_1 <= hblanking_reg;
    end

// hblanking_reg_count : to see if there is still room for more packets
// during current hblanking
// NEW CHANGE : leave it here in case that it is needed
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        hblanking_reg_count <= 9'd0;
    end
    else
    begin
        if (hblanking_reg==1'b1)
        begin
            hblanking_reg_count <= hblanking_reg_count + 9'd1;
        end
        else
        begin
            hblanking_reg_count <= 9'd1;
        end
    end // else reset_n

// register current line
reg [9:0] line_reg;
reg [5:0] in_udw;           // 0-63, count of clocks in UDW state
// states
parameter   // 20-bit audio
            IDLE    =   5'd0,
            ADF_000 =   5'd1,
            ADF_3FF_1 = 5'd2,
            ADF_3FF_2 = 5'd3,
            DID     =   5'd4,
            DBN     =   5'd5,
            DC      =   5'd6,
            UDW     =   5'd7,
            CS      =   5'd8,
            // for 24-bit audio
            A_ADF_000 = 5'd9,
            A_ADF_3FF_1 = 5'd10,
            A_ADF_3FF_2 = 5'd11,
            A_DID     =   5'd12,
            A_DBN     =   5'd13,
            A_DC      =   5'd14,
            A_UDW_1   =   5'd15,
            A_UDW_2   =   5'd16,
            A_CS      =   5'd17
            ;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        line_reg <= 1'b0;
        in_udw <= 6'd0;
    end
    else
    begin
        if (packet_state==UDW)
        begin
            in_udw <= in_udw+6'd1;
        end
        else
        begin
            in_udw <= 6'd1;
        end
        line_reg <= line;
    end

// create packet on the fly 
reg [4:0] channel;  // channel being currently packed
reg [8:0] checksum;
reg [5:0] data_word_count;  // Up to 63, total to send
reg [3:0] udw_count;        // Current UDW being sent 0-11
        
// last 26 bits used for parities
reg p_ch1, p_ch2, p_ch3, p_ch4;

// output_packet_on_this_line
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        output_packet_on_this_line <= 1'b0;
		 
    end
    else
    begin
        
		  // use line_reg[9:0] from 656-4 encoder to tell if HANC packets
        // should be output per line
        if (p625==1'b0) // 525 lines
        begin
            // 3 + 252 + 3 + 251 = 509 lines for packets
            // from table A.1 and table A.2 examples
            if (hblanking_reg==1'b0) // check when hblanking is not active
            begin
                // change on previous line otherwise
                // output_packet_on_this_line is not ready for word_to_hanc
                // to be aligned
                if (    
`ifdef NO_PACKETS_ON_SOME_LINES
                    (line==10'd10)      // switch point 480i
//                  || (line==10'd9)    // SMPTE RP 165
                    || (line==10'd273)  // switch point 480i
//                  || (line==10'd272)  // SMPTE RP 165
`else
1'b0                // skip this condition
`endif
                   )
                begin
                    output_packet_on_this_line <= 1'b0;
                end
                else
                begin
                    output_packet_on_this_line <= 1'b1;
						  
                end
            end // if hblanking_reg_eq_0
        end
        else // 625 lines
        begin
            if (hblanking_reg==1'b0) // check when hblanking is not active
            begin
                // change on previous line otherwise
                // output_packet_on_this_line is not ready for word_to_hanc
                // to be aligned
                if (    
`ifdef NO_PACKETS_ON_SOME_LINES
                    (line==10'd6)       // switch point 576i
//                  || (line==10'd5)    // SMPTE RP 165
                    || (line==10'd319)  // switch point 576i
//                  || (line==10'd318)  // SMPTE RP 165
`else
1'b0            // skip this condition
`endif
                   )
                begin
                    output_packet_on_this_line <= 1'b0;
						  
                end
                else
                begin
                    output_packet_on_this_line <= 1'b1;
                end
            end // if hblanking_reg_eq_0
        end
    end
reg [9:0] did; // for debugging
reg [9:0] adid; // for debugging
reg [3:0] audio_fifo_depth;
reg audio_fifo_rd_g1,audio_fifo_rd_g2,audio_fifo_rd_g3,audio_fifo_rd_g4;
reg mini_fifo_rd_g1,mini_fifo_rd_g2,mini_fifo_rd_g3,mini_fifo_rd_g4;
reg [15:0] audio_fifo_rd_g1_count,audio_fifo_rd_g2_count,audio_fifo_rd_g3_count,
    audio_fifo_rd_g4_count;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        audio_fifo_rd_g1_count <= 15'd0; 
        audio_fifo_rd_g2_count <= 15'd0; 
        audio_fifo_rd_g3_count <= 15'd0; 
        audio_fifo_rd_g4_count <= 15'd0; 
    end
    else
    begin
        if (audio_fifo_rd_g1==1'b1)
        begin
            audio_fifo_rd_g1_count <= audio_fifo_rd_g1_count + 16'd1;
        end
        if (audio_fifo_rd_g2==1'b1)
        begin
            audio_fifo_rd_g2_count <= audio_fifo_rd_g2_count + 16'd1;
        end
        if (audio_fifo_rd_g3==1'b1)
        begin
            audio_fifo_rd_g3_count <= audio_fifo_rd_g3_count + 16'd1;
        end
        if (audio_fifo_rd_g4==1'b1)
        begin
            audio_fifo_rd_g4_count <= audio_fifo_rd_g4_count + 16'd1;
        end
    end
wire [3:0] ch1_fifo_depth;
// write request for FIFOs
wire write_fifo_group1, write_fifo_group2, write_fifo_group3, write_fifo_group4;
assign write_fifo_group1 = sample_audio_reg_1 & (active_channels>5'd0);
assign write_fifo_group2 = sample_audio_reg_1 & (active_channels>5'd4);
assign write_fifo_group3 = sample_audio_reg_1 & (active_channels>5'd8);
assign write_fifo_group4 = sample_audio_reg_1 & (active_channels>5'd12);
reg [2:0] sample;   // 0-7
wire [23:0] ch1_fifo_data;
wire [23:0] ch2_fifo_data;
wire [23:0] ch3_fifo_data;
wire [23:0] ch4_fifo_data;
wire [23:0] ch5_fifo_data;
wire [23:0] ch6_fifo_data;
wire [23:0] ch7_fifo_data;
wire [23:0] ch8_fifo_data;
wire [23:0] ch9_fifo_data;
wire [23:0] ch10_fifo_data;
wire [23:0] ch11_fifo_data;
wire [23:0] ch12_fifo_data;
wire [23:0] ch13_fifo_data;
wire [23:0] ch14_fifo_data;
wire [23:0] ch15_fifo_data;
wire [23:0] ch16_fifo_data;
wire [3:0] mini_fifo1_data;
wire [3:0] mini_fifo2_data;
wire [3:0] mini_fifo3_data;
wire [3:0] mini_fifo4_data;
wire [3:0] mini_fifo5_data;
wire [3:0] mini_fifo6_data;
wire [3:0] mini_fifo7_data;
wire [3:0] mini_fifo8_data;
wire [3:0] mini_fifo9_data;
wire [3:0] mini_fifo10_data;
wire [3:0] mini_fifo11_data;
wire [3:0] mini_fifo12_data;
wire [3:0] mini_fifo13_data;
wire [3:0] mini_fifo14_data;
wire [3:0] mini_fifo15_data;
wire [3:0] mini_fifo16_data;
reg [2:0] group;    // which group is being packed, 1-4
reg [7:0] dbn;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        audio_fifo_rd_g1 <= 1'b0;
        audio_fifo_rd_g2 <= 1'b0;
        audio_fifo_rd_g3 <= 1'b0;
        audio_fifo_rd_g4 <= 1'b0;
        mini_fifo_rd_g1 <= 1'b0;
        mini_fifo_rd_g2 <= 1'b0;
        mini_fifo_rd_g3 <= 1'b0;
        mini_fifo_rd_g4 <= 1'b0;
        audio_fifo_depth <= 4'd0;
        packet_state <= IDLE;
        p_ch1 <= 1'b0;
        p_ch2 <= 1'b0;
        p_ch3 <= 1'b0;
        p_ch4 <= 1'b0;
        checksum <= 9'd0;
        udw_count <= 4'd0;
        data_word_count <= 6'd0;
        ich1_reg <= 24'd0;
        ich2_reg <= 24'd0;
        ich3_reg <= 24'd0;
        ich4_reg <= 24'd0;
        ich1_U_reg <= 1'b0;
        ich2_U_reg <= 1'b0;
        ich3_U_reg <= 1'b0;
        ich4_U_reg <= 1'b0;
        ich1_V_reg <= 1'b0;
        ich2_V_reg <= 1'b0;
        ich3_V_reg <= 1'b0;
        ich4_V_reg <= 1'b0;
        ich1_C_reg <= 1'b0;
        ich2_C_reg <= 1'b0;
        ich3_C_reg <= 1'b0;
        ich4_C_reg <= 1'b0;
        ich1_Z_reg <= 1'b0;
        ich2_Z_reg <= 1'b0;
        ich3_Z_reg <= 1'b0;
        ich4_Z_reg <= 1'b0;
        channel <= 5'd0;
        sample <= 3'd0;
        group <= 3'd0;
        dbn <= 8'd0;
        did <= 10'd0;
        adid <= 10'd0;
		  test1_flag <=1'b0; //plo test
		  test3_flag <=1'b0; //plo test
		  test4_flag <=1'b0; //plo test
    end
    else
    begin
        // hblanking kicks off state machine
        // audio samples have been accumulating in each channel 28-bit FIFO
        ch1_fifo_d <=ch1_fifo_depth; //plo test
		 test1_flag<=1'b1; //test plo
			case (packet_state)
            IDLE : begin
                // used 1 clock delayed to capture the newly captured
                // channels
                if (    (hblanking_reg==1'b1) 
                    &&  (hblanking_reg_1==1'b0) 
                    &&  (active_channels>5'd0)
                    &&  (ch1_fifo_depth>4'd0)
                    &&  (output_packet_on_this_line==1'b1)
                   )
                begin
						  test3_flag <=1'b1; //plo test
                    // increment dbn on new line
                    if (dbn==8'd255)
                    begin
                        dbn <= 8'd1;
                    end
                    else
                    begin
                        dbn <= dbn + 8'd1;
                    end
                    // check AUDIO FIFO depth at start of hblanking and
                    // clamp to four if more than four due to not sending
                    // some samples in the switching line
`ifdef VARIABLE_PATTERN
                    if (ch1_fifo_depth<=4'd4)
                    begin
                        audio_fifo_depth <= ch1_fifo_depth;
                    end
                    else
                    begin
                        audio_fifo_depth <= 4'd4;
                    end
						  test4_flag <=1'b1; //plo test
`else
                    if (p625==1'b1)
                    begin
                        if (        (line_reg==10'd14*1)
                            ||  (line_reg==10'd14*2)
                            ||  (line_reg==10'd14*3)
                            ||  (line_reg==10'd14*4)
                            ||  (line_reg==10'd14*5)
                            ||  (line_reg==10'd14*6)
                            ||  (line_reg==10'd14*7)
                            ||  (line_reg==10'd14*8)
                            ||  (line_reg==10'd14*9)
                            ||  (line_reg==10'd14*10)
                            ||  (line_reg==10'd14*11)
                            ||  (line_reg==10'd14*12)
                            ||  (line_reg==10'd14*13)
                            ||  (line_reg==10'd14*14)
                            ||  (line_reg==10'd14*15)
                            ||  (line_reg==10'd14*16)
                            ||  (line_reg==10'd14*17)
                            ||  (line_reg==10'd14*18)
                            ||  (line_reg==10'd14*19)
                            ||  (line_reg==10'd14*20)
                            ||  (line_reg==10'd14*21)
                            ||  (line_reg==10'd14*22)
                            ||  (line_reg==10'd14*23)
                            ||  (line_reg==10'd14*24)
                            ||  (line_reg==10'd14*25)
                            ||  (line_reg==10'd14*26)
                            ||  (line_reg==10'd14*27)
                            ||  (line_reg==10'd14*28)
                            ||  (line_reg==10'd14*29)
                            ||  (line_reg==10'd14*30)
                            ||  (line_reg==10'd14*31)
                            ||  (line_reg==10'd14*32)
                            ||  (line_reg==10'd14*33)
                            ||  (line_reg==10'd14*34)
                            ||  (line_reg==10'd14*35)
                            ||  (line_reg==10'd14*36)
                            ||  (line_reg==10'd14*37)
                            ||  (line_reg==10'd14*38)
                            ||  (line_reg==10'd14*39)
                            ||  (line_reg==10'd14*40)
                            ||  (line_reg==10'd14*41)
                            ||  (line_reg==10'd14*42)
                            ||  (line_reg==10'd14*43)
                            ||  (line_reg==10'd14*44)
                            ||  (line_reg==10'd625)
                        )
                        begin
                              audio_fifo_depth <= 4'd4;
                        end
                        else
                        begin
                              audio_fifo_depth <= 4'd3;
                        end
                    end // p625_eq_1
                    else
                    begin // 625_eq_0
                    end // 625_eq_0
`endif
                    packet_state <= ADF_000;
                    channel <= 5'd1;        // always start with channel 1
                    group <= 3'd1;          // start packing group 1
                end
                ancillary_data <= blanking_data;
            end // IDLE
            ADF_000 : begin
                ancillary_data <= 10'h000;
                packet_state <= ADF_3FF_1;
            end // ADF_000
            ADF_3FF_1 : begin
                ancillary_data <= 10'h3ff;
                packet_state <= ADF_3FF_2;
            end // ADF_3FF_1
            ADF_3FF_2 : begin
                ancillary_data <= 10'h3ff;
                packet_state <= DID;
                checksum <= 9'd0;
            end // ADF_3FF_2
            DID : begin
                if (group==3'd1)  // channels 1,2,3,4
                begin
                    ancillary_data <= 10'h2FF;  // audio group 1
                    did <= 10'h2FF;             // audio group 1
                end
                else
                if (group==3'd2) // channels 5,6,7,8
                begin              
                    ancillary_data <= 10'h1FD;  // audio group 2
                    did <= 10'h1FD;             // audio group 2
                end
                else
                if (group==3'd3)  // channels 9,10,11,12
                begin           
                    ancillary_data <= 10'h1FB;  // audio group 3
                    did <= 10'h1FB;             // audio group 3
                end
                else
                begin               // channels 13,14,15,16
                    ancillary_data <= 10'h2F9;  // audio group 4
                    did <= 10'h2F9;             // audio group 4
                end
                packet_state <= DBN;
            end // DID
            DBN : begin
                checksum <= ancillary_data[8:0];
                ancillary_data <=
                    {
                    ~(  // not parity
                        dbn[7]
                        ^ dbn[6]
                        ^ dbn[5]
                        ^ dbn[4]
                        ^ dbn[3]
                        ^ dbn[2]
                        ^ dbn[1]
                        ^ dbn[0]
                    ),
                    (   // parity
                        dbn[7]
                        ^ dbn[6]
                        ^ dbn[5]
                        ^ dbn[4]
                        ^ dbn[3]
                        ^ dbn[2]
                        ^ dbn[1]
                        ^ dbn[0]
                    ),
                    dbn[7:0]
                    };
                packet_state <= DC;
                // count the number of samples in FIFO and multiply them
                // by 12 (12 per sample), any FIFO depth can be used but
                // using ch1 since the first group is always sent
                // typically 36 or 48
                data_word_count <=   (audio_fifo_depth<<3)   // *8
                                   + (audio_fifo_depth<<2)   // *4
                                   ;
                if (group==3'd1)
                begin
                    audio_fifo_rd_g1 <= 1'b1; // read group 1 FIFOs
                end
                else
                if (group==3'd2)
                begin
                    audio_fifo_rd_g2 <= 1'b1; // read group 2 FIFOs
                end
                else
                if (group==3'd3)
                begin
                    audio_fifo_rd_g3 <= 1'b1; // read group 3 FIFOs
                end
                else
                begin
                    audio_fifo_rd_g4 <= 1'b1; // read group 4 FIFOs
                end
            end // DBN
            DC : begin
                audio_fifo_rd_g1 <= 1'b0;  // one pulse
                audio_fifo_rd_g2 <= 1'b0;  // one pulse
                audio_fifo_rd_g3 <= 1'b0;  // one pulse
                audio_fifo_rd_g4 <= 1'b0;  // one pulse
                checksum <= checksum + ancillary_data[8:0];
                ancillary_data <= {
                    ~(                      // ~ of parity
                        data_word_count[5]
                        ^data_word_count[4]
                        ^data_word_count[3]
                        ^data_word_count[2]
                        ^data_word_count[1]
                        ^data_word_count[0]
                    ),
                    (                       // parity
                        data_word_count[5]
                        ^data_word_count[4]
                        ^data_word_count[3]
                        ^data_word_count[2]
                        ^data_word_count[1]
                        ^data_word_count[0]
                    ),
                    2'b00,
                    data_word_count[5:0]
                };
                // using 8 LSBs for calculation of the 26 bits of ch1 P
                // 2 bits are 0 which don't affect the parity and the other
                // 6 bits are the data_word_count bits
                // don't use b9 per SMPTE 272M-2004 10.7
`ifdef OLD_PARITY
                p_ch1 <= (
                        1'b0            // b8
                        ^ 1'b0          // b7
                        ^data_word_count[5]
                        ^data_word_count[4]
                        ^data_word_count[3]
                        ^data_word_count[2]
                        ^data_word_count[1]
                        ^data_word_count[0]
                );
`endif
                packet_state <= UDW;
                udw_count <= 4'd0;
                sample <= 3'd1;         // set to first sample
                // get data from FIFO
                if (group == 3'd1) // channels 1,2,3,4
                begin
                    // assign first sample of first four channels to 
                    // four internal channels
                    ich1_reg[23:4] <= ch1_fifo_data[19:0];
                    ich2_reg[23:4] <= ch2_fifo_data[19:0];
                    ich3_reg[23:4] <= ch3_fifo_data[19:0];
                    ich4_reg[23:4] <= ch4_fifo_data[19:0];
                    // U bit
                    ich1_U_reg <= ch1_fifo_data[20];
                    ich2_U_reg <= ch2_fifo_data[20];
                    ich3_U_reg <= ch3_fifo_data[20];
                    ich4_U_reg <= ch4_fifo_data[20];
                    // V bit
                    ich1_V_reg <= ch1_fifo_data[21];
                    ich2_V_reg <= ch2_fifo_data[21];
                    ich3_V_reg <= ch3_fifo_data[21];
                    ich4_V_reg <= ch4_fifo_data[21];
                    // C bit
                    ich1_C_reg <= ch1_fifo_data[22];
                    ich2_C_reg <= ch2_fifo_data[22];
                    ich3_C_reg <= ch3_fifo_data[22];
                    ich4_C_reg <= ch4_fifo_data[22];
                    // Z bit
                    ich1_Z_reg <= ch1_fifo_data[23];
                    ich2_Z_reg <= ch2_fifo_data[23];
                    ich3_Z_reg <= ch3_fifo_data[23];
                    ich4_Z_reg <= ch4_fifo_data[23];
                end
                else
                if (group == 3'd2) // channels 5,6,7,8
                begin
                    // assign first sample of second four channels to 
                    // four internal channels
                    ich1_reg[23:4] <= ch5_fifo_data[19:0];
                    ich2_reg[23:4] <= ch6_fifo_data[19:0];
                    ich3_reg[23:4] <= ch7_fifo_data[19:0];
                    ich4_reg[23:4] <= ch8_fifo_data[19:0];
                    // U bit
                    ich1_U_reg <= ch5_fifo_data[20];
                    ich2_U_reg <= ch6_fifo_data[20];
                    ich3_U_reg <= ch7_fifo_data[20];
                    ich4_U_reg <= ch8_fifo_data[20];
                    // V bit
                    ich1_V_reg <= ch5_fifo_data[21];
                    ich2_V_reg <= ch6_fifo_data[21];
                    ich3_V_reg <= ch7_fifo_data[21];
                    ich4_V_reg <= ch8_fifo_data[21];
                    // C bit
                    ich1_C_reg <= ch5_fifo_data[22];
                    ich2_C_reg <= ch6_fifo_data[22];
                    ich3_C_reg <= ch7_fifo_data[22];
                    ich4_C_reg <= ch8_fifo_data[22];
                    // Z bit
                    ich1_Z_reg <= ch5_fifo_data[23];
                    ich2_Z_reg <= ch6_fifo_data[23];
                    ich3_Z_reg <= ch7_fifo_data[23];
                    ich4_Z_reg <= ch8_fifo_data[23];
                end
                else
                if (group == 3'd3) // channels 9,10,11,12
                begin
                    // assign first sample of third four channels to 
                    // four internal channels
                    ich1_reg[23:4] <= ch9_fifo_data[19:0];
                    ich2_reg[23:4] <= ch10_fifo_data[19:0];
                    ich3_reg[23:4] <= ch11_fifo_data[19:0];
                    ich4_reg[23:4] <= ch12_fifo_data[19:0];
                    // U bit
                    ich1_U_reg <= ch9_fifo_data[20];
                    ich2_U_reg <= ch10_fifo_data[20];
                    ich3_U_reg <= ch11_fifo_data[20];
                    ich4_U_reg <= ch12_fifo_data[20];
                    // V bit
                    ich1_V_reg <= ch9_fifo_data[21];
                    ich2_V_reg <= ch10_fifo_data[21];
                    ich3_V_reg <= ch11_fifo_data[21];
                    ich4_V_reg <= ch12_fifo_data[21];
                    // C bit
                    ich1_C_reg <= ch9_fifo_data[22];
                    ich2_C_reg <= ch10_fifo_data[22];
                    ich3_C_reg <= ch11_fifo_data[22];
                    ich4_C_reg <= ch12_fifo_data[22];
                    // Z bit
                    ich1_Z_reg <= ch9_fifo_data[23];
                    ich2_Z_reg <= ch10_fifo_data[23];
                    ich3_Z_reg <= ch11_fifo_data[23];
                    ich4_Z_reg <= ch12_fifo_data[23];
                end
                else
                begin   // channels 13,14,15,16
                    // assign first sample of fourth four channels to 
                    // four internal channels
                    ich1_reg[23:4] <= ch13_fifo_data[19:0];
                    ich2_reg[23:4] <= ch14_fifo_data[19:0];
                    ich3_reg[23:4] <= ch15_fifo_data[19:0];
                    ich4_reg[23:4] <= ch16_fifo_data[19:0];
                    // U bit
                    ich1_U_reg <= ch13_fifo_data[20];
                    ich2_U_reg <= ch14_fifo_data[20];
                    ich3_U_reg <= ch15_fifo_data[20];
                    ich4_U_reg <= ch16_fifo_data[20];
                    // V bit
                    ich1_V_reg <= ch13_fifo_data[21];
                    ich2_V_reg <= ch14_fifo_data[21];
                    ich3_V_reg <= ch15_fifo_data[21];
                    ich4_V_reg <= ch16_fifo_data[21];
                    // C bit
                    ich1_C_reg <= ch13_fifo_data[22];
                    ich2_C_reg <= ch14_fifo_data[22];
                    ich3_C_reg <= ch15_fifo_data[22];
                    ich4_C_reg <= ch16_fifo_data[22];
                    // Z bit
                    ich1_Z_reg <= ch13_fifo_data[23];
                    ich2_Z_reg <= ch14_fifo_data[23];
                    ich3_Z_reg <= ch15_fifo_data[23];
                    ich4_Z_reg <= ch16_fifo_data[23];
                end
            end // DC
            UDW : begin
                case (udw_count)
                    // channel 1 of 4
                    // minimum two channels and they should come in
                    // pairs
                    0 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich1_reg[5+4],    // not b8
                            ich1_reg[5+4:0+4],   // aud 5-0
                            2'b00, // channel 0x00
                            ich1_Z_reg // Z bit
                        };
                        // first 8 bits come from the DC
                        // then 9 bits from here since b9 cannot be
                        // used
`ifdef OLD_PARITY
                        p_ch1 <= p_ch1 ^
`else
                        p_ch1 <=
`endif
                              ich1_reg[5+4]
                            ^ ich1_reg[4+4]
                            ^ ich1_reg[3+4]
                            ^ ich1_reg[2+4]
                            ^ ich1_reg[1+4]
                            ^ ich1_reg[0+4]
                            ^ 1'b0
                            ^ 1'b0
                            ^ ich1_Z_reg
                            ;
                        udw_count <= udw_count + 4'd1; 
                    end // 0
                    1 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich1_reg[14+4],    // not b8
                            ich1_reg[14+4:6+4]   // aud 14-6
                        };
                        p_ch1 <=    p_ch1 
                                    ^ich1_reg[14+4]
                                    ^ich1_reg[13+4]
                                    ^ich1_reg[12+4]
                                    ^ich1_reg[11+4]
                                    ^ich1_reg[10+4]
                                    ^ich1_reg[9+4]
                                    ^ich1_reg[8+4]
                                    ^ich1_reg[7+4]
                                    ^ich1_reg[6+4]
`ifdef OLD_PARITY
`else
                                    ^ich1_C_reg
                                    ^ich1_U_reg
                                    ^ich1_V_reg
                                    ^ich1_reg[19+4]
                                    ^ich1_reg[18+4]
                                    ^ich1_reg[17+4]
                                    ^ich1_reg[16+4]
                                    ^ich1_reg[15+4]
`endif
                                    ;
                        udw_count <= udw_count + 4'd1; 
                    end // 1
                    2 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~p_ch1,
                            p_ch1,  // calculated parity
                            ich1_C_reg,
                            ich1_U_reg,
                            ich1_V_reg,
                            ich1_reg[19+4:15+4]   // aud 19-15
                        };
                        udw_count <= udw_count + 4'd1; 
                        // 8 LSBs for parity of next channel
`ifdef OLD_PARITY
                        p_ch2 <= ich1_C_reg
                                 ^ ich1_U_reg
                                 ^ ich1_V_reg
                                 ^ ich1_reg[19+4]
                                 ^ ich1_reg[18+4]
                                 ^ ich1_reg[17+4]
                                 ^ ich1_reg[16+4]
                                 ^ ich1_reg[15+4];
`endif
                    end // 2
                    // channel 2 of 4
                    // minimum two channels and they should come in
                    // pairs
                    3 : begin
                        channel <= channel + 3'd1;
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich2_reg[5+4],    // not b8
                            ich2_reg[5+4:0+4],   // aud 5-0
                            2'b01, // channel 0x01
                            ich2_Z_reg // Z bit
                        };
                        // first 8 bits come from the previous channel
                        // then 9 bits from here since b9 cannot be
                        // used
`ifdef OLD_PARITY
                        p_ch2 <= p_ch2 ^
`else
                        p_ch2 <=
`endif
                              ich2_reg[5+4]
                            ^ ich2_reg[4+4]
                            ^ ich2_reg[3+4]
                            ^ ich2_reg[2+4]
                            ^ ich2_reg[1+4]
                            ^ ich2_reg[0+4]
                            ^ 1'b0
                            ^ 1'b1
                            ^ ich2_Z_reg;
                        udw_count <= udw_count + 4'd1; 
                    end // 3
                    4 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich2_reg[14+4],    // not b8
                            ich2_reg[14+4:6+4]   // aud 14-6
                        };
                        p_ch2 <=    p_ch2 
                                    ^ich2_reg[14+4]
                                    ^ich2_reg[13+4]
                                    ^ich2_reg[12+4]
                                    ^ich2_reg[11+4]
                                    ^ich2_reg[10+4]
                                    ^ich2_reg[9+4]
                                    ^ich2_reg[8+4]
                                    ^ich2_reg[7+4]
                                    ^ich2_reg[6+4]
`ifdef OLD_PARITY
`else
                                    ^ich2_C_reg
                                    ^ich2_U_reg
                                    ^ich2_V_reg
                                    ^ich2_reg[19+4]
                                    ^ich2_reg[18+4]
                                    ^ich2_reg[17+4]
                                    ^ich2_reg[16+4]
                                    ^ich2_reg[15+4]
`endif
                                 ;
                        udw_count <= udw_count + 4'd1; 
                    end // 4
                    5 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~p_ch2,
                            p_ch2,  // calculated parity
                            ich2_C_reg,
                            ich2_U_reg,
                            ich2_V_reg,
                            ich2_reg[19+4:15+4]   // aud 19-15
                        };
                        // 8 LSBs for parity of next channel
`ifdef OLD_PARITY
                        p_ch3 <= 
                                 ich2_C_reg
                                 ^ ich2_U_reg
                                 ^ ich2_V_reg
                                 ^ ich2_reg[19+4]
                                 ^ ich2_reg[18+4]
                                 ^ ich2_reg[17+4]
                                 ^ ich2_reg[16+4]
                                 ^ ich2_reg[15+4];
`endif
                        udw_count <= udw_count + 4'd1; 
                    end // 5
                    // channel 3 of 4
                    // minimum two channels and they should come in
                    // pairs
                    6 : begin
                        channel <= channel + 3'd1;
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich3_reg[5+4],    // not b8
                            ich3_reg[5+4:0+4],   // aud 5-0
                            2'b10, // channel 0x10
                            ich3_Z_reg // Z bit
                        };
                        // first 8 bits come from the previous channel
                        // then 9 bits from here since b9 cannot be
                        // used
`ifdef OLD_PARITY
                        p_ch3 <= p_ch3 ^
`else
                        p_ch3 <=
`endif
                              ich3_reg[5+4]
                            ^ ich3_reg[4+4]
                            ^ ich3_reg[3+4]
                            ^ ich3_reg[2+4]
                            ^ ich3_reg[1+4]
                            ^ ich3_reg[0+4]
                            ^ 1'b1
                            ^ 1'b0
                            ^ ich3_Z_reg
                            ;
                        udw_count <= udw_count + 4'd1; 
                    end // 6
                    7 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich3_reg[14+4],    // not b8
                            ich3_reg[14+4:6+4]   // aud 14-6
                        };
                        p_ch3 <=    p_ch3 
                                    ^ich3_reg[14+4]
                                    ^ich3_reg[13+4]
                                    ^ich3_reg[12+4]
                                    ^ich3_reg[11+4]
                                    ^ich3_reg[10+4]
                                    ^ich3_reg[9+4]
                                    ^ich3_reg[8+4]
                                    ^ich3_reg[7+4]
                                    ^ich3_reg[6+4]
`ifdef OLD_PARITY
`else
                                    ^ich3_C_reg
                                    ^ich3_U_reg
                                    ^ich3_V_reg
                                    ^ich3_reg[19+4]
                                    ^ich3_reg[18+4]
                                    ^ich3_reg[17+4]
                                    ^ich3_reg[16+4]
                                    ^ich3_reg[15+4]
`endif
                                    ;
                        udw_count <= udw_count + 4'd1; 
                    end // 7
                    8 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~p_ch3,
                            p_ch3,  // calculated parity
                            ich3_C_reg,
                            ich3_U_reg,
                            ich3_V_reg,
                            ich3_reg[19+4:15+4]   // aud 19-15
                        };
                        udw_count <= udw_count + 4'd1; 
                        // 8 LSBs for parity of next channel
`ifdef OLD_PARITY
                        p_ch4 <= 
                                   ich3_C_reg
                                 ^ ich3_U_reg
                                 ^ ich3_V_reg
                                 ^ ich3_reg[19+4]
                                 ^ ich3_reg[18+4]
                                 ^ ich3_reg[17+4]
                                 ^ ich3_reg[16+4]
                                 ^ ich3_reg[15+4];
`endif
                    end // 8
                    // channel 4 of 4
                    // minimum two channels and they should come in
                    // pairs
                    9 : begin
                        channel <= channel + 3'd1;
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich4_reg[5+4],    // not b8
                            ich4_reg[5+4:0+4],   // aud 5-0
                            2'b11, // channel 0x11
                            ich4_Z_reg // Z bit
                        };
                        // first 8 bits come from the DC
                        // then 9 bits from here since b9 cannot be
                        // used
`ifdef OLD_PARITY
                        p_ch4 <= p_ch4 ^
`else                        
                        p_ch4 <= 
`endif
                             ich4_reg[5+4]
                            ^ ich4_reg[4+4]
                            ^ ich4_reg[3+4]
                            ^ ich4_reg[2+4]
                            ^ ich4_reg[1+4]
                            ^ ich4_reg[0+4]
                            ^ 1'b1
                            ^ 1'b1
                            ^ ich4_Z_reg
                            ;
                        udw_count <= udw_count + 4'd1; 
                    end // 9
                    10 : begin
                        checksum <= checksum + ancillary_data[8:0];
                        ancillary_data <= {
                            ~ich4_reg[14+4],    // not b8
                            ich4_reg[14+4:6+4]   // aud 14-6
                        };
                        p_ch4 <=    p_ch4 
                                    ^ich4_reg[14+4]
                                    ^ich4_reg[13+4]
                                    ^ich4_reg[12+4]
                                    ^ich4_reg[11+4]
                                    ^ich4_reg[10+4]
                                    ^ich4_reg[9+4]
                                    ^ich4_reg[8+4]
                                    ^ich4_reg[7+4]
                                    ^ich4_reg[6+4]
`ifdef OLD_PARITY
`else
                                    ^ich4_C_reg
                                    ^ich4_U_reg
                                    ^ich4_V_reg
                                    ^ich4_reg[19+4]
                                    ^ich4_reg[18+4]
                                    ^ich4_reg[17+4]
                                    ^ich4_reg[16+4]
                                    ^ich4_reg[15+4]
`endif
                            ;
                        udw_count <= udw_count + 4'd1; 
                        // issue audio fifo read if audio_fifo_depth has not
                        // been reached
                        if (sample<audio_fifo_depth)
                        begin
                            if (group==3'd1)
                            begin
                                audio_fifo_rd_g1 <= 1'b1; // read group 1 FIFOs
                            end
                            else
                            if (group==3'd2)
                            begin
                                audio_fifo_rd_g2 <= 1'b1; // read group 2 FIFOs
                            end
                            else
                            if (group==3'd3)
                            begin
                                audio_fifo_rd_g3 <= 1'b1; // read group 3 FIFOs
                            end
                            else
                            begin
                                audio_fifo_rd_g4 <= 1'b1; // read group 4 FIFOs
                            end
                        end // if sample_lt_audio_fifo_depth
                    end // 10
                    11 : begin
                        audio_fifo_rd_g1 <= 1'b0;  // one pulse
                        audio_fifo_rd_g2 <= 1'b0;  // one pulse
                        audio_fifo_rd_g3 <= 1'b0;  // one pulse
                        audio_fifo_rd_g4 <= 1'b0;  // one pulse
                        ancillary_data <= {
                            ~p_ch4,
                            p_ch4,  // calculated parity
                            ich4_C_reg,
                            ich4_U_reg,
                            ich4_V_reg,
                            ich4_reg[19+4:15+4]   // aud 19-15
                        };
                        // get new samples in
                        if (sample<audio_fifo_depth)
                        begin
                            // accumulate
                            checksum <= checksum + ancillary_data[8:0];
                            sample <= sample + 3'd1;
                            udw_count <= 4'd0;
                            // get data from FIFO
                            if (group == 3'd1) // channels 1,2,3,4
                            begin
                                channel <= 5'd1;
                                // assign sample of first four channels to 
                                // four internal channels
                                ich1_reg[23:4] <= ch1_fifo_data[19:0];
                                ich2_reg[23:4] <= ch2_fifo_data[19:0];
                                ich3_reg[23:4] <= ch3_fifo_data[19:0];
                                ich4_reg[23:4] <= ch4_fifo_data[19:0];
                                // U bit
                                ich1_U_reg <= ch1_fifo_data[20];
                                ich2_U_reg <= ch2_fifo_data[20];
                                ich3_U_reg <= ch3_fifo_data[20];
                                ich4_U_reg <= ch4_fifo_data[20];
                                // V bit
                                ich1_V_reg <= ch1_fifo_data[21];
                                ich2_V_reg <= ch2_fifo_data[21];
                                ich3_V_reg <= ch3_fifo_data[21];
                                ich4_V_reg <= ch4_fifo_data[21];
                                // C bit
                                ich1_C_reg <= ch1_fifo_data[22];
                                ich2_C_reg <= ch2_fifo_data[22];
                                ich3_C_reg <= ch3_fifo_data[22];
                                ich4_C_reg <= ch4_fifo_data[22];
                                // Z bit
                                ich1_Z_reg <= ch1_fifo_data[23];
                                ich2_Z_reg <= ch2_fifo_data[23];
                                ich3_Z_reg <= ch3_fifo_data[23];
                                ich4_Z_reg <= ch4_fifo_data[23];
                            end
                            else
                            if (group == 3'd2) // channels 5,6,7,8
                            begin
                                channel <= 5'd5;
                                // assign sample of second four channels to 
                                // four internal channels
                                ich1_reg[23:4] <= ch5_fifo_data[19:0];
                                ich2_reg[23:4] <= ch6_fifo_data[19:0];
                                ich3_reg[23:4] <= ch7_fifo_data[19:0];
                                ich4_reg[23:4] <= ch8_fifo_data[19:0];
                                // U bit
                                ich1_U_reg <= ch5_fifo_data[20];
                                ich2_U_reg <= ch6_fifo_data[20];
                                ich3_U_reg <= ch7_fifo_data[20];
                                ich4_U_reg <= ch8_fifo_data[20];
                                // V bit
                                ich1_V_reg <= ch5_fifo_data[21];
                                ich2_V_reg <= ch6_fifo_data[21];
                                ich3_V_reg <= ch7_fifo_data[21];
                                ich4_V_reg <= ch8_fifo_data[21];
                                // C bit
                                ich1_C_reg <= ch5_fifo_data[22];
                                ich2_C_reg <= ch6_fifo_data[22];
                                ich3_C_reg <= ch7_fifo_data[22];
                                ich4_C_reg <= ch8_fifo_data[22];
                                // Z bit
                                ich1_Z_reg <= ch5_fifo_data[23];
                                ich2_Z_reg <= ch6_fifo_data[23];
                                ich3_Z_reg <= ch7_fifo_data[23];
                                ich4_Z_reg <= ch8_fifo_data[23];
                            end
                            else
                            if (group == 3'd3) // channels 9,10,11,12
                            begin
                                channel <= 5'd9;
                                // assign sample of third four channels to 
                                // four internal channels
                                ich1_reg[23:4] <= ch9_fifo_data[19:0];
                                ich2_reg[23:4] <= ch10_fifo_data[19:0];
                                ich3_reg[23:4] <= ch11_fifo_data[19:0];
                                ich4_reg[23:4] <= ch12_fifo_data[19:0];
                                // U bit
                                ich1_U_reg <= ch9_fifo_data[20];
                                ich2_U_reg <= ch10_fifo_data[20];
                                ich3_U_reg <= ch11_fifo_data[20];
                                ich4_U_reg <= ch12_fifo_data[20];
                                // V bit
                                ich1_V_reg <= ch9_fifo_data[21];
                                ich2_V_reg <= ch10_fifo_data[21];
                                ich3_V_reg <= ch11_fifo_data[21];
                                ich4_V_reg <= ch12_fifo_data[21];
                                // C bit
                                ich1_C_reg <= ch9_fifo_data[22];
                                ich2_C_reg <= ch10_fifo_data[22];
                                ich3_C_reg <= ch11_fifo_data[22];
                                ich4_C_reg <= ch12_fifo_data[22];
                                // Z bit
                                ich1_Z_reg <= ch9_fifo_data[23];
                                ich2_Z_reg <= ch10_fifo_data[23];
                                ich3_Z_reg <= ch11_fifo_data[23];
                                ich4_Z_reg <= ch12_fifo_data[23];
                            end
                            else
                            begin   // channels 13,14,15,16
                                channel <= 5'd13;
                                // assign sample of fourth four channels to 
                                // four internal channels
                                ich1_reg[23:4] <= ch13_fifo_data[19:0];
                                ich2_reg[23:4] <= ch14_fifo_data[19:0];
                                ich3_reg[23:4] <= ch15_fifo_data[19:0];
                                ich4_reg[23:4] <= ch16_fifo_data[19:0];
                                // U bit
                                ich1_U_reg <= ch13_fifo_data[20];
                                ich2_U_reg <= ch14_fifo_data[20];
                                ich3_U_reg <= ch15_fifo_data[20];
                                ich4_U_reg <= ch16_fifo_data[20];
                                // V bit
                                ich1_V_reg <= ch13_fifo_data[21];
                                ich2_V_reg <= ch14_fifo_data[21];
                                ich3_V_reg <= ch15_fifo_data[21];
                                ich4_V_reg <= ch16_fifo_data[21];
                                // C bit
                                ich1_C_reg <= ch13_fifo_data[22];
                                ich2_C_reg <= ch14_fifo_data[22];
                                ich3_C_reg <= ch15_fifo_data[22];
                                ich4_C_reg <= ch16_fifo_data[22];
                                // Z bit
                                ich1_Z_reg <= ch13_fifo_data[23];
                                ich2_Z_reg <= ch14_fifo_data[23];
                                ich3_Z_reg <= ch15_fifo_data[23];
                                ich4_Z_reg <= ch16_fifo_data[23];
                            end
                        end // if sample_lt_audio_fifo_depth
                        else
                        begin
                            // samples equal to audio fifo depth
                            // special calculation
                            checksum <= checksum 
                                + ancillary_data[8:0]
                                +
                                {p_ch4,  // calculated parity
                                ich4_C_reg,
                                ich4_U_reg,
                                ich4_V_reg,
                                ich4_reg[19+4:15+4]   // aud 19-15
                                }
                                ;
                            // sample count equal to fifo depth, move on
                            packet_state <= CS;
                            if (p24bit==1'b0)
                            begin
                                if (active_channels>(group<<3'd2))
                                begin
                                    group <= group + 3'd1;  // move to next group
                                    channel <= channel + 5'd1;
                                end
                            end // if p24bit_eq_0
                        end // if sample_eq_audio_fifo_depth
                    end // 11
                endcase
            end // UDW
            CS : begin
                // previously calculated including lower nine bits of
                // last ancillary_data
                ancillary_data <=
                    {
                        ~checksum[8],
                        checksum[8:0]
                    };
                if (p24bit==1'b0)
                begin
                    if (active_channels > channel)
                    begin
                        packet_state <= ADF_000;
                    end
                    else
                    begin
                        packet_state <= IDLE;
                    end
                end // p24bit_eq_0
                else
                begin
                    // go immediately to A_ADF_000
                    packet_state <= A_ADF_000;
                end // p24bit_eq_1
            end // CS
            // AUX Packets for 24-bit audio
            A_ADF_000 : begin
                ancillary_data <= 10'b0000_0000_00;
                packet_state <= A_ADF_3FF_1;
            end // A_ADF_000
            A_ADF_3FF_1 : begin
                ancillary_data <= 10'b1111_1111_11;
                packet_state <= A_ADF_3FF_2;
            end // A_ADF_3FF_1
            A_ADF_3FF_2 : begin
                ancillary_data <= 10'b1111_1111_11;
                packet_state <= A_DID;
                // reset checksum
                checksum <= 9'd0;
            end // A_ADF_3FF_2
            A_DID : begin
                if (group==3'd1)  // channels 1,2,3,4
                begin
                    ancillary_data <= 10'h1FE; // aux audio group 1
                    adid <= 10'h1FE;           // aux audio group 1
                end
                else
                if (group==3'd2) // channels 5,6,7,8
                begin              
                    ancillary_data <= 10'h2FC; // aux audio group 2
                    adid <= 10'h2FC;           // aux audio group 2
                end
                else
                if (group==3'd3)  // channels 9,10,11,12
                begin           
                    ancillary_data <= 10'h2FA; // aux audio group 3
                    adid <= 10'h2FA;           // aux audio group 3
                end
                else
                begin               // channels 13,14,15,16
                    ancillary_data <= 10'h1F8; // aux audio group 4
                    adid <= 10'h1F8;           // aux audio group 4
                end
                packet_state <= A_DBN;
                // reset sample for AUX packet processing
                sample <= 3'd1;
            end // A_DID
            A_DBN : begin
                checksum <= ancillary_data[8:0];
                ancillary_data <=
                    {
                    ~(  // not parity
                        dbn[7]
                        ^ dbn[6]
                        ^ dbn[5]
                        ^ dbn[4]
                        ^ dbn[3]
                        ^ dbn[2]
                        ^ dbn[1]
                        ^ dbn[0]
                    ),
                    (   // parity
                        dbn[7]
                        ^ dbn[6]
                        ^ dbn[5]
                        ^ dbn[4]
                        ^ dbn[3]
                        ^ dbn[2]
                        ^ dbn[1]
                        ^ dbn[0]
                    ),
                    dbn[7:0]
                    };
                packet_state <= A_DC;
                // audio_fifo_depth * 2, maximum 8
                data_word_count <=   (audio_fifo_depth<<1)   // *2
                                   ;
                // read mini-fifos data
                if (sample<audio_fifo_depth)
                begin
                    if (group==3'd1)
                    begin
                        mini_fifo_rd_g1 <= 1'b1; // read group 1 FIFOs
                    end
                    else
                    if (group==3'd2)
                    begin
                        mini_fifo_rd_g2 <= 1'b1; // read group 2 FIFOs
                    end
                    else
                    if (group==3'd3)
                    begin
                        mini_fifo_rd_g3 <= 1'b1; // read group 3 FIFOs
                    end
                    else
                    begin
                        mini_fifo_rd_g4 <= 1'b1; // read group 4 FIFOs
                    end
                end // if sample_lt_audio_fifo_depth
            end // A_DBN
            A_DC : begin
                // ensure single pulse
                mini_fifo_rd_g1 <= 1'b0;
                mini_fifo_rd_g2 <= 1'b0;
                mini_fifo_rd_g3 <= 1'b0;
                mini_fifo_rd_g4 <= 1'b0;
                checksum <= checksum + ancillary_data[8:0];
                ancillary_data <= {
                    ~(                      // ~ of parity
                        data_word_count[3]
                        ^data_word_count[2]
                        ^data_word_count[1]
                        ^data_word_count[0]
                    ),
                    (                       // parity
                        data_word_count[3]
                        ^data_word_count[2]
                        ^data_word_count[1]
                        ^data_word_count[0]
                    ),
                    4'b0000,
                    data_word_count[3:0]
                };
                // assign mini-fifos data
                if (group==3'd1)
                begin
                    ich1_reg[3:0] <= mini_fifo1_data;
                    ich2_reg[3:0] <= mini_fifo2_data;
                    ich3_reg[3:0] <= mini_fifo3_data;
                    ich4_reg[3:0] <= mini_fifo4_data;
                end
                else
                if (group==3'd2)
                begin
                    ich1_reg[3:0] <= mini_fifo5_data;
                    ich2_reg[3:0] <= mini_fifo6_data;
                    ich3_reg[3:0] <= mini_fifo7_data;
                    ich4_reg[3:0] <= mini_fifo8_data;
                end
                else
                if (group==3'd3)
                begin
                    ich1_reg[3:0] <= mini_fifo9_data;
                    ich2_reg[3:0] <= mini_fifo10_data;
                    ich3_reg[3:0] <= mini_fifo11_data;
                    ich4_reg[3:0] <= mini_fifo12_data;
                end
                else
                begin
                    ich1_reg[3:0] <= mini_fifo13_data;
                    ich2_reg[3:0] <= mini_fifo14_data;
                    ich3_reg[3:0] <= mini_fifo15_data;
                    ich4_reg[3:0] <= mini_fifo16_data;
                end
                packet_state <= A_UDW_1;
            end // A_DC
            A_UDW_1 : begin
                checksum <= checksum + ancillary_data[8:0];
                // use mini-fifos data
                ancillary_data <=
                    {
                    ~1'b0,  // ~a, SMPTE272M : 11.3
                    1'b0,   // a, SMPTE272M : 11.3
                    ich2_reg[3:0],
                    ich1_reg[3:0]
                    };
                // read mini-fifos data
                if (sample<audio_fifo_depth)
                begin
                    if (group==3'd1)
                    begin
                        mini_fifo_rd_g1 <= 1'b1; // read group 1 FIFOs
                    end
                    else
                    if (group==3'd2)
                    begin
                        mini_fifo_rd_g2 <= 1'b1; // read group 2 FIFOs
                    end
                    else
                    if (group==3'd3)
                    begin
                        mini_fifo_rd_g3 <= 1'b1; // read group 3 FIFOs
                    end
                    else
                    begin
                        mini_fifo_rd_g4 <= 1'b1; // read group 4 FIFOs
                    end
                end // if sample_lt_audio_fifo_depth
                packet_state <= A_UDW_2;
            end // A_UDW_2
            A_UDW_2 : begin
                // ensure single pulse
                mini_fifo_rd_g1 <= 1'b0;
                mini_fifo_rd_g2 <= 1'b0;
                mini_fifo_rd_g3 <= 1'b0;
                mini_fifo_rd_g4 <= 1'b0;
                sample <= sample + 3'd1;
                ancillary_data <=
                    {
                    ~1'b1,  // ~a, SMPTE272M : 11.3
                    1'b1,   // a, SMPTE272M : 11.3
                    ich4_reg[3:0],
                    ich3_reg[3:0]
                    };
                // check if all samples have been sent
                if (sample<audio_fifo_depth)
                begin
                    // not all samples have been sent
                    checksum <= checksum + ancillary_data[8:0];
                    // load internal channels
                    // assign mini-fifos data
                    if (group==3'd1)
                    begin
                        ich1_reg[3:0] <= mini_fifo1_data;
                        ich2_reg[3:0] <= mini_fifo2_data;
                        ich3_reg[3:0] <= mini_fifo3_data;
                        ich4_reg[3:0] <= mini_fifo4_data;
                    end
                    else
                    if (group==3'd2)
                    begin
                        ich1_reg[3:0] <= mini_fifo5_data;
                        ich2_reg[3:0] <= mini_fifo6_data;
                        ich3_reg[3:0] <= mini_fifo7_data;
                        ich4_reg[3:0] <= mini_fifo8_data;
                    end
                    else
                    if (group==3'd3)
                    begin
                        ich1_reg[3:0] <= mini_fifo9_data;
                        ich2_reg[3:0] <= mini_fifo10_data;
                        ich3_reg[3:0] <= mini_fifo11_data;
                        ich4_reg[3:0] <= mini_fifo12_data;
                    end
                    else
                    begin
                        ich1_reg[3:0] <= mini_fifo13_data;
                        ich2_reg[3:0] <= mini_fifo14_data;
                        ich3_reg[3:0] <= mini_fifo15_data;
                        ich4_reg[3:0] <= mini_fifo16_data;
                    end
                    packet_state <= A_UDW_1;
                end // if sample_lt_audio_fifo_depth
                else
                begin
                    // special checksum calculation to have checksum ready
                    checksum <= checksum 
                                + ancillary_data[8:0]
                                +
                                {
                                1'b1,   // a, SMPTE272M : 11.3
                                ich3_reg[3:0],
                                ich2_reg[3:0]
                                };
                    packet_state <= A_CS;
                end
            end // A_UDW_2
            A_CS : begin
                // send checksum
                ancillary_data <=
                    {
                        ~checksum[8],
                        checksum[8:0]
                    };
                // increment group if there are more channels to process
                if (active_channels > channel)
                begin
                    packet_state <= ADF_000;
                    group <= group + 3'd1;
                end
                else
                begin
                    packet_state <= IDLE;
                end
            end // A_CS
        endcase
    end

// fifo checking
wire ch1_fifo_read_when_empty;
assign ch1_fifo_read_when_empty = audio_fifo_rd_g1 & ch1_fifo_empty;

// input audio fifos
`ifdef CYCLONE_II
cyclone_II_sync_fifo_16x24 ch1_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data({ch1_Z_reg,ch1_C_reg,ch1_V_reg,ch1_U_reg,ch1_reg[23:4]}),
    .full(ch1_fifo_full),
    .usedw(ch1_fifo_depth),
    .rdreq(audio_fifo_rd_g1),
    .empty(ch1_fifo_empty),
    .q(ch1_fifo_data)
); // ch1_fifo

reg test2_toggle;
always @(posedge video_clk or negedge reset_n)
begin
	if (reset_n == 0) begin
	
		test2_flag <=1'b0;
		test2_toggle <=1'b0;
	end
	else begin
		test2_toggle <= ~test2_toggle;
		test2_flag <=test2_toggle;
	end
end

cyclone_II_sync_fifo_16x4 mini_ch1_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data(ch1_reg[3:0]),
    .full(mini_ch1_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g1),
    .empty(mini_ch1_fifo_empty),
    .q(mini_fifo1_data)
); // mini_ch1_fifo

cyclone_II_sync_fifo_16x24 ch2_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data({ch2_Z_reg,ch2_C_reg,ch2_V_reg,ch2_U_reg,ch2_reg[23:4]}),
    .full(ch2_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g1),
    .empty(ch2_fifo_empty),
    .q(ch2_fifo_data)
); // ch2_fifo

cyclone_II_sync_fifo_16x4 mini_ch2_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data(ch2_reg[3:0]),
    .full(mini_ch2_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g1),
    .empty(mini_ch2_fifo_empty),
    .q(mini_fifo2_data)
); // mini_ch2_fifo

cyclone_II_sync_fifo_16x24 ch3_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data({ch3_Z_reg,ch3_C_reg,ch3_V_reg,ch3_U_reg,ch3_reg[23:4]}),
    .full(ch3_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g1),
    .empty(ch3_fifo_empty),
    .q(ch3_fifo_data)
); // ch3_fifo

cyclone_II_sync_fifo_16x4 mini_ch3_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data(ch3_reg[3:0]),
    .full(mini_ch3_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g1),
    .empty(mini_ch3_fifo_empty),
    .q(mini_fifo3_data)
); // mini_ch3_fifo

cyclone_II_sync_fifo_16x24 ch4_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data({ch4_Z_reg,ch4_C_reg,ch4_V_reg,ch4_U_reg,ch4_reg[23:4]}),
    .full(ch4_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g1),
    .empty(ch4_fifo_empty),
    .q(ch4_fifo_data)
); // ch4_fifo

cyclone_II_sync_fifo_16x4 mini_ch4_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group1), // to write the sample just registered
    .data(ch4_reg[3:0]),
    .full(mini_ch4_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g1),
    .empty(mini_ch4_fifo_empty),
    .q(mini_fifo4_data)
); // mini_ch4_fifo

`ifndef SIMULATION
cyclone_II_sync_fifo_16x24 ch5_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data({ch5_Z_reg,ch5_C_reg,ch5_V_reg,ch5_U_reg,ch5_reg[23:4]}),
    .full(ch5_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g2),
    .empty(ch5_fifo_empty),
    .q(ch5_fifo_data)
); // ch5_fifo

cyclone_II_sync_fifo_16x4 mini_ch5_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data(ch5_reg[3:0]),
    .full(mini_ch5_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g2),
    .empty(mini_ch5_fifo_empty),
    .q(mini_fifo5_data)
); // mini_ch5_fifo

cyclone_II_sync_fifo_16x24 ch6_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data({ch6_Z_reg,ch6_C_reg,ch6_V_reg,ch6_U_reg,ch6_reg[23:4]}),
    .full(ch6_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g2),
    .empty(ch6_fifo_empty),
    .q(ch6_fifo_data)
); // ch6_fifo

cyclone_II_sync_fifo_16x4 mini_ch6_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data(ch6_reg[3:0]),
    .full(mini_ch6_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g2),
    .empty(mini_ch6_fifo_empty),
    .q(mini_fifo6_data)
); // mini_ch6_fifo

cyclone_II_sync_fifo_16x24 ch7_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data({ch7_Z_reg,ch7_C_reg,ch7_V_reg,ch7_U_reg,ch7_reg[23:4]}),
    .full(ch7_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g2),
    .empty(ch7_fifo_empty),
    .q(ch7_fifo_data)
); // ch7_fifo

cyclone_II_sync_fifo_16x4 mini_ch7_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data(ch7_reg[3:0]),
    .full(mini_ch7_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g2),
    .empty(mini_ch7_fifo_empty),
    .q(mini_fifo7_data)
); // mini_ch7_fifo

cyclone_II_sync_fifo_16x24 ch8_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data({ch8_Z_reg,ch8_C_reg,ch8_V_reg,ch8_U_reg,ch8_reg[23:4]}),
    .full(ch8_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g2),
    .empty(ch8_fifo_empty),
    .q(ch8_fifo_data)
); // ch8_fifo

cyclone_II_sync_fifo_16x4 mini_ch8_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group2), // to write the sample just registered
    .data(ch8_reg[3:0]),
    .full(mini_ch8_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g2),
    .empty(mini_ch8_fifo_empty),
    .q(mini_fifo8_data)
); // mini_ch8_fifo

cyclone_II_sync_fifo_16x24 ch9_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data({ch9_Z_reg,ch9_C_reg,ch9_V_reg,ch9_U_reg,ch9_reg[23:4]}),
    .full(ch9_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g3),
    .empty(ch9_fifo_empty),
    .q(ch9_fifo_data)
); // ch9_fifo

cyclone_II_sync_fifo_16x4 mini_ch9_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data(ch9_reg[3:0]),
    .full(mini_ch9_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g3),
    .empty(mini_ch9_fifo_empty),
    .q(mini_fifo9_data)
); // mini_ch9_fifo

cyclone_II_sync_fifo_16x24 ch10_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data({ch10_Z_reg,ch10_C_reg,ch10_V_reg,ch10_U_reg,ch10_reg[23:4]}),
    .full(ch10_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g3),
    .empty(ch10_fifo_empty),
    .q(ch10_fifo_data)
); // ch10_fifo

cyclone_II_sync_fifo_16x4 mini_ch10_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data(ch10_reg[3:0]),
    .full(mini_ch10_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g3),
    .empty(mini_ch10_fifo_empty),
    .q(mini_fifo10_data)
); // mini_ch10_fifo

cyclone_II_sync_fifo_16x24 ch11_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data({ch11_Z_reg,ch11_C_reg,ch11_V_reg,ch11_U_reg,ch11_reg[23:4]}),
    .full(ch11_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g3),
    .empty(ch11_fifo_empty),
    .q(ch11_fifo_data)
); // ch11_fifo

cyclone_II_sync_fifo_16x4 mini_ch11_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data(ch11_reg[3:0]),
    .full(mini_ch11_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g3),
    .empty(mini_ch11_fifo_empty),
    .q(mini_fifo11_data)
); // mini_ch11_fifo

cyclone_II_sync_fifo_16x24 ch12_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data({ch12_Z_reg,ch12_C_reg,ch12_V_reg,ch12_U_reg,ch12_reg[23:4]}),
    .full(ch12_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g3),
    .empty(ch12_fifo_empty),
    .q(ch12_fifo_data)
); // ch12_fifo

cyclone_II_sync_fifo_16x4 mini_ch12_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group3), // to write the sample just registered
    .data(ch12_reg[3:0]),
    .full(mini_ch12_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g3),
    .empty(mini_ch12_fifo_empty),
    .q(mini_fifo12_data)
); // mini_ch12_fifo

cyclone_II_sync_fifo_16x24 ch13_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data({ch13_Z_reg,ch13_C_reg,ch13_V_reg,ch13_U_reg,ch13_reg[23:4]}),
    .full(ch13_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g4),
    .empty(ch13_fifo_empty),
    .q(ch13_fifo_data)
); // ch13_fifo

cyclone_II_sync_fifo_16x4 mini_ch13_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data(ch13_reg[3:0]),
    .full(mini_ch13_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g4),
    .empty(mini_ch13_fifo_empty),
    .q(mini_fifo13_data)
); // mini_ch13_fifo

cyclone_II_sync_fifo_16x24 ch14_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data({ch14_Z_reg,ch14_C_reg,ch14_V_reg,ch14_U_reg,ch14_reg[23:4]}),
    .full(ch14_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g4),
    .empty(ch14_fifo_empty),
    .q(ch14_fifo_data)
); // ch14_fifo

cyclone_II_sync_fifo_16x4 mini_ch14_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data(ch14_reg[3:0]),
    .full(mini_ch14_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g4),
    .empty(mini_ch14_fifo_empty),
    .q(mini_fifo14_data)
); // mini_ch14_fifo

cyclone_II_sync_fifo_16x24 ch15_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data({ch15_Z_reg,ch15_C_reg,ch15_V_reg,ch15_U_reg,ch15_reg[23:4]}),
    .full(ch15_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g4),
    .empty(ch15_fifo_empty),
    .q(ch15_fifo_data)
); // ch15_fifo

cyclone_II_sync_fifo_16x4 mini_ch15_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data(ch15_reg[3:0]),
    .full(mini_ch15_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g4),
    .empty(mini_ch15_fifo_empty),
    .q(mini_fifo15_data)
); // mini_ch15_fifo

cyclone_II_sync_fifo_16x24 ch16_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data({ch16_Z_reg,ch16_C_reg,ch16_V_reg,ch16_U_reg,ch16_reg[23:4]}),
    .full(ch16_fifo_full),
    .usedw(),
    .rdreq(audio_fifo_rd_g4),
    .empty(ch16_fifo_empty),
    .q(ch16_fifo_data)
); // ch16_fifo

cyclone_II_sync_fifo_16x4 mini_ch16_fifo(
    .aclr(~reset_n),
    .clock(video_clk),
    .wrreq(write_fifo_group4), // to write the sample just registered
    .data(ch16_reg[3:0]),
    .full(mini_ch16_fifo_full),
    .usedw(),
    .rdreq(mini_fifo_rd_g4),
    .empty(mini_ch16_fifo_empty),
    .q(mini_fifo16_data)
); // mini_ch16_fifo

`endif
`endif
`ifdef SPARTAN_3
spartan_3_sync_fifo_16x24 ch1_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group1), // to write the sample just registered
    .din({ch1_Z_reg,ch1_C_reg,ch1_V_reg,ch1_U_reg,ch1_reg[23:4]}),
    .full(ch1_fifo_full),
    .data_count(ch1_fifo_depth),
    .rd_en(audio_fifo_rd_g1),
    .empty(ch1_fifo_empty),
    .dout(ch1_fifo_data)
); // ch1_fifo

spartan_3_sync_fifo_16x24 ch2_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group1), // to write the sample just registered
    .din({ch2_Z_reg,ch2_C_reg,ch2_V_reg,ch2_U_reg,ch2_reg[23:4]}),
    .full(ch2_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g1),
    .empty(ch2_fifo_empty),
    .dout(ch2_fifo_data)
); // ch2_fifo

spartan_3_sync_fifo_16x24 ch3_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group1), // to write the sample just registered
    .din({ch3_Z_reg,ch3_C_reg,ch3_V_reg,ch3_U_reg,ch3_reg[23:4]}),
    .full(ch3_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g1),
    .empty(ch3_fifo_empty),
    .dout(ch3_fifo_data)
); // ch3_fifo

spartan_3_sync_fifo_16x24 ch4_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group1), // to write the sample just registered
    .din({ch4_Z_reg,ch4_C_reg,ch4_V_reg,ch4_U_reg,ch4_reg[23:4]}),
    .full(ch4_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g1),
    .empty(ch4_fifo_empty),
    .dout(ch4_fifo_data)
); // ch4_fifo

spartan_3_sync_fifo_16x24 ch5_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group2), // to write the sample just registered
    .din({ch5_Z_reg,ch5_C_reg,ch5_V_reg,ch5_U_reg,ch5_reg[23:4]}),
    .full(ch5_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g2),
    .empty(ch5_fifo_empty),
    .dout(ch5_fifo_data)
); // ch5_fifo

spartan_3_sync_fifo_16x24 ch6_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group2), // to write the sample just registered
    .din({ch6_Z_reg,ch6_C_reg,ch6_V_reg,ch6_U_reg,ch6_reg[23:4]}),
    .full(ch6_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g2),
    .empty(ch6_fifo_empty),
    .dout(ch6_fifo_data)
); // ch6_fifo

spartan_3_sync_fifo_16x24 ch7_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group2), // to write the sample just registered
    .din({ch7_Z_reg,ch7_C_reg,ch7_V_reg,ch7_U_reg,ch7_reg[23:4]}),
    .full(ch7_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g2),
    .empty(ch7_fifo_empty),
    .dout(ch7_fifo_data)
); // ch7_fifo

spartan_3_sync_fifo_16x24 ch8_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group2), // to write the sample just registered
    .din({ch8_Z_reg,ch8_C_reg,ch8_V_reg,ch8_U_reg,ch8_reg[23:4]}),
    .full(ch8_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g2),
    .empty(ch8_fifo_empty),
    .dout(ch8_fifo_data)
); // ch8_fifo

spartan_3_sync_fifo_16x24 ch9_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group3), // to write the sample just registered
    .din({ch9_Z_reg,ch9_C_reg,ch9_V_reg,ch9_U_reg,ch9_reg[23:4]}),
    .full(ch9_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g3),
    .empty(ch9_fifo_empty),
    .dout(ch9_fifo_data)
); // ch9_fifo

spartan_3_sync_fifo_16x24 ch10_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group3), // to write the sample just registered
    .din({ch10_Z_reg,ch10_C_reg,ch10_V_reg,ch10_U_reg,ch10_reg[23:4]}),
    .full(ch10_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g3),
    .empty(ch10_fifo_empty),
    .dout(ch10_fifo_data)
); // ch10_fifo

spartan_3_sync_fifo_16x24 ch11_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group3), // to write the sample just registered
    .din({ch11_Z_reg,ch11_C_reg,ch11_V_reg,ch11_U_reg,ch11_reg[23:4]}),
    .full(ch11_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g3),
    .empty(ch11_fifo_empty),
    .dout(ch11_fifo_data)
); // ch11_fifo

spartan_3_sync_fifo_16x24 ch12_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group3), // to write the sample just registered
    .din({ch12_Z_reg,ch12_C_reg,ch12_V_reg,ch12_U_reg,ch12_reg[23:4]}),
    .full(ch12_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g3),
    .empty(ch12_fifo_empty),
    .dout(ch12_fifo_data)
); // ch12_fifo

spartan_3_sync_fifo_16x24 ch13_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group4), // to write the sample just registered
    .din({ch13_Z_reg,ch13_C_reg,ch13_V_reg,ch13_U_reg,ch13_reg[23:4]}),
    .full(ch13_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g4),
    .empty(ch13_fifo_empty),
    .dout(ch13_fifo_data)
); // ch13_fifo

spartan_3_sync_fifo_16x24 ch14_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group4), // to write the sample just registered
    .din({ch14_Z_reg,ch14_C_reg,ch14_V_reg,ch14_U_reg,ch14_reg[23:4]}),
    .full(ch14_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g4),
    .empty(ch14_fifo_empty),
    .dout(ch14_fifo_data)
); // ch14_fifo

spartan_3_sync_fifo_16x24 ch15_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group4), // to write the sample just registered
    .din({ch15_Z_reg,ch15_C_reg,ch15_V_reg,ch15_U_reg,ch15_reg[23:4]}),
    .full(ch15_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g4),
    .empty(ch15_fifo_empty),
    .dout(ch15_fifo_data)
); // ch15_fifo

spartan_3_sync_fifo_16x24 ch16_fifo(
    .rst(~reset_n),
    .clk(video_clk),
    .wr_en(write_fifo_group4), // to write the sample just registered
    .din({ch16_Z_reg,ch16_C_reg,ch16_V_reg,ch16_U_reg,ch16_reg[23:4]}),
    .full(ch16_fifo_full),
    .data_count(),
    .rd_en(audio_fifo_rd_g4),
    .empty(ch16_fifo_empty),
    .dout(ch16_fifo_data)
); // ch16_fifo

`endif
`ifdef XP
xp_sync_fifo_16x24 ch1_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group1),
    .Data({ch1_Z_reg,ch1_C_reg,ch1_V_reg,ch1_U_reg,ch1_reg[23:4]}),
    .Full(ch1_fifo_full),
    .WCNT(ch1_fifo_depth),
    .RdEn(audio_fifo_rd_g1),
    .Empty(ch1_fifo_empty),
    .Q(ch1_fifo_data)
);

xp_sync_fifo_16x24 ch2_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group1),
    .Data({ch2_Z_reg,ch2_C_reg,ch2_V_reg,ch2_U_reg,ch2_reg[23:4]}),
    .Full(ch2_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g1),
    .Empty(ch2_fifo_empty),
    .Q(ch2_fifo_data)
);

xp_sync_fifo_16x24 ch3_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group1),
    .Data({ch3_Z_reg,ch3_C_reg,ch3_V_reg,ch3_U_reg,ch3_reg[23:4]}),
    .Full(ch3_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g1),
    .Empty(ch3_fifo_empty),
    .Q(ch3_fifo_data)
);

xp_sync_fifo_16x24 ch4_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group1),
    .Data({ch4_Z_reg,ch4_C_reg,ch4_V_reg,ch4_U_reg,ch4_reg[23:4]}),
    .Full(ch4_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g1),
    .Empty(ch4_fifo_empty),
    .Q(ch4_fifo_data)
);

xp_sync_fifo_16x24 ch5_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group2),
    .Data({ch5_Z_reg,ch5_C_reg,ch5_V_reg,ch5_U_reg,ch5_reg[23:4]}),
    .Full(ch5_fifo_full),
    .WCNT(ch5_fifo_depth),
    .RdEn(audio_fifo_rd_g2),
    .Empty(ch5_fifo_empty),
    .Q(ch5_fifo_data)
);

xp_sync_fifo_16x24 ch6_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group2),
    .Data({ch6_Z_reg,ch6_C_reg,ch6_V_reg,ch6_U_reg,ch6_reg[23:4]}),
    .Full(ch6_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g2),
    .Empty(ch6_fifo_empty),
    .Q(ch6_fifo_data)
);

xp_sync_fifo_16x24 ch7_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group2),
    .Data({ch7_Z_reg,ch7_C_reg,ch7_V_reg,ch7_U_reg,ch7_reg[23:4]}),
    .Full(ch7_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g2),
    .Empty(ch7_fifo_empty),
    .Q(ch7_fifo_data)
);

xp_sync_fifo_16x24 ch8_fifo(
    .Reset(~reset_n),
    .Clock(video_clk),
    .WrEn(write_fifo_group2),
    .Data({ch8_Z_reg,ch8_C_reg,ch8_V_reg,ch8_U_reg,ch8_reg[23:4]}),
    .Full(ch8_fifo_full),
    .WCNT(),
    .RdEn(audio_fifo_rd_g2),
    .Empty(ch8_fifo_empty),
    .Q(ch8_fifo_data)
);

`endif

endmodule // vc_272m_291mo
