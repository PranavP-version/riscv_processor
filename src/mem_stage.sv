`timescale 1ns / 1ps

module mem_stage(
input logic clk,
input logic rst,
input logic [109:0] ex_mem,
output logic [103:0] mem_wb,
output logic [31:0] forward_mem
);
logic [31:0] mem_data;
data_mem data_memory (
.clk(clk),
.rst(rst),
.address(ex_mem[31:0]),
.data_input(ex_mem[63:32]) ,
.MemRead(ex_mem[65]),
.MemWrite(ex_mem[64]),
.op(ex_mem[75:73]),
.data(mem_data)
);
always @(posedge clk)
if (!rst) begin
    mem_wb<=0;
end
else begin
    mem_wb[31:0]<=ex_mem[31:0];
    mem_wb[63:32]<=mem_data;
    mem_wb[68:64]<=ex_mem[71:67];
    mem_wb[71:69]<={ex_mem[77:76],ex_mem[66]};
    mem_wb[103:72]<=ex_mem[109:78];

end
assign forward_mem=(!rst)?32'b0:(ex_mem[77:76]==2'b00)?ex_mem[31:0]:(ex_mem[77]==1'b1)?ex_mem[109:78]:32'b0;
endmodule
