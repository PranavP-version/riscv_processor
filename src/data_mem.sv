`timescale 1ns / 1ps

module data_mem(
input logic clk,
input logic rst,
input logic [31:0] address,
input logic [31:0] data_input ,
input logic MemRead,
input logic MemWrite,
input logic [2:0] op,
output logic [31:0] data
);
reg [31:0] mem [0:511]='{default:0};
initial begin 
    mem[64] = 32'd10;
    mem[65] = 32'h90;
    mem[66] = 32'ha000;
    mem[67] = 32'd40;
    mem[68] = 32'd50;
    mem[25] = 32'd12345678;
end
always @(posedge clk) begin 
if(!rst) begin
end
else begin
    if (MemWrite==1) begin
        case(op)
            // sb -store byte
            3'b000: begin
                case(address[1:0]) 
                    2'b00:mem[address[31:2]][7:0]<=data_input[7:0];
                    2'b01:mem[address[31:2]][15:8]<=data_input[7:0];
                    2'b10:mem[address[31:2]][23:16]<=data_input[7:0];
                    2'b11:mem[address[31:2]][31:24]<=data_input[7:0];
                endcase
            end
            // sh -- store half word
            3'b001: begin
                case(address[1]) 
                    1'b0:mem[address[31:2]][15:0]<=data_input[15:0];
                    1'b1:mem[address[31:2]][31:16]<=data_input[15:0];
                endcase
            end
            // sw -- store full word
            3'b010: mem[address[31:2]]<=data_input;
        endcase
    end
end
end
always_comb begin
    data=32'b0;
    if (MemRead==1) begin
        case (op) 
            // lb -- load byte with sign extend
            3'b000: begin 
                case(address[1:0])
                    2'b00:data={{24{mem[address[31:2]][7]}},mem[address[31:2]][7:0]};
                    2'b01:data={{24{mem[address[31:2]][15]}},mem[address[31:2]][15:8]};
                    2'b10:data={{24{mem[address[31:2]][23]}},mem[address[31:2]][23:16]};
                    2'b11:data={{24{mem[address[31:2]][31]}},mem[address[31:2]][31:24]};
                endcase
            end
            // lh -- load half word with sign extend
            3'b001: begin
                case(address[1])
                    1'b0:data={{16{mem[address[31:2]][15]}},mem[address[31:2]][15:0]};
                    1'b1:data={{16{mem[address[31:2]][31]}},mem[address[31:2]][31:16]};
                endcase
            end
            // lw -- load full word with sign extend
            3'b010: data=mem[address[31:2]];
            // lbu -- load byte unsigned 
            3'b100: begin
                case(address[1:0])
                    2'b00:data=mem[address[31:2]][7:0];
                    2'b01:data=mem[address[31:2]][15:8];
                    2'b10:data=mem[address[31:2]][23:16];
                    2'b11:data=mem[address[31:2]][31:24];
                endcase 
            end
            // lhu -- load half word unsigned
            3'b101: begin
                case(address[1])
                    1'b0:data=mem[address[31:2]][15:0];  
                    1'b1:data=mem[address[31:2]][31:16];  
                endcase
            end 
        endcase
    end
    else begin
        data=32'b0;
    end
    

end
endmodule
