`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2026 11:59:52 AM
// Design Name: 
// Module Name: risc_addr_mux_tb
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


module risc_addr_mux_tb();
reg         sel;
reg [4:0]   pc_add;
reg [4:0]   op_addr;
wire[4:0]   add_mux;

risc_addr_mux addr_mux_tb(
                          .sel(sel),
                          .pc_add(pc_add),
                          .op_addr(op_addr),
                          .add_mux(add_mux));

initial begin
//case 1: sel =1
    sel = 1'b1;
    pc_add = 5'b00011;
    op_addr =5'b10000;

    #10;
    $display("sel = 1'b1; pc_add = 5'b00011; op_addr = 5'b10000; expected = 5'b00011, add_mux = %b, status = %s",add_mux,(add_mux ==5'b00011)?"PASS":"FAIL");

    sel = 1'b0;
    pc_add = 5'b00011;
    op_addr =5'b10000;

    #10;
    $display("sel = 1'b1; pc_add = 5'b00011; op_addr = 5'b10000; expected = 5'b10000, add_mux = %b, status = %s",add_mux,(add_mux ==5'b10000)?"PASS":"FAIL");

    $finish;
end


endmodule
