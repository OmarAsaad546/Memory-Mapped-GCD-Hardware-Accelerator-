`timescale 1ns / 1ps



module gcd_accelerator(

    input        clk,
    input        reset,
    input        start,
    input [31:0] a_in,
    input [31:0] b_in,
    output reg   done,
    output reg [31:0] result
    
    );
    
    parameter IDLE = 2'd0;
    parameter RUN = 2'd1;
    parameter DONE = 2'd2;
    
    reg [31:0] A_reg, B_reg; 
    
    reg [1:0] state, next_state;
    
    always @ (*) begin
    
    case (state)
        IDLE: next_state = start ? RUN: IDLE;     
        RUN: next_state = (A_reg == B_reg) ? DONE: RUN;
        DONE: next_state = IDLE;
        default: next_state = IDLE;

        endcase 

    end
    
    always @ (posedge clk) begin
        
        if (reset) begin
            A_reg <= 0;
            B_reg <= 0;
            state <= IDLE;
        end
        
        else begin
            state <= next_state;
            
            if (state == IDLE && start) begin
                
                A_reg <= a_in;
                B_reg <= b_in;
            end
            
            if (state == RUN) begin
                if (A_reg > B_reg) 
                    A_reg <= A_reg - B_reg;
                else
                    B_reg <= B_reg - A_reg;
                  
                end
                
        if (state == DONE)
            result <= A_reg;

        if (state == DONE)
            done <= 1;
        if (state != DONE)
            done <= 0;
             
                 
            end

    end
    

    
endmodule
