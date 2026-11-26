// vc_299m_291mo.v
// SMPTE 299M/291M encoder core
// BY: Raul Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// DESCRIPTION:  This core takes in up to 16 channels of 24-bit digital audio 
//               sampled at 48 KHz and converts it to 291M formatted 
//               10-bit data words at 74.25 or 74.25/1.001 MHz for inclusion 
//               in a SMPTE 274M or SMPTE 296M 20-bit component parallel 
//               stream as its HANC ancillary data.
// DATE OF CREATION: June 20, 2007
// NOTES:
// $Log: vc_299m_291mo_new.v,v $
// Revision 1.2  2009/02/05 02:14:51  raul
// Small fix for 16 channels, 2'd vs. 4'd (correct).
//
// Revision 1.1  2009/02/04 19:02:29  raul
// Adding new version of core with extra FIFO, eventually clean up to single version of core.
//
// Revision 1.18  2009/01/27 06:07:04  raul
// Fixed missing parity for ECC and ~bit8 for C checksum.
//
// AF and RATE fixed for control packets.
//
// Revision 1.17  2008/10/14 23:00:14  raul
// Fixed 720p output packet on this line.
//
// Revision 1.16  2008/08/28 04:36:32  raul
// Fixed else missing when selecting data for output via if then else...
//
// Revision 1.15  2008/06/18 05:50:32  raul
// Aligned line and horizontal_clock_count reset
//
// Revision 1.14  2008/06/16 14:36:43  raul
// fixed extra mpf_flag in frame boundary all over
//
// Revision 1.13  2008/06/16 14:35:46  raul
// fixed extra mpf_flag in frame boundary
//
// Revision 1.12  2008/06/10 17:26:36  raul
// Fixed mpf_flag and associated word in stream.
//
// Revision 1.11  2008/06/09 20:36:26  raul
// Aligned ECC and Checksum and fixed MPF flag being set to 1 in the same line.
//
// Revision 1.10  2008/06/09 20:28:37  raul
// Aligned ECC and Checksum
//
// Revision 1.9  2008/06/09 05:29:50  raul
// Updated for correct MPF_FLAG, veryfing ECC and Checksums.
//
// 2DO:
// - when to send audio control packets in Y? Two lines after the switching
// point : 1080i at lines 9 and 571. DONE
// - switching point for 720p? Line 9 : DONE
// - mpf_flag : CHECK if more than one or two packets are moved from their
//              line, THEY ARE, CREATE NEW MPF_FLAG : DONE
// - DIDs : DONE
// - DC : DONE
// - ECC : DONE
// - CS : DONE
// - words_per_packet : DONE
// - words_to_output : DONE
// - fix sending 8 UDW groups not 7 with active_channels==8 : DONE
// - Encoder should add ancillary data after LN1 LN2 CRC1 CRC2 for 292M 
//   : encoder issue. 
// - 50Hz behavior : Not now
// - Separate 24-bit, 20-bit behavior? : NOT now
// - doecc : DONE
// - Audio Control Packets : DONE
// - Y_CS : Audio Control Packets checksum_y : DONE
//`define LATTICE_ECP2
//`define SPARTAN_3
`define CYCLONE_II
`define C2Q 0.1
`timescale 1 ns / 100 ps
module vc_299m_291mo_new(
    input wire reset_n,     // asynchronous reset
    // audio
    input wire audio_clk,   // 48 KHz clock
                            // 8008/5 samples/frame for 30/1.001 frame/sec video
                            // 1920/1 samples/frame for 25 frames/sec video
                            // just like for SD Audio
    input wire [15:0] active_channels,  // active channels
                                        // bit 0 is for ch1 and so on
//Ali-Rem    input wire [23:0] ch1,  // sixteen 48 KHz audio channel inputs
    input wire [23:0] ch1x,  //Ali-Add // sixteen 48 KHz audio channel inputs
    input wire ch1_V,       // AES V bit
    input wire ch1_U,       // AES U bit
    input wire ch1_C,       // AES C bit
    input wire ch1_Z,       // AES Z bit
    input wire ch1_P,       // AES P bit
    input wire [23:0] ch2,
    input wire ch2_V,
    input wire ch2_U,
    input wire ch2_C,
    input wire ch2_Z,
    input wire ch2_P,       // AES P bit
    input wire [23:0] ch3,
    input wire ch3_V,
    input wire ch3_U,
    input wire ch3_C,
    input wire ch3_Z,
    input wire ch3_P,       // AES P bit
    input wire [23:0] ch4,
    input wire ch4_V,
    input wire ch4_U,
    input wire ch4_C,
    input wire ch4_Z,
    input wire ch4_P,       // AES P bit
    input wire [23:0] ch5,
    input wire ch5_V,
    input wire ch5_U,
    input wire ch5_C,
    input wire ch5_Z,
    input wire ch5_P,       // AES P bit
    input wire [23:0] ch6,
    input wire ch6_V,
    input wire ch6_U,
    input wire ch6_C,
    input wire ch6_Z,
    input wire ch6_P,       // AES P bit
    input wire [23:0] ch7,
    input wire ch7_V,
    input wire ch7_U,
    input wire ch7_C,
    input wire ch7_Z,
    input wire ch7_P,       // AES P bit
    input wire [23:0] ch8,  // sixteen 48 KHz audio channel inputs
    input wire ch8_V,       // AES V bit
    input wire ch8_U,       // AES U bit
    input wire ch8_C,       // AES C bit
    input wire ch8_Z,       // AES Z bit
    input wire ch8_P,       // AES P bit
    input wire [23:0] ch9,
    input wire ch9_V,
    input wire ch9_U,
    input wire ch9_C,
    input wire ch9_Z,
    input wire ch9_P,       // AES P bit
    input wire [23:0] ch10,
    input wire ch10_V,
    input wire ch10_U,
    input wire ch10_C,
    input wire ch10_Z,
    input wire ch10_P,       // AES P bit
    input wire [23:0] ch11,
    input wire ch11_V,
    input wire ch11_U,
    input wire ch11_C,
    input wire ch11_Z,
    input wire ch11_P,       // AES P bit
    input wire [23:0] ch12,
    input wire ch12_V,
    input wire ch12_U,
    input wire ch12_C,
    input wire ch12_Z,
    input wire ch12_P,       // AES P bit
    input wire [23:0] ch13,
    input wire ch13_V,
    input wire ch13_U,
    input wire ch13_C,
    input wire ch13_Z,
    input wire ch13_P,       // AES P bit
    input wire [23:0] ch14,
    input wire ch14_V,
    input wire ch14_U,
    input wire ch14_C,
    input wire ch14_Z,
    input wire ch14_P,       // AES P bit
    input wire [23:0] ch15,
    input wire ch15_V,
    input wire ch15_U,
    input wire ch15_C,
    input wire ch15_Z,
    input wire ch15_P,       // AES P bit
    input wire [23:0] ch16,
    input wire ch16_V,
    input wire ch16_U,
    input wire ch16_C,
    input wire ch16_Z,
    input wire ch16_P,       // AES P bit
    // video
    input wire clk,         // 74.25 MHz or 74.25/1.001 MHz video clock
    // configuration
    input wire p720p,       // 0=1080i, 1=720p
    input wire [1:0] format,      // 00=1080i, 01=720p, 10=1080p
    input wire p50Hz,       // 0=60 or 60/1.001 Hz, 1=50 Hz video
    input wire p24bit,      // 0=20-bit, 1=24-bit audio
    // from SMPTE 274M/296M encoder
    input wire hblanking,   // hblanking period is about to start
    input wire [10:0] line,  // current encoder line
    // to SMPTE 274M/296M encoder
    output reg [9:0] ancillary_data_y, // SMPTE 291M-formatted data
    output wire [9:0] ancillary_data_c, // SMPTE 291M-formatted data
    // debugging
    output reg [4:0] packet_state,          // state machine, 0-31
    output reg output_packet_on_this_line,  // this line is OK for outputting 
                                            // a packet
    output wire packet_fifo_read_when_empty,
    output wire packet_fifo_write_when_full,
    output wire packet_fifo_full,
    output wire packet_fifo_empty,
    output wire [8:0] used_words //Ali-Rem,

      
/*Ali-Rem Start    output reg line1_hdemb,
    output reg [10:0] c_audio_sample_count,
    output reg c_audio_sampled,
    
    
    output reg audio_sampled,
    output reg [10:0] audio_sample_count //plo output sample count / frame Ali-Rem End */
);

// Y Audio Control Packets : output only when needed so they don't depend
// on the audio clock
reg [3:0] packet_state_y;
parameter
    Y_IDLE      = 4'd0,
    Y_ADF_000   = 4'd1,
    Y_ADF_3FF_1 = 4'd2,
    Y_ADF_3FF_2 = 4'd3,
    Y_DID       = 4'd4,
    Y_DBN       = 4'd5,
    Y_DC        = 4'd6,
    Y_AF        = 4'd7,
    Y_RATE      = 4'd8,
    Y_ACT       = 4'd9,
    Y_DEL       = 4'd10,
    Y_RSVD_1    = 4'd11,
    Y_RSVD_2    = 4'd12,
    Y_CS        = 4'd13;
reg [1:0] y_group;    // 0,1,2,3 for DID usage
reg [2:0] del_count; // 0-5
reg del_e;           // delay valid
reg [25:0] del_1_2;
reg [25:0] del_3_4;
reg [8:0] checksum_y;
reg [4:0] channels_y;
reg hblanking_reg;
reg [10:0] line_reg;
reg [4:0] iactive_channels;     // internal active channel count : 4, 8, 12, 16
reg hblanking_reg_1;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        ancillary_data_y <= #`C2Q 10'h040;
        packet_state_y <= #`C2Q Y_IDLE;
        y_group <= #`C2Q 2'd0;
        del_count <= #`C2Q 3'd0;
        del_e <= #`C2Q 1'b0;
        del_1_2 <= #`C2Q 26'd0;
        del_3_4 <= #`C2Q 26'd0;
        checksum_y <= #`C2Q 9'd0;
        channels_y <= #`C2Q 5'd0;
    end
    else
    begin
        // send two lines after switching point depending on video format
        if (    (hblanking_reg_1==1'b1)
                &&  (   (   (p720p==1'b0) // 1080i
                            && ((line_reg==11'd9) || (line_reg==11'd571))
                        )
                        ||
                        (   (p720p==1'b1)
                            && (line_reg==11'd9)
                        )
                    )
            )
            begin
               case (packet_state_y)
                   Y_ADF_000 : begin
                       ancillary_data_y <= #`C2Q 10'h000;
                       packet_state_y <= #`C2Q Y_ADF_3FF_1;
                   end // Y_ADF_000
                   Y_ADF_3FF_1 : begin
                       ancillary_data_y <= #`C2Q 10'h3FF;
                       packet_state_y <= #`C2Q Y_ADF_3FF_2;
                   end // Y_ADF_3FF_1
                   Y_ADF_3FF_2 : begin
                       ancillary_data_y <= #`C2Q 10'h3FF;
                       packet_state_y <= #`C2Q Y_DID;
                   end // Y_ADF_3FF_1
                   Y_DID : begin
                       // check channels output vs. total channels
                       case (y_group)
                           0 : begin
                               ancillary_data_y <= #`C2Q 10'h1E3;
                           end
                           1 : begin
                               ancillary_data_y <= #`C2Q 10'h2E2;
                           end
                           2 : begin
                               ancillary_data_y <= #`C2Q 10'h2E1;
                           end
                           3 : begin
                               ancillary_data_y <= #`C2Q 10'h1E0;
                           end
                       endcase // y_group
                       packet_state_y <= #`C2Q Y_DBN;
                   end // Y_DID
                   Y_DBN : begin
                       checksum_y <= #`C2Q ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h200;
                       packet_state_y <= #`C2Q Y_DC;
                   end // Y_DBN
                   Y_DC : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h10B;
                       packet_state_y <= #`C2Q Y_AF;
                   end // Y_DC
                   Y_AF : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h200; // Not in use
                       packet_state_y <= #`C2Q Y_RATE;
                   end // Y_AF
                   Y_RATE : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h200; // 48 KHz synchronous
                       packet_state_y <= #`C2Q Y_ACT;
                   end // Y_RATE
                   Y_ACT : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       case (y_group)
                           0 : begin
                            ancillary_data_y <= #`C2Q 
                                {
                                ~(  // not parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[3]
                                    ^active_channels[2]
                                    ^active_channels[1]
                                    ^active_channels[0]
                                ),
                                (  // parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[3]
                                    ^active_channels[2]
                                    ^active_channels[1]
                                    ^active_channels[0]
                                ),
                                4'b0,
                                active_channels[3:0]
                                };
                           end // 0
                           1 : begin
                            ancillary_data_y <= #`C2Q 
                                {
                                ~(  // not parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[7]
                                    ^active_channels[6]
                                    ^active_channels[5]
                                    ^active_channels[4]
                                ),
                                (  // parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[7]
                                    ^active_channels[6]
                                    ^active_channels[5]
                                    ^active_channels[4]
                                ),
                                4'b0,
                                active_channels[7:4]
                                };
                           end // 1
                           2 : begin
                            ancillary_data_y <= #`C2Q 
                                {
                                ~(  // not parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[11]
                                    ^active_channels[10]
                                    ^active_channels[9]
                                    ^active_channels[8]
                                ),
                                (  // parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[11]
                                    ^active_channels[10]
                                    ^active_channels[9]
                                    ^active_channels[8]
                                ),
                                4'b0,
                                active_channels[11:8]
                                };
                           end // 2
                           3 : begin
                            ancillary_data_y <= #`C2Q 
                                {
                                ~(  // not parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[15]
                                    ^active_channels[14]
                                    ^active_channels[13]
                                    ^active_channels[12]
                                ),
                                (  // parity
                                    1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^1'b0
                                    ^active_channels[15]
                                    ^active_channels[14]
                                    ^active_channels[13]
                                    ^active_channels[12]
                                ),
                                4'b0,
                                active_channels[15:12] 
                                };
                           end // 3
                        endcase
                        packet_state_y <= #`C2Q Y_DEL;
                        del_e <= #`C2Q 1'b0;
                        del_count <= #`C2Q 3'd0;
                        del_1_2 <= #`C2Q 26'd0;
                        del_3_4 <= #`C2Q 26'd0;
                   end // Y_ACT
                   Y_DEL : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       case (del_count)
                           0 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_1_2[7],
                                    del_1_2[7:0],
                                    del_e
                                   };
                           end // 0
                           1 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_1_2[16],
                                    del_1_2[16:8]
                                   };
                           end // 1
                           2 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_1_2[25],
                                    del_1_2[25:17]
                                   };
                           end // 2
                           3 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_3_4[7],
                                    del_3_4[7:0],
                                    del_e
                                   };
                           end // 3
                           4 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_3_4[16],
                                    del_3_4[16:8]
                                   };
                           end // 4
                           5 : begin
                               ancillary_data_y <=
                                   {
                                    ~del_3_4[25],
                                    del_3_4[25:17]
                                   };
                               packet_state_y <= #`C2Q Y_RSVD_1;
                           end // 5
                       endcase
                       del_count <= #`C2Q del_count + 3'd1;
                   end // Y_DEL
                   Y_RSVD_1 : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h200;
                       packet_state_y <= #`C2Q Y_RSVD_2;
                   end // Y_RSVD_1
                   Y_RSVD_2 : begin
                       checksum_y <= #`C2Q checksum_y + ancillary_data_y[8:0] + ancillary_data_y[8:0];
                       ancillary_data_y <= #`C2Q 10'h200;
                       packet_state_y <= #`C2Q Y_CS;
                       channels_y <= #`C2Q channels_y + 5'd4;
                   end // Y_RSVD_2
                   Y_CS : begin
                       ancillary_data_y <= #`C2Q {
                           ~checksum_y[8],
                           checksum_y[8:0]
                           };
                       if (iactive_channels > channels_y)
                       begin
                           y_group <= #`C2Q y_group + 2'd1;
                           packet_state_y <= #`C2Q Y_ADF_000;
                       end
                       else
                       begin
                           packet_state_y <= #`C2Q Y_CS;
                       end
                   end // Y_CS
               endcase
            end // if hblanking_and_line_reg_eq_9_or_eq_571
        else
            begin
                ancillary_data_y <= #`C2Q 10'h040;
                packet_state_y <= #`C2Q Y_ADF_000;    // ready when needed
                y_group <= #`C2Q 2'd0;                // reset to group 0
                channels_y <= #`C2Q 5'd0;
            end
    end // else reset_n
    
