`timescale 1ns / 1ps

module hazard_detection_unit(
input logic [4:0] id_ex_rs1,
input logic [4:0] id_ex_rs2,
input logic [4:0] ex_mem_rd,
input logic [4:0] mem_wb_rd,
input logic ex_mem_reg_write,
input logic mem_wb_reg_write,
output logic [1:0] forward_a,
output logic [1:0] forward_b
);
always_comb begin
    forward_a=0;
    forward_b=0;
    if ((ex_mem_reg_write && ex_mem_rd!=5'd0) && (id_ex_rs1==ex_mem_rd)) begin
        forward_a=2'b10;
    end
    else if ((mem_wb_reg_write && mem_wb_rd!=5'd0) && (id_ex_rs1==mem_wb_rd)) begin
        forward_a=2'b01;
    end
    if ((ex_mem_reg_write && ex_mem_rd!=5'd0) && (id_ex_rs2==ex_mem_rd)) begin
        forward_b=2'b10;
    end
    else if ((mem_wb_reg_write && mem_wb_rd!=5'd0) && (id_ex_rs2==mem_wb_rd)) begin
        forward_b=2'b01;
    end
end
endmodule
