`timescale 1ns / 1ps


module pc_register (
    input  logic        clk,       
    input  logic        reset,  
    input  logic [31:0] next_pc, 
    output logic [31:0] pc       
);

  
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            pc <= 32'd0;     
        end else begin
            pc <= next_pc;   
        end
    end

endmodule