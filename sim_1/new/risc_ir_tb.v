`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2026 02:13:50 PM
// Design Name: 
// Module Name: risc_ir_tb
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


module risc_ir_tb();

reg         clk;
reg         rst;
reg         ld_ir;
reg [7:0]   ir_din;
wire[7:0]   ir_dout;

risc_ir ir_tb(.clk(clk),
              .rst(rst),
              .ld_ir(ld_ir),
              .ir_din(ir_din),
              .ir_dout(ir_dout));
              
initial clk = 0;
always #5 clk =~clk;

initial begin
    rst    = 1'b1;
    ld_ir  = 1'b0;
    ir_din = 8'b00000000;
    #20;
  
//case 1  
    rst = 0;
    ld_ir =1'b1;
    ir_din = 8'b00001010;
    @(posedge clk); #1;
    $display("ir_din = %b; expected = 8'b00001010; status = %s",ir_din,(ir_dout == 8'b0000101)?"PASS":"FAIL");
    
// case 2
    ld_ir  = 1'b1;
    ir_din = 8'b10110000;
    @(posedge clk); #1;
    $display("Load LDA : ir_dout = %b; expected = 10110000; %s",
              ir_dout, (ir_dout == 8'b10110000) ? "PASS" : "FAIL");
    $display("opcode   : ir_dout[7:5] = %b | expected = 101 | %s",
              ir_dout[7:5], (ir_dout[7:5] == 3'b101) ? "PASS" : "FAIL");
    $display("operand  : ir_dout[4:0] = %b | expected = 10000 | %s",
              ir_dout[4:0], (ir_dout[4:0] == 5'b10000) ? "PASS" : "FAIL");
    
//case 3:
    
    #10;
    $finish;
end
endmodule
