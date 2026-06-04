`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/26/2026 01:12:43 PM
// Design Name: 
// Module Name: risc_top_pc_tb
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


module risc_pc_tb();
reg clk;
reg rst;
reg ld_pc;
reg inc_pc;
reg [4:0] j_addr;

wire [4:0] pc_add;

risc_pc pc_tb(.clk(clk),
                  .rst(rst),
                  .ld_pc(ld_pc),
                  .inc_pc(inc_pc),
                  .j_addr(j_addr),
                  .pc_add(pc_add)
                  );
initial clk = 0;
always #5 clk = ~clk;
initial begin
    rst =1;
    ld_pc = 0;
    inc_pc = 0;
    j_addr = 5'b00000;
    #20;
    
    rst = 1; 
    @(posedge clk);#1;
    $display("pc_add = %b; expected = 5'b00000, status = %s",pc_add, (pc_add == 5'b00000)?"PASS":"FAIL");
    
    rst = 0;
    inc_pc = 1'b1;
    @(posedge clk);#1;
    $display("pc_add = %b; expected = 5'b00001, status = %s",pc_add, (pc_add == 5'b00001)?"PASS":"FAIL");
    
    inc_pc = 1'b0;
    ld_pc = 1'b1;
    j_addr = 5'b00101;
    @(posedge clk);#1;
    $display("pc_add = %b; expected = 5'b00101, status = %s",pc_add, (pc_add == 5'b00101)?"PASS":"FAIL");
    
    ld_pc  = 1'b0;
    @(posedge clk); #1;
    $display("pc_add = %b; expected = 5'b00101, status = %s",
          pc_add, (pc_add == 5'b00101) ? "PASS" : "FAIL");
    #20;
    $finish;
end
endmodule
