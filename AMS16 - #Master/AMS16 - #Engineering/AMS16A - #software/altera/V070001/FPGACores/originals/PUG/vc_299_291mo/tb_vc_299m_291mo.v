// tb_vc_299m_291mo.v
// testbench for vc_272m_291mo PugMedia core
// BY : Raul Lopez, PugMedia Inc.
// DATE OF CREATION: June 25, 2007 based on tb_vc_272m_291mo.v
// Copyright 2007 PugMedia Inc, All rights reserved
`timescale 1 ns / 1 ps
`default_nettype none
// ERROR GENERATION
//`define BAD_SWITCH
// NTSC
//`define STANDARD 1
//`define CLOCK_COUNT 1716
//******************
// 1080i
//`define STANDARD 1'b0
//*******************
// 720p
`define STANDARD 1'b1
// timing
// 60Mhz or 59.94Mhz
`define T50HZ   1'b0
// 50MHz
//`define T50HZ 1'b1
`define C2Q 0.1
module tb_vc_299m_291mo;
reg tb_clk;
reg tb_audio_clk;   // 48 KHz is not a submultiple of either 74.25 MHz or
                    // 74.25/1.001 MHz so in simulation the clocks will
                    // only approximate the behavior in HW

initial begin
    tb_audio_clk = 1'b1;
    forever #10416.66 tb_audio_clk = ~tb_audio_clk;  // 
end

// 74.25Mhz
/*initial begin
    tb_clk <= #`C2Q 1'b1;
`ifdef T50HZ
    forever #6.73 tb_clk = ~tb_clk; // 13.46 ns period
`else
    forever #6.74 tb_clk = ~tb_clk; // 13.48 ns period
`endif
end*/

//74.25 Mhz
/*initial begin
    tb_clk <= #`C2Q 1'b1;
    forever #6.734 tb_clk = ~tb_clk; // 13.468 ns period
end*/

// 148.5Mhz
/*initial begin
    tb_clk <= #`C2Q 1'b1;
`ifdef T50HZ
    forever #3.367 tb_clk = ~tb_clk; // 6.73401 ns period 148.5 Mhz
`else
    forever #3.370 tb_clk = ~tb_clk; // 6.74082 ns period 148.35 Mhz
`endif
end*/

//148.5 testing for for 1080p 60hz
/*initial begin
    tb_clk <= #`C2Q 1'b1;
    forever #3.367 tb_clk = ~tb_clk; // 6.73401 ns period
end*/

//148.35 testing for for 1080p 59.94hz
initial begin
    tb_clk <= #`C2Q 1'b1;
    forever #3.37041 tb_clk = ~tb_clk; // 6.74082 ns period
end

reg tb_reset_n;
reg tb_reset_sync_n;            // synchronized reset_n release with clk
                                // and audio clock at logic 0
