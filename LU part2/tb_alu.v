`timescale 1ns/1ps

// Fields of IR
`define oper_type IR[31:27]
`define rdst IR[26:22]
`define rsrc1 IR[21:17]
`define imm_mode IR[16]
`define rsrc2 IR[15:11]
`define isrc IR[15:0]

// Arithmetic operation
`define movsgpr 5'b00000
`define mov 5'b00001
`define add 5'b00010
`define sub 5'b00011
`define mul 5'b00100

 // Logical Operations : AND, OR, XNOR, NAND, NOR, and NOT

`define ror 5'b00101
`define rand 5'b00110
`define rxor 5'b00111
`define rxnor 5'b01000
`define rnand 5'b01001
`define rnor 5'b01010
`define rnot 5'b01011

module tb_alu();



reg [31:0] IR; 

// INSTANTIATION
alu dut(.IR(IR));

initial begin 
$dumpfile ("alu.vcd");
$dumpvars(0, tb_alu);
$fsdbDumpvars();
end

initial begin
    // Initialize
    IR = 0;

    // MOV immediate → R1 = 5
    IR = {5'b00001, 5'd1, 5'd0, 1'b1, 16'd5};
    #10;

    // ADD immediate → R2 = R1 + 10
    IR = {5'b00010, 5'd2, 5'd1, 1'b1, 16'd10};
    #10;

    // SUB register → R3 = R2 - R1
    IR = {5'b00011, 5'd3, 5'd2, 1'b0, 5'd1, 11'd0};
    #10;

    // MUL register → R4 = R1 * R2
    IR = {5'b00100, 5'd4, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // OR register → R3 = R1 | R2
    IR = {5'b00101, 5'd3, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // AND register → R4 = R1 & R2
    IR = {5'b00110, 5'd4, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // XOR register → R5 = R1 ^ R2
    IR = {5'b00111, 5'd5, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // XNOR register → R6 = R1 ~^ R2
    IR = {5'b01000, 5'd6, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // NAND register → R7 = ~(R1 & R2)
    IR = {5'b01001, 5'd7, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // NOR register → R8 = ~(R1 | R2)
    IR = {5'b01010, 5'd8, 5'd1, 1'b0, 5'd2, 11'd0};
    #10;

    // NOT register → R9 = ~R1
    IR = {5'b01011, 5'd9, 5'd1, 1'b0, 5'd0, 11'd0};
    #10;


    $finish;
end

endmodule 

