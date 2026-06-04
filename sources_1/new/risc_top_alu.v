`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 03:04:06 PM
// Design Name: 
// Module Name: risc_top_alu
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

module risc_alu(input [2:0]op_code,
                    input [7:0] in_a,
                    input [7:0]in_b,
                    output [7:0]alu_out,
                    output is_zero);
reg [7:0] result;

always@(*)begin
    case(op_code)
    3'b000: result = in_a;
    3'b001: result = in_a;
    3'b010: result = in_a + in_b;
    3'b011: result = in_a & in_b;
    3'b100: result = in_a ^ in_b;
    3'b101: result = in_b;
    3'b110: result = in_a;
    3'b111: result = in_a;
    default: result = in_a;
    endcase
end
assign alu_out = result;
assign is_zero = (in_a == 8'b00000000);
endmodule
