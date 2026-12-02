`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 16:08:09
// Design Name: 
// Module Name: instruction_memory_tb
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




module instruction_memory_tb;

    reg [31:0] address;
    wire [31:0] instruction;

    instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

    initial begin

        address = 0;
        #10;
        $display("Address = %d, Instruction = %h",
                 address, instruction);

        address = 4;
        #10;
        $display("Address = %d, Instruction = %h",
                 address, instruction);

        address = 8;
        #10;
        $display("Address = %d, Instruction = %h",
                 address, instruction);

        address = 12;
        #10;
        $display("Address = %d, Instruction = %h",
                 address, instruction);

        address = 16;
        #10;
        $display("Address = %d, Instruction = %h",
                 address, instruction);

        $finish;

    end

endmodule
