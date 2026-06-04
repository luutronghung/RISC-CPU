`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 02:59:56 PM
// Design Name: 
// Module Name: risc_top_pc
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
module risc_pc( input clk,
                    input rst,
                    input ld_pc,
                    input inc_pc,
                    input [4:0] j_addr,
                    output [4:0] pc_add);
 reg [4:0] cur;
 always@ (posedge clk) begin
    if(rst)
        cur <= 5'b00000;
    else if(ld_pc)
        cur <= j_addr;
    else if (inc_pc)
        cur  <= cur +5'd1;
    else
        cur <= cur;
 end 
    assign pc_add = cur;
endmodule
