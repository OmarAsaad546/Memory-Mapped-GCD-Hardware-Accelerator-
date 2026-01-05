`timescale 1ns / 1ps



module gcd_registers_tb;

    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [31:0] addr;
    reg [31:0] wr_data;

    wire [31:0] rd_data;
    wire start;
    wire [31:0] A_in;
    wire [31:0] B_in;

    // GCD result and done (simulate a functional GCD module for now)
    reg [31:0] gcd_result;
    reg gcd_done;

    // Instantiate the gcd_registers module
    gcd_registers uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .addr(addr),
        .wr_data(wr_data),
        .rd_data(rd_data),
        .start(start),
        .A_in(A_in),
        .B_in(B_in),
        .result(gcd_result),
        .done(gcd_done)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk; // 10ns clock period

    initial begin
        // Initialize signals
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        addr = 0;
        wr_data = 0;
        gcd_result = 0;
        gcd_done = 0;

        // Apply reset
        #20;
        reset = 0;

        // Test 1: Write A = 48
        addr = 32'h08;   // A register
        wr_data = 48;
        wr_en = 1;
        #10;
        wr_en = 0;
        #10;

        // Test 1: Write B = 18
        addr = 32'h0C;   // B register
        wr_data = 18;
        wr_en = 1;
        #10;
        wr_en = 0;
        #10;

        // Test 1: Start GCD
        addr = 32'h00;   // CONTROL register
        wr_data = 1;
        wr_en = 1;
        #10;
        wr_en = 0;
        #10;

        // Simulate GCD calculation
        gcd_result = 6;
        gcd_done = 1;

        // Read RESULT
        addr = 32'h10;  // RESULT register
        rd_en = 1;
        #10;
        $display("GCD RESULT = %d", rd_data);
        rd_en = 0;

        // Read STATUS
        addr = 32'h04;  // STATUS register
        rd_en = 1;
        #10;
        $display("GCD DONE = %d", rd_data[0]);
        rd_en = 0;

        #20;
        $stop;
    end


endmodule
