`timescale 1ns / 1ps


module decode(
    input clk,
    input rst,
    input wb_reg_write,
    input [4:0] wb_write_reg_location,
    input [31:0] mem_wb_write_data,
    input [31:0] if_id_instr,
    input [31:0] if_id_npc,
    output [1:0] id_ex_wb,
    output [2:0] id_ex_mem,
    output [3:0] id_ex_execute,
    output [31:0] id_ex_npc,
    output [31:0] id_ex_readdat1,
    output [31:0] id_ex_readdat2,
    output [31:0] id_ex_sign_ext,
    output [4:0] id_ex_instr_bits_25_21,
    output [4:0] id_ex_instr_bits_20_16,
    output [4:0] id_ex_instr_bits_15_11
    );
    
    wire [31:0] sign_ext_internal, readdat1_internal, readdat2_internal;
    wire [1:0] wb_internal;
    wire [2:0] mem_internal;
    wire [3:0] ex_internal;
    
    signExtend sE0(
        .immediate(if_id_instr[15:0]),
        .extended(sign_ext_internal)
        );
    
    regfile rf0(
        .clk(clk),
        .rst(rst),
        .regWrite(wb_reg_write),
        .readReg1(if_id_instr[25:21]),
        .readReg2(if_id_instr[20:16]),
        .writeReg(wb_write_reg_location),
        .writeData(mem_wb_write_data),
        .readData1(readdat1_internal),
        .readData2(readdat2_internal)
        );    
    
    control c0(
        .clk(clk),
        .rst(rst),
        .opcode(if_id_instr[31:26]),
        .wb(wb_internal),
        .mem(mem_internal),
        .ex(ex_internal)
        );
    
    idExLatch iEL0(
        .clk(clk),
        .rst(rst),
        .ctl_wb(wb_internal),
        .ctl_mem(mem_internal),
        .ctl_ex(ex_internal),
        .npc(if_id_npc),
        .readdat1(readdat1_internal),
        .readdat2(readdat2_internal),
        .sign_ext(sign_ext_internal),
        .instr_bits_25_21(if_id_instr[25:21]),
        .instr_bits_20_16(if_id_instr[20:16]),
        .instr_bits_15_11(if_id_instr[15:11]),
        
        .wb_out(id_ex_wb),
        .mem_out(id_ex_mem),
        .ctl_out(id_ex_execute),
        .npc_out(id_ex_npc),
        .readdat1_out(id_ex_readdat1),
        .readdat2_out(id_ex_readdat2),
        .sign_ext_out(id_ex_sign_ext),
        .instr_bits_25_21_out(id_ex_instr_bits_25_21),
        .instr_bits_20_16_out(id_ex_instr_bits_20_16),
        .instr_bits_15_11_out(id_ex_instr_bits_15_11)
        );        
    
endmodule
