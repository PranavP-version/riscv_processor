`timescale 1ns / 1ps

module if_stage(
input logic clk,
input logic rst,
input logic [31:0] branch_or_jump_pc,
input logic pc_stall,
input logic ppl_flush,
output logic [63:0] if_id
);
logic [31:0] pc,instruction;
program_counter pc_inst (
.clk(clk),
.rst(rst),
.nextPC(ppl_flush?branch_or_jump_pc+32'd4:pc+32'd4),
.PC(pc),
.pc_stall(pc_stall),
.ppl_flush(ppl_flush)
);
instr_mem instr_access(
.clk(clk),
.rst(rst),
.pc(ppl_flush?branch_or_jump_pc:pc ),
.instruction(instruction)
);
always @(posedge clk) begin
if (!rst) begin
    if_id<=64'h0000000000000013;
end
else if (ppl_flush) begin
    if_id[63:32]<=branch_or_jump_pc;
    if_id[31:0]<=instruction;
end
else if (!pc_stall ) begin
        if_id[63:32]<=pc;
        if_id[31:0]<=instruction;
end
else begin
        if_id<=if_id;
end

end
endmodule
