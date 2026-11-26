// 20-bit SMPTE 274M/296M Digital Video Encoder Module
// By Raul Lopez, PugMedia Inc.
// Copyright 2005 PugMedia Inc., all rights reserved
// Date of creation: April 18, 2005, 9:44PM PST
// Conversion to 20-bits: June 26, 2007, 8:44PM PST
// PUGMEDIA INC. CONFIDENTIAL
// 2Do:
// - 50 Hz support : DONE
//      + verified 1080i/50 hblanking of 712 clocks
//      + verified 1080i/50 line length of 2640 clocks
// - embed HANC : DONE
// - check fine alignment of hblanking, hactive and vactive (vactive border
//   lines are OK for 1080i) : DONE
// - check fine alignment for 720P 59.94/50 and 1080i 50
// - generate VANC output signal and embed VANC data
//
// $Log: vc_274m_296mo.v,v $
// Revision 1.11  2008/03/22 14:22:23  raul
// Added 1080p
//
// Revision 1.10  2007/12/07 05:51:15  raul
// Fixed F to zero for 720p
//
// Revision 1.9  2007/12/07 02:36:57  raul
// Only change F if 720p is off and connect ANC to DATA for the VANC period
//
// Revision 1.8  2007/11/25 06:34:55  raul
// Cleaned up comments and added cvs logging
//
//
module vc_274m_296mo(
    input wire reset_n,             // Active-low reset
    input wire clk,                 // Video clock
    input wire [1:0] format,        // 720p=01, 1080i=00, 1080p=10
    input wire p50Hz,               // 50Hz=1, 59.94/60Hz=0
    input wire [9:0] anc_y,         // ancillary data port
    input wire [9:0] anc_c,         // ancillary data port
	input wire [9:0] video_in_y,    // Luma video to insert in data stream
    input wire [9:0] video_in_c,    // Chroma video to insert in data stream
	output reg hactive,             // Horizontal active period 
                                    // (2 cycles ahead)
    output reg vactive,             // Vertical active period
    output reg hblanking,           // Horizontal blanking period
    output wire vanc,                // Vertical Ancillary Data Period
    output reg [10:0] line,         // 0-2047 lines
	output reg [9:0] data_y,        // Output luma data stream
    output reg [9:0] data_c         // Output chroma data stream
);
assign vanc = hactive & (~vactive);
// States
parameter [3:0]
    EAV_FF          =4'd0,          // 0xff of EAV
    EAV_FIRST_00    =4'd1,          // 0x00 after 0xff in EAV
    EAV_SECOND_00   =4'd2,          // 0x00 0x00 after 0xff in EAV
    EAV             =4'd3,          // EAV code
    BLANKING        =4'd4,          // Horizontal blanking period and 0xff for
                                    //  SAV
    SAV_FIRST_00    =4'd5,          // 0x00 after 0xff in SAV
    SAV_SECOND_00   =4'd6,          // 0x00 0x00 after 0xff in SAV
    SAV             =4'd7,          // SAV code
    ACTIVE          =4'd8;          // Horizontal active period and 0xff for
                                    // EAV

