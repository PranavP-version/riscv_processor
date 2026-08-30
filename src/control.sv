`timescale 1ns / 1ps
module control(
input [4:0] opcode,
output logic [1:0] ALUSrcA, 
output logic [1:0] ALUSrcB,
output logic MemWrite,
output logic MemRead,
output logic RegWrite,
output logic Branch,
output logic [2:0] SignExtMode,
output logic [1:0] RegWriteSrc,
output logic Jal,
output logic Jalr
);
always_comb begin
case(opcode)
    5'b01100: begin
        // R- type alu operations 
        // add,sub,xor,and,or,sll,sra,slt,srl,sltu (10)
        ALUSrcA=2'b00;
        ALUSrcB=2'b00;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b000;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b00100: begin
        // I- type alu operations
        // addi,andi,ori,xori,slti,sltiu,srai,srli,slli (9)
        ALUSrcA=2'b00;
        ALUSrcB=2'b01;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b001;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b00000: begin
        // I- type memory load instructions
        // lb,lh,lw,lbu,lhu (5)
        ALUSrcA=2'b00;
        ALUSrcB=2'b01;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b1;
        SignExtMode=3'b001;
        RegWriteSrc=2'b01;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b01000: begin
        // S-type Memory Store instructions
        // sb,sh,sw (3)
        ALUSrcA=2'b00;
        ALUSrcB=2'b01;
        RegWrite=1'b0;
        Branch=1'b0;
        MemWrite=1'b1;
        MemRead=1'b0;
        SignExtMode=3'b101;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b11011: begin
        // J-type jal instruction (1)
        // same as jalr, with a bigger immediate val
        ALUSrcA=2'b01;// load pc
        ALUSrcB=2'b01;// load offset
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b100;
        RegWriteSrc=2'b10;
        Jal=1'b1;
        Jalr=1'b0;
    end
    5'b11001: begin
        // I-type jalr instruction (1)
        // jump to address & place return addr in rd
        ALUSrcA=2'b00;
        ALUSrcB=2'b01;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b001;
        RegWriteSrc=2'b10;
        Jal=1'b0;
        Jalr=1'b1;
    end
    5'b01101: begin
        // U-type lui (1)
        // load upper immediate
        ALUSrcA=2'b10;
        ALUSrcB=2'b01;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b011;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b00101: begin
        // U-type auipc (1)
        // add upper immediate to pc 
        ALUSrcA=2'b01;
        ALUSrcB=2'b01;
        RegWrite=1'b1;
        Branch=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b011;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    5'b11000: begin
        // B-type branch instructions (6)
        // beq,bne,blt,bge,bltu,bgeu
        ALUSrcA=2'b01;
        ALUSrcB=2'b01;
        RegWrite=1'b0;
        Branch=1'b1;
        MemWrite=1'b0;
        MemRead=1'b0;
        SignExtMode=3'b010;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    default: begin
        ALUSrcA=2'b00;
        ALUSrcB=2'b00;
        RegWrite=1'b0;
        MemWrite=1'b0;
        MemRead=1'b0;
        Branch=1'b0;
        SignExtMode=3'b000;
        RegWriteSrc=2'b00;
        Jal=1'b0;
        Jalr=1'b0;
    end
    
    
    
endcase
end

endmodule