initial tb_reset_sync_n = 1'b1;
always @(posedge tb_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        tb_reset_sync_n <= #`C2Q 1'b0;
    end
    else
    begin
        if (tb_audio_clk==1'b0)
        begin
            tb_reset_sync_n <= #`C2Q 1'b1;
        end
    end
wire [9:0] tb_ancillary_datao_y;
wire [9:0] tb_ancillary_datao_c;
wire [19:0] tb_ancillary_datai;
wire tb_hblanking;            // from SMPTE 274M/296M encoder
wire tb_hactive;              // from SMPTE 274M/296M encoder
wire tb_vactive;              // from SMPTE 274M/296M encoder
wire [10:0] tb_line;          // from SMPTE 274M/296M encoder
reg ch1_V_random, ch1_U_random, ch1_C_random, ch1_Z_random;
reg ch2_V_random, ch2_U_random, ch2_C_random, ch2_Z_random;
reg ch3_V_random, ch3_U_random, ch3_C_random, ch3_Z_random;
reg ch4_V_random, ch4_U_random, ch4_C_random, ch4_Z_random;
reg ch5_V_random, ch5_U_random, ch5_C_random, ch5_Z_random;
reg ch6_V_random, ch6_U_random, ch6_C_random, ch6_Z_random;
reg ch7_V_random, ch7_U_random, ch7_C_random, ch7_Z_random;
reg ch8_V_random, ch8_U_random, ch8_C_random, ch8_Z_random;
reg ch9_V_random, ch9_U_random, ch9_C_random, ch9_Z_random;
reg ch10_V_random, ch10_U_random, ch10_C_random, ch10_Z_random;
reg ch11_V_random, ch11_U_random, ch11_C_random, ch11_Z_random;
reg ch12_V_random, ch12_U_random, ch12_C_random, ch12_Z_random;
reg ch13_V_random, ch13_U_random, ch13_C_random, ch13_Z_random;
reg ch14_V_random, ch14_U_random, ch14_C_random, ch14_Z_random;
reg ch15_V_random, ch15_U_random, ch15_C_random, ch15_Z_random;
reg ch16_V_random, ch16_U_random, ch16_C_random, ch16_Z_random;
reg ch1_P_random, ch2_P_random, ch3_P_random, ch4_P_random;
reg ch5_P_random, ch6_P_random, ch7_P_random, ch8_P_random;
reg ch9_P_random, ch10_P_random, ch11_P_random, ch12_P_random;
reg ch13_P_random, ch14_P_random, ch15_P_random, ch16_P_random;

// random number generation
always @(posedge tb_audio_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        ch1_V_random <= #`C2Q 1'b0;
        ch1_U_random <= #`C2Q 1'b0;
        ch1_C_random <= #`C2Q 1'b0;
        ch1_Z_random <= #`C2Q 1'b0;
        ch2_V_random <= #`C2Q 1'b0;
        ch2_U_random <= #`C2Q 1'b0;
        ch2_C_random <= #`C2Q 1'b0;
        ch2_Z_random <= #`C2Q 1'b0;
        ch3_V_random <= #`C2Q 1'b0;
        ch3_U_random <= #`C2Q 1'b0;
        ch3_C_random <= #`C2Q 1'b0;
        ch3_Z_random <= #`C2Q 1'b0;
        ch4_V_random <= #`C2Q 1'b0;
        ch4_U_random <= #`C2Q 1'b0;
        ch4_C_random <= #`C2Q 1'b0;
        ch4_Z_random <= #`C2Q 1'b0;
        ch5_V_random <= #`C2Q 1'b0;
        ch5_U_random <= #`C2Q 1'b0;
        ch5_C_random <= #`C2Q 1'b0;
        ch5_Z_random <= #`C2Q 1'b0;
        ch6_V_random <= #`C2Q 1'b0;
        ch6_U_random <= #`C2Q 1'b0;
        ch6_C_random <= #`C2Q 1'b0;
        ch6_Z_random <= #`C2Q 1'b0;
        ch7_V_random <= #`C2Q 1'b0;
        ch7_U_random <= #`C2Q 1'b0;
        ch7_C_random <= #`C2Q 1'b0;
        ch7_Z_random <= #`C2Q 1'b0;
        ch8_V_random <= #`C2Q 1'b0;
        ch8_U_random <= #`C2Q 1'b0;
        ch8_C_random <= #`C2Q 1'b0;
        ch8_Z_random <= #`C2Q 1'b0;
        ch9_V_random <= #`C2Q 1'b0;
        ch9_U_random <= #`C2Q 1'b0;
        ch9_C_random <= #`C2Q 1'b0;
        ch9_Z_random <= #`C2Q 1'b0;
        ch10_V_random <= #`C2Q 1'b0;
        ch10_U_random <= #`C2Q 1'b0;
        ch10_C_random <= #`C2Q 1'b0;
        ch10_Z_random <= #`C2Q 1'b0;
        ch11_V_random <= #`C2Q 1'b0;
        ch11_U_random <= #`C2Q 1'b0;
        ch11_C_random <= #`C2Q 1'b0;
        ch11_Z_random <= #`C2Q 1'b0;
        ch12_V_random <= #`C2Q 1'b0;
        ch12_U_random <= #`C2Q 1'b0;
        ch12_C_random <= #`C2Q 1'b0;
        ch12_Z_random <= #`C2Q 1'b0;
        ch13_V_random <= #`C2Q 1'b0;
        ch13_U_random <= #`C2Q 1'b0;
        ch13_C_random <= #`C2Q 1'b0;
        ch13_Z_random <= #`C2Q 1'b0;
        ch14_V_random <= #`C2Q 1'b0;
        ch14_U_random <= #`C2Q 1'b0;
        ch14_C_random <= #`C2Q 1'b0;
        ch14_Z_random <= #`C2Q 1'b0;
        ch15_V_random <= #`C2Q 1'b0;
        ch15_U_random <= #`C2Q 1'b0;
        ch15_C_random <= #`C2Q 1'b0;
        ch15_Z_random <= #`C2Q 1'b0;
        ch16_V_random <= #`C2Q 1'b0;
        ch16_U_random <= #`C2Q 1'b0;
        ch16_C_random <= #`C2Q 1'b0;
        ch16_Z_random <= #`C2Q 1'b0;
        ch1_P_random <= #`C2Q 1'b0;
        ch2_P_random <= #`C2Q 1'b0;
        ch3_P_random <= #`C2Q 1'b0;
        ch4_P_random <= #`C2Q 1'b0;
        ch5_P_random <= #`C2Q 1'b0;
        ch6_P_random <= #`C2Q 1'b0;
        ch7_P_random <= #`C2Q 1'b0;
        ch8_P_random <= #`C2Q 1'b0;
        ch9_P_random <= #`C2Q 1'b0;
        ch10_P_random <= #`C2Q 1'b0;
        ch11_P_random <= #`C2Q 1'b0;
        ch12_P_random <= #`C2Q 1'b0;
        ch13_P_random <= #`C2Q 1'b0;
        ch14_P_random <= #`C2Q 1'b0;
        ch15_P_random <= #`C2Q 1'b0;
        ch16_P_random <= #`C2Q 1'b0;
    end
    else
    begin
        ch1_V_random <= #`C2Q $random;
        ch1_U_random <= #`C2Q $random;
        ch1_C_random <= #`C2Q $random;
        ch1_Z_random <= #`C2Q $random;
        ch2_V_random <= #`C2Q $random;
        ch2_U_random <= #`C2Q $random;
        ch2_C_random <= #`C2Q $random;
        ch2_Z_random <= #`C2Q $random;
        ch3_V_random <= #`C2Q $random;
        ch3_U_random <= #`C2Q $random;
        ch3_C_random <= #`C2Q $random;
        ch3_Z_random <= #`C2Q $random;
        ch4_V_random <= #`C2Q $random;
        ch4_U_random <= #`C2Q $random;
        ch4_C_random <= #`C2Q $random;
        ch4_Z_random <= #`C2Q $random;
        ch5_V_random <= #`C2Q $random;
        ch5_U_random <= #`C2Q $random;
        ch5_C_random <= #`C2Q $random;
        ch5_Z_random <= #`C2Q $random;
        ch6_V_random <= #`C2Q $random;
        ch6_U_random <= #`C2Q $random;
        ch6_C_random <= #`C2Q $random;
        ch6_Z_random <= #`C2Q $random;
        ch7_V_random <= #`C2Q $random;
        ch7_U_random <= #`C2Q $random;
        ch7_C_random <= #`C2Q $random;
        ch7_Z_random <= #`C2Q $random;
        ch8_V_random <= #`C2Q $random;
        ch8_U_random <= #`C2Q $random;
        ch8_C_random <= #`C2Q $random;
        ch8_Z_random <= #`C2Q $random;
        ch9_V_random <= #`C2Q $random;
        ch9_U_random <= #`C2Q $random;
        ch9_C_random <= #`C2Q $random;
        ch9_Z_random <= #`C2Q $random;
        ch10_V_random <= #`C2Q $random;
        ch10_U_random <= #`C2Q $random;
        ch10_C_random <= #`C2Q $random;
        ch10_Z_random <= #`C2Q $random;
        ch11_V_random <= #`C2Q $random;
        ch11_U_random <= #`C2Q $random;
        ch11_C_random <= #`C2Q $random;
        ch11_Z_random <= #`C2Q $random;
        ch12_V_random <= #`C2Q $random;
        ch12_U_random <= #`C2Q $random;
        ch12_C_random <= #`C2Q $random;
        ch12_Z_random <= #`C2Q $random;
        ch13_V_random <= #`C2Q $random;
        ch13_U_random <= #`C2Q $random;
        ch13_C_random <= #`C2Q $random;
        ch13_Z_random <= #`C2Q $random;
        ch14_V_random <= #`C2Q $random;
        ch14_U_random <= #`C2Q $random;
        ch14_C_random <= #`C2Q $random;
        ch14_Z_random <= #`C2Q $random;
        ch15_V_random <= #`C2Q $random;
        ch15_U_random <= #`C2Q $random;
        ch15_C_random <= #`C2Q $random;
        ch15_Z_random <= #`C2Q $random;
        ch16_V_random <= #`C2Q $random;
        ch16_U_random <= #`C2Q $random;
        ch16_C_random <= #`C2Q $random;
        ch16_Z_random <= #`C2Q $random;
        ch1_P_random <= #`C2Q $random;
        ch2_P_random <= #`C2Q $random;
        ch3_P_random <= #`C2Q $random;
        ch4_P_random <= #`C2Q $random;
        ch5_P_random <= #`C2Q $random;
        ch6_P_random <= #`C2Q $random;
        ch7_P_random <= #`C2Q $random;
        ch8_P_random <= #`C2Q $random;
        ch9_P_random <= #`C2Q $random;
        ch10_P_random <= #`C2Q $random;
        ch11_P_random <= #`C2Q $random;
        ch12_P_random <= #`C2Q $random;
        ch13_P_random <= #`C2Q $random;
        ch14_P_random <= #`C2Q $random;
        ch15_P_random <= #`C2Q $random;
        ch16_P_random <= #`C2Q $random;
    end
reg tb_manual_reset_n;
initial begin
    tb_manual_reset_n = 1'b1;
    #15000;
    tb_manual_reset_n = 1'b0;
    #10;
    tb_manual_reset_n = 1'b1;
end

wire [9:0] tb_data_y;
wire [9:0] tb_data_c;
// vc_274m_296mo instantiation
vc_274m_296mo vc_274m_296mo_inst(
    .clk(tb_clk),
`ifdef BAD_SWITCH
    .reset_n(tb_reset_n & tb_manual_reset_n),
`else
    .reset_n(tb_reset_n),
`endif
    //.format({1'b0,`STANDARD}),
//**********************
    .format(2'b10),
//********************
    .p50Hz(`T50HZ),
    .anc_y(tb_ancillary_datao_y),
    .anc_c(tb_ancillary_datao_c),
    .video_in_y(10'h040),
    .video_in_c(10'h200),
    .hblanking(tb_hblanking),
    .line(tb_line),
    .hactive(tb_hactive),
    .vactive(tb_vactive),
    .vanc(),
    .data_y(tb_data_y),
    .data_c(tb_data_c)
); // vc_656o_inst

// vc_274m_296mi instantiation to verify output data of vc_274m_296mo 
// with embedded audio
wire tb_hdi_p720p;
wire tb_hdi_lock;
wire tb_hdi_valid;
wire [9:0] hanc_c;
wire [9:0] hanc_y;
wire hanc;
vc_274m_296mi vc_274m_296mi_inst(
    // inputs
    .clk(tb_clk),
    .reset_n(tb_reset_n),
    .data_y(tb_data_y),
    .data_c(tb_data_c),
    // outputs
    .video_data_y(),
    .video_data_c(),
    .hanc_y(hanc_y),
    .hanc_c(hanc_c),
    .hanc(hanc),
    .vanc_y(),
    .vanc_c(),
    .lock(),
    .timing(),
    .progressive(),
    .error(),
    .H(),
    .V(),
    .F()
); // vc_274m_296mi_inst

// second 48 KHz clock
reg tb_audio_clk_2;
initial begin
    #103.34;                // give phase offset
    tb_audio_clk_2 = 1'b1;
    forever #10416.66 tb_audio_clk_2 = ~tb_audio_clk_2;  // 
end

// vc_299m_291mi
vc_299m_291mi vc_299m_291mi_inst(
    .reset_n(tb_reset_n),
    .video_clk(tb_clk),
    .audio_clk(tb_audio_clk_2),
    .hanc(hanc),
    .packet_stream_y(hanc_y),
    .packet_stream_c(hanc_c)
);

reg [23:0] count;
always @(posedge tb_audio_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        count <= #`C2Q 24'd0;
    end
    else
    begin
        count <= #`C2Q count + 24'd16;
    end

initial begin
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame

    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame

    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame

    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame

    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    #33000000; // one frame
    $stop;
end
wire [23:0] out_left_1;
wire [23:0] out_right_1;
wire U_left_1, V_left_1, C_left_1, Z_left_1, P_left_1;
wire U_right_1, V_right_1, C_right_1, Z_right_1,P_right_1;
vc_sinwave vc_sinwave_1_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_1),
    .V_left(V_left_1),
    .C_left(C_left_1),
    .Z_left(Z_left_1),
    .P_left(P_left_1),
    .U_right(U_right_1),
    .V_right(V_right_1),
    .C_right(C_right_1),
    .Z_right(Z_right_1),
    .P_right(P_right_1),
    .out_left(out_left_1),
    .out_right(out_right_1)
);
wire [23:0] out_left_2;
wire [23:0] out_right_2;
wire U_left_2, V_left_2, C_left_2, Z_left_2, P_left_2;
wire U_right_2, V_right_2, C_right_2, Z_right_2,P_right_2;
vc_sinwave vc_sinwave_2_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b1),    // 400 Hz
    .freq_right(1'b0),   // 1 KHz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_2),
    .V_left(V_left_2),
    .C_left(C_left_2),
    .Z_left(Z_left_2),
    .P_left(P_left_2),
    .U_right(U_right_2),
    .V_right(V_right_2),
    .C_right(C_right_2),
    .Z_right(Z_right_2),
    .P_right(P_right_2),
    .out_left(out_left_2),
    .out_right(out_right_2)
);
wire [23:0] out_left_3;
wire [23:0] out_right_3;
wire U_left_3, V_left_3, C_left_3, Z_left_3, P_left_3;
wire U_right_3, V_right_3, C_right_3, Z_right_3,P_right_3;
vc_sinwave vc_sinwave_3_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_3),
    .V_left(V_left_3),
    .C_left(C_left_3),
    .Z_left(Z_left_3),
    .P_left(P_left_3),
    .U_right(U_right_3),
    .V_right(V_right_3),
    .C_right(C_right_3),
    .Z_right(Z_right_3),
    .P_right(P_right_3),
    .out_left(out_left_3),
    .out_right(out_right_3)
);
wire [23:0] out_left_4;
wire [23:0] out_right_4;
wire U_left_4, V_left_4, C_left_4, Z_left_4, P_left_4;
wire U_right_4, V_right_4, C_right_4, Z_right_4,P_right_4;
vc_sinwave vc_sinwave_4_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b1),    // 400 Hz
    .freq_right(1'b0),   // 1 KHz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_4),
    .V_left(V_left_4),
    .C_left(C_left_4),
    .Z_left(Z_left_4),
    .P_left(P_left_4),
    .U_right(U_right_4),
    .V_right(V_right_4),
    .C_right(C_right_4),
    .Z_right(Z_right_4),
    .P_right(P_right_4),
    .out_left(out_left_4),
    .out_right(out_right_4)
);

