`timescale 1ns / 1ps

module risc_top_tb();
    reg clk;
    reg rst;

    risc_top uut(
        .clk (clk),
        .rst (rst)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
    rst = 1'b1;
    #20;
    rst = 1'b0;
    #500;
    $finish;
    end
 
endmodule
