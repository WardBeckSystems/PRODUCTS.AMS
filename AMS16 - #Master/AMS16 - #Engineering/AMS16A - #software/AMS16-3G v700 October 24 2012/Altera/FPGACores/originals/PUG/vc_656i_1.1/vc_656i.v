/*********************************************************************
* ITU 656-4 Compliant Receiver Core
* by Juan Carlos Lopez and Raul Lopez, PugMedia Inc.
* March 29, 2005
* Non-exclusive license to Pugmedia Inc.
* Pugmedia Inc. has unlimited use
* Modified by: Raul Lopez, PugMedia Inc.
* May 4, 2005 : Converted to 8-bit 656-2 compliant core
* May 4, 2007 : Updated to 10 bits
*********************************************************************/
`define LINE_WIDTH 10   // 0-1023 lines to accomodate NTSC and PAL

module vc_656i(
    input wire          clk,            // Core clock
    input wire          reset_n,        // Active-low reset
    input wire [9:0]    data,           // Input data : CbYCrY
    output reg          valid_422,      // 422 VALID
    output wire [9:0]   video_422_y,    // Luma Output Video at half rate 422
    output wire [9:0]   video_422_c,    // Chroma Output Video at half rate 422
    output wire valid,                  // Valid video_data_y/c
    output wire [9:0]   video_data,     // 10-bit YC video data
    output reg p625o,                   // 0=1726 clocks per line (525 lines)
                                        // 1=1728 clocks per line (625 lines)
    output reg lock,                    // both clocks/line and lines/frame are counted
    output wire [2:0]   error,          // Alerts with a non-zero value if an 
                                        // error occurs in data, EAV or SAV
    output wire hanc,                   // HANC period with ancillary data valid
    output wire [9:0] hanc_data,        // Horizontal Ancillary Data output
    output wire vanc,                   // VANC period with ancillary data valid
    output wire [9:0] vanc_data,        // Vertical Ancillary Data output
    output reg H,                       // Horizontal sync from reference code
    output reg V,                       // Vertical sync from reference code
    output reg F                        // Field from reference code
);
// Bit offsets in control code
parameter   C_1 =4'd9,
            C_F =4'd8,
            C_V =4'd7,
            C_H =4'd6,
            C_P3=4'd5,
            C_P2=4'd4,
            C_P1=4'd3,
            C_P0=4'd2;
// Error codes
parameter
    ZIDE    =3'd1,   // Too many zeroes in EAV/SAV or Zeroes in Data
    CCE     =3'd2,   // Control code error: fixed one missing or parity error
    FNZ     =3'd3,   // 0x3ff not followed by zero
    F0NZ    =3'd4,   // 0x3ff 0x000 not followed by zero
    ZNF     =3'd5,   // 0x000 in stream but no 0x3ff detected in stream
    WCC     =3'd6,   // Wrong clock count per line
    WLC     =3'd7;   // Wrong line count per frame
reg [9:0] data_reg;         // Registering data input
reg [9:0] video_data_c_0;   // Delayed one cycle
reg pixel;                  // Toggling register for y/c tracking of data_reg
reg valid_oe;               // Valid Output Enable
reg H_0;                   // Two clocks ahead
reg V_0;                   // Two clocks ahead
reg F_0;                   // Two clocks ahead
reg [`LINE_WIDTH-1:0]   iline;  // Internal line count
reg [3:0] state;    // state machine
reg [9:0] data_reg_1;   // delayed one clock
reg [9:0] data_reg_2;   // delayed two clocks
reg [10:0] clock_count; // 0-2047
assign hanc = lock & H & ((p625o==1'b0) ? (clock_count<=11'd268) : (clock_count<=11'd280));
assign hanc_data = (hanc==1'b1) ? data_reg_1 : 10'h040;
assign vanc = lock & (~H) & V & ((p625o==1'b0) ? (clock_count<=11'd1712) : (clock_count<=11'd1724));
assign vanc_data = (vanc==1'b1) ? data_reg_1 : 10'h040;
assign valid = lock & (~H) & (~V) & ((p625o==1'b0) ? (clock_count<=11'd1712) : (clock_count<=11'd1724));
assign video_data = (valid==1'b1) ? data_reg_1 : 10'h040;
parameter
    WAIT_4_FF   = 4'd0,
    FF          = 4'd1,
    FIRST_00    = 4'd2,
    EAV_SAV     = 4'd3,
    EAV         = 4'd4,
    SAV         = 4'd5;
reg first_eav;          // used for pixel counting
reg clock_count_done;   // number of clocks per line identified
reg [9:0] line_count;   // 0-1023
reg [2:0] ierror;       // internal error
reg first_f;            // first negedge of F
reg [2:0] line_error;   // error in number of lines
assign error = ierror | line_error; // combine internal errors with line error
always @(posedge clk or negedge reset_n)
begin : master_always
    if (reset_n == 0) // reset will be active low
    begin
        data_reg <= 10'h040;          // Start as blanking (black)
        video_data_c_0 <= 10'h200;    // Start as blanking (black)
        valid_oe <= 1'b0;           // Don't enable output
        ierror <= 3'b000;           // No internal error
        line_error <= 3'b000;       // No line error
        pixel <= 0;                 // Chroma to start with
        iline <= `LINE_WIDTH'd0;    // Set to 0 at reset
        H_0 <= 1'b0;               // Start with zero and get value from first EAV/SAV
        F_0 <= 1'b0;               // Start with zero and get value from first EAV/SAV
        V_0 <= 1'b0;               // Start with zero and get value from first EAV/SAV
        H <= 1'b0;                 // Start with zero and get value from first EAV/SAV
        V <= 1'b0;                 // Start with zero and get value from first EAV/SAV
        F <= 1'b0;                 // Start with zero and get value from first EAV/SAV
        state <= WAIT_4_FF;
        data_reg_1 <= 10'h040;      // same as data_reg at reset time
        data_reg_2 <= 10'h040;      // same as data_reg at reset time
        clock_count <= 11'd1;
        first_eav <= 1'b0;          // first EAV has not happened
        p625o <= 1'b0;              // start as 525 lines
        clock_count_done <= 1'b0;   // clock count per line is not done
        line_count <= 10'd1;        // start at 1
        lock <= 1'b0;               // not locked
        first_f <= 1'b0;            // first negedge of F has not happened
    end
    else
    begin
        data_reg <= data;           // Register input data
        data_reg_1 <= data_reg;     // one clock behind
        data_reg_2 <= data_reg_1;   // two clocks behind
        H <= H_0;
        V <= V_0;
        F <= F_0;
        // state machine works by looking at stream and searching for 0xff in
        // data_reg[9:2] for synchronization to EAV or SAV tolerating
        // ancillary data which appears as 0x00 0xff 0xff
        case (state)
            WAIT_4_FF : begin
                // only increment clock_count if first_eav happened
                if (first_eav==1'b1)
                begin
                    clock_count <= clock_count + 11'd1;
                end
                if (data_reg[9:2]==8'hff)
                begin
                    state <= FF;
                end // if data_reg_eq_ff
            end // RESET
            // found 0xff, check to see if it is ancillary data or part of
            // the TRS prefix
            FF : begin
                // only increment clock_count if first_eav happened
                if (first_eav==1'b1)
                begin
                    clock_count <= clock_count + 11'd1;
                end
                // check for ADF
                if ((data_reg[9:2]==8'hff) && (data_reg_2[9:2]==8'h00))
                begin
                    state <= WAIT_4_FF; // ADF, wait for SAV or EAV
                end // if data_reg_1_eq_00
                else
                    // check for first 0x00 in 0xFF 0x00 0x00
                    if (data_reg[9:2]==8'h00)
                    begin
                        state <= FIRST_00;
                    end
                    else
                    begin
                        // report error if no error yet
                        if (error==3'b000)
                            begin
                                ierror <= FNZ; 
                            end
                    end // else
            end // FF
            FIRST_00 : begin
                // only increment clock_count if first_eav happened
                if (first_eav==1'b1)
                begin
                    clock_count <= clock_count + 11'd1;
                end
                // check for second 0x00
                if (data_reg[9:2]==8'h00)
                begin
                    state <= EAV_SAV;
                end
                else
                begin
                    // report error if no error yet
                    if (error==3'b000)
                        begin
                            ierror <= F0NZ; 
                        end
                end
            end // FIRST_00
            EAV_SAV : begin
                // count lines on posedge of H, reset line count on negedge
                // of F
                if ((H_0==1'b0) && (data_reg[C_H]==1'b1))
                begin
                    // enable line count after clock_count_done==1'b1
                    if (clock_count_done==1'b1)
                    begin
                        // reset line_count on negedge F
                        if ((F_0==1'b1) && (data_reg[C_F]==1'b0))
                        begin
                            if (first_f==1'b0)
                            begin
                                first_f <= 1'b1;
                                line_count <= 10'd1;
                            end
                            else
                            begin
                                line_count <= 10'd1;
                                if ((line_count==10'd525) && (p625o==1'b0))
                                begin
                                    lock <= 1'b1;
                                end // 525 line
                                else
                                if ((line_count==10'd625) && (p625o==1'b1))
                                begin
                                    lock <= 1'b1;
                                end // 625 line
                                else // error
                                begin
                                // report error if no error yet
                                    line_error <= WLC; 
                                end // error
                            end
                        end // negedge F
                        else
                        begin
                            line_count <= line_count + 10'd1;
                        end // not negedge F
                    end // if clock_count_done_eq_1
                end
                // only increment clock_count if first_eav happened
                if (first_eav==1'b1)
                begin
                    clock_count <= clock_count + 11'd1;
                end
                // Error conditions
                // 1 F V H P3 P2 P1 P0	Control word
                // P3 <= V ^ H;
                // P2 <= F ^ H;
                // P1 <= F ^ V;
                // P0 <= F ^ V ^ H;
                if ( (data_reg[C_1]!=1'b1) ||
                    ((data_reg[C_V] ^ data_reg[C_H])!=data_reg[C_P3]) ||
                    ((data_reg[C_F] ^ data_reg[C_H])!=data_reg[C_P2]) ||
                    ((data_reg[C_F] ^ data_reg[C_V])!=data_reg[C_P1]) ||
                    ((data_reg[C_F] ^ data_reg[C_V] ^ data_reg[C_H])!=data_reg[C_P0])   )
                begin
                    // Fixed one or Parity error
                    if (error==3'b000)
                    begin
                        ierror <= CCE;
                    end
                end
                else
                begin
                    F_0 <= data_reg[C_F];
                    V_0 <= data_reg[C_V];
                    H_0 <= data_reg[C_H];
                    // depending on H value, go to EAV or SAV
                    if (data_reg[C_H]==1'b1)
                    begin
                        state <= EAV;
                    end
                    else
                    begin
                        state <= SAV;
                    end
                end
            end // EAV_SAV
            EAV : begin
                // signal hanc and stop after appropriate time
                // reset clock_count
                clock_count <= 11'd1;
                if (first_eav==1'b0)
                begin
                    // flag first eav
                    first_eav <= 1'b1;
                    state <= WAIT_4_FF;
                end
                else
                begin
                    if (clock_count==11'd1716)
                    begin
                        p625o <= 1'b0;
                        // now count lines
                        state <= WAIT_4_FF;
                        clock_count_done <= 1'b1;
                    end
                    else
                    if (clock_count==11'd1728)
                    begin
                        p625o <= 1'b1;
                        // now count lines
                        state <= WAIT_4_FF;
                        clock_count_done <= 1'b1;
                    end
                    else
                    begin // error
                        // Wrong number of clocks per line error
                        if (error==3'b000)
                        begin
                            ierror <= WCC;
                        end
                    end
                end
            end // EAV
            SAV : begin
                // only increment clock_count if first_eav happened
                if (first_eav==1'b1)
                begin
                    clock_count <= clock_count + 11'd1;
                end
                state <= WAIT_4_FF;
            end // SAV
        endcase
    end // else reset_n
end //  master_always
endmodule // vc_656i
