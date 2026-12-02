`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:33:55
// Design Name: 
// Module Name: pc_tb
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




module pc_tb;

    reg clk;
    reg reset;

    wire [31:0] pc;

    pc uut (
        .clk(clk),
        .reset(reset),
        .pc(pc)
    );

    // Generate clock
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;

        // Apply reset
        #10;
        reset = 0;

        // Observe PC
        #10;
        $display("PC = %d", pc);

        #10;
        $display("PC = %d", pc);

        #10;
        $display("PC = %d", pc);

        #10;
        $display("PC = %d", pc);

        #10;
        $display("PC = %d", pc);

        $finish;

    end

endmodule

