`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 03:04:06 PM
// Design Name: 
// Module Name: risc_top_ac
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

module risc_ac(input clk,
                   input rst,
                   input ld_ac,
                   input [7:0]ac_in,
                   output [7:0]ac_out);
reg [7:0]store_val;
always@(posedge clk)begin
    if(rst) store_val <= 8'b00000000;
    else if(ld_ac)
        store_val<= ac_in;
    else 
        store_val<= store_val; 
end     
assign ac_out = store_val;      
endmodule
