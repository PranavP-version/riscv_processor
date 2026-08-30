`timescale 1ns / 1ps

module sign_extend(
input logic [24:0] data_in,
input logic [2:0] SignExtMode, 
output logic [31:0] SignExtOut
    );
always_comb begin
case(SignExtMode)
    3'b000:SignExtOut=0;
    3'b001:SignExtOut={{20{data_in[24]}},data_in[24:13] };// 12 bit sign ext (I type)
    3'b010:SignExtOut={{19{data_in[24]}},data_in[24],data_in[0],data_in[23:18],data_in[4:1],1'b0}; // branch (B type)
    3'b011:SignExtOut={ data_in[24:5],12'b0 }; //lui and auipc (U-type)
    3'b100:SignExtOut={{11{data_in[24]}},data_in[24],data_in[12:5],data_in[13],data_in[23:14],1'b0};//jal (J-type)
    3'b101:SignExtOut={{20{data_in[24]}},data_in[24:18],data_in[4:0]}; //stores (S-type)
    default:SignExtOut=32'b0;
endcase
end


endmodule
