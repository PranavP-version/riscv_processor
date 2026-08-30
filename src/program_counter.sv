`timescale 1ns / 1ps

module program_counter(input clk, input rst,input[31:0] nextPC,input logic pc_stall,input logic ppl_flush, output reg [31:0] PC);
always @(posedge clk) begin
    if (rst==1'b0) begin
        PC<=0;
    end 
    else if (~(pc_stall && !ppl_flush)) begin
        PC<=nextPC;
    end
    
    
end
endmodule
