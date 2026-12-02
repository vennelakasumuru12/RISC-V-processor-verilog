`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:31:41
// Design Name: 
// Module Name: pc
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



module pc (
    input clk,
    input reset,
    output reg [31:0] pc
);

    always @(posedge clk) begin

        if (reset) begin
            pc <= 32'b0;
        end

        else begin
            pc <= pc + 4;
        end

    end

endmodule

