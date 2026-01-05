`timescale 1ns / 1ps


module gcd_accelerator_tb;
    
    
    reg clk;
    reg reset;
    reg start;
    reg [31:0] a_in;
    reg [31:0] b_in;

    wire done;
    wire [31:0] result;

    // Instantiate the DUT
    gcd_accelerator uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .a_in(a_in),
        .b_in(b_in),
        .done(done),
        .result(result)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;  // 10ns period

    // Test sequence
    initial begin
        // Initialize inputs
        reset = 1;
        start = 0;
        a_in = 0;
        b_in = 0;
        #20;
        
        reset = 0;
        #10;

        // Test case 1: GCD(48, 18) = 6
        a_in = 48;
        b_in = 18;
        start = 1;
        #10;
        start = 0;

        // Wait until done
        wait(done == 1);
        $display("GCD(48,18) = %d", result);
        #10;

        // Test case 2: GCD(1071, 462) = 21
        a_in = 1071;
        b_in = 462;
        start = 1;
        #10;
        start = 0;

        wait(done == 1);
        $display("GCD(1071,462) = %d", result);
        #10;

        // Test case 3: GCD(25, 100) = 25
        a_in = 25;
        b_in = 100;
        start = 1;
        #10;
        start = 0;

        wait(done == 1);
        $display("GCD(25,100) = %d", result);
        #20;

        $stop; // End simulation
    end
    
endmodule
