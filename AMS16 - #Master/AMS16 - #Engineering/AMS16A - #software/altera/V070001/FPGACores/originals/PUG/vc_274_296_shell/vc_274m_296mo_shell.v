// vc_274m_296mo_shell.v : shell around vc_247m_296mo and pattern generator
// cores
// By : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, 2008, PugMedia Inc., all rights reserved
// Date : November 13, 2007 / March 18, 2008
`default_nettype none
module vc_274m_296mo_shell(
    input wire reset_n,             // Active-low reset
    input wire video_clk,           // Video clock
    input wire [1:0] format,        // 1080i=00 720p=01, 1080p=10
    input wire p50Hz,               // 50Hz=1, 59.94/60Hz=0
    input wire [9:0] anc_y,         // ancillary data port
    input wire [9:0] anc_c,         // ancillary data port
	input wire [9:0] video_in_y,    // Luma video to insert in data stream
    input wire [9:0] video_in_c,    // Chroma video to insert in data stream
    input wire pattern_on,          // turn pattern on/off
    input wire [1:0] pattern,       // which pattern
	output wire hactive,            // Horizontal active period 
                                    // (2 cycles ahead)
    output wire vactive,            // Vertical active period
    output wire hblanking,          // Horizontal blanking period
    output wire vanc,               // Vertical Ancillary Data Period
    output wire [10:0] line,        // 0-2047 lines
	output wire [9:0] data_y,       // Output luma data stream
    output wire [9:0] data_c        // Output chroma data stream
);
wire [9:0] vc_274m_296mo_video_in_y;
wire [9:0] vc_274m_296mo_video_in_c;

// vc_274m_296mo core
vc_274m_296mo vc_274m_296mo_inst(
    .reset_n(reset_n),   // Separate reset
    .clk(video_clk),
    .video_in_y(vc_274m_296mo_video_in_y),
    .video_in_c(vc_274m_296mo_video_in_c),
    .anc_y(anc_y),
    .anc_c(anc_c),
    .format(format),   // start with 1080i
    .p50Hz(p50Hz),   // start with 59.94/60 Hz
    // outputs
    .line(line),
    .vanc(vanc),
    .hblanking(hblanking),
    .hactive(hactive),
    .vactive(vactive),
    .data_y(data_y),
    .data_c(data_c)
);

// pattern selection and patterns
parameter   VB = 2'd0,  // video black
            SM = 2'd1,  // SMPTE RP-219
            EB = 2'd2,  // EBU Color Bars
            SD = 2'd3;  // SMPTE SDI RP198 pattern
wire [9:0] pattern_y;
wire [9:0] pattern_c;
assign vc_274m_296mo_video_in_y = pattern_on ? pattern_y : video_in_y;
assign vc_274m_296mo_video_in_c = pattern_on ? pattern_c : video_in_c;
wire [9:0] vc_rp198_y;
wire [9:0] vc_rp198_c;
wire [9:0] vc_rp219_y;
wire [9:0] vc_rp219_c;
wire [9:0] vc_ebu_hd_y;
wire [9:0] vc_ebu_hd_c;
assign pattern_y = (pattern==VB) ? 10'h040 :
                   (pattern==SM) ? vc_rp219_y : 
                   (pattern==EB) ? vc_ebu_hd_y : 
                   (pattern==SD) ? vc_rp198_y : 10'h000;
assign pattern_c = (pattern==VB) ? 10'h200 :
                   (pattern==SM) ? vc_rp219_c : 
                   (pattern==EB) ? vc_ebu_hd_c : 
                   (pattern==SD) ? vc_rp198_c : 10'h000;

// vc_rp198 core
vc_rp198 vc_rp198_inst(
    .reset_n(reset_n),
    .video_clk(video_clk),
    .hactive(hactive),
    .vactive(vactive),
    .line(line),
    .p720p(format==2'b01),
    .p50Hz(p50Hz),
    //
    .y(vc_rp198_y),
    .c(vc_rp198_c)
); // vc_rp198_inst

// ebu hd core
vc_ebu_hd vc_ebu_hd_inst(
    .reset_n(reset_n),
    .video_clk(video_clk),
    .hactive(hactive),
    .vactive(vactive),
    .standard({2'b00,format[0]}),
    //
    .y(vc_ebu_hd_y),
    .c(vc_ebu_hd_c)
); // vc_ebu_hd_inst

// vc_rp219 core
vc_rp219 vc_rp219_inst(
    .reset_n(reset_n),
    .video_clk(video_clk),
    .hactive(hactive),
    .vactive(vactive),
    .format(format),
    //
    .y(vc_rp219_y),
    .c(vc_rp219_c)
); // vc_rp198_inst

endmodule // vc_274m_296mo_shell
