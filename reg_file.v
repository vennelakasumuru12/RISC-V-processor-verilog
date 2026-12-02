`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2026 19:03:16
// Design Name: 
// Module Name: reg_file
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



module register_file (
    input clk,
    input reg_write,

    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,

    input [31:0] write_data,

    output [31:0] read_data1,
    output [31:0] read_data2
);

    reg [31:0] registers [0:31];

    // Read operation
    assign read_data1 = (rs1 == 0) ?
                        32'b0 : registers[rs1];

    assign read_data2 = (rs2 == 0) ?
                        32'b0 : registers[rs2];

    // Write operation
    always @(posedge clk) begin
        if (reg_write && rd != 0) begin
            registers[rd] <= write_data;
        end
    end

endmodule

