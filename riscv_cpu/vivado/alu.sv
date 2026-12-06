`timescale 1ns / 1ps


module alu (
    input  logic [31:0] A,           	
    input  logic [31:0] B,           
    input  logic [3:0]  ALUControl,                                  
    output logic [31:0] Result,     
    output logic        Zero         
);

    always_comb begin
        case (ALUControl)
            4'b0000: Result = A + B;       
            4'b0001: Result = A - B;       
            4'b0010: Result = A & B;      
            4'b0011: Result = A | B;      
            4'b0100: Result = (A < B) ? 32'd1 : 32'd0; 
            default: Result = 32'd0;       
        endcase
    end

    assign Zero = (Result == 32'd0) ? 1'b1 : 1'b0;

endmodule
