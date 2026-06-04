`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2026 12:47:06 PM
// Design Name: 
// Module Name: risc_mem_tb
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


module risc_mem_tb();
reg         clk;
reg         rd;
reg         data_e;
reg         wr;
reg [7:0]   mem_din;
reg [5:0]   add_mux;

wire[7:0]   mem_dout;


risc_mem risc_mem_tb(.clk(clk),
                     .rd(rd),
                     .data_e(data_e),
                     .wr(wr),
                     .mem_din(mem_din),
                     .add_mux(add_mux),
                     .mem_dout(mem_dout));
initial clk = 0;
always #5 clk =~clk;

initial begin
//initialize
    rd = 1'b0;
    data_e = 1'b0;
    wr = 1'b0;
    mem_din = 8'b00000000;
    add_mux = 5'b00000;
    #10;

//case 1: rd = 1;
    rd = 1'b1;
    @(posedge clk);#1;
    $display("mem_dout = %b; expected = 8'b00000000; status = %s",mem_dout,(mem_dout== 8'b00000000)?"PASS":"FAIL");

//case 2: read address [16]: 00000111
    add_mux = 5'b10000;
    @(posedge clk); #1;
    $display("mem_dout = %b; expected = 8'b00000111; status = %s",mem_dout,(mem_dout== 8'b00000111)?"PASS":"FAIL");
    #10;
    
//case 3: write 00001111 to mem 10010;
    rd = 1'b0;
    wr = 1'b1;
    data_e = 1'b1;
    mem_din = 8'b00001111;
    add_mux = 5'b10010; 
    @(posedge clk); #1;
    $display("mem_din=%b",mem_din);
    
    rd = 1'b1;
    data_e = 1'b0;
    wr =1'b0;
    add_mux = 5'b10010;
    @(posedge clk); #1;
    $display("mem_dout = %b; expected = 8'b00001111; status = %s",mem_dout,(mem_dout== 8'b00001111)?"PASS":"FAIL");
    #10;
    $finish;
end
endmodule
