`timescale 1ns / 1ps


module stall_insertion_unit(
input logic [4:0] opcode,
input logic [4:0] if_id_rs1,
input logic [4:0] if_id_rs2,
input logic [4:0] id_ex_rd,
input logic id_ex_MemRead, 
input logic id_ex_RegWrite,
output logic pc_stall
);
always_comb begin
pc_stall=1'b0;
if ((id_ex_MemRead && id_ex_RegWrite) && (id_ex_rd!=5'd0) && (opcode!=5'b00101 && opcode!=5'b01101 && opcode!=5'b11011)) begin
    if (if_id_rs1==id_ex_rd)  begin
        pc_stall=1'b1;
    end
    else if ((if_id_rs2==id_ex_rd) && (opcode==5'b01100 || opcode==5'b01000 || opcode==5'b11000))  begin
        pc_stall=1'b1;
    end
end
end
endmodule
