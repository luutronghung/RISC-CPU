`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2026 03:04:06 PM
// Design Name: 
// Module Name: risc_top_mem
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

module risc_mem(input clk,
                    input rd,
                    input data_e,
                    input wr,
                    input [7:0] mem_din,
                    input [4:0] add_mux,
                    output reg [7:0] mem_dout);
reg [7:0] mem [0:31];   
integer i;
initial begin
    for(i = 0; i < 32; i= i+1)begin
        mem[i] = 8'b0;
    end
//      mem[0] = 8'b00000000;
//      mem[16]= 8'b00000111;
      
    mem[0] = 8'b10110001;//ac =12
    mem[1] = 8'b10110010;//ac = 13
    mem[2] = 8'b01010011;//ac= 22 
    mem[3] = 8'b11101010; //jump tp mem[10]
    mem[10]= 8'b11010100;//store mem[20] -> mem[20]=22
    mem[11]= 8'b10110100; //LDA mem [20] 
    mem[17]= 8'd12;
    mem[18]= 8'd13;
    mem[19]= 8'd9;
end
                
always@(posedge clk) begin
    if(rd)
        mem_dout <= mem[add_mux];
    else if( wr && data_e)
        mem[add_mux] <= mem_din;        
end
endmodule
