`timescale 1ns / 1ps

module wb_stage(
input logic rst,
input logic [103:0] mem_wb,
output logic RegWrite,
output logic [4:0] rd,
output logic [31:0] wr_data
);
always_comb begin
    RegWrite=1'b0;
    rd=5'b0;
    wr_data=32'b0;
    if (rst) begin
        RegWrite=mem_wb[69];
        rd=mem_wb[68:64];
        wr_data=mem_wb[71]?mem_wb[103:72]:(mem_wb[70]?mem_wb[63:32]:mem_wb[31:0]);
    end
end
endmodule