wire [23:0] out_left_5;
wire [23:0] out_right_5;
wire U_left_5, V_left_5, C_left_5, Z_left_5, P_left_5;
wire U_right_5, V_right_5, C_right_5, Z_right_5, P_right_5;
vc_sinwave vc_sinwave_5_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd0),   // 0 dBFS
    .level_right(2'd0),  // 0 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_5),
    .V_left(V_left_5),
    .C_left(C_left_5),
    .Z_left(Z_left_5),
    .P_left(P_left_5),
    .U_right(U_right_5),
    .V_right(V_right_5),
    .C_right(C_right_5),
    .Z_right(Z_right_5),
    .P_right(P_right_5),
    .out_left(out_left_5),
    .out_right(out_right_5)
);

wire [23:0] out_left_6;
wire [23:0] out_right_6;
wire U_left_6, V_left_6, C_left_6, Z_left_6, P_left_6;
wire U_right_6, V_right_6, C_right_6, Z_right_6, P_right_6;
vc_sinwave vc_sinwave_6_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd1),   // -12 dBFS
    .level_right(2'd1),  // -12 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_6),
    .V_left(V_left_6),
    .C_left(C_left_6),
    .Z_left(Z_left_6),
    .P_left(P_left_6),
    .U_right(U_right_6),
    .V_right(V_right_6),
    .C_right(C_right_6),
    .Z_right(Z_right_6),
    .P_right(P_right_6),
    .out_left(out_left_6),
    .out_right(out_right_6)
);

