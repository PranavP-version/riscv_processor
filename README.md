## RISC-V:

The rv32i instruction set contains various types of instructions in different instruction formats. This repository contains the following instruction types : loads, stores, register immediates , register - register  , branches, jumps, along with lui, auipc. This comes to 37 instructions in total. A nop or a do nothing instruction is done as a addi x0,x0,0, and since x0 should always remain at zero, this does not affect processor state. Branches and jumps result in 2 subsequent instructions getting flushed. A stall unit exists, so that if there is a  load use hazard, there must be a wait by 1 cycle as the data could not be simply forwarded from ex stage, but arrives only at the second half of the mem stage, upon the read from memory. 

## Instructions:

 - ALU Type instructions (I-type): addi,slti,sltiu,xori,ori,andi,slli,srli,srai
 - ALU Type instructions (R-type): add,sub,sll,slt,sltu,xor,srl,sra,or,and
 - Store Instructions (S-type): sb,sh,sw
 - Load Instructions (I-type): lb,lbu,lh,lhu,lw
 - Branch Instructions (B-type): bne,beq,bgeu,bge,bltu,blt
 - Jump instructions : jal (J-type), jalr (I-type)
 - Upper immediate instructions (U-type) : lui,auipc

## Forwarding Unit: 
A forwarding unit exists, so that when a result of a previous instruction is needed in the next instruction, the result gets forwarded into the ex_stage of the next instruction. Forwarding has two possibilities - a MEM to EX forward and a WB to EX forward. 

A testbench, written in SystemVerilog checks the behavior of each of these instructions , and checks for situations where branches succeed as well as fail. Other situations would be a stall, a flush, required in case of a successful branch or jump, where the ID and EX stages will be given a 0, which flushes out control signals - MemRead , MemWrite, RegWrite, and this ensures that processor state is not affected.Loads and stores for all types have been checked. The processor assumes that instruction and data memory addresses are aligned.  These instructions , have been initialized into the instruction memory.

