`timescale 1ns / 1ps

module id_stage (
input logic clk,
input logic rst,
input logic [63:0] if_id,
input logic RegWrite_WB, 
input logic [4:0] rd,
input logic [31:0] wr_data,
input logic pc_stall,
input logic ppl_flush,
output logic [163:0] id_ex
);
logic [2:0] SignExtMode;
logic [1:0] ALUSrcA,ALUSrcB,RegWriteSrc;
logic RegWrite,MemRead,MemWrite,Branch,Jal,Jalr;
logic [31:0] rd_data1,rd_data2,SignExtOut;
registers reg_req (
.clk(clk),
.rst(rst),
.rs1(if_id[19:15]),
.rs2(if_id[24:20]),
.rd(rd),
.wr_data(wr_data),
.RegWrite(RegWrite_WB),
.rd_data1(rd_data1),
.rd_data2(rd_data2)
);
control main_control_unit (
.opcode(if_id[6:2]),
.ALUSrcA(ALUSrcA),
.ALUSrcB(ALUSrcB),
.RegWrite(RegWrite),
.Branch(Branch),
.MemRead(MemRead),
.MemWrite(MemWrite),
.SignExtMode(SignExtMode),
.RegWriteSrc(RegWriteSrc),
.Jal(Jal),
.Jalr(Jalr)
);
sign_extend main_se_call (
.data_in(if_id[31:7]),
.SignExtMode(SignExtMode),
.SignExtOut(SignExtOut)
);

always @(posedge clk) begin
    if (!rst)  begin
        id_ex<=0;
    end
    else if (pc_stall|| ppl_flush) begin
        id_ex<=0;   
    end
    else begin
        id_ex[31:0]<= if_id[63:32];
        id_ex[63:32]<= rd_data1;
        id_ex[95:64]<=rd_data2;
        id_ex[127:96]<=SignExtOut;
        id_ex[144:128]<={(((if_id[14:12]==3'b101)||(if_id[14:12]==3'b000 && if_id[6:2]==5'b01100))?if_id[30]:1'b0),if_id[14:12],if_id[6:2],ALUSrcA,ALUSrcB,Branch,RegWrite,MemRead,MemWrite};
        id_ex[149:145]<=if_id[11:7];
        id_ex[151:150]<=RegWriteSrc;
        id_ex[156:152]<=if_id[19:15];
        id_ex[161:157]<=if_id[24:20];
        id_ex[163:162]<={Jal,Jalr};
    end   
end
endmodule