wire [23:0] out_left_7;
wire [23:0] out_right_7;
wire U_left_7, V_left_7, C_left_7, Z_left_7, P_left_7;
wire U_right_7, V_right_7, C_right_7, Z_right_7, P_right_7;
vc_sinwave vc_sinwave_7_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_7),
    .V_left(V_left_7),
    .C_left(C_left_7),
    .Z_left(Z_left_7),
    .P_left(P_left_7),
    .U_right(U_right_7),
    .V_right(V_right_7),
    .C_right(C_right_7),
    .Z_right(Z_right_7),
    .P_right(P_right_7),
    .out_left(out_left_7),
    .out_right(out_right_7)
);

wire [23:0] out_left_8;
wire [23:0] out_right_8;
wire U_left_8, V_left_8, C_left_8, Z_left_8, P_left_8;
wire U_right_8, V_right_8, C_right_8, Z_right_8, P_right_8;
vc_sinwave vc_sinwave_8_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b1),    // 400 Hz
    .freq_right(1'b0),   // 1 KHz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_8),
    .V_left(V_left_8),
    .C_left(C_left_8),
    .Z_left(Z_left_8),
    .P_left(P_left_8),
    .U_right(U_right_8),
    .V_right(V_right_8),
    .C_right(C_right_8),
    .Z_right(Z_right_8),
    .P_right(P_right_8),
    .out_left(out_left_8),
    .out_right(out_right_8)
);

wire [23:0] out_left_9;
wire [23:0] out_right_9;
wire U_left_9, V_left_9, C_left_9, Z_left_9, P_left_9;
wire U_right_9, V_right_9, C_right_9, Z_right_9, P_right_9;
vc_sinwave vc_sinwave_9_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd0),   // 0 dBFS
    .level_right(2'd0),  // 0 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_9),
    .V_left(V_left_9),
    .C_left(C_left_9),
    .Z_left(Z_left_9),
    .P_left(P_left_9),
    .U_right(U_right_9),
    .V_right(V_right_9),
    .C_right(C_right_9),
    .Z_right(Z_right_9),
    .P_right(P_right_9),
    .out_left(out_left_9),
    .out_right(out_right_9)
);

wire [23:0] out_left_10;
wire [23:0] out_right_10;
wire U_left_10, V_left_10, C_left_10, Z_left_10, P_left_10;
wire U_right_10, V_right_10, C_right_10, Z_right_10, P_right_10;
vc_sinwave vc_sinwave_10_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd1),   // -12 dBFS
    .level_right(2'd1),  // -12 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_10),
    .V_left(V_left_10),
    .C_left(C_left_10),
    .Z_left(Z_left_10),
    .P_left(P_left_10),
    .U_right(U_right_10),
    .V_right(V_right_10),
    .C_right(C_right_10),
    .Z_right(Z_right_10),
    .P_right(P_right_10),
    .out_left(out_left_10),
    .out_right(out_right_10)
);

