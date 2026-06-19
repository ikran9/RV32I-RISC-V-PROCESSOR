`timescale 1ns / 1ps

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

module alu(

input [31:0] IR); ////// instruction register <--ir[31:27]--><--ir[26:22]--><--ir[21:17]--><--ir[16]--><--ir[15:11]--><--ir[10:0]-->

reg [15:0] GPR [31:0] ; ///////general purpose register gpr[0] ....... gpr[31]



reg [15:0] SGPR ; ///// msb of multiplication --> special register

reg [31:0] mul_res;

integer i;

initial begin
    for (i = 0; i < 32; i = i + 1)
        GPR[i] = 0;

    SGPR = 0;
    mul_res = 0;
end

always@(*)
begin
case(`oper_type)
///////////////////////////////
`movsgpr: begin

GPR[`rdst] = SGPR;

end

/////////////////////////////////
`mov : begin
if(`imm_mode)
GPR[`rdst] = `isrc;
else
GPR[`rdst] = GPR[`rsrc1];
end

////////////////////////////////////////////////////

`add : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] + `isrc;
else
GPR[`rdst] = GPR[`rsrc1] + GPR[`rsrc2];
end

/////////////////////////////////////////////////////////

`sub : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] - `isrc;
else
GPR[`rdst] = GPR[`rsrc1] - GPR[`rsrc2];
end

/////////////////////////////////////////////////////////////

`mul : begin
if(`imm_mode)
mul_res = GPR[`rsrc1] * `isrc;
else
mul_res = GPR[`rsrc1] * GPR[`rsrc2];

GPR[`rdst] = mul_res[15:0];
SGPR = mul_res[31:16];
end

///////////////////////////////////////////////////////////// bitwise or

`ror : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] | `isrc;
else
GPR[`rdst] = GPR[`rsrc1] | GPR[`rsrc2];
end

////////////////////////////////////////////////////////////bitwise and

`rand : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] & `isrc;
else
GPR[`rdst] = GPR[`rsrc1] & GPR[`rsrc2];
end

//////////////////////////////////////////////////////////// bitwise xor

`rxor : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] ^ `isrc;
else
GPR[`rdst] = GPR[`rsrc1] ^ GPR[`rsrc2];
end

//////////////////////////////////////////////////////////// bitwise xnor

`rxnor : begin
if(`imm_mode)
GPR[`rdst] = GPR[`rsrc1] ~^ `isrc;
else
GPR[`rdst] = GPR[`rsrc1] ~^ GPR[`rsrc2];
end

//////////////////////////////////////////////////////////// bitwisw nand

`rnand : begin
if(`imm_mode)
GPR[`rdst] = ~(GPR[`rsrc1] & `isrc);
else
GPR[`rdst] = ~(GPR[`rsrc1] & GPR[`rsrc2]);
end

////////////////////////////////////////////////////////////bitwise nor

`rnor : begin
if(`imm_mode)
GPR[`rdst] = ~(GPR[`rsrc1] | `isrc);
else
GPR[`rdst] = ~(GPR[`rsrc1] | GPR[`rsrc2]);
end

////////////////////////////////////////////////////////////not

`rnot : begin
if(`imm_mode)
GPR[`rdst] = ~(`isrc);
else
GPR[`rdst] = ~(GPR[`rsrc1]);
end

////////////////////////////////////////////////////////////

endcase
end
endmodule

////////////////////////////////////////////////////////////////////////////
