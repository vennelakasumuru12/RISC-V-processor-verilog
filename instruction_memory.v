`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 16:01:54
// Design Name: 
// Module Name: instruction_memory
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module instruction_memory (
    input [31:0] address,
    output [31:0] instruction
);

    reg [31:0] memory [0:63];

    // Store sample RISC-V instructions
    initial begin
        memory[0] = 32'h002081B3; // ADD x3, x1, x2
        memory[1] = 32'h40208233; // SUB x4, x1, x2
        memory[2] = 32'h0020F2B3; // AND x5, x1, x2
        memory[3] = 32'h0020E333; // OR  x6, x1, x2
        memory[4] = 32'h0020C3B3; // XOR x7, x1, x2
    end

    // Read instruction
    assign instruction = memory[address[7:2]];

endmodule

