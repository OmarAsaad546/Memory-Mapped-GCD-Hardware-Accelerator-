`timescale 1ns / 1ps


module gcd_top_tb;

    reg         clk;
    reg         reset;
    reg  [31:0] addr;
    reg         wr_en;
    reg         rd_en;
    reg  [31:0] wr_data;
    wire [31:0] rd_data;

    gcd_top dut (
        .clk     (clk),
        .reset   (reset),
        .addr    (addr),
        .wr_en   (wr_en),
        .rd_en   (rd_en),
        .wr_data (wr_data),
        .rd_data (rd_data)
    );

    // Clock (10 ns)
    always #5 clk = ~clk;

    initial begin
        // Init
        clk     = 0;
        reset   = 1;
        addr    = 0;
        wr_en   = 0;
        rd_en   = 0;
        wr_data = 0;

        // Reset
        #20;
        reset = 0;


        // Test 1: GCD(48,18)


        // Write A = 48 (addr 0x08)
        #10;
        addr    = 32'h08;
        wr_data = 48;
        wr_en   = 1;
        #10;
        wr_en   = 0;

        // Write B = 18 (addr 0x0C)
        #10;
        addr    = 32'h0C;
        wr_data = 18;
        wr_en   = 1;
        #10;
        wr_en   = 0;

        // Write START = 1 (addr 0x00)
        #10;
        addr    = 32'h00;
        wr_data = 1;
        wr_en   = 1;
        #10;
        wr_en   = 0;

        // Poll STATUS (addr 0x04)
        repeat (20) begin
            #10;
            addr  = 32'h04;
            rd_en = 1;
            #10;
            rd_en = 0;
        end

        // Read RESULT (addr 0x10)
        #10;
        addr  = 32'h10;
        rd_en = 1;
        #10;
        rd_en = 0;

        $display("GCD(48,18) = %d", rd_data);

        #50;
        $stop;
    end

endmodule
