`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2026 03:23:20 PM
// Design Name: 
// Module Name: risc_alu_tb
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


module risc_alu_tb();
reg [2:0]   op_code;
reg [7:0]   in_a;
reg [7:0]   in_b;
wire[7:0]   alu_out;
wire        is_zero;

risc_alu alu_tb(.op_code(op_code),
                .in_a(in_a),
                .in_b(in_b),
                .alu_out(alu_out),
                .is_zero(is_zero)
);
initial begin
    in_a = 8'b00000000;
    in_b = 8'b00000000; 
    #10;
    
    
    op_code = 3'b000;
    in_a    = 8'b00000101; 
    in_b    = 8'b00000011; 
    #10;
    $display("HLT: alu_out=%b; expected=00000101; %s",
              alu_out, (alu_out == 8'b00000101) ? "PASS" : "FAIL");

//case 2
    op_code = 3'b001;
    in_a    = 8'b00000101;
    in_b    = 8'b00000011;
    #10;
    $display("SKZ: alu_out=%b; expected=00000101; %s",
              alu_out, (alu_out == 8'b00000101) ? "PASS" : "FAIL");

//case 3
    op_code = 3'b010;
    in_a    = 8'b00000101; 
    in_b    = 8'b00000011; 
    #10;
    $display("ADD: alu_out=%b; expected=00001000; %s",
              alu_out, (alu_out == 8'b00001000) ? "PASS" : "FAIL");

//case 4
    op_code = 3'b011;
    in_a    = 8'b11110000;
    in_b    = 8'b10101010;
    #10;
    $display("AND: alu_out=%b; expected=10100000; %s",
              alu_out, (alu_out == 8'b10100000) ? "PASS" : "FAIL");

//case 5
    op_code = 3'b100;
    in_a    = 8'b11110000;
    in_b    = 8'b10101010;
    #10;
    $display("XOR: alu_out=%b; expected=01011010; %s",
              alu_out, (alu_out == 8'b01011010) ? "PASS" : "FAIL");

//case 5
    op_code = 3'b101;
    in_a    = 8'b00000101;
    in_b    = 8'b00000011;
    #10;
    $display("LDA: alu_out=%b; expected=00000011; %s",
              alu_out, (alu_out == 8'b00000011) ? "PASS" : "FAIL");

//case 7
    op_code = 3'b110;
    in_a    = 8'b00000101;
    in_b    = 8'b00000011;
    #10;
    $display("STO: alu_out=%b; expected=00000101; %s",
              alu_out, (alu_out == 8'b00000101) ? "PASS" : "FAIL");

//case 8
    op_code = 3'b111;
    in_a    = 8'b00000101;
    in_b    = 8'b00000011;
    #10;
    $display("JMP: alu_out=%b; expected=00000101; %s",
              alu_out, (alu_out == 8'b00000101) ? "PASS" : "FAIL");

//case 9
    op_code = 3'b001; // SKZ
    in_a    = 8'b00000000;
    in_b    = 8'b00000011;
    #10;
    $display("is_zero=1: is_zero=%b; expected=1; %s",
              is_zero, (is_zero == 1'b1) ? "PASS" : "FAIL");

// case 10
    in_a = 8'b00000001;
    #10;
    $display("is_zero=0: is_zero=%b; expected=0; %s",
              is_zero, (is_zero == 1'b0) ? "PASS" : "FAIL");

    $finish;
    
end
endmodule
