`timescale 1ns / 1ps

module conditional_flags_tb;

reg [31:0] IR;

// Instantiate the DUT
conditional_flags uut (
    .IR(IR)
);
initial begin
$dumpfile("conditional_flags.vcd");
$dumpvars(0, conditional_flags_tb);
$fsdbDumpvars();
end

initial
begin

// Initialize some registers manually

IR = 0;

// MOV (Register Mode)
// GPR[4] = GPR[1]
IR = {5'b00001, 5'd4, 5'd1, 1'b0, 5'd0, 11'd0};
#10;

// MOV (Immediate Mode)
// GPR[5] = 20
IR = {5'b00001, 5'd5, 5'd0, 1'b1, 16'd20};
#10;

// ADD (Register Mode)
// GPR[6] = GPR[1] + GPR[2]
IR = {5'b00010, 5'd6, 5'd1, 1'b0, 5'd2, 11'd0};
#10;

// ADD (Immediate Mode)
// GPR[7] = GPR[1] + 15
IR = {5'b00010, 5'd7, 5'd1, 1'b1, 16'd15};
#10;

// SUB (Register Mode)
// GPR[8] = GPR[1] - GPR[2]
IR = {5'b00011, 5'd8, 5'd1, 1'b0, 5'd2, 11'd0};
#10;

// MUL (Register Mode)
// GPR[9] = GPR[1] * GPR[2]
IR = {5'b00100, 5'd9, 5'd1, 1'b0, 5'd2, 11'd0};
#10;

// AND (Register Mode)
// GPR[10] = GPR[1] & GPR[3]
IR = {5'b00110, 5'd10, 5'd1, 1'b0, 5'd3, 11'd0};
#10;

// OR (Immediate Mode)
// GPR[11] = GPR[1] | 8
IR = {5'b00101, 5'd11, 5'd1, 1'b1, 16'd8};
#10;

// XOR (Register Mode)
// GPR[12] = GPR[1] ^ GPR[2]
IR = {5'b00111, 5'd12, 5'd1, 1'b0, 5'd2, 11'd0};
#10;

// NOT (Register Mode)
// GPR[13] = ~GPR[1]
IR = {5'b01011, 5'd13, 5'd1, 1'b0, 5'd0, 11'd0};
#10;

$finish;

end

endmodule
