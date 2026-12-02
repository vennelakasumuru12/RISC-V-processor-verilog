`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2026 19:08:14
// Design Name: 
// Module Name: reg_file_tb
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





module register_file_tb;

    reg clk;
    reg reg_write;

    reg [4:0] rs1, rs2, rd;
    reg [31:0] write_data;

    wire [31:0] read_data1, read_data2;

    register_file uut (
        .clk(clk),
        .reg_write(reg_write),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reg_write = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;
        write_data = 0;

        // Write 10 into x1
        #10;
        reg_write = 1;
        rd = 1;
        write_data = 10;

        #10;

        // Write 20 into x2
        rd = 2;
        write_data = 20;

        #10;

        // Read x1 and x2
        reg_write = 0;
        rs1 = 1;
        rs2 = 2;

        #5;
        $display("x1 = %d", read_data1);
        $display("x2 = %d", read_data2);

        // Check x0
        rs1 = 0;
        #5;
        $display("x0 = %d", read_data1);

        $finish;
    end

endmodule

