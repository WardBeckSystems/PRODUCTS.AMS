// vc_ebu_hd
// HD EBU 8-bar color bars:
// white, yellow, cyan, green, magenta, red, blue and black
// by : Raul I. Lopez, PugMedia Inc.
// date of creation : January 8, 2007, converted to HD Nov 25, 2007
// Copyright 2007 PugMedia Inc., all rights reserved
// To Do:
// Done:
// - 8/29/07 converted to 10 bits
// - 11/25/07 converted to HD
`define YCCBG_CB 0
`define YCCBG_CR 1
module vc_ebu_hd(
    input wire video_clk,
    input wire reset_n,
    input wire hactive,
    input wire vactive,
    input wire [2:0] standard,  // 0=1080i/p 1=720p, 2=VGA, 3=SVGA, 4=XGA, 
                                // 5=SXGA
    output wire hactive_o,
    output wire vactive_o,
    output reg [9:0] y,
    output reg [9:0] c
);

reg [10:0] pixel_counter; // 0-2047
reg [1:0] yc_state;
reg hactive_1, hactive_2, hactive_3;    // delayed one, two and three clocks
reg vactive_1, vactive_2, vactive_3;    // delayed one, two and three clocks
reg [2:0] bar;  // 0-7
reg [7:0] bar_count; // 0-255
// hactive_o and vactive_o to take into account processing delay
assign hactive_o = hactive_1;
assign vactive_o = vactive_1;
// y/c generation
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        y <= 10'h040; // black at reset
        c <= 10'h200; // black at reset
        yc_state <= `YCCBG_CB;
        hactive_1 <= 1'b0;
        hactive_2 <= 1'b0;
        hactive_3 <= 1'b0;
        vactive_1 <= 1'b0;
        vactive_2 <= 1'b0;
        vactive_3 <= 1'b0;
        bar <= 3'd0;
        bar_count <= 8'd0;
    end
    else
    begin
        hactive_1 <= hactive;
        hactive_2 <= hactive_1;
        hactive_3 <= hactive_2;
        vactive_1 <= vactive;
        vactive_2 <= vactive_1;
        vactive_3 <= vactive_2;
        if ((hactive==1'b1) && (vactive==1'b1))
        begin
            // BAR and BAR_COUNT CONTROL
            if (
                ((bar_count==8'd239) && (standard==3'd0))       // 1080i/p
                || ((bar_count==8'd159) && (standard==3'd1))    // 720p
                || ((bar_count==8'd79) && (standard==3'd2))     // VGA
                || ((bar_count==8'd99) && (standard==3'd3))     // SVGA
                || ((bar_count==8'd127) && (standard==3'd4))    // XGA
                || ((bar_count==8'd159) && (standard==3'd5))    // SXGA
               )
               begin
                   bar_count <= 8'd0;
                   bar <= bar + 3'd1;
               end
               else
               begin
                   bar_count <= bar_count + 8'd1;
               end
            // LUMA
            case (bar)
                0 : y <= 940; // white per Video Demystified 4th Edition pp 89
                1 : y <= 877; // yellow
                2 : y <= 753; // cyan
                3 : y <= 690; // green
                4 : y <= 314; // magenta
                5 : y <= 251; // red
                6 : y <= 127; // blue
                7 : y <= 64;  // black
            endcase
            // CHROMA
// white, yellow, cyan, green, magenta, red, blue and black
            case (yc_state)
                `YCCBG_CB : begin
                    case (bar)
                        0 : c <= 512; // white
                        1 : c <= 64;  // yellow
                        2 : c <= 614; // cyan
                        3 : c <= 167; // green
                        4 : c <= 857; // magenta
                        5 : c <= 410; // red
                        6 : c <= 960; // blue
                        7 : c <= 512; // black
                    endcase
                    yc_state <= `YCCBG_CR;
                end // YCCBG_CB
                `YCCBG_CR : begin
                    case (bar)
                        0 : c <= 512;    // white
                        1 : c <= 553;    // yellow
                        2 : c <= 64;     // cyan
                        3 : c <= 106;    // green
                        4 : c <= 918;    // magenta
                        5 : c <= 960;    // red
                        6 : c <= 471;    // blue
                        7 : c <= 512;    // black
                    endcase
                    yc_state <= `YCCBG_CB;
                end // YCCBG_CR
            endcase
        end // if hactive==1 and vactive==1
        else
        begin
            bar_count <= 8'd0;
            bar <= 3'd0;
        end
    end // else reset_n

// pixel_counter
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        pixel_counter <= 11'd0;
    end
    else
    begin
        if ((hactive==1'b1) && (vactive==1'b1))
        begin
            pixel_counter <= pixel_counter + 11'd1;
        end
        else
        begin
            pixel_counter <= 11'd0;
        end
    end

endmodule // vc_ebu_hd
