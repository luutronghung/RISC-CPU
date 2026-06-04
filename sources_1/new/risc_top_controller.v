`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/25/2026 12:18:09 PM
// Design Name: 
// Module Name: risc_top_controller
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


module risc_controller(input clk,
                           input rst,
                           input [2:0]op_code,
                           input is_zero,
                           output reg ld_pc,
                           output reg inc_pc,
                           output reg sel,
                           output reg rd,
                           output reg wr,
                           output reg data_e,
                           output reg ld_ir,
                           output reg ld_ac
                           );
       
localparam INST_ADDR  = 3'd0;
localparam INST_FETCH = 3'd1;
localparam INST_LOAD  = 3'd2;
localparam IDLE       = 3'd3;
localparam OP_ADDR    = 3'd4;
localparam OP_FETCH   = 3'd5;
localparam ALU_OP     = 3'd6;
localparam STORE      = 3'd7;

localparam OP_HLT = 3'b000;
localparam OP_SKZ = 3'b001;
localparam OP_ADD = 3'b010;
localparam OP_AND = 3'b011;
localparam OP_XOR = 3'b100;
localparam OP_LDA = 3'b101;
localparam OP_STO = 3'b110;
localparam OP_JMP = 3'b111;

wire alu_op = (op_code == OP_ADD) || 
             (op_code == OP_AND) || 
             (op_code == OP_XOR) || 
             (op_code == OP_LDA);

reg [2:0] state;
reg [2:0] next_state;
always@(posedge clk) begin
    if(rst)
        state <= INST_ADDR;
    else if(op_code == OP_HLT)
        state <= OP_ADDR;
    else
        state <= next_state;    
end

always@(*)begin
    sel        = 1'b0;
    rd         = 1'b0;
    wr         = 1'b0;
    data_e     = 1'b0;
    ld_ir      = 1'b0;
    ld_ac      = 1'b0;
    ld_pc      = 1'b0;
    inc_pc     = 1'b0;
    next_state = INST_ADDR;
    
case(state)
    INST_ADDR: begin
        sel = 1'b1;
        next_state = INST_FETCH;
    end
    
    INST_FETCH: begin
        sel = 1'b1;
        rd =1'b1;
        next_state = INST_LOAD;
    end
    
    INST_LOAD: begin
        sel        = 1'b1;
        rd         = 1'b1;
        ld_ir      = 1'b1;
        next_state = IDLE;    
    end
    
    IDLE: begin
        sel        = 1'b1;
        rd         = 1'b1;
        ld_ir      = 1'b1;
        next_state = OP_ADDR;    
    end
    
    OP_ADDR:begin
       inc_pc = 1;
       next_state = OP_FETCH;
    end
    
    OP_FETCH: begin
        rd = alu_op;
        next_state = ALU_OP;
    end
    
    ALU_OP: begin
        rd = alu_op;
        data_e = (op_code == OP_STO)? 1 : 0;
        ld_pc = (op_code == OP_JMP)? 1 : 0;
        if(op_code == OP_SKZ && is_zero)
            inc_pc = 1;
        next_state = STORE;
    end
    
    STORE: begin
        rd = alu_op;
        ld_ac = alu_op;
        ld_pc = (op_code == OP_JMP) ? 1 : 0;
        wr = (op_code == OP_STO) ? 1 : 0;
        data_e = (op_code == OP_STO) ? 1 :0;
        next_state = INST_ADDR;
    end
    default:begin
        next_state= INST_ADDR;
    end
endcase
end

endmodule
