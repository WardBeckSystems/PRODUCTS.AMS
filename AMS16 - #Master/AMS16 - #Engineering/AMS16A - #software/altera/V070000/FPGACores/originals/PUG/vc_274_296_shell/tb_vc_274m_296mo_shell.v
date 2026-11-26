// tb_vc_274m_296mo_shell : testbench for vc_274m_296mo_shell
// by : Raul I. Lopez, PugMedia, Inc.
// Copyright 2008, PugMedia, Inc., all rights reserved
// date : March 19, 2008
`timescale 1 ns / 100 ps
`default_nettype none
module tb_vc_274m_296mo_shell;
reg tb_video_clk;
reg tb_reset_n;
reg tb_reset_n_sync;
reg [1:0] tb_format;
reg tb_pattern_on;
reg [1:0] tb_pattern;
reg tb_p50Hz;
initial begin
    tb_video_clk = 1'b1;
    forever # 0.5 tb_video_clk = ~tb_video_clk;
end

integer ofp;
initial begin
    ofp = $fopen("output422.yuv","wb");
//    tb_format = 2'b00;  // 1080i                              VERIFIED
    tb_format = 2'b01;  // 720p                               VERIFIED
    tb_pattern_on = 1'b1;
//    tb_pattern = 2'b00;  // Black Video                       VERIFIED
    tb_pattern = 2'b01;  // SMPTE RP-219 HD Color Bars        VERIFIED
//    tb_pattern = 2'b10;  // EBU Color Bars                    VERIFIED
//    tb_pattern = 2'b11;  // SMPTE RP-198 SDI Pathological     VERIFIED
    tb_p50Hz = 1'b0;    // 60 Hz
    tb_reset_n = 1'b1;
    #10 tb_reset_n = 1'b0;
    #10 tb_reset_n = 1'b1;
    #10 tb_reset_n = 1'b0;
    #10 tb_reset_n = 1'b1;
    if (tb_format==2'b01)
        #1250000; // 720p frame
    else
        #2500000; // 1080i/p frame
    $fflush(ofp);
    $fclose(ofp);
    $stop;
end

always @(posedge tb_video_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        tb_reset_n_sync <= 1'b0;
    end
    else
    begin
        tb_reset_n_sync <= tb_reset_n;
    end
wire tb_hactive, tb_vactive;
wire tb_hblanking, tb_vanc;
wire [10:0] tb_line;
wire [9:0] tb_data_y;
wire [9:0] tb_data_c;
vc_274m_296mo_shell vc_274m_296mo_shell_inst(
    .video_clk(tb_video_clk),
    .reset_n(tb_reset_n_sync),
    .format(tb_format),
    .p50Hz(tb_p50Hz),
    .anc_y(10'h004),
    .anc_c(10'h3FC),
    .video_in_y(10'h040),
    .video_in_c(10'h200),
    .pattern_on(tb_pattern_on),
    .pattern(tb_pattern),
    .hactive(tb_hactive),
    .vactive(tb_vactive),
    .hblanking(tb_hblanking),
    .vanc(tb_vanc),
    .line(tb_line),
    .data_y(tb_data_y),
    .data_c(tb_data_c)
); // vc_274m_296mo_shell_inst

wire tb_valid;
wire [9:0] tb_video_data_y_o;
wire [9:0] tb_video_data_c_o;
vc_274m_296mi vc_274m_296mi_inst(
    .clk(tb_video_clk),
    .reset_n(tb_reset_n_sync),
    .data_y(tb_data_y),
    .data_c(tb_data_c),
    .valid(tb_valid),
    .video_data_y(tb_video_data_y_o),
    .video_data_c(tb_video_data_c_o)
    
); // vc_274m_296mi_inst
integer rwrite_calls2;
reg [1:0] byte_count2;
initial byte_count2 = 2'd0;
reg [7:0] bytes2[0:3];
reg [31:0] word2;

task rwrite2(input [31:0] fp,input [7:0] value);
    begin
    rwrite_calls2 = rwrite_calls2 + 1;
    bytes2[byte_count2] = value;
    byte_count2 = byte_count2 + 2'd1;
    if (byte_count2==0)
    begin
        $fwrite(fp,"%u",{bytes2[3],bytes2[2],bytes2[1],bytes2[0]});
        word2 = {bytes2[3],bytes2[2],bytes2[1],bytes2[0]};
    end
    end
endtask // rwrite2

always @(posedge tb_video_clk or negedge tb_reset_n_sync)
    if (tb_reset_n_sync==1'b0)
    begin
    end
    else
    begin
        // Only check 422 output and write 422 output for tb_downscale!=2'b00
        if (tb_valid==1'b1)
        begin
            rwrite2(ofp,tb_video_data_c_o[9:2]);
            rwrite2(ofp,tb_video_data_y_o[9:2]);
        end
    end // else tb_reset_n_sync

    
endmodule // tb_vc_274m_296mo_shell
