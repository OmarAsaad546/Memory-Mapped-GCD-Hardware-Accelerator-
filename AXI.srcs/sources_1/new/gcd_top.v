`timescale 1ns / 1ps



module gcd_top(

    input         clk,
    input         reset,

    // AXI-lite style CPU interface
    input  [31:0] addr,
    input         wr_en,
    input         rd_en,
    input  [31:0] wr_data,
    output [31:0] rd_data 

    );
    
    // -------------------------
    // Internal wires
    // -------------------------
    wire [31:0] A_in;
    wire [31:0] B_in;
    wire        start;

    wire [31:0] result;
    wire        done;

    // -------------------------
    // Register file
    // -------------------------
    gcd_registers u_gcd_registers (
        .clk      (clk),
        .reset    (reset),

        .addr     (addr),
        .wr_en    (wr_en),
        .rd_en    (rd_en),
        .wr_data  (wr_data),
        .rd_data  (rd_data),

        .A_in     (A_in),
        .B_in     (B_in),
        .start    (start),

        .result   (result),
        .done     (done)
    );

    // -------------------------
    // GCD Accelerator
    // -------------------------
    gcd_accelerator u_gcd_accelerator (
        .clk    (clk),
        .reset  (reset),
        .start  (start),

        .a_in   (A_in),
        .b_in   (B_in),

        .result (result),
        .done   (done)
    );
    
    
    
endmodule