wire [23:0] out_left_11;
wire [23:0] out_right_11;
wire U_left_11, V_left_11, C_left_11, Z_left_11, P_left_11;
wire U_right_11, V_right_11, C_right_11, Z_right_11, P_right_11;
vc_sinwave vc_sinwave_11_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_11),
    .V_left(V_left_11),
    .C_left(C_left_11),
    .Z_left(Z_left_11),
    .P_left(P_left_11),
    .U_right(U_right_11),
    .V_right(V_right_11),
    .C_right(C_right_11),
    .Z_right(Z_right_11),
    .P_right(P_right_11),
    .out_left(out_left_11),
    .out_right(out_right_11)
);

wire [23:0] out_left_12;
wire [23:0] out_right_12;
wire U_left_12, V_left_12, C_left_12, Z_left_12, P_left_12;
wire U_right_12, V_right_12, C_right_12, Z_right_12, P_right_12;
vc_sinwave vc_sinwave_12_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b1),    // 400 Hz
    .freq_right(1'b0),   // 1 KHz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_12),
    .V_left(V_left_12),
    .C_left(C_left_12),
    .Z_left(Z_left_12),
    .P_left(P_left_12),
    .U_right(U_right_12),
    .V_right(V_right_12),
    .C_right(C_right_12),
    .Z_right(Z_right_12),
    .P_right(P_right_12),
    .out_left(out_left_12),
    .out_right(out_right_12)
);

wire [23:0] out_left_13;
wire [23:0] out_right_13;
wire U_left_13, V_left_13, C_left_13, Z_left_13, P_left_13;
wire U_right_13, V_right_13, C_right_13, Z_right_13, P_right_13;
vc_sinwave vc_sinwave_13_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd0),   // 0 dBFS
    .level_right(2'd0),  // 0 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_13),
    .V_left(V_left_13),
    .C_left(C_left_13),
    .Z_left(Z_left_13),
    .P_left(P_left_13),
    .U_right(U_right_13),
    .V_right(V_right_13),
    .C_right(C_right_13),
    .Z_right(Z_right_13),
    .P_right(P_right_13),
    .out_left(out_left_13),
    .out_right(out_right_13)
);

wire [23:0] out_left_14;
wire [23:0] out_right_14;
wire U_left_14, V_left_14, C_left_14, Z_left_14, P_left_14;
wire U_right_14, V_right_14, C_right_14, Z_right_14, P_right_14;
vc_sinwave vc_sinwave_14_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd1),   // -12 dBFS
    .level_right(2'd1),  // -12 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_14),
    .V_left(V_left_14),
    .C_left(C_left_14),
    .Z_left(Z_left_14),
    .P_left(P_left_14),
    .U_right(U_right_14),
    .V_right(V_right_14),
    .C_right(C_right_14),
    .Z_right(Z_right_14),
    .P_right(P_right_14),
    .out_left(out_left_14),
    .out_right(out_right_14)
);

wire [23:0] out_left_15;
wire [23:0] out_right_15;
wire U_left_15, V_left_15, C_left_15, Z_left_15, P_left_15;
wire U_right_15, V_right_15, C_right_15, Z_right_15, P_right_15;
vc_sinwave vc_sinwave_15_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b0),    // 1 KHz
    .freq_right(1'b1),   // 400 Hz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_15),
    .V_left(V_left_15),
    .C_left(C_left_15),
    .Z_left(Z_left_15),
    .P_left(P_left_15),
    .U_right(U_right_15),
    .V_right(V_right_15),
    .C_right(C_right_15),
    .Z_right(Z_right_15),
    .P_right(P_right_15),
    .out_left(out_left_15),
    .out_right(out_right_15)
);

