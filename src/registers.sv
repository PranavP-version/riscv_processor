`timescale 1ns / 1ps

module registers(
input logic clk,rst,RegWrite,
input logic [4:0] rs1,rs2,rd, 
input logic [31:0] wr_data,
output logic [31:0] rd_data1,rd_data2
);
reg [31:0] regfile [0:31]='{default:32'b0};
always @(posedge clk) begin 
    if (RegWrite && rd!=5'd0) begin 
        regfile[rd]<=wr_data; 
    end
end
assign rd_data1=(rst && rs1!=5'd0)?(RegWrite && rd!=5'd0 && rs1==rd )?wr_data:regfile[rs1]:32'b0;
assign rd_data2=(rst && rs2!=5'd0)?(RegWrite && rd!=5'd0 && rs2==rd )?wr_data:regfile[rs2]:32'b0;
endmodule
