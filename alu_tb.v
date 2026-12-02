`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2026 18:49:17
// Design Name: 
// Module Name: alu_tb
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





module alu_tb;

    reg [31:0] A, B;
    reg [3:0] ALUControl;

    wire [31:0] Result;
    wire Zero;

    alu uut (
        .A(A),
        .B(B),
        .ALUControl(ALUControl),
        .Result(Result),
        .Zero(Zero)
    );

    initial begin

        // ADD
        A = 5;
        B = 10;
        ALUControl = 4'b0000;
        #10;
        $display("ADD: %0d", Result);

        // SUB
        A = 10;
        B = 5;
        ALUControl = 4'b0001;
        #10;
        $display("SUB: %0d", Result);

        // AND
        A = 32'hF0;
        B = 32'h0F;
        ALUControl = 4'b0010;
        #10;
        $display("AND: %h", Result);

        // OR
        A = 32'hF0;
        B = 32'h0F;
        ALUControl = 4'b0011;
        #10;
        $display("OR: %h", Result);

        // XOR
        A = 32'hF0;
        B = 32'h0F;
        ALUControl = 4'b0100;
        #10;
        $display("XOR: %h", Result);

        // SLT
        A = -5;
        B = 3;
        ALUControl = 4'b0101;
        #10;
        $display("SLT: %0d", Result);

        // Zero flag
        A = 10;
        B = 10;
        ALUControl = 4'b0001;
        #10;
        $display("SUB result: %0d, Zero: %b", Result, Zero);

        $finish;

    end

endmodule