wire [23:0] out_left_16;
wire [23:0] out_right_16;
wire U_left_16, V_left_16, C_left_16, Z_left_16, P_left_16;
wire U_right_16, V_right_16, C_right_16, Z_right_16, P_right_16;
vc_sinwave vc_sinwave_16_inst(
    .clk(tb_audio_clk),
    .reset_n(tb_reset_sync_n),
    .level_left(2'd2),   // -20 dBFS
    .level_right(2'd2),  // -20 dBFS
    .freq_left(1'b1),    // 400 Hz
    .freq_right(1'b0),   // 1 KHz
    .left_on(1'b1),
    .right_on(1'b1),
    .U_left(U_left_16),
    .V_left(V_left_16),
    .C_left(C_left_16),
    .Z_left(Z_left_16),
    .P_left(P_left_16),
    .U_right(U_right_16),
    .V_right(V_right_16),
    .C_right(C_right_16),
    .Z_right(Z_right_16),
    .P_right(P_right_16),
    .out_left(out_left_16),
    .out_right(out_right_16)
);

// SMPTE 299M/291M encoder core instantiation # 1
vc_299m_291mo vc_299m_291mo_inst_1(
    .reset_n(tb_reset_sync_n),
    .audio_clk(tb_audio_clk),
    .active_channels(16'hffff), // sixteen channels, all active
//    .active_channels(16'h0fff), // twelve channels
//    .active_channels(16'h00ff), // eight channels
//    .active_channels(16'h000f), // four channels
    .ch1(out_left_1),
    .ch1_V(V_left_1),
    .ch1_U(U_left_1),
    .ch1_C(C_left_1),
    .ch1_Z(Z_left_1),
    .ch1_P(P_left_1),
    .ch2(out_right_1),
    .ch2_V(V_right_1),
    .ch2_U(U_right_1),
    .ch2_C(C_right_1),
    .ch2_Z(Z_right_1),
    .ch2_P(P_right_1),
    .ch3(count+2),
    .ch3_V(ch3_V_random),
    .ch3_U(ch3_U_random),
    .ch3_C(ch3_C_random),
    .ch3_Z(ch3_Z_random),
    .ch3_P(ch3_P_random),
    .ch4(count+3),
    .ch4_V(ch4_V_random),
    .ch4_U(ch4_U_random),
    .ch4_C(ch4_C_random),
    .ch4_Z(ch4_Z_random),
    .ch4_P(ch4_P_random),
    .ch5(out_left_2),
    .ch5_V(V_left_2),
    .ch5_U(U_left_2),
    .ch5_C(C_left_2),
    .ch5_Z(Z_left_2),
    .ch5_P(P_left_2),
    .ch6(out_right_2),
    .ch6_V(V_right_2),
    .ch6_U(U_right_2),
    .ch6_C(C_right_2),
    .ch6_Z(Z_right_2),
    .ch6_P(P_right_2),
    .ch7(count+6),
    .ch7_V(ch7_V_random),
    .ch7_U(ch7_U_random),
    .ch7_C(ch7_C_random),
    .ch7_Z(ch7_Z_random),
    .ch7_P(ch7_P_random),
    .ch8(count+7),
    .ch8_V(ch8_V_random),
    .ch8_U(ch8_U_random),
    .ch8_C(ch8_C_random),
    .ch8_Z(ch8_Z_random),
    .ch8_P(ch8_P_random),
    .ch9(out_left_3),
    .ch9_V(V_left_3),
    .ch9_U(U_left_3),
    .ch9_C(C_left_3),
    .ch9_Z(Z_left_3),
    .ch9_P(P_left_3),
    .ch10(out_right_3),
    .ch10_V(V_right_3),
    .ch10_U(U_right_3),
    .ch10_C(C_right_3),
    .ch10_Z(Z_right_3),
    .ch10_P(P_right_3),
    .ch11(count+0),
    .ch11_V(ch11_V_random),
    .ch11_U(ch11_U_random),
    .ch11_C(ch11_C_random),
    .ch11_Z(ch11_Z_random),
    .ch11_P(ch11_P_random),
    .ch12(count+1),
    .ch12_V(ch12_V_random),
    .ch12_U(ch12_U_random),
    .ch12_C(ch12_C_random),
    .ch12_Z(ch12_Z_random),
    .ch12_P(ch12_P_random),
    .ch13(out_left_4),
    .ch13_V(V_left_4),
    .ch13_U(U_left_4),
    .ch13_C(C_left_4),
    .ch13_Z(Z_left_4),
    .ch13_P(P_left_4),
    .ch14(out_right_4),
    .ch14_V(V_right_4),
    .ch14_U(U_right_4),
    .ch14_C(C_right_4),
    .ch14_Z(Z_right_4),
    .ch14_P(P_right_4),
    .ch15(count+4),
    .ch15_V(ch15_V_random),
    .ch15_U(ch15_U_random),
    .ch15_C(ch15_C_random),
    .ch15_Z(ch15_Z_random),
    .ch15_P(ch15_P_random),
    .ch16(count+5),
    .ch16_V(ch16_V_random),
    .ch16_U(ch16_U_random),
    .ch16_C(ch16_C_random),
    .ch16_Z(ch16_Z_random),
    .ch16_P(ch16_P_random),
    .clk(tb_clk),
    .p24bit(1'b1),  // start with 24-bit audio
    .p50Hz(1'b0),   // 59.94 Hz video
    .p720p(`STANDARD),    // start with 1080i video
    .hblanking(tb_hblanking),
    .line(tb_line),
    .ancillary_data_y(tb_ancillary_datao_y),
    .ancillary_data_c(tb_ancillary_datao_c)
); // vc_299m_291mo_inst

wire fifo_rd_diff;
assign fifo_rd_diff = vc_299m_291mo_inst_2.full_packet_fifo_rd !== vc_299m_291mo_new_inst_2.full_packet_fifo_rd;
wire ancillary_data_c_diff_g1;
wire ancillary_data_c_diff_g2;
wire [9:0] tb_ancillary_datao_c_new;
wire [9:0] tb_ancillary_datao_c_new_2;
wire [9:0] tb_ancillary_datao_c_2;
assign ancillary_data_c_diff_g1 = tb_ancillary_datao_c !== tb_ancillary_datao_c_new;
assign ancillary_data_c_diff_g2 = tb_ancillary_datao_c_2 !== tb_ancillary_datao_c_new_2;

// SMPTE 299M/291M encoder core instantiation # 2
vc_299m_291mo vc_299m_291mo_inst_2(
    .reset_n(tb_reset_sync_n),
    .audio_clk(tb_audio_clk),
    .active_channels(16'hffff), // sixteen channels, all active
//    .active_channels(16'h0fff), // twelve channels
//    .active_channels(16'h00ff), // eight channels
//    .active_channels(16'h000f), // four channels
    .ch1(out_left_1),
    .ch1_V(V_left_1),
    .ch1_U(U_left_1),
    .ch1_C(C_left_1),
    .ch1_Z(Z_left_1),
    .ch1_P(P_left_1),
    .ch2(out_right_1),
    .ch2_V(V_right_1),
    .ch2_U(U_right_1),
    .ch2_C(C_right_1),
    .ch2_Z(Z_right_1),
    .ch2_P(P_right_1),
    .ch3(count+2),
    .ch3_V(ch3_V_random),
    .ch3_U(ch3_U_random),
    .ch3_C(ch3_C_random),
    .ch3_Z(ch3_Z_random),
    .ch3_P(ch3_P_random),
    .ch4(count+3),
    .ch4_V(ch4_V_random),
    .ch4_U(ch4_U_random),
    .ch4_C(ch4_C_random),
    .ch4_Z(ch4_Z_random),
    .ch4_P(ch4_P_random),
    .ch5(out_left_2),
    .ch5_V(V_left_2),
    .ch5_U(U_left_2),
    .ch5_C(C_left_2),
    .ch5_Z(Z_left_2),
    .ch5_P(P_left_2),
    .ch6(out_right_2),
    .ch6_V(V_right_2),
    .ch6_U(U_right_2),
    .ch6_C(C_right_2),
    .ch6_Z(Z_right_2),
    .ch6_P(P_right_2),
    .ch7(count+6),
    .ch7_V(ch7_V_random),
    .ch7_U(ch7_U_random),
    .ch7_C(ch7_C_random),
    .ch7_Z(ch7_Z_random),
    .ch7_P(ch7_P_random),
    .ch8(count+7),
    .ch8_V(ch8_V_random),
    .ch8_U(ch8_U_random),
    .ch8_C(ch8_C_random),
    .ch8_Z(ch8_Z_random),
    .ch8_P(ch8_P_random),
    .ch9(out_left_3),
    .ch9_V(V_left_3),
    .ch9_U(U_left_3),
    .ch9_C(C_left_3),
    .ch9_Z(Z_left_3),
    .ch9_P(P_left_3),
    .ch10(out_right_3),
    .ch10_V(V_right_3),
    .ch10_U(U_right_3),
    .ch10_C(C_right_3),
    .ch10_Z(Z_right_3),
    .ch10_P(P_right_3),
    .ch11(count+0),
    .ch11_V(ch11_V_random),
    .ch11_U(ch11_U_random),
    .ch11_C(ch11_C_random),
    .ch11_Z(ch11_Z_random),
    .ch11_P(ch11_P_random),
    .ch12(count+1),
    .ch12_V(ch12_V_random),
    .ch12_U(ch12_U_random),
    .ch12_C(ch12_C_random),
    .ch12_Z(ch12_Z_random),
    .ch12_P(ch12_P_random),
    .ch13(out_left_4),
    .ch13_V(V_left_4),
    .ch13_U(U_left_4),
    .ch13_C(C_left_4),
    .ch13_Z(Z_left_4),
    .ch13_P(P_left_4),
    .ch14(out_right_4),
    .ch14_V(V_right_4),
    .ch14_U(U_right_4),
    .ch14_C(C_right_4),
    .ch14_Z(Z_right_4),
    .ch14_P(P_right_4),
    .ch15(count+4),
    .ch15_V(ch15_V_random),
    .ch15_U(ch15_U_random),
    .ch15_C(ch15_C_random),
    .ch15_Z(ch15_Z_random),
    .ch15_P(ch15_P_random),
    .ch16(count+5),
    .ch16_V(ch16_V_random),
    .ch16_U(ch16_U_random),
    .ch16_C(ch16_C_random),
    .ch16_Z(ch16_Z_random),
    .ch16_P(ch16_P_random),
    .clk(tb_clk),
    .p24bit(1'b1),  // start with 24-bit audio
    //.p50Hz(1'b1),   // 50 Hz video
    .p50Hz(1'b0),   // 59.94 Hz video
    .p720p(`STANDARD),    // start with 1080i video // for now 1080P
    .hblanking(tb_hblanking),
    .line(tb_line),
    .ancillary_data_y(),
    .ancillary_data_c(tb_ancillary_datao_c_2)
); // vc_299m_291mo_inst

// SMPTE 299M/291M new encoder core instantiation # 1
vc_299m_291mo_new vc_299m_291mo_new_inst_1(
    .reset_n(tb_reset_sync_n),
    .audio_clk(tb_audio_clk),
//    .active_channels(16'hffff), // sixteen channels, all active
//    .active_channels(16'h0fff), // twelve channels
//    .active_channels(16'h00ff), // eight channels
    .active_channels(16'h000f), // four channels
    .ch1(out_left_1),
    .ch1_V(V_left_1),
    .ch1_U(U_left_1),
    .ch1_C(C_left_1),
    .ch1_Z(Z_left_1),
    .ch1_P(P_left_1),
    .ch2(out_right_1),
    .ch2_V(V_right_1),
    .ch2_U(U_right_1),
    .ch2_C(C_right_1),
    .ch2_Z(Z_right_1),
    .ch2_P(P_right_1),
    .ch3(count+2),
    .ch3_V(ch3_V_random),
    .ch3_U(ch3_U_random),
    .ch3_C(ch3_C_random),
    .ch3_Z(ch3_Z_random),
    .ch3_P(ch3_P_random),
    .ch4(count+3),
    .ch4_V(ch4_V_random),
    .ch4_U(ch4_U_random),
    .ch4_C(ch4_C_random),
    .ch4_Z(ch4_Z_random),
    .ch4_P(ch4_P_random),
    .ch5(out_left_2),
    .ch5_V(V_left_2),
    .ch5_U(U_left_2),
    .ch5_C(C_left_2),
    .ch5_Z(Z_left_2),
    .ch5_P(P_left_2),
    .ch6(out_right_2),
    .ch6_V(V_right_2),
    .ch6_U(U_right_2),
    .ch6_C(C_right_2),
    .ch6_Z(Z_right_2),
    .ch6_P(P_right_2),
    .ch7(count+6),
    .ch7_V(ch7_V_random),
    .ch7_U(ch7_U_random),
    .ch7_C(ch7_C_random),
    .ch7_Z(ch7_Z_random),
    .ch7_P(ch7_P_random),
    .ch8(count+7),
    .ch8_V(ch8_V_random),
    .ch8_U(ch8_U_random),
    .ch8_C(ch8_C_random),
    .ch8_Z(ch8_Z_random),
    .ch8_P(ch8_P_random),
    .ch9(out_left_3),
    .ch9_V(V_left_3),
    .ch9_U(U_left_3),
    .ch9_C(C_left_3),
    .ch9_Z(Z_left_3),
    .ch9_P(P_left_3),
    .ch10(out_right_3),
    .ch10_V(V_right_3),
    .ch10_U(U_right_3),
    .ch10_C(C_right_3),
    .ch10_Z(Z_right_3),
    .ch10_P(P_right_3),
    .ch11(count+0),
    .ch11_V(ch11_V_random),
    .ch11_U(ch11_U_random),
    .ch11_C(ch11_C_random),
    .ch11_Z(ch11_Z_random),
    .ch11_P(ch11_P_random),
    .ch12(count+1),
    .ch12_V(ch12_V_random),
    .ch12_U(ch12_U_random),
    .ch12_C(ch12_C_random),
    .ch12_Z(ch12_Z_random),
    .ch12_P(ch12_P_random),
    .ch13(out_left_4),
    .ch13_V(V_left_4),
    .ch13_U(U_left_4),
    .ch13_C(C_left_4),
    .ch13_Z(Z_left_4),
    .ch13_P(P_left_4),
    .ch14(out_right_4),
    .ch14_V(V_right_4),
    .ch14_U(U_right_4),
    .ch14_C(C_right_4),
    .ch14_Z(Z_right_4),
    .ch14_P(P_right_4),
    .ch15(count+4),
    .ch15_V(ch15_V_random),
    .ch15_U(ch15_U_random),
    .ch15_C(ch15_C_random),
    .ch15_Z(ch15_Z_random),
    .ch15_P(ch15_P_random),
    .ch16(count+5),
    .ch16_V(ch16_V_random),
    .ch16_U(ch16_U_random),
    .ch16_C(ch16_C_random),
    .ch16_Z(ch16_Z_random),
    .ch16_P(ch16_P_random),
    .clk(tb_clk),
    .p24bit(1'b1),  // start with 24-bit audio
    .p50Hz(1'b0),   // 59.94 Hz video
    .p720p(`STANDARD),    // start with 1080i video
    .hblanking(tb_hblanking),
    .line(tb_line),
    .ancillary_data_y(),
    .ancillary_data_c(tb_ancillary_datao_c_new),
    .line1_hdemb(),
    .c_audio_sample_count(),
    .c_audio_sampled(), 
    .audio_sampled(),
    .audio_sample_count() //plo output sample count / frame



); // vc_272m_291mo_inst

// SMPTE 299M/291M new encoder core instantiation # 2
vc_299m_291mo_new vc_299m_291mo_new_inst_2(
    .reset_n(tb_reset_sync_n),
    .audio_clk(tb_audio_clk),
    .active_channels(16'hffff), // sixteen channels, all active
//    .active_channels(16'h0fff), // twelve channels
//    .active_channels(16'h00ff), // eight channels
//    .active_channels(16'h000f), // four channels
    .ch1(out_left_1),
    .ch1_V(V_left_1),
    .ch1_U(U_left_1),
    .ch1_C(C_left_1),
    .ch1_Z(Z_left_1),
    .ch1_P(P_left_1),
    .ch2(out_right_1),
    .ch2_V(V_right_1),
    .ch2_U(U_right_1),
    .ch2_C(C_right_1),
    .ch2_Z(Z_right_1),
    .ch2_P(P_right_1),
    .ch3(count+2),
    .ch3_V(ch3_V_random),
    .ch3_U(ch3_U_random),
    .ch3_C(ch3_C_random),
    .ch3_Z(ch3_Z_random),
    .ch3_P(ch3_P_random),
    .ch4(count+3),
    .ch4_V(ch4_V_random),
    .ch4_U(ch4_U_random),
    .ch4_C(ch4_C_random),
    .ch4_Z(ch4_Z_random),
    .ch4_P(ch4_P_random),
    .ch5(out_left_2),
    .ch5_V(V_left_2),
    .ch5_U(U_left_2),
    .ch5_C(C_left_2),
    .ch5_Z(Z_left_2),
    .ch5_P(P_left_2),
    .ch6(out_right_2),
    .ch6_V(V_right_2),
    .ch6_U(U_right_2),
    .ch6_C(C_right_2),
    .ch6_Z(Z_right_2),
    .ch6_P(P_right_2),
    .ch7(count+6),
    .ch7_V(ch7_V_random),
    .ch7_U(ch7_U_random),
    .ch7_C(ch7_C_random),
    .ch7_Z(ch7_Z_random),
    .ch7_P(ch7_P_random),
    .ch8(count+7),
    .ch8_V(ch8_V_random),
    .ch8_U(ch8_U_random),
    .ch8_C(ch8_C_random),
    .ch8_Z(ch8_Z_random),
    .ch8_P(ch8_P_random),
    .ch9(out_left_3),
    .ch9_V(V_left_3),
    .ch9_U(U_left_3),
    .ch9_C(C_left_3),
    .ch9_Z(Z_left_3),
    .ch9_P(P_left_3),
    .ch10(out_right_3),
    .ch10_V(V_right_3),
    .ch10_U(U_right_3),
    .ch10_C(C_right_3),
    .ch10_Z(Z_right_3),
    .ch10_P(P_right_3),
    .ch11(count+0),
    .ch11_V(ch11_V_random),
    .ch11_U(ch11_U_random),
    .ch11_C(ch11_C_random),
    .ch11_Z(ch11_Z_random),
    .ch11_P(ch11_P_random),
    .ch12(count+1),
    .ch12_V(ch12_V_random),
    .ch12_U(ch12_U_random),
    .ch12_C(ch12_C_random),
    .ch12_Z(ch12_Z_random),
    .ch12_P(ch12_P_random),
    .ch13(out_left_4),
    .ch13_V(V_left_4),
    .ch13_U(U_left_4),
    .ch13_C(C_left_4),
    .ch13_Z(Z_left_4),
    .ch13_P(P_left_4),
    .ch14(out_right_4),
    .ch14_V(V_right_4),
    .ch14_U(U_right_4),
    .ch14_C(C_right_4),
    .ch14_Z(Z_right_4),
    .ch14_P(P_right_4),
    .ch15(count+4),
    .ch15_V(ch15_V_random),
    .ch15_U(ch15_U_random),
    .ch15_C(ch15_C_random),
    .ch15_Z(ch15_Z_random),
    .ch15_P(ch15_P_random),
    .ch16(count+5),
    .ch16_V(ch16_V_random),
    .ch16_U(ch16_U_random),
    .ch16_C(ch16_C_random),
    .ch16_Z(ch16_Z_random),
    .ch16_P(ch16_P_random),
    .clk(tb_clk),
    .p24bit(1'b1),  // start with 24-bit audio
    .p50Hz(1'b0),   // 59.94 Hz video
    .p720p(`STANDARD),    // start with 1080i video
    .hblanking(tb_hblanking),
    .line(tb_line),
    .ancillary_data_y(),
    .ancillary_data_c(tb_ancillary_datao_c_new_2)
); // vc_272m_291mo_inst

// master initial
initial begin
    tb_reset_n = 1'b1;
    #100
    tb_reset_n = 1'b0; // double reset to make sure that all signals are reset
    #100
    tb_reset_n = 1'b1;
    #100
    tb_reset_n = 1'b0; // double reset to make sure that all signals are reset
    #100
    tb_reset_n = 1'b1;
end

endmodule