reg mpf_flag;   // whether there is a sample from two lines ago in this line
                // to ensure that this happens correctly each sample should
                // have a line number attached to it and that will go in
                // the FIFO too.

///////////////////////////////////////////		
//wire [9:0] mpf_checksum;
//reg  [9:0] mpf_checksum_reg; // to hold checksum
//////////////////////////////////////////

wire [8:0] mpf_checksum;
reg  [8:0] mpf_checksum_reg; // to hold checksum

// ECC
reg [7:0] ecc, ecc0, ecc1, ecc2, ecc3, ecc4, ecc5;
reg [1:0] doecc;  // only do ECC for certain packet components, then hold
                    // it and then reset it
parameter   ZERO    = 2'd0,
            RUN     = 2'd1,
            HOLD    = 2'd2;
            
reg [9:0] fifo_word;    // word to write to fifo
`ifdef OLD_MPF_FLAG
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        ecc0 <= #`C2Q 8'd0;
        ecc1 <= #`C2Q 8'd0;
        ecc2 <= #`C2Q 8'd0;
        ecc3 <= #`C2Q 8'd0;
        ecc4 <= #`C2Q 8'd0;
        ecc5 <= #`C2Q 8'd0;
    end
    else
    begin
        if (doecc==RUN)
        begin
            ecc5 <= #`C2Q ecc0 ^ fifo_word[7:0];
            ecc4 <= #`C2Q ecc0 ^ fifo_word[7:0] ^ ecc5;
            ecc3 <= #`C2Q ecc0 ^ fifo_word[7:0] ^ ecc4;
            ecc2 <= #`C2Q ecc0 ^ fifo_word[7:0] ^ ecc3;
            ecc1 <= #`C2Q ecc2;
            ecc0 <= #`C2Q ecc0 ^ fifo_word[7:0] ^ ecc1;
        end
        else
        if (doecc==ZERO)
        begin
            ecc0 <= #`C2Q 8'd0;
            ecc1 <= #`C2Q 8'd0;
            ecc2 <= #`C2Q 8'd0;
            ecc3 <= #`C2Q 8'd0;
            ecc4 <= #`C2Q 8'd0;
            ecc5 <= #`C2Q 8'd0;
        end
    end // else reset_n
`endif
// detect audio_clk edge for deriving sampling pulse
reg audio_clk_reg, audio_clk_1_reg, audio_clk_2_reg, audio_clk_3_reg;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        audio_clk_reg <= #`C2Q 1'b0;
        audio_clk_1_reg <= #`C2Q 1'b0;
        audio_clk_2_reg <= #`C2Q 1'b0;
        audio_clk_3_reg <= #`C2Q 1'b0;
    end
    else
    begin
        audio_clk_reg <= #`C2Q audio_clk;
        audio_clk_1_reg <= #`C2Q audio_clk_reg;
        audio_clk_2_reg <= #`C2Q audio_clk_1_reg;
        audio_clk_3_reg <= #`C2Q audio_clk_2_reg;
    end
    
