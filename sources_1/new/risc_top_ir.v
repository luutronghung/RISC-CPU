`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 03:04:06 PM
// Design Name: 
// Module Name: risc_top_ir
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

module risc_ir(input clk,
                   input rst,
                   input ld_ir,
                   input [7:0] ir_din,
                   output [7:0] ir_dout);
reg[7:0] str_inst;
always@(posedge clk)begin
    if(rst)
        str_inst <= 8'b11100000;
    else if(ld_ir)
        str_inst<= ir_din;
    else
        str_inst <= str_inst; 
end
    assign ir_dout = str_inst;
endmodule
