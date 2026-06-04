`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2026 03:43:02 PM
// Design Name: 
// Module Name: risc_controller_tb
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


module risc_controller_tb();

// Inputs
reg        clk;
reg        rst;
reg [2:0]  op_code;
reg        is_zero;

// Outputs
wire       sel;
wire       rd;
wire       wr;
wire       data_e;
wire       ld_ir;
wire       ld_ac;
wire       ld_pc;
wire       inc_pc;

risc_controller ctrl_tb(
    .clk     (clk),
    .rst     (rst),
    .op_code (op_code),
    .is_zero (is_zero),
    .sel     (sel),
    .rd      (rd),
    .wr      (wr),
    .data_e  (data_e),
    .ld_ir   (ld_ir),
    .ld_ac   (ld_ac),
    .ld_pc   (ld_pc),
    .inc_pc  (inc_pc)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    rst     = 1;
    op_code = 3'b000;
    is_zero = 1;
    #20;
    rst =0;
    #800;
    $finish;
end
endmodule
