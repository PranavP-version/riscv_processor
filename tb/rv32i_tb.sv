`timescale 1ns / 1ps


module rv32i_tb();
logic [63:0] IF_ID_PPL_REG;
logic [163:0] ID_EX_PPL_REG;
logic [109:0] EX_MEM_PPL_REG;
logic [103:0] MEM_WB_PPL_REG;

logic clk;
logic rst;
initial begin
clk=1'b1;
rst=1'b0;
#30 rst=1'b1;
$dumpfile("dump.vcd");
$dumpvars;
end
always #10 clk=~clk;
initial begin 
#2200 $finish;
end
pipelined main (
.clk(clk),
.rst(rst),
.IF_ID_PPL_REG(IF_ID_PPL_REG),
.ID_EX_PPL_REG(ID_EX_PPL_REG),
.EX_MEM_PPL_REG(EX_MEM_PPL_REG),
.MEM_WB_PPL_REG(MEM_WB_PPL_REG)
);

endmodule
