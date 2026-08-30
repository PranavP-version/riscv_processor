`timescale 1ns / 1ps

module pipelined (
input logic clk, 
input logic rst, 
output logic [63:0] IF_ID_PPL_REG,
output logic [163:0] ID_EX_PPL_REG, 
output logic [109:0] EX_MEM_PPL_REG,
output logic [103:0] MEM_WB_PPL_REG
);
logic [31:0] branch_or_jump_pc;
logic [31:0] wr_data,forward_mem;
logic [4:0] rd;
logic RegWrite_WB,pc_stall,ppl_flush;
logic [1:0] forward_a,forward_b;
if_stage if_call (
.clk(clk),
.rst(rst),
.branch_or_jump_pc(branch_or_jump_pc),
.if_id(IF_ID_PPL_REG),
.ppl_flush(ppl_flush),
.pc_stall(pc_stall)
);

id_stage id_call (
.clk(clk),
.rst(rst),
.if_id(IF_ID_PPL_REG),
.RegWrite_WB(RegWrite_WB), 
.rd(rd),
.wr_data(wr_data),
.id_ex(ID_EX_PPL_REG),
.ppl_flush(ppl_flush),
.pc_stall(pc_stall)
);
ex_stage ex_call (
.clk(clk),
.rst(rst),
.id_ex(ID_EX_PPL_REG),
.ex_mem(EX_MEM_PPL_REG),
.branch_or_jump_pc(branch_or_jump_pc),
.forward_a(forward_a),
.forward_b(forward_b),
.forward_mem(forward_mem),
.forward_wb(wr_data),
.ppl_flush(ppl_flush)
);
mem_stage mem_call (
.clk(clk),
.rst(rst),
.ex_mem(EX_MEM_PPL_REG),
.mem_wb(MEM_WB_PPL_REG),
.forward_mem(forward_mem)
);
wb_stage wb_call (
.rst(rst),
.mem_wb(MEM_WB_PPL_REG),
.RegWrite(RegWrite_WB),
.rd(rd),
.wr_data(wr_data)
);
hazard_detection_unit hzd_unit(
.id_ex_rs1(ID_EX_PPL_REG[156:152]),
.id_ex_rs2(ID_EX_PPL_REG[161:157]),
.ex_mem_rd(EX_MEM_PPL_REG[71:67]),
.mem_wb_rd(MEM_WB_PPL_REG[68:64]),
.ex_mem_reg_write(EX_MEM_PPL_REG[66]),
.mem_wb_reg_write(MEM_WB_PPL_REG[69]),
.forward_a(forward_a),
.forward_b(forward_b)
);
stall_insertion_unit stall_ins (
.if_id_rs1(IF_ID_PPL_REG[19:15]),
.if_id_rs2(IF_ID_PPL_REG[24:20]),
.id_ex_rd(ID_EX_PPL_REG[149:145]),
.id_ex_MemRead(ID_EX_PPL_REG[129]), 
.id_ex_RegWrite(ID_EX_PPL_REG[130]),
.opcode(IF_ID_PPL_REG[6:2]),
.pc_stall(pc_stall)
);
endmodule
