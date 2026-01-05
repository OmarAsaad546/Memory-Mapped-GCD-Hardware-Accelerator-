`timescale 1ns / 1ps


module gcd_registers(

    input        clk,
    input        reset,
    input        wr_en,       
    input        rd_en,       
    input [31:0] addr,        
    input [31:0] wr_data,     
    output reg [31:0] rd_data,// read data
    
    // connection to GCD accelerator
    output reg        start,
    output reg [31:0] A_in,
    output reg [31:0] B_in,
    input      [31:0] result,
    input             done


    );
    
    //CPU sends byte addressable memory and this converts it to word addressable memory
    wire [4:0] word_index;
    assign word_index = addr[6:2];
    
    
        // Internal registers
    reg control_reg;
    reg status_reg;
    reg [31:0] A_reg;
    reg [31:0] B_reg;
    
    
   //write decode 
    always @ (posedge clk) begin 
    
    if (reset) begin 
    
        A_reg <= 0;
        B_reg <= 0;
        control_reg <= 0;
        start <= 0;
     end
     else if (wr_en) begin
     
        case (word_index)
        
        5'd0: begin
        //for the CPU or top mod to know whether to start
        control_reg <= wr_data[0];
        //for the GCD accelerator to know whether to start 
        start <= wr_data[0];
        
        end
        
        5'd2: A_reg <= wr_data;
        
        5'd3: B_reg <= wr_data;
        
        endcase
        
     
     end
    
    end
    
    //read decode 
    always @ (*) begin 
    
        if (rd_en) begin
            case (word_index)
            
                5'd0: rd_data = control_reg;
                //gets the done bit from the accelerator to represent done or not.
                //Status register
                5'd1: rd_data = {31'd0, done};
                5'd2: rd_data = A_reg;
                5'd3: rd_data = B_reg;
                5'd4: rd_data = result;
                default: rd_data = 32'd0;
            
            endcase

        end 
        else
          rd_data = 32'd0;
          
        end
        
        
        always @ (posedge clk) begin
        
            if (reset) begin
            
            A_in <= 0;
            B_in <= 0;
            
            end else if (wr_en) begin
            
                if (word_index == 5'd2)
                    A_in <= wr_data;
                    
                 if (word_index == 5'd3)
                    B_in <= wr_data;
             end
            
        
        
        
        end

 
    
    
    
endmodule
