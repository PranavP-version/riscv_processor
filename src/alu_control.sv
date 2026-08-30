`timescale 1ns / 1ps

module alu_control(
input logic [4:0] opcode,
input logic [3:0] op1, 
output logic [3:0] alu_control
);
always_comb begin
    alu_control=0;
    if (opcode==5'b00100 || opcode==5'b01100) begin
        alu_control=op1;
    end
    else begin
        alu_control=4'b0;
    end
end
endmodule
