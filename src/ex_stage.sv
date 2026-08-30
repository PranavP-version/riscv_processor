`timescale 1ns / 1ps

module ex_stage(
input logic clk,
input logic rst,
input logic [163:0] id_ex,
input logic [1:0] forward_a,
input logic [1:0] forward_b,
input logic [31:0] forward_mem,
input logic [31:0] forward_wb,
output logic [109:0] ex_mem,
output logic [31:0] branch_or_jump_pc,
output logic ppl_flush
);
logic [31:0] ALUResult,alu_in_a,alu_in_b;
logic ZeroFlag,BranchCompResult;
logic [3:0] alu_ctrl;
alu_control alu_ctrl1 (
.opcode(id_ex[140:136]),
.op1(id_ex[144:141]),
.alu_control(alu_ctrl)
);
assign alu_in_a=((forward_a==2'b10)?forward_mem:((forward_a==2'b01)?forward_wb:((forward_a==2'b00)?id_ex[63:32]:32'b0)));
assign alu_in_b=((forward_b==2'b10)?forward_mem:((forward_b==2'b01)?forward_wb:((forward_b==2'b00)?id_ex[95:64]:32'b0)));

alu calc_unit (
.op(alu_ctrl),
.a(id_ex[135]?32'b0:(id_ex[134]?id_ex[31:0]:alu_in_a
)),
.b(id_ex[133]?(id_ex[132]?32'b0:32'b0100):(id_ex[132]?id_ex[127:96]:
alu_in_b)),
.result(ALUResult),
.ZeroFlag(ZeroFlag));


branch_calc_unit branch_val_inst (
.Branch(id_ex[131]),
.op(id_ex[143:141]),
.A(alu_in_a),
.B(alu_in_b),
.BranchCompResult(BranchCompResult)
);

always @(posedge clk)
begin
    if (!rst || ppl_flush) begin
        ex_mem<=0;
        branch_or_jump_pc<=0;
        ppl_flush<=0;
    end
    else begin
        ex_mem[31:0]<=ALUResult;
        ex_mem[63:32]<=alu_in_b;
        ex_mem[66:64]<=id_ex[130:128];
        ex_mem[71:67]<=id_ex[149:145];
        ex_mem[72]<=ZeroFlag;
        ex_mem[75:73] <=id_ex[143:141];
        ex_mem[77:76]<=id_ex[151:150];
        ex_mem[109:78]<=id_ex[31:0]+32'd4;
        branch_or_jump_pc<=((id_ex[131]&BranchCompResult | id_ex[163]) ? ALUResult:id_ex[162]?{ALUResult[31:1],1'b0}:id_ex[31:0]+32'd8 );
        ppl_flush<=id_ex[162]|id_ex[163]|(id_ex[131]&BranchCompResult);
    end
end
endmodule
