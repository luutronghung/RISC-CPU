`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2026 06:48:01 PM
// Design Name: 
// Module Name: risc_top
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


module risc_top(input clk, input rst);

//pc
wire        inc_pc;
wire        ld_pc;
wire [4:0]  pc_add;
//add_mux
wire        sel;
wire [4:0]  add_mux;
wire [4:0]  op_addr;
//mem
wire        rd;
wire        data_e;
wire        wr;
wire [7:0]  mem_dout;
//IR
wire        ld_ir;
wire [7:0]  ir_dout;
//ac
wire        ld_ac;
wire [7:0]  ac_out;

// ALU
wire [2:0]  op_code;
wire        is_zero;
wire [7:0]  alu_out;

assign op_addr = ir_dout[4:0];   
assign op_code = ir_dout[7:5];

risc_pc u_risc_pc(.clk(clk),
                .rst(rst),
                .ld_pc(ld_pc),
                .inc_pc(inc_pc),
                .j_addr(ir_dout[4:0]),
                .pc_add(pc_add));
                
    
       
risc_addr_mux u_risc_addr_mux( .sel(sel),
                     .pc_add(pc_add),
                     .op_addr(op_addr),
                     .add_mux(add_mux));
       
risc_mem u_risc_mem(.clk(clk),
                 .rd(rd),
                 .data_e(data_e),
                 .wr(wr),
                 .mem_din(ac_out),
                 .add_mux(add_mux),
                 .mem_dout(mem_dout));
                 
risc_ir u_risc_ir(.clk(clk),
               .rst(rst),
               .ld_ir(ld_ir),
               .ir_din(mem_dout),
               .ir_dout(ir_dout));
               
risc_ac u_risc_ac(.clk(clk),
               .rst(rst),
               .ld_ac(ld_ac),
               .ac_in(alu_out),
               .ac_out(ac_out));

risc_alu u_risc_alu(.op_code(op_code),
                 .in_a(ac_out),
                 .in_b(mem_dout),
                 .alu_out(alu_out),
                 .is_zero(is_zero));

risc_controller u_risc_controller(.clk(clk),
                         .rst(rst),
                         .op_code(op_code),
                         .is_zero(is_zero),
                         .ld_pc(ld_pc),
                         .inc_pc(inc_pc),
                         .sel(sel),
                         .rd(rd),
                         .wr(wr),
                         .data_e(data_e),
                         .ld_ir(ld_ir),
                         .ld_ac(ld_ac)
                         );                        
endmodule
