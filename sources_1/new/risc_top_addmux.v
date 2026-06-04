`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 03:04:06 PM
// Design Name: 
// Module Name: risc_top_addmux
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
module risc_addr_mux( input sel,
                        input [4:0]pc_add,
                        input [4:0] op_addr,
                        output [4:0]add_mux);

assign add_mux = (sel) ? pc_add : op_addr;
endmodule
