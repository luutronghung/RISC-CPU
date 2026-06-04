`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/28/2026 09:04:05 AM
// Design Name: 
// Module Name: risc_ac_tb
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


module risc_ac_tb();
reg clk;
reg rst;
reg ld_ac;
reg [7:0] ac_in;
wire[7:0] ac_out;

risc_ac ac_tb(.clk(clk),    
              .rst(rst),
              .ld_ac(ld_ac),
              .ac_in(ac_in),
              .ac_out(ac_out));

initial clk = 1'b0;
always #5 clk = ~clk;
initial begin
    rst   = 1'b1;
    ld_ac = 1'b0;
    ac_in = 8'b00000000;
    #20;
    
    rst   = 1'b1;
    ld_ac = 1'b0;
    @(posedge clk); #1;

    rst   = 1'b0;
    ld_ac = 1'b1;
    ac_in = 8'b00000101; 
    @(posedge clk); #1;
    
    ld_ac = 1'b1;
    ac_in = 8'b00001000; // load 8
    @(posedge clk); #1;
    
    ld_ac = 1'b0;
    ac_in = 8'b11111111; // different value
    @(posedge clk); #1;
    
    rst   = 1'b1;
    ld_ac = 1'b1;
    ac_in = 8'b11111111;
    @(posedge clk); #1;
    
    #20;
    $finish;
end
endmodule
