// vc_rp198.v : SMPTE RP 198 pattern generator
// by : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// date: Nov 12, 2007
// ToDo: 1080i 60 Hz : DONE
// - Alternate y_val 1080i frames : DONE
//
// $Log: vc_rp198.v,v $
// Revision 1.6  2007/12/10 14:57:11  raul
// Added 720p
//
// Revision 1.5  2007/11/25 05:47:17  raul
// Added CVS logging
//
//

module vc_rp198(
    input wire reset_n,
    input wire video_clk,
    input wire hactive,
    input wire vactive,
    input wire [10:0] line,
    input wire p720p,
    input wire p50Hz,
    output wire [9:0] y,
    output wire [9:0] c
);

// y_val depends on line and pixel number
reg [9:0] y_val;
reg [10:0] pixel_count;
reg hactive_1, hactive_2, hactive_3;
reg [9:0] first_line;
reg odd;    // odd/even frame
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        odd <= 1'b0;        // count frames from reset at 1,2,3,etc.
        y_val <= 10'h000;
        pixel_count <= 11'd0;
        hactive_1 <= 1'b0;
        hactive_2 <= 1'b0;
        hactive_3 <= 1'b0;
        first_line <= 10'd0;
    end
    else
    begin
        // change odd/even on line 1 regardless of 1080i/720p since line 1
        // is never active on either format
        if ((line==11'd1) && (pixel_count==11'd1))
        begin
            odd <= ~odd;
        end

        if (p720p==1'b0)
        begin
            first_line <= 10'd21;
        end
        else
        begin
            first_line <= 10'd26;
        end
        hactive_1 <= hactive;
        hactive_2 <= hactive_1;
        hactive_3 <= hactive_2;
        if ((pixel_count==11'd1) && (line==first_line))
        begin
            // change y_val every other frame
            if (odd==1'b1)
            begin
                y_val <= 10'h190;
            end
            else
            begin
                y_val <= 10'h198;
            end
        end
        else
        begin
            y_val <= 10'h198;
        end
        
        if (hactive_1==1'b1)
        begin
            pixel_count <= pixel_count + 11'd1;
        end
        else
        begin
            pixel_count <= 11'd0;
        end
    end // else reset_n
    
// y_val changes for first active line first sample per frame
assign y = ((hactive_3==1'b1)&&(vactive==1'b1)) ?
            (
            // 1080i 60 Hz upper field
            ((p720p==1'b0)&&(p50Hz==1'b0)&&( ((line>=11'd21)&&(line<=11'd287))
                                             ||
                                             ((line>=11'd584)&&(line<=11'd850))
                                           )
            ) ? y_val :
            // 1080i 60 Hz lower field
            ((p720p==1'b0)&&(p50Hz==1'b0)&&( ((line>=11'd288)&&(line<=11'd560))
                                             ||
                                             ((line>=11'd851)&&(line<=11'd1123))
                                           )
            ) ? 10'h110 : 
            // 720p upper field
            ( (p720p==1'b1) && ((line>=11'd26)&&(line<=11'd382))
            ) ? y_val :
            // 720p lower field
            ( (p720p==1'b1) && ((line>=11'd383)&&(line<=11'd745))
            ) ? 10'h110 : 
            // other timings
            10'h040
            ) : 10'h040;    // blanking


assign c = ((hactive_3==1'b1)&&(vactive==1'b1)) ?
            (
            // 1080i 60 Hz upper field
            ((p720p==1'b0)&&(p50Hz==1'b0)&&( ((line>=11'd21)&&(line<=11'd287))
                                             ||
                                             ((line>=11'd584)&&(line<=11'd850))
                                           )
            ) ? 10'h300 :
            // 1080i 60 Hz lower field
            ((p720p==1'b0)&&(p50Hz==1'b0)&&( ((line>=11'd288)&&(line<=11'd560))
                                             ||
                                             ((line>=11'd851)&&(line<=11'd1123))
                                           )
            ) ? 10'h200 : 
            // 720p upper field
            ( (p720p==1'b1) && ((line>=11'd26)&&(line<=11'd382))
            ) ? 10'h300 :
            // 720p lower field
            ( (p720p==1'b1) && ((line>=11'd383)&&(line<=11'd745))
            ) ? 10'h200 : 
            // other timings
            10'h200
            ) : 10'h200;    // blanking

endmodule // vc_rp198