reg sample_audio_reg; // video clock pulse for when to sample 48 KHz input
reg sample_audio_reg_1; // Delayed one clock
reg [15:0] sample_count; // for debugging
reg [12:0] clk_phase_data;  // audio sample phase relative to video clock
reg [11:0] clock_count; // 0-4095
reg [12:0] hblanking_clock_count; // 0-8191
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        sample_audio_reg <= #`C2Q 1'b0;
        sample_audio_reg_1 <= #`C2Q 1'b0;
        sample_count <= #`C2Q 16'd0;
        clk_phase_data <= #`C2Q 12'd0;
    end
    else
    begin
        // set clock phase on audio sample
        if (sample_audio_reg_1==1'b1)
        begin
//            clk_phase_data <= #`C2Q {1'b0,clock_count}; // bit 12 is zero
            clk_phase_data <= #`C2Q {hblanking_clock_count};
            sample_count <= #`C2Q sample_count + 16'd1;
        end
        
        sample_audio_reg_1 <= #`C2Q sample_audio_reg;
        // sample on posedge of audio clk
        // audio_clk_reg and audio_clk_1_reg are used as buffers from
        // metastability when sampling audio_clk
        if ((audio_clk_2_reg==1'b1) && (audio_clk_3_reg==1'b0))
        begin
            sample_audio_reg <= #`C2Q 1'b1;
        end
        else
        begin
            sample_audio_reg <= #`C2Q 1'b0;
        end
    end

// count number of audio samples per line between rising edges of hblanking
reg [1:0] audio_samples_per_line;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        audio_samples_per_line <= #`C2Q 2'd0;
    end
    else
    begin
        if ((hblanking==1'b1) && (hblanking_reg==1'b0)) // posedge
        begin
            if (sample_audio_reg_1==1'b1)
            begin
                audio_samples_per_line <= #`C2Q 2'd1; // one, right on the edge
            end
            else
            begin
                audio_samples_per_line <= #`C2Q 2'd0; // reset
            end
        end // posedge hblanking
        else
        begin
            if (sample_audio_reg_1==1'b1)
            begin
                audio_samples_per_line <= #`C2Q audio_samples_per_line + 2'd1;
            end // if sample_audio_reg_1_eq_1
        end // else posedge hblanking
    end // else reset_n
    

// register audio inputs at video clock frequency
reg [23:0] ch1_reg,ch2_reg,ch3_reg,ch4_reg,ch5_reg,ch6_reg,ch7_reg,ch8_reg;
reg [23:0] ch9_reg,ch10_reg,ch11_reg,ch12_reg,ch13_reg,ch14_reg,ch15_reg,
           ch16_reg;
reg ch1_V_reg,ch2_V_reg,ch3_V_reg,ch4_V_reg,ch5_V_reg;
reg ch6_V_reg,ch7_V_reg,ch8_V_reg,ch9_V_reg,ch10_V_reg;
reg ch11_V_reg,ch12_V_reg,ch13_V_reg,ch14_V_reg,ch15_V_reg,ch16_V_reg;

reg ch1_U_reg,ch2_U_reg,ch3_U_reg,ch4_U_reg,ch5_U_reg;
reg ch6_U_reg,ch7_U_reg,ch8_U_reg,ch9_U_reg,ch10_U_reg;
reg ch11_U_reg,ch12_U_reg,ch13_U_reg,ch14_U_reg,ch15_U_reg,ch16_U_reg;

reg ch1_C_reg,ch2_C_reg,ch3_C_reg,ch4_C_reg,ch5_C_reg;
reg ch6_C_reg,ch7_C_reg,ch8_C_reg,ch9_C_reg,ch10_C_reg;
reg ch11_C_reg,ch12_C_reg,ch13_C_reg,ch14_C_reg,ch15_C_reg,ch16_C_reg;

reg ch1_Z_reg,ch2_Z_reg,ch3_Z_reg,ch4_Z_reg,ch5_Z_reg;
reg ch6_Z_reg,ch7_Z_reg,ch8_Z_reg,ch9_Z_reg,ch10_Z_reg;
reg ch11_Z_reg,ch12_Z_reg,ch13_Z_reg,ch14_Z_reg,ch15_Z_reg,ch16_Z_reg;

reg ch1_P_reg,ch2_P_reg,ch3_P_reg,ch4_P_reg,ch5_P_reg;
reg ch6_P_reg,ch7_P_reg,ch8_P_reg,ch9_P_reg,ch10_P_reg;
reg ch11_P_reg,ch12_P_reg,ch13_P_reg,ch14_P_reg,ch15_P_reg,ch16_P_reg;
// internal versions for group loop
reg [23:0] ich_reg,ich0_reg,ich1_reg,ich2_reg,ich3_reg;
reg ich_V_reg,ich0_V_reg,ich1_V_reg,ich2_V_reg,ich3_V_reg;
reg ich_U_reg,ich0_U_reg,ich1_U_reg,ich2_U_reg,ich3_U_reg;
reg ich_C_reg,ich0_C_reg,ich1_C_reg,ich2_C_reg,ich3_C_reg;
reg ich_Z_reg,ich0_Z_reg,ich1_Z_reg,ich2_Z_reg,ich3_Z_reg;
reg ich_P_reg,ich0_P_reg,ich1_P_reg,ich2_P_reg,ich3_P_reg;

////////////////////////////////
//plo added
//Ali-Rem reg [10:0] lna, lnb;
//////////////////////////////

always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        ch1_reg <= #`C2Q 24'd0;
        ch2_reg <= #`C2Q 24'd0;
        ch3_reg <= #`C2Q 24'd0;
        ch4_reg <= #`C2Q 24'd0;
        ch5_reg <= #`C2Q 24'd0;
        ch6_reg <= #`C2Q 24'd0;
        ch7_reg <= #`C2Q 24'd0;
        ch8_reg <= #`C2Q 24'd0;
        ch9_reg <= #`C2Q 24'd0;
        ch10_reg <= #`C2Q 24'd0;
        ch11_reg <= #`C2Q 24'd0;
        ch12_reg <= #`C2Q 24'd0;
        ch13_reg <= #`C2Q 24'd0;
        ch14_reg <= #`C2Q 24'd0;
        ch15_reg <= #`C2Q 24'd0;
        ch16_reg <= #`C2Q 24'd0;
        ch1_V_reg <= #`C2Q 1'b0;
        ch2_V_reg <= #`C2Q 1'b0;
        ch3_V_reg <= #`C2Q 1'b0;
        ch4_V_reg <= #`C2Q 1'b0;
        ch5_V_reg <= #`C2Q 1'b0;
        ch6_V_reg <= #`C2Q 1'b0;
        ch7_V_reg <= #`C2Q 1'b0;
        ch8_V_reg <= #`C2Q 1'b0;
        ch9_V_reg <= #`C2Q 1'b0;
        ch10_V_reg <= #`C2Q 1'b0;
        ch11_V_reg <= #`C2Q 1'b0;
        ch12_V_reg <= #`C2Q 1'b0;
        ch13_V_reg <= #`C2Q 1'b0;
        ch14_V_reg <= #`C2Q 1'b0;
        ch15_V_reg <= #`C2Q 1'b0;
        ch16_V_reg <= #`C2Q 1'b0;
        ch1_U_reg <= #`C2Q 1'b0;
        ch2_U_reg <= #`C2Q 1'b0;
        ch3_U_reg <= #`C2Q 1'b0;
        ch4_U_reg <= #`C2Q 1'b0;
        ch5_U_reg <= #`C2Q 1'b0;
        ch6_U_reg <= #`C2Q 1'b0;
        ch7_U_reg <= #`C2Q 1'b0;
        ch8_U_reg <= #`C2Q 1'b0;
        ch9_U_reg <= #`C2Q 1'b0;
        ch10_U_reg <= #`C2Q 1'b0;
        ch11_U_reg <= #`C2Q 1'b0;
        ch12_U_reg <= #`C2Q 1'b0;
        ch13_U_reg <= #`C2Q 1'b0;
        ch14_U_reg <= #`C2Q 1'b0;
        ch15_U_reg <= #`C2Q 1'b0;
        ch16_U_reg <= #`C2Q 1'b0;
        ch1_Z_reg <= #`C2Q 1'b0;
        ch2_Z_reg <= #`C2Q 1'b0;
        ch3_Z_reg <= #`C2Q 1'b0;
        ch4_Z_reg <= #`C2Q 1'b0;
        ch5_Z_reg <= #`C2Q 1'b0;
        ch6_Z_reg <= #`C2Q 1'b0;
        ch7_Z_reg <= #`C2Q 1'b0;
        ch8_Z_reg <= #`C2Q 1'b0;
        ch9_Z_reg <= #`C2Q 1'b0;
        ch10_Z_reg <= #`C2Q 1'b0;
        ch11_Z_reg <= #`C2Q 1'b0;
        ch12_Z_reg <= #`C2Q 1'b0;
        ch13_Z_reg <= #`C2Q 1'b0;
        ch14_Z_reg <= #`C2Q 1'b0;
        ch15_Z_reg <= #`C2Q 1'b0;
        ch16_Z_reg <= #`C2Q 1'b0;
        ch1_P_reg <= #`C2Q 1'b0;
        ch2_P_reg <= #`C2Q 1'b0;
        ch3_P_reg <= #`C2Q 1'b0;
        ch4_P_reg <= #`C2Q 1'b0;
        ch5_P_reg <= #`C2Q 1'b0;
        ch6_P_reg <= #`C2Q 1'b0;
        ch7_P_reg <= #`C2Q 1'b0;
        ch8_P_reg <= #`C2Q 1'b0;
        ch9_P_reg <= #`C2Q 1'b0;
        ch10_P_reg <= #`C2Q 1'b0;
        ch11_P_reg <= #`C2Q 1'b0;
        ch12_P_reg <= #`C2Q 1'b0;
        ch13_P_reg <= #`C2Q 1'b0;
        ch14_P_reg <= #`C2Q 1'b0;
        ch15_P_reg <= #`C2Q 1'b0;
        ch16_P_reg <= #`C2Q 1'b0;
        ch1_C_reg <= #`C2Q 1'b0;
        ch2_C_reg <= #`C2Q 1'b0;
        ch3_C_reg <= #`C2Q 1'b0;
        ch4_C_reg <= #`C2Q 1'b0;
        ch5_C_reg <= #`C2Q 1'b0;
        ch6_C_reg <= #`C2Q 1'b0;
        ch7_C_reg <= #`C2Q 1'b0;
        ch8_C_reg <= #`C2Q 1'b0;
        ch9_C_reg <= #`C2Q 1'b0;
        ch10_C_reg <= #`C2Q 1'b0;
        ch11_C_reg <= #`C2Q 1'b0;
        ch12_C_reg <= #`C2Q 1'b0;
        ch13_C_reg <= #`C2Q 1'b0;
        ch14_C_reg <= #`C2Q 1'b0;
        ch15_C_reg <= #`C2Q 1'b0;
        ch16_C_reg <= #`C2Q 1'b0;
    end
    else
    begin
	 /////////////////////////////////////////////////////////////////////////////////////////
	 /*Ali-Rem Start audio_sampled <= 1'b0; // flag set back to 0 after 1 clock cycle.- plo
        
		  lnb <= lna;
		  lna <= line;
		  //line1_hdemb <= 1'b0; // output line1 flag stays high for only 1 clcok cycle - plo
        
        // test for line 1 of video data - plo
        // test for line 1 of video data - plo   
		  if ((lna == 10'b0000000001)&& (lna != lnb))
        begin
        //  line1_hdemb <= 1'b1;
          audio_sample_count <= 11'b0;
        end    //Ali-Rem End */  
        // sample only when a stable control signal in the 27 MHz clock
        // domain is available
	//////////////////////////////////////////////////////////////////////////////////////////////
        if (sample_audio_reg==1'b1)
        begin
	    ////////////////////////////////////////////////////////////////////////////////////////
/*Ali-Rem Start	    audio_sampled <= 1'b1; // flag set high to indicate audio is being sampled - plo.
            audio_sample_count <= audio_sample_count + 11'b1; // count # of audio samples per frame //Ali-Rem End */
       	    ////////////////////////////////////////////////////////////////////////////////////////
//Ali-Rem	    ch1_reg <= #`C2Q ch1;
	         ch1_reg <= #`C2Q ch1x; //Ali-Add
            ch2_reg <= #`C2Q ch2;
            ch3_reg <= #`C2Q ch3;
            ch4_reg <= #`C2Q ch4;
            ch5_reg <= #`C2Q ch5;
            ch6_reg <= #`C2Q ch6;
            ch7_reg <= #`C2Q ch7;
            ch8_reg <= #`C2Q ch8;
            ch9_reg <= #`C2Q ch9;
            ch10_reg <= #`C2Q ch10;
            ch11_reg <= #`C2Q ch11;
            ch12_reg <= #`C2Q ch12;
            ch13_reg <= #`C2Q ch13;
            ch14_reg <= #`C2Q ch14;
            ch15_reg <= #`C2Q ch15;
            ch16_reg <= #`C2Q ch16;

            ch1_V_reg <= #`C2Q ch1_V;
            ch2_V_reg <= #`C2Q ch2_V;
            ch3_V_reg <= #`C2Q ch3_V;
            ch4_V_reg <= #`C2Q ch4_V;
            ch5_V_reg <= #`C2Q ch5_V;
            ch6_V_reg <= #`C2Q ch6_V;
            ch7_V_reg <= #`C2Q ch7_V;
            ch8_V_reg <= #`C2Q ch8_V;
            ch9_V_reg <= #`C2Q ch9_V;
            ch10_V_reg <= #`C2Q ch10_V;
            ch11_V_reg <= #`C2Q ch11_V;
            ch12_V_reg <= #`C2Q ch12_V;
            ch13_V_reg <= #`C2Q ch13_V;
            ch14_V_reg <= #`C2Q ch14_V;
            ch15_V_reg <= #`C2Q ch15_V;
            ch16_V_reg <= #`C2Q ch16_V;

            ch1_U_reg <= #`C2Q ch1_U;
            ch2_U_reg <= #`C2Q ch2_U;
            ch3_U_reg <= #`C2Q ch3_U;
            ch4_U_reg <= #`C2Q ch4_U;
            ch5_U_reg <= #`C2Q ch5_U;
            ch6_U_reg <= #`C2Q ch6_U;
            ch7_U_reg <= #`C2Q ch7_U;
            ch8_U_reg <= #`C2Q ch8_U;
            ch9_U_reg <= #`C2Q ch9_U;
            ch10_U_reg <= #`C2Q ch10_U;
            ch11_U_reg <= #`C2Q ch11_U;
            ch12_U_reg <= #`C2Q ch12_U;
            ch13_U_reg <= #`C2Q ch13_U;
            ch14_U_reg <= #`C2Q ch14_U;
            ch15_U_reg <= #`C2Q ch15_U;
            ch16_U_reg <= #`C2Q ch16_U;

            ch1_Z_reg <= #`C2Q ch1_Z;
            ch2_Z_reg <= #`C2Q ch2_Z;
            ch3_Z_reg <= #`C2Q ch3_Z;
            ch4_Z_reg <= #`C2Q ch4_Z;
            ch5_Z_reg <= #`C2Q ch5_Z;
            ch6_Z_reg <= #`C2Q ch6_Z;
            ch7_Z_reg <= #`C2Q ch7_Z;
            ch8_Z_reg <= #`C2Q ch8_Z;
            ch9_Z_reg <= #`C2Q ch9_Z;
            ch10_Z_reg <= #`C2Q ch10_Z;
            ch11_Z_reg <= #`C2Q ch11_Z;
            ch12_Z_reg <= #`C2Q ch12_Z;
            ch13_Z_reg <= #`C2Q ch13_Z;
            ch14_Z_reg <= #`C2Q ch14_Z;
            ch15_Z_reg <= #`C2Q ch15_Z;
            ch16_Z_reg <= #`C2Q ch16_Z;

            ch1_C_reg <= #`C2Q ch1_C;
            ch2_C_reg <= #`C2Q ch2_C;
            ch3_C_reg <= #`C2Q ch3_C;
            ch4_C_reg <= #`C2Q ch4_C;
            ch5_C_reg <= #`C2Q ch5_C;
            ch6_C_reg <= #`C2Q ch6_C;
            ch7_C_reg <= #`C2Q ch7_C;
            ch8_C_reg <= #`C2Q ch8_C;
            ch9_C_reg <= #`C2Q ch9_C;
            ch10_C_reg <= #`C2Q ch10_C;
            ch11_C_reg <= #`C2Q ch11_C;
            ch12_C_reg <= #`C2Q ch12_C;
            ch13_C_reg <= #`C2Q ch13_C;
            ch14_C_reg <= #`C2Q ch14_C;
            ch15_C_reg <= #`C2Q ch15_C;
            ch16_C_reg <= #`C2Q ch16_C;

            ch1_P_reg <= #`C2Q ch1_P;
            ch2_P_reg <= #`C2Q ch2_P;
            ch3_P_reg <= #`C2Q ch3_P;
            ch4_P_reg <= #`C2Q ch4_P;
            ch5_P_reg <= #`C2Q ch5_P;
            ch6_P_reg <= #`C2Q ch6_P;
            ch7_P_reg <= #`C2Q ch7_P;
            ch8_P_reg <= #`C2Q ch8_P;
            ch9_P_reg <= #`C2Q ch9_P;
            ch10_P_reg <= #`C2Q ch10_P;
            ch11_P_reg <= #`C2Q ch11_P;
            ch12_P_reg <= #`C2Q ch12_P;
            ch13_P_reg <= #`C2Q ch13_P;
            ch14_P_reg <= #`C2Q ch14_P;
            ch15_P_reg <= #`C2Q ch15_P;
            ch16_P_reg <= #`C2Q ch16_P;
        end
    end

// register hblanking and line signals from video encoder to improve timing
// remember, though, that one clock is missed from the time to provide
// the output data to the ancillary_data port
reg hblanking_reg_2;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        hblanking_reg <= #`C2Q 1'b0;
        hblanking_reg_1 <= #`C2Q 1'b0;
        hblanking_reg_2 <= #`C2Q 1'b0;
    end
    else
    begin
        hblanking_reg <= #`C2Q hblanking;
        hblanking_reg_1 <= #`C2Q hblanking_reg;
        hblanking_reg_2 <= #`C2Q hblanking_reg_1;
    end

// clock_count
reg hblanking_posedge;    // output not valid until first hactive negative edge
                        // has happened
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        hblanking_clock_count <= #`C2Q 13'd0;
        hblanking_posedge <= #`C2Q 1'b0;
        clock_count <= #`C2Q 12'd0;
    end
    else
    begin
        // wait for first clock edge from reset
        if ((hblanking_reg==1'b0) && (hblanking==1'b1)) // posedge
        begin
            hblanking_posedge <= #`C2Q 1'b1;    // posedge happened
            hblanking_clock_count <= #`C2Q 13'd0;
        end
        else
        begin
            if (hblanking_posedge==1'b1)
            begin
                hblanking_clock_count <= #`C2Q hblanking_clock_count + 13'd1;
            end
        end
    end // else reset_n

    
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        line_reg <= #`C2Q 11'b0;
    end
    else
    begin
        line_reg <= #`C2Q line;
    end

// write packet to Chroma FIFO
reg [4:0] channelc;      // increments during the sample state machine loop
                        // is reset to 1 when all channels are done
reg [8:0] checksum;
reg [3:0] data_word_count; 
reg [1:0] udw_count;
reg [1:0] udw_count_1;  // delayed by 1 for debugging
reg [2:0] ecc_count;    // 0-5
parameter   IDLE    =   5'd0,
            ADF_000 =   5'd1,
            ADF_3FF_1 = 5'd2,
            ADF_3FF_2 = 5'd3,
            DID     =   5'd4,
            DBN     =   5'd5,
            DC      =   5'd6,
            CLK1    =   5'd7,
            CLK2    =   5'd8,
            UDW     =   5'd9,
            ECC     =   5'd10,
            CS      =   5'd11
            ;
        
// packet FIFO declarations
reg fifo_wr;
//////////////////////
reg fifo_wr_1;
reg fifo_wr_2;
///////////////////
reg fifo_rd;
reg fifo_rd_1;              // delayed one clock
reg fifo_rd_2;              // delayed two clocks
/////////////////////////////////
reg [8:0] used_words_1;           // delayed one clock
reg [8:0] used_words_2;           // delayed two clocks
////////////////////////////////
wire [9:0] word_to_hanc;

// Cb/Cr ancillary data comes from the FIFO
// count fifo words until CLK2 to replace mpf_flag
wire [1:0] line_bit_out;
reg [1:0] line_bit_out_1;
reg [10:0] line_out;
reg [7:0] mpf_word_count;
reg [9:0] mpf_word_to_hanc;
reg [9:0] word_to_hanc_1;
/////////////////////////////////////////////////////
reg [8:0] cs_flag;
reg [8:0] anc_flag;
////////////////////////////////////////////////////
reg count8;
reg do_checksum;
wire [7:0] ecc_word_0;
assign ecc_word_0[7:0] = ecc0 ^ word_to_hanc_1[7:0] ^ ecc1;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        mpf_word_count <= #`C2Q 8'd0;
        line_out <= #`C2Q 11'd0;
        line_bit_out_1 <= #`C2Q 2'b00;
        mpf_word_to_hanc <= #`C2Q 10'd0;
        mpf_flag <= #`C2Q 1'b0;
        word_to_hanc_1 <= #`C2Q 10'd0;
        ecc0 <= #`C2Q 8'd0;
        ecc1 <= #`C2Q 8'd0;
        ecc2 <= #`C2Q 8'd0;
        ecc3 <= #`C2Q 8'd0;
        ecc4 <= #`C2Q 8'd0;
        ecc5 <= #`C2Q 8'd0;
        count8 <= #`C2Q 1'b0;
//        mpf_checksum_reg <= #`C2Q 10'd0; 
 	mpf_checksum_reg <= #`C2Q 9'd0;
        do_checksum <= #`C2Q 1'b0;
	/////////////////////////////
	cs_flag <= #`C2Q 9'd0;
	anc_flag <= #`C2Q 9'd0;
	////////////////////////////
    end
    else
    begin
	/////////////////////////////////////////
	if ((mpf_word_count == 8'd31) && (mpf_checksum_reg == 9'h000))
	begin
		cs_flag <= #`C2Q cs_flag + 9'd1;
	end
	if ((mpf_word_count == 8'd31) && (ancillary_data_c == 10'h000))
	begin
		anc_flag <= #`C2Q anc_flag + 9'd1;
	end
	/////////////////////////////////////////////////////////    
	
        if (mpf_word_count==8'd3)
        begin
              //mpf_checksum_reg <= #`C2Q 10'd0; // reset after ADF_3FF_2;
        	mpf_checksum_reg <= #`C2Q 9'd0; // reset after ADF_3FF_2;
        end
        else
        begin
            if (mpf_word_count<=30)
            begin
                mpf_checksum_reg <= #`C2Q mpf_checksum; // capture wire value
            end
        end
        word_to_hanc_1 <= #`C2Q word_to_hanc;   // delayed one clock
        line_bit_out_1 <= #`C2Q line_bit_out;
        if (fifo_rd_1==1'b1)
        begin
            if (word_to_hanc==10'h000) // reset mpf_word_count on ADF_000
            begin
                mpf_word_count <= #`C2Q 8'd1;
                // clear eccs
                ecc0 <= #`C2Q 8'd0;
                ecc1 <= #`C2Q 8'd0;
                ecc2 <= #`C2Q 8'd0;
                ecc3 <= #`C2Q 8'd0;
                ecc4 <= #`C2Q 8'd0;
                ecc5 <= #`C2Q 8'd0;
            end
            else
            begin
                mpf_word_count <= #`C2Q mpf_word_count + 8'd1;
                if (mpf_word_count==8'd8)
                begin
                    ecc5 <= #`C2Q ecc0 ^ mpf_word_to_hanc[7:0];
                    ecc4 <= #`C2Q ecc0 ^ mpf_word_to_hanc[7:0] ^ ecc5;
                    ecc3 <= #`C2Q ecc0 ^ mpf_word_to_hanc[7:0] ^ ecc4;
                    ecc2 <= #`C2Q ecc0 ^ mpf_word_to_hanc[7:0] ^ ecc3;
                    ecc1 <= #`C2Q ecc2;
                    ecc0 <= #`C2Q ecc0 ^ mpf_word_to_hanc[7:0] ^ ecc1;
                    count8 <= #`C2Q 1'b1;
                end
                else
                if (mpf_word_count>24)
                begin
                    // freeze count
                end
                else
                begin
                    ecc5 <= #`C2Q ecc0 ^ word_to_hanc_1[7:0];
                    ecc4 <= #`C2Q ecc0 ^ word_to_hanc_1[7:0] ^ ecc5;
                    ecc3 <= #`C2Q ecc0 ^ word_to_hanc_1[7:0] ^ ecc4;
                    ecc2 <= #`C2Q ecc0 ^ word_to_hanc_1[7:0] ^ ecc3;
                    ecc1 <= #`C2Q ecc2;
                    ecc0 <= #`C2Q ecc0 ^ word_to_hanc_1[7:0] ^ ecc1;
                    count8 <= #`C2Q 1'b0;
                end
            end
            // re-construct line from FIFO
            case (mpf_word_count)
                1 : line_out[10] <= #`C2Q line_bit_out_1[0];
                2 : line_out[9:8] <= #`C2Q line_bit_out_1[1:0];
                3 : line_out[7:6] <= #`C2Q line_bit_out_1[1:0];
                4 : line_out[5:4] <= #`C2Q line_bit_out_1[1:0];
                5 : line_out[3:2] <= #`C2Q line_bit_out_1[1:0];
                6 : line_out[1:0] <= #`C2Q line_bit_out_1[1:0];
                7 : begin
                    // mpf_flag is 1 if the output line is not the previous
                    // line or current line
                    // this is for debugging purposes only and is one clock
                    // late the correct mpf_flag value is in the stream
                    // below.
                    mpf_flag <= #`C2Q 
                        (line_out!=(line_reg - 11'd1)) 
                        && (line_out!=line_reg)
                        && (line_reg!=11'd1)    // ignore when line_reg wraps
                        ;
                    mpf_word_to_hanc <= #`C2Q {
                    ~(                      // ~ of parity
                         word_to_hanc[7]
                        ^word_to_hanc[6]
                        ^word_to_hanc[5]
                        ^(  (line_out!=(line_reg - 11'd1))
                            && (line_out!=line_reg)
                            && (line_reg!=11'd1)    // ignore when line_reg wraps
                        )
                        ^word_to_hanc[3]
                        ^word_to_hanc[2]
                        ^word_to_hanc[1]
                        ^word_to_hanc[0]
                    ),
                    (                       // parity
                         word_to_hanc[7]
                        ^word_to_hanc[6]
                        ^word_to_hanc[5]
                        ^(  (line_out!=(line_reg - 11'd1))
                            && (line_out!=line_reg)
                            && (line_reg!=11'd1)    // ignore when line_reg wraps
                        )
                        ^word_to_hanc[3]
                        ^word_to_hanc[2]
                        ^word_to_hanc[1]
                        ^word_to_hanc[0]
                    ),
                        word_to_hanc[7],
                        word_to_hanc[6],
                        word_to_hanc[5],
                        // real mpf_flag value
                        (  (line_out!=(line_reg - 11'd1))
                            && (line_out!=line_reg)
                            && (line_reg!=11'd1)    // ignore when line_reg wraps
                        ),
                        word_to_hanc[3],
                        word_to_hanc[2],
                        word_to_hanc[1],
                        word_to_hanc[0]
                    };
                end // 7
                24 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc_word_0[7:0]),
                        ^ecc_word_0[7:0],
                        ecc_word_0[7:0]    
                    };
                end // 25
                25 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc1[7:0]),
                        ^ecc1[7:0],
                        ecc1[7:0]
                    };
                end // 26
                26 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc2[7:0]),
                        ^ecc2[7:0],
                        ecc2[7:0]
                        };
                end // 27
                27 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc3[7:0]),
                        ^ecc3[7:0],
                        ecc3[7:0]
                        };
                end // 28
                28 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc4[7:0]),
                        ^ecc4[7:0],
                        ecc4[7:0]
                        };
                end // 29
                29 : begin
                    mpf_word_to_hanc <= #`C2Q {
                        ~(^ecc5[7:0]),
                        ^ecc5[7:0],
                        ecc5[7:0]
                        };
                end // 30
            endcase
        end // fifo_rd_eq_1
	 ///////////////////////////////////////////
	/*else if ((fifo_rd_1 == 0) && (fifo_wr == 1))
	begin
		mpf_word_count <= #`C2Q mpf_word_count + 8'd1;
	end

        else if ((fifo_rd_1 == 0) && (fifo_wr == 0))
        begin
            mpf_word_count <= #`C2Q 8'd0;
	    line_out <= #`C2Q 11'd0;
    	end*/
	
	else
	begin
            mpf_word_count <= #`C2Q 8'd0;
            line_out <= #`C2Q 11'd0;
        end
	
      
    end

// mpf_checksum
assign mpf_checksum[8:0] = mpf_checksum_reg[8:0] + ancillary_data_c[8:0];

assign ancillary_data_c = (((fifo_rd_1==1'b1) || (fifo_rd_2==1'b1)) && (used_words_2 != 9'b0) && (mpf_word_count != 0)) // to catch checksum 
    ? (
        ((mpf_word_count==8'd31) || ((mpf_word_count==8'd1) && (word_to_hanc==10'd00)))
            ? {~mpf_checksum_reg[8],mpf_checksum_reg[8:0]} 
            :
            (   (
                    (mpf_word_count==8) 
                    || (
                        (mpf_word_count>=25)
                        && (mpf_word_count<=30)
                        )
                )
                ? mpf_word_to_hanc 
                : word_to_hanc_1
            )
      )
    : 10'h200;

// full packet fifo for complete packets
reg full_packet_fifo_wr;
reg full_packet_fifo_rd;
wire full_packet_fifo_full;
wire full_packet_fifo_empty;
sync_fifo
#(
    1,
    256,
    8
)
    full_packet_fifo(
        .clk(clk),
        .reset_n(reset_n),
        .wr(full_packet_fifo_wr),
        .data_in(1'b1),
        .rd(full_packet_fifo_rd),
        .data_out(),
        .full(full_packet_fifo_full),
        .empty(full_packet_fifo_empty)
    ); // packet_fifo

wire [3:0] full_packet_fifo_level;
// temporary parallel Altera FIFO for comparison
`ifdef CYCLONE_II
altera_sync_fifo_16x1 full_packet_fifo_1(
    .aclr   (~reset_n),
    .clock  (clk),
    .data   (1'b1),
    .rdreq  (full_packet_fifo_rd),
    .wrreq  (full_packet_fifo_wr),
    .empty  (),
    .full   (),
    .q      (),
    .usedw  (full_packet_fifo_level)
);
`endif
assign packet_fifo_read_when_empty = packet_fifo_empty & fifo_rd;
assign packet_fifo_write_when_full = packet_fifo_full & fifo_wr;
// for SIMULATION comparison only
`ifdef SIMULATION
wire [9:0] word_to_hanc_ref;
wire packet_fifo_full_ref;
wire packet_fifo_empty_ref;
wire word_to_hanc_diff;
wire packet_fifo_full_diff;
wire packet_fifo_empty_diff;
assign word_to_hanc_diff = word_to_hanc_ref != word_to_hanc;
assign packet_fifo_full_diff = packet_fifo_full_ref != packet_fifo_full;
assign packet_fifo_empty_diff = packet_fifo_empty_ref != packet_fifo_empty;

sync_fifo
#(
    10,
    512,
    9
)
    packet_fifo_pugmedia(
        .clk(clk),
        .reset_n(reset_n),
        .wr(fifo_wr),
        .data_in(fifo_word),
        .rd(fifo_rd),
        .data_out(word_to_hanc_ref),
        .full(packet_fifo_full_ref),
        .empty(packet_fifo_empty_ref)
    ); // packet_fifo
`endif

reg [1:0] line_bit_in;  // write 2 bits at a time to be done before MPF bit
                        // is needed when sending FIFO data
reg [10:0] line_in;
reg [10:0] p_line_in;
reg [10:0] pp_line_in;

// FIFO memory 512x11, first 11 bits of bit[10] is
// the line number of the captured sample
`ifdef SPARTAN_3
spartan_3_sync_fifo_512x12 packet_fifo(
    .clk(clk),
    .rst(~reset_n),
    .wr_en(fifo_wr),
    .din({line_bit_in[1:0],fifo_word[9:0]}),
    .full(packet_fifo_full),
    .rd_en(fifo_rd),
    .dout({line_bit_out[1:0],word_to_hanc}),
    .empty(packet_fifo_empty),
    .data_count()
); // packet_fifo
`endif

`ifdef CYCLONE_II
altera_sync_fifo_512x12
    packet_fifo_altera(
        .clock(clk),
        .aclr(~reset_n),
        .wrreq(fifo_wr),
        .data({line_bit_in[1:0],fifo_word[9:0]}),
        .rdreq(fifo_rd),
        .q({line_bit_out[1:0],word_to_hanc}),
        .full(packet_fifo_full),
        .empty(packet_fifo_empty),
        .usedw(used_words)
    ); // packet_fifo
`endif
`ifdef LATTICE_ECP2
lattice_ecp2_sync_fifo_512x12
    packet_fifo_lattice(
        .Reset(~reset_n),
        .Clock(clk),
        .WrEn(fifo_wr),
        .Data({line_bit_in[1:0],fifo_word[9:0]}),
        .RdEn(fifo_rd),
        .Q({line_bit_out[1:0],word_to_hanc}),
        .Full(packet_fifo_full),
        .Empty(packet_fifo_empty),
        .WCNT()
    ); // packet_fifo
`endif

///////////////////////////////////////////////////
// plo C-Ancillary audio count                   //
// desc: monitors c output and counts # of audio //
//       samples per video frame.                //
///////////////////////////////////////////////////

// ports added to core //
//reg line1_hdemb;
//reg [10:0] c_audio_sample_count;
//reg c_audio_sampled;
//reg audio_sampled;
//reg [10:0] audio_sample_count; //plo output sample count / frame
/* Ali-Rem Start
// buffers  
reg [9:0] c_adf1, c_adf2, c_adf3, c_did;
reg [10:0] ln0, ln1;
reg [10:0] count_sample;
reg [8:0] frame_count;

// constants
parameter ADF3   = 10'b0000000000; //000h ADF1
parameter ADF2   = 10'b1111111111; //3FFh ADF2
parameter ADF1   = 10'b1111111111; //3FFh ADF3
parameter GROUP1_DID   = 10'b1011100111; //GROUP 1 AUDIO DID
parameter GROUP2_DID   = 10'b0111100110; //G 2 AUDIO DID
parameter GROUP3_DID   = 10'b0111100101; //G 3 AUDIO DID
parameter GROUP4_DID   = 10'b1011100100; //G 4 AUDIO DID


always @(posedge clk or negedge reset_n)
begin
    if (reset_n==1'b0)
    begin
		c_adf3 <= 10'b0000000000;
		c_adf2 <= 10'b0000000000;
		c_adf1 <= 10'b0000000000;
		c_did <= 10'b0000000000;
		c_audio_sample_count <= 11'b00000000000;
		audio_sample_count <= 11'b00000000000;
		count_sample <= 11'b00000000000;
		frame_count <= 9'd1;
	 end
	 else
	 begin
	 
		c_adf3 <= c_adf2;
		c_adf2 <= c_adf1;
		c_adf1 <= c_did;
		c_did <= ancillary_data_c;
		
		ln1 <= ln0;
		ln0 <= line;
		
		c_audio_sampled <= 1'b0; // flag set back to 0 after 1 clock cycle.- plo
		line1_hdemb <= 1'b0; // output line1 flag stays high for only 1 clcok cycle - plo
    
		// test for line 1 of video data - plo   
		if ((ln0 == 11'b0000000001) && (ln1 != ln0))
		begin
			line1_hdemb <= 1'b1; // set output flag to indicate line1
			c_audio_sample_count <= 11'b0; // clear count when at line 1
			count_sample <= 11'b0;
		end 
		else
		begin
			// do nothing
		end

	        if ((c_adf3 == ADF3) && (c_adf2 == ADF2) && (c_adf1 == ADF1))
		begin
			count_sample <= count_sample + 11'b1;
		end
    
		//check for group1,2,3,4 ancillary audio data then increment count if present
		if ((c_adf3 == ADF3) && (c_adf2 == ADF2) && (c_adf1 == ADF1) && (c_did == GROUP1_DID))
		begin 
			c_audio_sample_count <= c_audio_sample_count + 11'b1;
		end
		else
		begin
			// do nothing
		end
		/////////////////////////////////////
		if ((line == 11'd1) && (hblanking_reg== 1'b1) && (hblanking_reg_1 == 1'b0))
		begin
			frame_count <= frame_count + 9'd1;
		end
		//////////////////////////////////////
	end
end    

///////////////////////////////////////////////////////////////////////////
//Ali-Rem End */
// output_packet_on_this_line
reg output_packet_on_next_line;
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        output_packet_on_this_line <= #`C2Q 1'b0;
        output_packet_on_next_line <= #`C2Q 1'b0;
    end
    else
    begin
        // set output_packet_on_this_line after hblanking_reg negedge
        if ((hblanking_reg_2==1'b1) && (hblanking_reg_1==1'b0))
        begin
            output_packet_on_this_line <= #`C2Q output_packet_on_next_line;
        end
        // use line_reg[10:0] from 274/296 encoder to tell if HANC packets
        // should be output per line
        if (p720p==1'b0) // 1080i
        begin
            // From Figure 7 of SMPTE 299M-2004
            if ( (hblanking_reg_2==1'b0)    // posedge on second clock after
                                            // hblanking_reg
                 && (hblanking_reg_1==1'b1)
               )
            begin
                // change for next line
                // output_packet_on_next_line is not ready for word_to_hanc
                // to be aligned
                if ((line_reg != 11'd7) && (line_reg!=11'd569))
                begin
                    output_packet_on_next_line <= #`C2Q 1'b1;
                end
                else
                begin
                    output_packet_on_next_line <= #`C2Q 1'b0;
                end
            end // if hblanking_reg_eq_0
        end
        else // 720p
        begin
            if ( (hblanking_reg_2==1'b0)    // posedge on second clock after
                                            // hblanking_reg
                 && (hblanking_reg_1==1'b1)
               )
            begin
                // change on previous line otherwise
                // output_packet_on_this_line is not ready for word_to_hanc
                // to be aligned
                if (line_reg != 11'd7)
                begin
                    output_packet_on_next_line <= #`C2Q 1'b1;
                end
                else
                begin
                    output_packet_on_next_line <= #`C2Q 1'b0;
                end
            end // if hblanking_reg_eq_0
        end
    end
reg [7:0] words_to_output;  // words/packet * packets to send per line
                            // 24-bit audio 4ch = 31 words, 
                            // max 2*4*31 = 248 
reg [1:0] packets_per_sample; // 1 or 2
wire [5:0] words_per_packet; // up to 63
reg [5:0] words_being_read;
// full_packet_fifo_rd
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        full_packet_fifo_rd <= #`C2Q 1'b0;
        words_being_read <= #`C2Q 6'd0;
    end
    else
    begin
        if (fifo_rd==1'b1)
        begin
            // do read two cycles before the end of the packet count
            if (words_being_read==(words_per_packet-6'd2))
            begin
                full_packet_fifo_rd <= #`C2Q 1'b1;
                words_being_read <= #`C2Q words_being_read + 6'd1;
            end
            else
            if (words_being_read==words_per_packet)
            begin
                words_being_read <= #`C2Q 6'd0;   // reset counter
            end // if words_being_read_eq_words_per_packet
            else
            begin
                full_packet_fifo_rd <= #`C2Q 1'b0;
                words_being_read <= #`C2Q words_being_read + 6'd1;
            end // if _words_being_read_neq_words_per_packet
        end // if fifo_rd_eq_1
        else
        begin
            full_packet_fifo_rd <= #`C2Q 1'b0;
            words_being_read <= #`C2Q 6'd0;
        end // if fifo_rd_eq_0
    end // else reset_n

// internal active channels
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        iactive_channels <= #`C2Q 5'd0;
    end
    else
    begin
        if (sample_audio_reg_1==1'b1)
        begin
            // check per group left to right MSB to LSB
            if ((|active_channels[15:12])==1'b1)
            begin
                iactive_channels <= #`C2Q 16;
            end
            else
            if ((|active_channels[11:8])==1'b1)
            begin
                iactive_channels <= #`C2Q 12;
            end
            else
            if ((|active_channels[7:4])==1'b1)
            begin
                iactive_channels <= #`C2Q 8;
            end
            else
            if ((|active_channels[3:0])==1'b1)
            begin
                iactive_channels <= #`C2Q 4;
            end
        end
        else
        begin
        end
    end // else reset_n

reg [3:0] samples_in_full_fifo; // 1 or 2
reg [7:0] words_in_fifo;
/*
wire [7:0] words_in_fifo =
    (iactive_channels==4)   ? ((words_per_packet+1) << samples_in_full_fifo) - 31 :
    (iactive_channels==8)   ? ((words_per_packet+1) << (samples_in_full_fifo<<1)) - 31 :
    (iactive_channels==12)  ? (((words_per_packet+1) << samples_in_full_fifo)
                               +((words_per_packet+1) << (samples_in_full_fifo<<1)) - 31
                              ) :
    (iactive_channels==16)  ? ((words_per_packet+1) << (samples_in_full_fifo<<2)) - 31
                            : 8'd0;
                            */
// fifo_rd
assign words_per_packet =   6'd3 + // ADF
                            6'd1 + // DID
                            6'd1 + // DBN
                            6'd1 + // DC
                            6'd2 + // CLK
                            6'd16 + // UDWs
                            6'd6 + // ECC
                            6'd1 - // CS
                            6'd1;
reg [7:0] words_sent;
/////////////////////
reg [10:0] fifo_read_counter;
reg [10:0] fifo_write_counter;
///////////////////

always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        fifo_rd <= #`C2Q 1'b0;
        fifo_rd_1 <= #`C2Q 1'b0;
        fifo_rd_2 <= #`C2Q 1'b0;
	///////////////////////////
	used_words_1 <= #`C2Q 9'b0;
	used_words_2 <= #`C2Q 9'b0;
	fifo_read_counter <= #`C2Q 11'd0;
        
	///////////////////////////
        packets_per_sample <= #`C2Q 2'd0;
        words_to_output <= #`C2Q 8'd0;
        samples_in_full_fifo <= #`C2Q 4'd0;
        words_in_fifo <= #`C2Q 8'd0;
        words_sent <= #`C2Q 8'd0;
    end
    else
    begin
        fifo_rd_1 <= #`C2Q fifo_rd;
        fifo_rd_2 <= #`C2Q fifo_rd_1;
	////////////////////////////
	used_words_1 <= #`C2Q used_words;
	used_words_2 <= #`C2Q used_words_1;
	if (line_reg == 11'd1)
	begin
		fifo_read_counter <= #`C2Q 11'd0;
	end
	if ((fifo_rd == 1'b1) && (fifo_rd_1 == 1'b0))
	begin
        	fifo_read_counter <= #`C2Q fifo_read_counter + 11'd1;
	end

	 
	///////////////////////////////
        packets_per_sample <= #`C2Q 2'd1;
        // lock number of samples in full_packet_fifo on rising edge of
        // hblanking
        if ((hblanking==1'b1) && (hblanking_reg==1'b0)) // posedge
        begin
            samples_in_full_fifo <= #`C2Q full_packet_fifo_level;
            // words in fifo is samples_in_full_fifo 
            //                  * (words_per_packet+1)
            //                  * groups
            // take into account the number of active channels since that
            // defines what is a valid number of samples in the full packet
            // fifo but only send the equivalent of two samples maximum
            // samples in fifo      : 1  2  3 (3 if previous line was switching point)
            // iactive_channels==4  : 1, 2, 3
            // iactive_channels==8  : 2, 4, 6
            // iactive_channels==12 : 3, 6, 9
            // iactive_channels==16 : 4, 8, 12
            if ((format == 2'b00) || (format == 2'b01))
            begin
	    words_in_fifo <= #`C2Q
                (iactive_channels==4) ? 
                    ( (full_packet_fifo_level==4'd1) ? words_per_packet + 8'd1 
                                                     : words_per_packet + words_per_packet + 8'd2) :
                (iactive_channels==8) ?
                    ( (full_packet_fifo_level==4'd2) ? words_per_packet + words_per_packet + 8'd2
                                                     : words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd4) :
                (iactive_channels==12) ?
                    ( (full_packet_fifo_level==4'd3) ? words_per_packet + words_per_packet +
                                                       words_per_packet + 8'd3
                                                     : words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd6) :
                (iactive_channels==16) ?
                    ( (full_packet_fifo_level==4'd4) ? words_per_packet + words_per_packet +
                                                       words_per_packet + words_per_packet + 8'd4
                                                     : words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd8)
                : 8'd0;
             end
	     else if (format == 2'b10)
	     begin
	       if (iactive_channels==4)
	       begin
		       if (full_packet_fifo_level==4'd1)
		       begin
			       words_in_fifo <= #`C2Q words_per_packet + 8'd1;
		       end
		       else if (full_packet_fifo_level==4'd2)
		       begin
			       words_in_fifo <= #`C2Q words_per_packet + words_per_packet + 8'd2;
		       end
		       else
		       begin
			       words_in_fifo <= #`C2Q 8'd0;
		       end
	       end
	       if (iactive_channels==8)
	       begin
		       if (full_packet_fifo_level==4'd2)
		       begin
			       words_in_fifo <= #`C2Q  words_per_packet + words_per_packet + 8'd2;
		       end
		       else if (full_packet_fifo_level==4'd4)
		       begin
			       words_in_fifo <= #`C2Q words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd4;
		       end
		       else
		       begin
			       words_in_fifo <= #`C2Q 8'd0;
		       end
	       end
	       if (iactive_channels==12)
	       begin
		       if (full_packet_fifo_level==4'd3)
		       begin
			       words_in_fifo <= #`C2Q  words_per_packet + words_per_packet +
                                                       words_per_packet + 8'd3;
		       end
		       else if (full_packet_fifo_level==4'd6)
		       begin
			       words_in_fifo <= #`C2Q words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd6;
		       end
		       else
		       begin
			       words_in_fifo <= #`C2Q 8'd0;
		       end
	       end
	       if (iactive_channels==16)
	       begin
		       if (full_packet_fifo_level==4'd4)
		       begin
			       words_in_fifo <= #`C2Q   words_per_packet + words_per_packet +
                                                       words_per_packet + words_per_packet + 8'd4;
		       end
		       else if (full_packet_fifo_level==4'd8)
		       begin
			       words_in_fifo <= #`C2Q words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 
                                                       words_per_packet + words_per_packet + 8'd8;
		       end
		       else
		       begin
			       words_in_fifo <= #`C2Q 8'd0;
		       end
	       end
	    end

        end
        // read during hblanking signal and during line that should output
        // HANC packets
        if (
            (hblanking_reg==1'b1)   // use registered version ******************** test ************
//            (hblanking==1'b1)   // use non-registered version for mpf_flag fix
            && (output_packet_on_this_line==1'b1) // use line and look-up-table
           )
        begin
            fifo_rd <= #`C2Q words_sent <words_in_fifo;
            if (words_sent<=words_in_fifo)
            begin
                words_sent <= #`C2Q words_sent + 8'd1;
            end // words_sent_lt_words_in_fifo
        end // if hblanking_eq_1_and_output_packet_on_this_line
        else
        begin
               words_sent <= #`C2Q 8'd0; // reset during hactive
               // try to output two samples per line
                if (iactive_channels==4)
                begin
                        words_to_output <=
                            words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            ;
                end
                else
                if (iactive_channels==8)
                begin
                        words_to_output <=
                            words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            ;
                end
                else
                if (iactive_channels==12)
                begin
                        words_to_output <=
                            words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            ;
                end
                else
                begin
                        words_to_output <=
                            words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            + words_per_packet + 6'd1
                            ;
               end
               fifo_rd <= #`C2Q 1'b0;
           end // hblanking_eq_0
    end // else reset_n
reg [9:0] did;      // for debugging
reg [1:0] four;     // UDW internal counter of four channels
reg [1:0] four_1;   // UDW internal counter of four channels delayed by 1 clock
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        packet_state <= #`C2Q IDLE;
        checksum <= #`C2Q 9'd0;
        fifo_wr <= #`C2Q 1'b0;
	//////////////////////////
	fifo_wr_1 <= #`C2Q 1'b0;
	fifo_wr_2 <= #`C2Q 1'b0;
	fifo_write_counter <= #`C2Q 11'd0;
	//////////////////////////
        udw_count <= #`C2Q 2'd0;
        udw_count_1 <= #`C2Q 2'd0;
        data_word_count <= #`C2Q 4'd0;
        full_packet_fifo_wr <= #`C2Q 1'b0;
        ich0_reg <= #`C2Q 24'd0;
        ich1_reg <= #`C2Q 24'd0;
        ich2_reg <= #`C2Q 24'd0;
        ich3_reg <= #`C2Q 24'd0;
        ich0_U_reg <= #`C2Q 1'b0;
        ich1_U_reg <= #`C2Q 1'b0;
        ich2_U_reg <= #`C2Q 1'b0;
        ich3_U_reg <= #`C2Q 1'b0;
        ich0_V_reg <= #`C2Q 1'b0;
        ich1_V_reg <= #`C2Q 1'b0;
        ich2_V_reg <= #`C2Q 1'b0;
        ich3_V_reg <= #`C2Q 1'b0;
        ich0_C_reg <= #`C2Q 1'b0;
        ich1_C_reg <= #`C2Q 1'b0;
        ich2_C_reg <= #`C2Q 1'b0;
        ich3_C_reg <= #`C2Q 1'b0;
        ich0_Z_reg <= #`C2Q 1'b0;
        ich1_Z_reg <= #`C2Q 1'b0;
        ich2_Z_reg <= #`C2Q 1'b0;
        ich3_Z_reg <= #`C2Q 1'b0;
        fifo_word <= #`C2Q 10'd0;
        channelc <= #`C2Q 4'd0;
        four <= #`C2Q 2'd0;       // four channels per group
        four_1 <= #`C2Q 2'd0;     // four channels per group
        line_in <= #`C2Q 11'd0;
        p_line_in <= #`C2Q 11'd0;
        pp_line_in <= #`C2Q 11'd0;
        line_bit_in <= #`C2Q 2'b00;
`ifdef OLD_MPF_FLAG
        mpf_flag <= #`C2Q 1'b0;
        doecc <= #`C2Q ZERO;
`endif
        ecc_count <= #`C2Q 3'd0;
        ecc <= #`C2Q 8'd0;
    end
    else
    begin
	////////////////////////////////
	fifo_wr_1 <= #`C2Q fifo_wr;
	fifo_wr_2 <= #`C2Q fifo_wr_1;
	if (line_reg == 11'd1)
	begin
		fifo_write_counter <= #`C2Q 11'd0;
	end
	if ((fifo_wr == 1'b1) && (fifo_wr_1 == 1'b0) && (fifo_wr_2 ==1'b0) && (packet_state != 5'd10))
	begin
		fifo_write_counter <= #`C2Q fifo_write_counter + 11'd1;
	end
	
        four_1 <= #`C2Q four;                 // delayed by 1 clock for debugging
        udw_count_1 <= #`C2Q udw_count;       // delayed by 1 clock for debugging
        // as soon as a sample is available put it in the FIFO
        case (packet_state)
            IDLE : begin
                // don't increment full_packet_fifo
                full_packet_fifo_wr <= #`C2Q 1'b0;
                fifo_wr <= #`C2Q 1'b0;
                // used 1 clock delayed to capture the newly captured
                // channels
                if (sample_audio_reg_1==1'b1)
                begin
                    line_in <= #`C2Q line_reg;
                    p_line_in <= #`C2Q line_in;
                    pp_line_in <= #`C2Q p_line_in;
`ifdef OLD_MPF_FLAG
                    if (p720p==1'b0) // 1080i
                    begin
                        // switching point
                        if ((line_reg==11'd7) || (line_reg==11'd569))
                        begin
                            mpf_flag <= #`C2Q 1'b1;
                        end
                        else
                        // if two previous samples are in the switching line
                        if (    ((line_reg==11'd8) || (line_reg==11'd570))
                                && ((line_in==11'd7) || (line_in==11'd569))
                                && ((p_line_in==11'd7) || (p_line_in==11'd569))
                           )
                        begin
                            mpf_flag <= #`C2Q 1'b1;
                        end
                        else
                        // if previous samples is in same line and the one
                        // before is in the switching line
                        if (    ((line_reg==11'd8) || (line_reg==11'd570))
                                && ((line_in==11'd8) || (line_in==11'd570))
                                && ((p_line_in==11'd7) || (p_line_in==11'd569))
                           )
                        begin
                            mpf_flag <= #`C2Q 1'b1;
                        end
                        else
                        begin
                            mpf_flag <= #`C2Q 1'b0;
                        end
                    end // if p720p_eq_0
`endif
                    packet_state <= #`C2Q ADF_000;
                    channelc <= #`C2Q 4'd1; // start with channel 1
                    // assign first four channels to four internal channels
                    ich0_reg <= #`C2Q ch1_reg;
                    ich1_reg <= #`C2Q ch2_reg;
                    ich2_reg <= #`C2Q ch3_reg;
                    ich3_reg <= #`C2Q ch4_reg;
                    // U bit
                    ich0_U_reg <= #`C2Q ch1_U_reg;
                    ich1_U_reg <= #`C2Q ch2_U_reg;
                    ich2_U_reg <= #`C2Q ch3_U_reg;
                    ich3_U_reg <= #`C2Q ch4_U_reg;
                    // V bit
                    ich0_V_reg <= #`C2Q ch1_V_reg;
                    ich1_V_reg <= #`C2Q ch2_V_reg;
                    ich2_V_reg <= #`C2Q ch3_V_reg;
                    ich3_V_reg <= #`C2Q ch4_V_reg;
                    // C bit
                    ich0_C_reg <= #`C2Q ch1_C_reg;
                    ich1_C_reg <= #`C2Q ch2_C_reg;
                    ich2_C_reg <= #`C2Q ch3_C_reg;
                    ich3_C_reg <= #`C2Q ch4_C_reg;
                    // Z bit
                    ich0_Z_reg <= #`C2Q ch1_Z_reg;
                    ich1_Z_reg <= #`C2Q ch2_Z_reg;
                    ich2_Z_reg <= #`C2Q ch3_Z_reg;
                    ich3_Z_reg <= #`C2Q ch4_Z_reg;
                    // P bit
                    ich0_P_reg <= #`C2Q ch1_P_reg;
                    ich1_P_reg <= #`C2Q ch2_P_reg;
                    ich2_P_reg <= #`C2Q ch3_P_reg;
                    ich3_P_reg <= #`C2Q ch4_P_reg;
                end
            end // IDLE
            ADF_000 : begin
                // don't increment full_packet_fifo
`ifdef OLD_MPF_FLAG
                doecc <= #`C2Q RUN;  // ECC is ADF through UDW17
`endif
                line_bit_in <= #`C2Q {1'b0,line_in[10]};
                full_packet_fifo_wr <= #`C2Q 1'b0;
                fifo_word <= #`C2Q 10'b0000_0000_00;
                fifo_wr <= #`C2Q 1'b1;
                packet_state <= #`C2Q ADF_3FF_1;
            end // ADF_000
            ADF_3FF_1 : begin
                line_bit_in <= #`C2Q line_in[9:8];
                fifo_word <= #`C2Q 10'b1111_1111_11;
                fifo_wr <= #`C2Q 1'b1;
                packet_state <= #`C2Q ADF_3FF_2;
            end // ADF_3FF_1
            ADF_3FF_2 : begin
                line_bit_in <= #`C2Q line_in[7:6];
                fifo_word <= #`C2Q 10'b1111_1111_11;
                fifo_wr <= #`C2Q 1'b1;
                packet_state <= #`C2Q DID;
                checksum <= #`C2Q 9'd0;
            end // ADF_3FF_2
            DID : begin
                line_bit_in <= #`C2Q line_in[5:4];
                if (channelc<=4'd4)  // channels 1,2,3,4
                begin
                    fifo_word <= #`C2Q 10'h2e7; // audio group 1
                    did <= #`C2Q 10'h2e7; // audio group 1
                end
                else
                if (channelc<=4'd8)
                begin           // channels 5,6,7,8
                    fifo_word <= #`C2Q 10'h1e6; // audio group 2
                    did <= #`C2Q 10'h1e6; // audio group 2
                end
                else
                if (channelc<=4'd12)
                begin           // channels 9,10,11,12
                    fifo_word <= #`C2Q 10'h1e5; // audio group 3
                    did <= #`C2Q 10'h1e5; // audio group 3
                end
                else // assume 16
                begin           // channels 13,14,15,16
                    fifo_word <= #`C2Q 10'h2e4; // audio group 4
                    did <= #`C2Q 10'h2e4; // audio group 4
                end
                fifo_wr <= #`C2Q 1'b1;
                packet_state <= #`C2Q DBN;
            end // DID
            DBN : begin
                line_bit_in <= #`C2Q line_in[3:2];
                // start checksum
                checksum <= #`C2Q fifo_word[8:0];
                // DBN not active
                fifo_wr <= #`C2Q 1'b1;
                fifo_word <= #`C2Q 10'b10_0000_0000;  // b8 is even party of b0-b7
                                                // b9 is ~b8
                packet_state <= #`C2Q DC;
            end // DBN
            DC : begin
                line_bit_in <= #`C2Q line_in[1:0];
                checksum <= #`C2Q checksum + fifo_word[8:0];
                fifo_wr <= #`C2Q 1'b1;
                fifo_word <= #`C2Q 10'h218;
                packet_state <= #`C2Q CLK1;
            end // DC
            CLK1 : begin
                checksum <= #`C2Q checksum + fifo_word[8:0];
                fifo_wr <= #`C2Q 1'b1;
                fifo_word <= #`C2Q {
                    ~(                      // ~ of parity
                        clk_phase_data[7]
                        ^clk_phase_data[6]
                        ^clk_phase_data[5]
                        ^clk_phase_data[4]
                        ^clk_phase_data[3]
                        ^clk_phase_data[2]
                        ^clk_phase_data[1]
                        ^clk_phase_data[0]
                    ),
                    (                       // parity
                        clk_phase_data[7]
                        ^clk_phase_data[6]
                        ^clk_phase_data[5]
                        ^clk_phase_data[4]
                        ^clk_phase_data[3]
                        ^clk_phase_data[2]
                        ^clk_phase_data[1]
                        ^clk_phase_data[0]
                    ),
                    clk_phase_data[7:0]
                    };
                packet_state <= #`C2Q CLK2;
            end // CLK1
            CLK2 : begin
                checksum <= #`C2Q checksum + fifo_word[8:0];
                fifo_wr <= #`C2Q 1'b1;
                fifo_word <= #`C2Q {
                    ~(                      // ~ of parity
                        1'b0 
                        ^1'b0 
                        ^clk_phase_data[12] 
`ifdef SIMULATION
                        ^1'bx                   // place holder for debugging
`else
                        ^1'b0                   // synthesizable code needs 1 or 0
`endif
                        ^clk_phase_data[11]
                        ^clk_phase_data[10]
                        ^clk_phase_data[9]
                        ^clk_phase_data[8]
                    ),
                    (                       // parity
                        1'b0 
                        ^1'b0 
                        ^clk_phase_data[12]
`ifdef SIMULATION
                        ^1'bx                   // place holder for debugging
`else
                        ^1'b0                   // synthesizable code needs 1 or 0
`endif
                        ^clk_phase_data[11]
                        ^clk_phase_data[10]
                        ^clk_phase_data[9]
                        ^clk_phase_data[8]
                    ),
                    2'b0,
                    clk_phase_data[12],
`ifdef SIMULATION
                    1'bx,                   // place holder for debugging
`else
                    1'b0,                   // synthesizable code needs 1 or 0
`endif
                    clk_phase_data[11:8]
                    };
                ich_reg <= #`C2Q ich0_reg;
                ich_P_reg <= #`C2Q ich0_P_reg;
                ich_C_reg <= #`C2Q ich0_C_reg;
                ich_U_reg <= #`C2Q ich0_U_reg;
                ich_V_reg <= #`C2Q ich0_V_reg;
                ich_Z_reg <= #`C2Q ich0_Z_reg;
                packet_state <= #`C2Q UDW;
                udw_count <= #`C2Q 2'd0;
                four <= #`C2Q 2'd0;               // start group with channel 0 of 0-3
            end // CLK1
            UDW : begin
                fifo_wr <= #`C2Q 1'b1;
                case (udw_count)
                    // UDW A,B,C,D where A is 2,6,10,14, etc.
                    0 : begin
                        checksum <= #`C2Q checksum + fifo_word[8:0];
                        fifo_word <= #`C2Q 
                        {
                            // not parity
                            ~(
                                ich_reg[3]
                                ^ ich_reg[2]
                                ^ ich_reg[1]
                                ^ ich_reg[0]
                                ^ ich_Z_reg
                                ^ 1'b0
                                ^ 1'b0
                                ^ 1'b0
                            ),
                            // parity
                            (
                                ich_reg[3]
                                ^ ich_reg[2]
                                ^ ich_reg[1]
                                ^ ich_reg[0]
                                ^ ich_Z_reg
                                ^ 1'b0
                                ^ 1'b0
                                ^ 1'b0
                            ),
                            ich_reg[3:0],   // aud 3-0
                            ich_Z_reg,      // Z bit
                            3'b000
                        };
                        udw_count <= #`C2Q udw_count + 2'd1; 
                    end // 0
                    1 : begin
                        checksum <= #`C2Q checksum + fifo_word[8:0];
                        fifo_word <= #`C2Q 
                        {
                            // not parity
                            ~(
                                ich_reg[11]
                                ^ ich_reg[10]
                                ^ ich_reg[9]
                                ^ ich_reg[8]
                                ^ ich_reg[7]
                                ^ ich_reg[6]
                                ^ ich_reg[5]
                                ^ ich_reg[4]
                            ),
                            // parity
                            (
                                ich_reg[11]
                                ^ ich_reg[10]
                                ^ ich_reg[9]
                                ^ ich_reg[8]
                                ^ ich_reg[7]
                                ^ ich_reg[6]
                                ^ ich_reg[5]
                                ^ ich_reg[4]
                            ),
                            ich_reg[11:4]
                        };
                        udw_count <= #`C2Q udw_count + 2'd1; 
                    end // 1
                    2 : begin
                        checksum <= #`C2Q checksum + fifo_word[8:0];
                        fifo_word <= #`C2Q {
                            // not parity
                            ~(
                                ich_reg[19]
                                ^ ich_reg[18]
                                ^ ich_reg[17]
                                ^ ich_reg[16]
                                ^ ich_reg[15]
                                ^ ich_reg[14]
                                ^ ich_reg[13]
                                ^ ich_reg[12]
                            ),
                            // parity
                            (
                                ich_reg[19]
                                ^ ich_reg[18]
                                ^ ich_reg[17]
                                ^ ich_reg[16]
                                ^ ich_reg[15]
                                ^ ich_reg[14]
                                ^ ich_reg[13]
                                ^ ich_reg[12]
                            ),
                            ich_reg[19:12]
                        };
                        udw_count <= #`C2Q udw_count + 2'd1; 
                    end // 2
                    3 : begin
                        checksum <= #`C2Q checksum + fifo_word[8:0];
                        fifo_word <= #`C2Q 
                        {
                            // not parity
                            ~(
                                ich_P_reg     // P bit
                                ^ ich_C_reg     // C bit
                                ^ ich_U_reg     // U bit
                                ^ ich_V_reg     // V bit
                                ^ ich_reg[23]
                                ^ ich_reg[22]
                                ^ ich_reg[21]
                                ^ ich_reg[20]
                             ),
                            // parity
                            (
                                ich_P_reg     // P bit
                                ^ ich_C_reg     // C bit
                                ^ ich_U_reg     // U bit
                                ^ ich_V_reg     // V bit
                                ^ ich_reg[23]
                                ^ ich_reg[22]
                                ^ ich_reg[21]
                                ^ ich_reg[20]
                            ),
                            ich_P_reg,    // P bit
                            ich_C_reg,    // C bit
                            ich_U_reg,    // U bit
                            ich_V_reg,    // V bit
                            ich_reg[23:20]
                        };
                        if (four==2'd3)
                        begin
                            // move to ECC as packet is complete
                            packet_state <= #`C2Q ECC;
                            ecc_count <= #`C2Q 3'd0;
                        end
                        else
                        begin
                            // assign internal channels
                            case (four)
                                0 : begin
                                    ich_reg <= #`C2Q ich1_reg;
                                    ich_P_reg <= #`C2Q ich1_P_reg;
                                    ich_C_reg <= #`C2Q ich1_C_reg;
                                    ich_U_reg <= #`C2Q ich1_U_reg;
                                    ich_V_reg <= #`C2Q ich1_V_reg;
                                    ich_Z_reg <= #`C2Q ich1_Z_reg;
                                end
                                1 : begin
                                    ich_reg <= #`C2Q ich2_reg;
                                    ich_P_reg <= #`C2Q ich2_P_reg;
                                    ich_C_reg <= #`C2Q ich2_C_reg;
                                    ich_U_reg <= #`C2Q ich2_U_reg;
                                    ich_V_reg <= #`C2Q ich2_V_reg;
                                    ich_Z_reg <= #`C2Q ich2_Z_reg;
                                end
                                2 : begin
                                    ich_reg <= #`C2Q ich3_reg;
                                    ich_P_reg <= #`C2Q ich3_P_reg;
                                    ich_C_reg <= #`C2Q ich3_C_reg;
                                    ich_U_reg <= #`C2Q ich3_U_reg;
                                    ich_V_reg <= #`C2Q ich3_V_reg;
                                    ich_Z_reg <= #`C2Q ich3_Z_reg;
                                end
                            endcase
                            // increment channel
                            channelc <= #`C2Q channelc + 5'd1;
                            four <= #`C2Q four + 2'd1;
                            // re-start channel
                            udw_count <= #`C2Q 2'd0; 
                        end
                    end // 3
                endcase
            end // UDW
            ECC : begin
                checksum <= #`C2Q checksum + fifo_word[8:0];
`ifdef OLD_MPF_FLAG
                doecc <= #`C2Q HOLD;
`endif
                case (ecc_count)
                    0 : begin
                        fifo_wr <= #`C2Q 1'b0;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    1 : begin
                        ecc <= #`C2Q ecc0;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    2 : begin
                        fifo_wr <= #`C2Q 1'b1;
                        ecc <= #`C2Q ecc1;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    3 : begin
                        ecc <= #`C2Q ecc2;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    4 : begin
                        ecc <= #`C2Q ecc3;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    5 : begin
                        ecc <= #`C2Q ecc4;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    6 : begin
                        ecc <= #`C2Q ecc5;
                        ecc_count <= #`C2Q ecc_count + 3'd1;
                    end
                    7 : begin
`ifdef OLD_MPF_FLAG
                        doecc <= #`C2Q ZERO;
`endif
                        packet_state <= #`C2Q CS;
                    end
                endcase
                fifo_word <= #`C2Q {
                    // not parity
                    ~(
                        ecc[7]
                        ^ ecc[6]
                        ^ ecc[5]
                        ^ ecc[4]
                        ^ ecc[3]
                        ^ ecc[2]
                        ^ ecc[1]
                        ^ ecc[0]
                    ),
                    // parity
                    (
                        ecc[7]
                        ^ ecc[6]
                        ^ ecc[5]
                        ^ ecc[4]
                        ^ ecc[3]
                        ^ ecc[2]
                        ^ ecc[1]
                        ^ ecc[0]
                    ),
                    ecc[7:0]
                    };
            end // ECC
            CS : begin
                fifo_word <= #`C2Q checksum + fifo_word[8:0];
                checksum <= #`C2Q checksum + fifo_word[8:0];
                fifo_wr <= #`C2Q 1'b1;
                    // increment full_packet_fifo
                    full_packet_fifo_wr <= #`C2Q 1'b1;
                    // if only first group has passed and channels are
                    // more than 4 then go to ADF_000 for second group
                    if ((iactive_channels>4'd4)&&(channelc==4'd4))
                    begin
                        // increment channel since this is the second group
                        channelc <= #`C2Q channelc + 3'd1;
                        packet_state <= #`C2Q ADF_000;
                        // move data from channels 5,6,7,8 to internal 
                        // 0,1,2,3 for packeting
                        ich0_reg <= #`C2Q ch5_reg;
                        ich1_reg <= #`C2Q ch6_reg;
                        ich2_reg <= #`C2Q ch7_reg;
                        ich3_reg <= #`C2Q ch8_reg;
                        // C bit
                        ich0_C_reg <= #`C2Q ch5_C_reg;
                        ich1_C_reg <= #`C2Q ch6_C_reg;
                        ich2_C_reg <= #`C2Q ch7_C_reg;
                        ich3_C_reg <= #`C2Q ch8_C_reg;
                        // U bit
                        ich0_U_reg <= #`C2Q ch5_U_reg;
                        ich1_U_reg <= #`C2Q ch6_U_reg;
                        ich2_U_reg <= #`C2Q ch7_U_reg;
                        ich3_U_reg <= #`C2Q ch8_U_reg;
                        // V bit
                        ich0_V_reg <= #`C2Q ch5_V_reg;
                        ich1_V_reg <= #`C2Q ch6_V_reg;
                        ich2_V_reg <= #`C2Q ch7_V_reg;
                        ich3_V_reg <= #`C2Q ch8_V_reg;
                        // Z bit
                        ich0_Z_reg <= #`C2Q ch5_Z_reg;
                        ich1_Z_reg <= #`C2Q ch6_Z_reg;
                        ich2_Z_reg <= #`C2Q ch7_Z_reg;
                        ich3_Z_reg <= #`C2Q ch8_Z_reg;
                        // P bit
                        ich0_P_reg <= #`C2Q ch5_P_reg;
                        ich1_P_reg <= #`C2Q ch6_P_reg;
                        ich2_P_reg <= #`C2Q ch7_P_reg;
                        ich3_P_reg <= #`C2Q ch8_P_reg;
                    end
                    else
                    if ((iactive_channels>4'd8)&&(channelc==4'd8))
                    begin
                        // increment channel since this is the second group
                        channelc <= #`C2Q channelc + 3'd1;
                        packet_state <= #`C2Q ADF_000;
                        // move data from channels 9,10,11,12 to internal 
                        // 0,1,2,3 for packeting
                        ich0_reg <= #`C2Q ch9_reg;
                        ich1_reg <= #`C2Q ch10_reg;
                        ich2_reg <= #`C2Q ch11_reg;
                        ich3_reg <= #`C2Q ch12_reg;
                        // C bit
                        ich0_C_reg <= #`C2Q ch9_C_reg;
                        ich1_C_reg <= #`C2Q ch10_C_reg;
                        ich2_C_reg <= #`C2Q ch11_C_reg;
                        ich3_C_reg <= #`C2Q ch12_C_reg;
                        // U bit
                        ich0_U_reg <= #`C2Q ch9_U_reg;
                        ich1_U_reg <= #`C2Q ch10_U_reg;
                        ich2_U_reg <= #`C2Q ch11_U_reg;
                        ich3_U_reg <= #`C2Q ch12_U_reg;
                        // V bit
                        ich0_V_reg <= #`C2Q ch9_V_reg;
                        ich1_V_reg <= #`C2Q ch10_V_reg;
                        ich2_V_reg <= #`C2Q ch11_V_reg;
                        ich3_V_reg <= #`C2Q ch12_V_reg;
                        // Z bit
                        ich0_Z_reg <= #`C2Q ch9_Z_reg;
                        ich1_Z_reg <= #`C2Q ch10_Z_reg;
                        ich2_Z_reg <= #`C2Q ch11_Z_reg;
                        ich3_Z_reg <= #`C2Q ch12_Z_reg;
                        // P bit
                        ich0_P_reg <= #`C2Q ch9_P_reg;
                        ich1_P_reg <= #`C2Q ch10_P_reg;
                        ich2_P_reg <= #`C2Q ch11_P_reg;
                        ich3_P_reg <= #`C2Q ch12_P_reg;
                    end
                    else
                    if ((iactive_channels>4'd12) && (channelc<iactive_channels))
                    begin
                        // increment channel since this is the second group
                        channelc <= #`C2Q channelc + 3'd1;
                        packet_state <= #`C2Q ADF_000;
                        // move data from channels 13,14,15,16 to internal 
                        // 0,1,2,3 for packeting
                        ich0_reg <= #`C2Q ch13_reg;
                        ich1_reg <= #`C2Q ch14_reg;
                        ich2_reg <= #`C2Q ch15_reg;
                        ich3_reg <= #`C2Q ch16_reg;
                        // C bit
                        ich0_C_reg <= #`C2Q ch13_C_reg;
                        ich1_C_reg <= #`C2Q ch14_C_reg;
                        ich2_C_reg <= #`C2Q ch15_C_reg;
                        ich3_C_reg <= #`C2Q ch16_C_reg;
                        // U bit
                        ich0_U_reg <= #`C2Q ch13_U_reg;
                        ich1_U_reg <= #`C2Q ch14_U_reg;
                        ich2_U_reg <= #`C2Q ch15_U_reg;
                        ich3_U_reg <= #`C2Q ch16_U_reg;
                        // V bit
                        ich0_V_reg <= #`C2Q ch13_V_reg;
                        ich1_V_reg <= #`C2Q ch14_V_reg;
                        ich2_V_reg <= #`C2Q ch15_V_reg;
                        ich3_V_reg <= #`C2Q ch16_V_reg;
                        // Z bit
                        ich0_Z_reg <= #`C2Q ch13_Z_reg;
                        ich1_Z_reg <= #`C2Q ch14_Z_reg;
                        ich2_Z_reg <= #`C2Q ch15_Z_reg;
                        ich3_Z_reg <= #`C2Q ch16_Z_reg;
                        // P bit
                        ich0_P_reg <= #`C2Q ch13_P_reg;
                        ich1_P_reg <= #`C2Q ch14_P_reg;
                        ich2_P_reg <= #`C2Q ch15_P_reg;
                        ich3_P_reg <= #`C2Q ch16_P_reg;
                    end
                    else
                    begin
                        packet_state <= #`C2Q IDLE;
                    end
            end // CS
        endcase
    end

endmodule // vc_299m_291mo
