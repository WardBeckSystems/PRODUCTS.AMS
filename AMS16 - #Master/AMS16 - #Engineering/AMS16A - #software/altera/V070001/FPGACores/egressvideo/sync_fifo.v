// sync_fifo.v
// Synchronous FIFO
// by : Raul I. Lopez, PugMedia Inc.
// date of creation : January 5, 2007
// Copyright 2007 PugMedia Inc., all rights reserved
// To Do:
// - verify all cases DONE : updated read during write for empty and data

`default_nettype none

module sync_fifo
    #(
        parameter WIDTH=20,
        parameter DEPTH=16,
        parameter LOG_DEPTH=4
    )
    (
    input wire clk,
    input wire reset_n,
    input wire wr,
    input wire [WIDTH-1:0] data_in,
    input wire rd,
    output reg [WIDTH-1:0] data_out,
    output reg full,
    output reg empty
);

reg [WIDTH-1:0] mem[DEPTH-1:0];
reg [LOG_DEPTH-1:0] wr_count;
reg [LOG_DEPTH-1:0] wr_count_plus_1;
reg [LOG_DEPTH-1:0] rd_count;
reg [LOG_DEPTH-1:0] rd_count_plus_1;
reg reset;

// reset flag
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        reset <= 1;
    end
    else
    begin
        if (wr==1'b1) 
        begin
            reset <= 1'b0;  // set to zero after first write
        end
    end
    
// wr_count
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        wr_count <= 0;
        wr_count_plus_1 <= 1;
    end
    else
    begin
        if (
            (full==1'b0)
            && (wr==1'b1)
           )
           begin
            wr_count <= wr_count + 1;
            wr_count_plus_1 <= wr_count_plus_1 + 1;
        end
    end

// rd_count
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        rd_count <= 0;
        rd_count_plus_1 <= 1;
    end
    else
    begin
        if (
            (
                (empty==1'b0)
            )
            && (rd==1'b1)
           )
           begin
            rd_count <= rd_count + 1;
            rd_count_plus_1 <= rd_count_plus_1 + 1;
           end
    end

// full
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        full <= 1'b0;
    end
    else
    begin
        if (
            (reset==1'b0) // one write happened
            && (wr==1'b1) // write is requested
            && (wr_count_plus_1==rd_count) // wr pointer reached rd pointer
           )
           begin
               full <= 1'b1;
           end
           else
           begin
               if (rd==1'b1)
               begin
                   full <= 1'b0;
               end
           end
    end
    
// empty
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        empty <= 1'b1;
    end
    else
    begin
        if (
            (reset==1'b0) // one write happened
            && (rd==1'b1) // read is requested
            && (wr==1'b0) // and no write is happening
            && (rd_count_plus_1==wr_count) // rd pointer reached wr pointer
           )
           begin
               empty <= 1'b1;
           end
           else
               if (wr==1'b1)
               begin
                   empty <= 1'b0;
               end
    end
    
// write
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
    end
    else
    begin
        if (
            (wr==1'b1)
            && (full==1'b0)
           )
           begin
               mem[wr_count] <= data_in;
           end
    end

// read
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        data_out <= 0;
    end
    else
    begin
        if (
            (rd==1'b1)
            && (empty==1'b0)
           )
           begin
               data_out <= mem[rd_count];
           end
    end

endmodule // sync_fifo
