`timescale 1ns / 1ps

module alu(
    input [3:0] op,
    input [31:0] a,b,
    output reg [31:0] result,
    output reg ZeroFlag
    );
    
always_comb begin
case(op)
  4'b0000: result=a+b;
  4'b0001: result=a<<b[4:0];
  4'b0010: result=($signed(a)<$signed(b))? 32'b1:32'b0;
  4'b0011: result=(a<b)? 32'b1:32'b0;
  4'b0100: result=a^b;
  4'b0101: result=a>>b[4:0];
  4'b0110: result=a|b;
  4'b0111: result=a&b;
  4'b1101: result=$signed(a)>>>b[4:0];
  4'b1000: result=a-b;
  default: result=32'b0;
endcase
ZeroFlag=(result==32'b0); 
end

endmodule
