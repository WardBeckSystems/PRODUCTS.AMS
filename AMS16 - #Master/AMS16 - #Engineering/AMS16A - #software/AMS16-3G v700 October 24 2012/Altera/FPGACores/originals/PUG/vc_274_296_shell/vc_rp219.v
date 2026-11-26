// vc_rp219.v : SMPTE RP 219 pattern generator
// by : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// date: Nov 12, 2007 / March 18, 2008
// ToDo:
//
// $Log: vc_rp219.v,v $
// Revision 1.4  2008/03/22 14:21:47  raul
// Perfect for 1080i and 720p.  1080p not verified yet.
//
// Revision 1.3  2008/03/22 03:46:11  raul
// Complete for 1080i, 720p and 1080p.  1080i and 720p verified.
//
// Revision 1.2  2008/03/20 04:22:43  raul
// Fixed set and did a simple visual output
//
// Revision 1.1  2008/03/19 05:03:04  raul
// First check-in
//
//
//

module vc_rp219(
    input wire reset_n,
    input wire video_clk,
    input wire hactive,
    input wire vactive,
    input wire [1:0] format,
    input wire p4by3,
    output reg [9:0] y,
    output reg [9:0] c
);

// y_val depends on line and pixel number
reg [10:0] pixel_count;
reg hactive_1, hactive_2, hactive_3;
reg set;    // flag for set values depending on p720p
reg [10:0] bot_pat_1;
reg [10:0] bot_pat_2;
reg [10:0] bot_pat_3;
reg [10:0] active_line;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        active_line <= 11'd1;
        hactive_1 <= 1'b0;
    end // if reset_n
    else
    begin
        hactive_1 <= hactive;
        if (
            (vactive==1'b1)     // active vertical video
            && (hactive_1==1'b0)  // falling edge of hactive_1
            && (hactive_2==1'b1)
           )
        begin
            active_line <= active_line + 11'd1;
        end // vactive_eq_1__and__hactive_eq_0__and__hactive_1_eq_1
        else
        if (vactive==1'b0)
        begin
            active_line <= 11'd1;
        end
    end // else reset_n

// pixel_count
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        pixel_count <= 11'd1;
    end // if reset_n
    else
    begin
        if (hactive_2==1'b1)  // active horizontal video
        begin
            pixel_count <= pixel_count + 11'd1;
        end // vactive_eq_1__and__hactive_eq_0__and__hactive_1_eq_1
        else
        begin
            pixel_count <= 11'd1;
        end
    end // else reset_n
reg [10:0] pc11, pc12, pc13, pc14, pc15, pc16, pc17, pc18;
reg [10:0] pc21, pc22, pc23;
reg [10:0] pc41, pc42, pc43, pc44, pc45, pc46, pc47, pc48, pc49, pc4a;
reg [10:0] luma; // for ramp
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        y <= 10'h000;
        c <= 10'h000;
        hactive_2 <= 1'b0;
        hactive_3 <= 1'b0;
        set <= 1'b0;        // parameters initially not set
        luma <= 11'd0;
    end // if reset_n
    else
    begin
        hactive_2 <= hactive_1;
        hactive_3 <= hactive_2;
        if (set==1'b0)
        begin
            set <= 1'b1;
            // set active video lines bottom of pattern
            if (format==2'b00) // 1080i
            begin
                bot_pat_1 <= 11'd315;                   // 540 * 7/12
                bot_pat_2 <= 11'd315 + 11'd45;          // 540 * 8/12
                bot_pat_3 <= 11'd315 + 11'd45 + 11'd45; // 540 * 9/12
                pc11 <= 11'd240;
                pc12 <= 11'd240+11'd206;
                pc13 <= 11'd240+11'd206+11'd206;
                pc14 <= 11'd240+11'd206+11'd206+11'd206;
                pc15 <= 11'd240+11'd206+11'd206+11'd206+11'd204;
                pc16 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206;
                pc17 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206;
                pc18 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206+11'd206;
                pc21 <= 11'd240;
                pc22 <= 11'd240+11'd206;
                pc23 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206+11'd206;
                pc41 <= 11'd240;
                pc42 <= 11'd240+11'd308;
                pc43 <= 11'd240+11'd308+11'd412;
                pc44 <= 11'd240+11'd308+11'd412+11'd170;
                pc45 <= 11'd240+11'd308+11'd412+11'd170+11'd68;
                pc46 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70;
                pc47 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68;
                pc48 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70;
                pc49 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70+11'd68;
                pc4a <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70+11'd68+11'd206;
            end // format_eq_00
            else
            if (format==2'b01) // 720p
            begin
                bot_pat_1 <= 11'd420;                   // 720 * 7/12
                bot_pat_2 <= 11'd420 + 11'd60;          // 720 * 8/12
                bot_pat_3 <= 11'd420 + 11'd60 + 11'd60; // 720 * 9/12
                pc11 <= 11'd160;
                pc12 <= 11'd160+11'd136;
                pc13 <= 11'd160+11'd136+11'd138;
                pc14 <= 11'd160+11'd136+11'd138+11'd138;
                pc15 <= 11'd160+11'd136+11'd138+11'd138+11'd136;
                pc16 <= 11'd160+11'd136+11'd138+11'd138+11'd136+11'd138;
                pc17 <= 11'd160+11'd136+11'd138+11'd138+11'd136+11'd138+11'd138;
                pc18 <= 11'd160+11'd136+11'd138+11'd138+11'd136+11'd138+11'd138+11'd136;
                pc21 <= 11'd160;
                pc22 <= 11'd160+11'd136;
                pc23 <= 11'd160+11'd136+11'd138+11'd138+11'd136+11'd138+11'd138+11'd136;
                pc41 <= 11'd160;
                pc42 <= 11'd160+11'd204;
                pc43 <= 11'd160+11'd204+11'd274;
                pc44 <= 11'd160+11'd204+11'd274+11'd114;
                pc45 <= 11'd160+11'd204+11'd274+11'd114+11'd44;
                pc46 <= 11'd160+11'd204+11'd274+11'd114+11'd44+11'd46;
                pc47 <= 11'd160+11'd204+11'd274+11'd114+11'd44+11'd46+11'd44;
                pc48 <= 11'd160+11'd204+11'd274+11'd114+11'd44+11'd46+11'd44+11'd46;
                pc49 <= 11'd160+11'd204+11'd274+11'd114+11'd44+11'd46+11'd44+11'd46+11'd44;
                pc4a <= 11'd160+11'd204+11'd274+11'd116+11'd46+11'd46+11'd46+11'd46+11'd46+11'd136;
            end // format_eq_01
            else
            if (format==2'b10) // 1080p
            begin
                bot_pat_1 <= 11'd630;                   // 1080 * 7/12
                bot_pat_2 <= 11'd630 + 11'd90;          // 1080 * 8/12
                bot_pat_3 <= 11'd630 + 11'd90 + 11'd90; // 1080 * 9/12
                pc11 <= 11'd240;
                pc12 <= 11'd240+11'd206;
                pc13 <= 11'd240+11'd206+11'd206;
                pc14 <= 11'd240+11'd206+11'd206+11'd206;
                pc15 <= 11'd240+11'd206+11'd206+11'd206+11'd204;
                pc16 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206;
                pc17 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206;
                pc18 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206+11'd206;
                pc21 <= 11'd240;
                pc22 <= 11'd240+11'd206;
                pc23 <= 11'd240+11'd206+11'd206+11'd206+11'd204+11'd206+11'd206+11'd206;
                pc41 <= 11'd240;
                pc42 <= 11'd240+11'd308;
                pc43 <= 11'd240+11'd308+11'd412;
                pc44 <= 11'd240+11'd308+11'd412+11'd170;
                pc45 <= 11'd240+11'd308+11'd412+11'd170+11'd68;
                pc46 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70;
                pc47 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68;
                pc48 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70;
                pc49 <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70+11'd68;
                pc4a <= 11'd240+11'd308+11'd412+11'd170+11'd68+11'd70+11'd68+11'd70+11'd68+11'd206;
            end // format_eq_01
        end // set_eq_0
        else
        begin
            if ((vactive==1'b1) && (hactive_2==1'b1))
            begin
                if (active_line<=bot_pat_1)
                begin
                    if (pixel_count<=pc11)   // gray
                    begin
                        y <= 10'd414;
                        c <= 10'd512;
                    end
                    else
                    if (pixel_count<=pc12)   // 75% white
                    begin
                        y <= 10'd712;
                        c <= 10'd512;
                    end
                    else
                    if (pixel_count<=pc13)   // 75% yellow
                    begin
                        y <= 10'd674;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd176;
                        else
                            c <= 10'd543;
                    end
                    else
                    if (pixel_count<=pc14)   // 75% cyan
                    begin
                        y <= 10'd581;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd589;
                        else
                            c <= 10'd176;
                    end
                    else
                    if (pixel_count<=pc15)   // 75% green
                    begin
                        y <= 10'd534;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd253;
                        else
                            c <= 10'd207;
                    end
                    else
                    if (pixel_count<=pc16)   // 75% magenta
                    begin
                        y <= 10'd251;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd771;
                        else
                            c <= 10'd817;
                    end
                    else
                    if (pixel_count<=pc17)   // 75% red
                    begin
                        y <= 10'd204;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd435;
                        else
                            c <= 10'd848;
                    end
                    else
                    if (pixel_count<=pc18)   // 75% blue
                    begin
                        y <= 10'd111;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd848;
                        else
                            c <= 10'd481;
                    end
                    else    // gray
                    begin
                        y <= 10'd414;
                        c <= 10'd512;
                    end // gray
                end // bot_pat_1
                else
                if (active_line<=bot_pat_2)
                begin
                    if (pixel_count<=pc21) // Cyan
                    begin
                        y <= 10'd754;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd615;
                        else
                            c <= 10'd64;
                    end
                    else
                    if (pixel_count<=pc22) // 100% white
                    begin
                        y <= 10'd940;
                        c <= 10'd512;
                    end
                    else
                    if (pixel_count<=pc23) // 75% white
                    begin
                        y <= 10'd721;
                        c <= 10'd512;
                    end
                    else
                    begin
                        y <= 10'd127;   // Blue
                        if (pixel_count[0]==1'b1)
                            c <= 10'd960;
                        else
                            c <= 10'd471;
                    end
                end // bot_pat_2
                else
                if (active_line<=bot_pat_3)
                begin
                    if (pixel_count<=pc21) // Yellow
                    begin
                        y <= 10'd877;
                        if (pixel_count[0]==1'b1)
                            c <= 10'd64;
                        else
                            c <= 10'd553;
                    end
                    else
                    if (pixel_count<=pc22) // 100% white
                    begin
                        y <= 10'd64;
                        c <= 10'd512;
                        luma <= 11'd0;
                    end
                    else
                    if (pixel_count<=pc23) // ramp
                    begin
                        c <= 10'd512;
                        luma <= luma + 11'd1;
                        if (format==2'b01)
                            y <= 11'd64 + luma + (luma>>4); // 720p ramp
                        else
                            y <= 11'd64 + (luma>>1) + (luma>>3) + (luma>>4) + (luma>>6) + (luma>>7); // 1080i/p ramp

                        // Luma ramp
                    end
                    else
                    begin
                        y <= 10'd250;   // Red
                        if (pixel_count[0]==1'b1)
                            c <= 10'd409;
                        else
                            c <= 10'd960;
                    end
                end // bot_pat_3
                else
                begin
                    c <= 10'd512;
                    if (pixel_count<=pc41)   // 15% gray
                    begin
                        y <= 10'd195;
                    end
                    else    // black
                    if (pixel_count<=pc42)
                    begin
                        y <= 10'd64;
                    end
                    else    // 100% white
                    if (pixel_count<=pc43)
                    begin
                        y <= 10'd940;
                    end
                    else    // black
                    if (pixel_count<=pc44)
                    begin
                        y <= 10'd64;
                    end
                    else    // black - 2 %
                    if (pixel_count<=pc45)
                    begin
                        y <= 10'd46;
                    end
                    else    // black
                    if (pixel_count<=pc46)
                    begin
                        y <= 10'd64;
                    end
                    else    // black + 2%
                    if (pixel_count<=pc47)
                    begin
                        y <= 10'd82;
                    end
                    else    // black
                    if (pixel_count<=pc48)
                    begin
                        y <= 10'd64;
                    end
                    else    // black + 4%
                    if (pixel_count<=pc49)
                    begin
                        y <= 10'd99;
                    end
                    else    // black
                    if (pixel_count<=pc4a)
                    begin
                        y <= 10'd64;
                    end
                    else    // 15% gray
                    begin
                        y <= 10'd195;
                    end
                end
            end // vactive_eq_1__and__hactive_eq_1
            else
            begin
                y <= 10'h040;   // video black
                c <= 10'h200;   // video black
            end // vactive_neq_1__or__hactive_neq_1
        end // set_eq_1
    end // else reset_n

endmodule // vc_rp219
