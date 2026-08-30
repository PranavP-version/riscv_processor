`timescale 1ns / 1ps
module instr_mem(
input logic clk, 
input logic rst,
input logic [31:0] pc,
output logic [31:0] instruction
);
reg [31:0] mem [0:511]='{default:32'h00000013};
initial begin

    mem[0]  = 32'h10000293;   // addi x5,x0,256
    mem[1]  = 32'h00500313;   // addi x6,x0,5
    mem[2]  = 32'h00930413;   // addi x8,x6,9
    mem[3]  = 32'hffc40493;   // addi x9,x8,-4
    mem[4]  = 32'h00f4c513;   // xori x10,x9,15
    mem[5]  = 32'h00156593;   // ori  x11,x10,1
    mem[6]  = 32'h00f5f613;   // andi x12,x11,15
    mem[7]  = 32'h00261693;   // slli x13,x12,2
    mem[8]  = 32'h0016d713;   // srli x14,x13,1
    mem[9]  = 32'h40175793;   // srai x15,x14,1
    mem[10] = 32'h00a7a813;   // slti x16,x15,10
    mem[11] = 32'h00a7b893;   // sltiu x17,x15,10
    mem[12] = 32'h00868933;   // add x18,x13,x8
    mem[13] = 32'h409909b3;   // sub x19,x18,x9
    mem[14] = 32'h0139ca33;   // xor x20,x19,x19
    mem[15] = 32'h0095eb33;   // or  x22,x9,x11
    mem[16] = 32'h00737ab3;   // and x21,x6,x7
    mem[17] = 32'h016b1bb3;   // sll x23,x22,x22
    mem[18] = 32'h017bdc33;   // srl x24,x23,x23
    mem[19] = 32'h418c5cb3;   // sra x25,x24,x24
    mem[20] = 32'h019cad33;   // slt x26,x25,x25
    mem[21] = 32'h019cbdb3;   // sltu x27,x25,x25
    mem[22] = 32'h0002a303;   // lw  x6,0(x5)
    mem[23] = 32'h006303b3;   // add x7,x6,x6
    mem[24] = 32'h00428383;   // lb  x7,4(x5)
    mem[25] = 32'h0042c403;   // lbu x8,4(x5)
    mem[26] = 32'h00829483;   // lh  x9,8(x5)
    mem[27] = 32'h0082d503;   // lhu x10,8(x5)
    mem[28] = 32'h00728423;   // sb x7,8(x5)
    mem[29] = 32'h00829623;   // sh x8,12(x5)
    mem[30] = 32'h0092a823;   // sw x9,16(x5)
    mem[31] = 32'h00828603;   // lb  x12,8(x5)
    mem[32] = 32'h00c29683;   // lh  x13,12(x5)
    mem[33] = 32'h0102a703;   // lw  x14,16(x5)
    mem[34] = 32'h00730863;   // beq x7,x6,+16
    mem[35] = 32'h00100093;   // addi x1,x0,1
    mem[36] = 32'h00731663;   // bne x6,x7,+12 - succeeds
    mem[37] = 32'h00200113;   // addi x2,x0,2 -flush
    mem[38] = 32'h0062c463;   // blt x5,x6,+8 - flush
    mem[39] = 32'h0062d463;   // bge x5,x6,+8 - target,succeeds
    mem[40] = 32'h0062e463;   // bltu x5,x6,+8 - flush
    mem[41] = 32'h0062f463;   // bgeu x5,x6,+8 - flush, then ran as target, succeeds
    mem[42] = 32'h008000ef;   // jal x1,+8 - flush
    mem[43] = 32'h11100113;   // add x2,x0, 'h111 -flush, then ran as target
    mem[44] = 32'h22200113;   // add x2,x0, `h222 
    mem[45] = 32'h01528067;   // jalr x0,x5,20
    mem[46] = 32'h33300113;   // add x2,x0,'h333, flushed
    mem[69] = 32'h44400113;   // add x2,x0, 'h444, executed after jalr
    mem[70] = 32'h06400093;   // addi x1, x0, 100    
    mem[71] = 32'h0C800113;   // addi x2, x0, 200    
    mem[72] = 32'h0000A283;   // lw   x5, 0(x1)
    mem[73] = 32'h00512223;   // sw   x5, 4(x2)
    mem[74] = 32'h008000ef;   // jal x1,+8
    mem[76] = 32'h0C800093;   // addi x1, x0, 200 
    mem[79] = 32'h00108133;   // add x2,x1,x1
    mem[80] = 32'h000212b7;   // lui x5, 33
    mem[81] = 32'h00003517;   // auipc x10,3
    mem[82] = 32'h00838663;   // beq x8,x7,+12 -fails
    mem[85] = 32'h0129EA63;   // bltu x19,x18,+20 -succeeds
    mem[90] = 32'hf9c00a13;   // addi x20,x0,-100
    mem[91] = 32'h013A4463;   // blt x20,x19,+8 -succeeds
    mem[93] = 32'h0149C463;   // blt x19,x20,+8  
    mem[94] = 32'h10000E13;   // addi x28, x0, 256
    mem[95] = 32'h030E2023;   // sw x16, 32(x28)
    mem[96] = 32'h020E2E83;   // lw x29, 32(x28)
    mem[97] = 32'h00aa2b93;   // slti x23,x20,10
    mem[98] = 32'h00aa3c13;   // sltiu x24,x20,10
    mem[99] = 32'h008a2cb3;   // slt x25,x20,x8 
    mem[100]= 32'h008a3d33;   // sltu x26,x20,x8
    mem[101]= 32'h404a5a93;   // srai x21,x20,4
    mem[102]= 32'h00320463;   // beq x4,x3,+8
    mem[104]= 32'h000e2803;   // lw x16,0(x5)
    mem[105]= 32'h00080837;   // lui x16,'h00080
    mem[106]= 32'h00320463;   // beq x4,x3,+8
    mem[107]= 32'h000e2803;   // lw x16,0(x5)
    mem[108]= 32'h01080833;   // add x16,x16,x16
    mem[109]= 32'h41298f33;   // sub x30,x19,x18
    mem[110]= 32'h006a5b93;   // srli x23,x20,6
end
assign instruction= (!rst)?32'b0:mem[pc>>2];

endmodule

