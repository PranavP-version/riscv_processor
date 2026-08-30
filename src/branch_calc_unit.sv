`timescale 1ns / 1ps

module branch_calc_unit(
input logic Branch,
input logic [2:0] op,
input logic [31:0] A,B,
output logic  BranchCompResult
);
always_comb begin 
    case(op)
        // beq -- branch if equal
        3'b000:BranchCompResult=(A==B);
        // bne -- branch if not equal
        3'b001:BranchCompResult=(A!=B);
        // blt -- branch if lower than
        3'b100:BranchCompResult=($signed(A)<$signed(B));
        // bge -- branch if greater than or equal
        3'b101:BranchCompResult=($signed(A)>=$signed(B));
        // bltu -- branch if less than, by unsigned comparison
        3'b110:BranchCompResult=(A<B);
        // bgeu -- branch if less than, by unsigned comparison
        3'b111:BranchCompResult=(A>=B);
        default:BranchCompResult=1'b0;
    endcase
end

endmodule