reg [3:0] state;                // 16 possible states
reg [10:0] last_line;            // Last line in frame
reg [10:0] last_line_f0;            // Last line in field
reg [10:0] last_line_f1;            // Last line in field
reg [10:0] first_active_line;       // First active line in frame
reg [10:0] first_active_line_f0;    // First active line in field
reg [10:0] first_active_line_f1;    // First active line in field
reg [10:0] last_active_line;        // Last active line in frame
reg [10:0] last_active_line_f0;    // Last active line in field/frame
reg [10:0] last_active_line_f1;    // Last active line in field/frame
reg [11:0] pixel;               // 0-4905 pixels
reg [11:0] last_active_pixel;   // Last active pixel in line
reg [11:0] last_blanking_pixel; // Last blanking pixel in line
reg H;                          // Horizontal sync
reg V;                          // Vertical sync
reg F;                          // Field indicator
reg P3,P2,P1,P0;                // Parity bits, see equations below
reg set;                        // set line and pixel parameters after reset
always @(posedge clk or negedge reset_n)
	if (reset_n==0)
		begin
			data_y <= 10'h040;
			data_c <= 10'h200;
			state <= EAV_FF;
			H <= 1'b0;     // Reset to 0, state machine sets to correct value
			V <= 1'b1;     // Reset to 1, state machine sets to correct value
			F <= 1'b1;     // Reset to 0, state machine sets to correct value
            P0 <= 1'b0;
            P1 <= 1'b0;
            P2 <= 1'b0;
            P3 <= 1'b0;
			hactive <= 1'b0;
			hblanking <= 1'b0;
            vactive <= 1'b0;
            set <= 1'b0;    // parameters depending on format not set yet
            // reset parameters by default to 1080i 60 Hz
            first_active_line_f0 <= 11'd21;
            last_active_line_f0 <= 11'd560;
            first_active_line_f1 <= 11'd584;
            last_active_line_f1 <= 11'd1123;
            last_line_f0 <= 11'd563;
            last_line_f1 <= 11'd1125;
            line <= 11'd1125;       // current line
            last_blanking_pixel <= 12'd272; // 2200-8-1920
            last_active_pixel <= 12'd1920;
		end // if reset_n==0
	else
		begin : else_reset_n
            if (set==1'b0)
            begin
                case (format)
                    2'b00 : begin // 1080i
                        first_active_line_f0 <= 11'd21;
                        last_active_line_f0 <= 11'd560;
                        first_active_line_f1 <= 11'd584;
                        last_active_line_f1 <= 11'd1123;
                        last_line_f0 <= 11'd563;
                        last_line_f1 <= 11'd1125;
                        line <= 11'd1125;       // current line
                        if (p50Hz==1'b0)
                        begin
                           last_blanking_pixel <= 12'd272; // 2200-8-1920
                        end
                        else
                        begin
                           last_blanking_pixel <= 12'd712; // 2640-8-1920
                        end
                        last_active_pixel <= 12'd1920;
                    end // 2'b00 1080i
                    2'b01 : begin // 720p 
                         first_active_line <= 11'd26;
                         last_active_line <= 11'd745;
                         last_line <= 11'd750;
                         line <= 11'd750;
                         if (p50Hz==1'b0)
                         begin
                             last_blanking_pixel <= 12'd362; // 1650-8-1280
                         end
                         else
                         begin
                             last_blanking_pixel <= 12'd692; // 1980-8-1280
                         end
                         last_active_pixel <= 12'd1280;
                    end // 2'b01 720p
                    2'b10 : begin // 1080p
                         first_active_line <= 11'd42;
                         last_active_line <= 11'd1121;
                         last_line <= 11'd1125;
                         line <= 11'd1125;
                         if (p50Hz==1'b0)
                         begin
                             last_blanking_pixel <= 12'd272; // 2200-8-1920
                         end
                         else
                         begin
                             last_blanking_pixel <= 12'd712; // 2640-8-1920
                         end
                         last_active_pixel <= 12'd1920;
                    end // 2'b10 1080p
                endcase
                set <= 1'b1;
            end // if set_eq_0
            else
            begin
                case (state)
                    EAV_FF : begin : case_eav_ff
                        data_y <= 10'h3ff;         // Begin of reference code
                        data_c <= 10'h3ff;         // Chroma matches luma
                        state <= EAV_FIRST_00;   // Next state
                        hblanking <= 1'b1;  // four clocks ahead of data signal
                                            // blanking
                        if ((format==2'b01) || (format==2'b10)) // 720p or 1080p
                        begin
                            // set vactive and V
                            if (line==first_active_line)
                            begin
                                vactive <= 1'b1;        // RL : VERIFY ALIGNMENT
                                V <= 1'b0; 
                            end // if_first_active_line
                            else
                            if (line>=last_active_line)
                            begin
                                vactive <= 1'b0;        // RL : VERIFY ALIGNMENT
                                V <= 1'b1;
                            end // if_last_active_line
                            // update line
                            if (line==last_line)
                            begin
                                line <= 11'd1;          // Set line to 1
                            end
                            else
                            begin
                                line <= line + 11'd1;
                            end
                            F <= 1'b0;
                        end // if format_eq_01_or_format_eq_10
                        else
                        if (format==2'b00) // 1080i
                        begin
                            // set vactive and V
                            if (    (line==first_active_line_f0)
                                    || (line==first_active_line_f1)
                               )
                               begin
                                vactive <= 1'b1;        // RL : VERIFY ALIGNMENT
                                V <= 1'b0; 
                               end
                           else
                           if (    (line==last_active_line_f0)
                                    || (line==last_active_line_f1)
                              )
                           begin
                                vactive <= 1'b0;        // RL : VERIFY ALIGNMENT
                                V <= 1'b1;
                           end // if_last_active_line

                           // change F and line but only set F=1 for 1080i
                           // Check for field 0
                           if (line==last_line_f0)
                           begin
                               F <= 1'b1;
                               line <= line + 11'd1;
                           end
                           else
                           if (line==last_line_f1)
                           begin
                               F <= 1'b0;
                               line <= 11'd1;
                           end
                           else
                           begin
                               line <= line + 11'd1;
                           end // else_last_line
                       end
                    end // case_eav_ff
                    EAV_FIRST_00 : begin : case_eav_ff_00
                        data_y <= 10'h000;                // First 0x00
                        data_c <= 10'h000;                // Chroma matches luma
                        state <= EAV_SECOND_00;         // Next state
                        H <= 1'b1;                      // Set H for EAV
                    end // case_eav_ff_00
                    EAV_SECOND_00 : begin : case_eav_ff_00_00
                        data_y <= 10'h000;    // Second 0x00
                        data_c <= 10'h000;    // Chroma matches luma
                        state <= EAV;       // Next state
                        P3 <= V ^ H;        // P3 parity bit generation
                        P2 <= F ^ H;        // P2 parity bit generation
                        P1 <= F ^ V;        // P1 parity bit generation
                        P0 <= F ^ V ^ H;    // P0 parity bit generation
                    end // case_eav_ff_00_00
                    EAV : begin
                        data_y <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00}; // Assemble Luma EAV
                        data_c <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00}; // Assemble Chroma EAV
                        state <= BLANKING;  // Next state
                        pixel <= 12'd0;     // Reset pixel counter
                    end // case_eav
                    BLANKING : begin
                        if (pixel==last_blanking_pixel)
                            begin  
                                data_y <= 10'h3ff;
                                data_c <= 10'h3ff;
                                state <= SAV_FIRST_00;
                                hactive <= 1'b1; // four pixels ahead of time
                            end
                        else 
                            begin
                                if (pixel==(last_blanking_pixel-4)) hblanking <= 0;
                                data_y <= anc_y;
                                data_c <= anc_c;
                                pixel <= pixel+1'd1;
                            end	
                    end // case_blanking
                    SAV_FIRST_00 : begin
                            data_y <= 10'h000;
                            data_c <= 10'h000;
                            state <= SAV_SECOND_00;
                            H <= 1'b0;
                       end // `SAV_FIRST_00
                    SAV_SECOND_00 : begin
                        state <= SAV; // Data remains at 0x00
                        P3 <= V ^ H;
                        P2 <= F ^ H;
                        P1 <= F ^ V;
                        P0 <= F ^ V ^ H;
                    end
                    SAV : begin
                            data_y <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00};
                            data_c <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00};
                            state <= ACTIVE;
                            pixel <= 12'd0;
                    end
                    ACTIVE :
                        if (pixel==last_active_pixel) 
                            begin
                                // four clocks ahead of data signal blanking
                                hblanking <= 1'b1;  
                                state <= EAV_FIRST_00; // Prepare for reference code
                                data_y <= 10'h3ff;
                                if ((format==2'b01) || (format==2'b10))
                                begin
                                    // set vactive and V
                                    if (line==(first_active_line-11'd1))
                                    begin
                                        vactive <= 1'b1;        // RL : VERIFY ALIGNMENT
                                        V <= 1'b0; 
                                    end // if_first_active_line
                                    else
                                    if (line>=last_active_line)
                                    begin
                                        vactive <= 1'b0;        // RL : VERIFY ALIGNMENT
                                        V <= 1'b1;
                                    end // if_last_active_line
                                    // update line
                                    if (line==last_line)
                                    begin
                                        line <= 11'd1;          // Set line to 1
                                    end
                                    else
                                    begin
                                        line <= line + 11'd1;
                                    end
                                end // if format_eq_01__or__format_eq_10
                                else
                                if (format==2'b00)
                                begin
                                    // set vactive and V
                                    if (    (line==(first_active_line_f0-11'd1))
                                            || (line==(first_active_line_f1-11'd1))
                                       )
                                       begin
                                        vactive <= 1'b1;        // RL : VERIFY ALIGNMENT
                                        V <= 1'b0; 
                                       end
                                   else
                                   if (    (line==last_active_line_f0)
                                            || (line==last_active_line_f1)
                                      )
                                   begin
                                        vactive <= 1'b0;        // RL : VERIFY ALIGNMENT
                                        V <= 1'b1;
                                   end // if_last_active_line

                                   // change F and line
                                   // Check for field 0
                                   if (line==last_line_f0)
                                   begin
                                       F <= 1'b1;
                                       line <= line + 11'd1;
                                   end
                                   else
                                   if (line==last_line_f1)
                                   begin
                                       F <= 1'b0;
                                       line <= 11'd1;
                                   end
                                   else
                                   begin
                                       line <= line + 11'd1;
                                   end // else_last_line
                               end
                                data_c <= 10'h3ff;
                            end
                        else
                            begin
                                // hactive is used for sampling external data
                                if (pixel==(last_active_pixel-4)) 
                                    hactive <= 1'b0; // End early
                                if (V==1'b0)
                                begin
                                    data_y <= video_in_y;
                                    data_c <= video_in_c;
                                end
                                else
                                begin
                                    data_y <= anc_y;
                                    data_c <= anc_c;
                                end
                                pixel <= pixel + 1'd1;
                            end
                    endcase
                 end // else set_eq_0
            end // else reset_n
endmodule
