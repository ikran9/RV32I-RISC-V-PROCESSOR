`timescale 1ns / 1ps

module tb_au;

  // Testbench signals
  reg [31:0] IR;

  // Instantiate DUT 
  au dut (
    .IR(IR)
  );
  initial begin 
  $dumpfile("top.vcd");
  $dumpvars(0, tb_au);
  $fsdbDumpvars();
    end
  // Stimulus 
  initial begin
    // default
    IR = 32'd0;

    // mov r1, #10
    #10 IR = {5'b00001, 5'd1, 5'd0, 1'b1, 16'd10};

    // mov r2, #20
    #10 IR = {5'b00001, 5'd2, 5'd0, 1'b1, 16'd20};

    // add r3 = r1 + r2
    #10 IR = {5'b00010, 5'd3, 5'd1, 1'b0, 5'd2, 11'd0};

    // sub r4 = r2 - r1
    #10 IR = {5'b00011, 5'd4, 5'd2, 1'b0, 5'd1, 11'd0};

    // mul r5 = r1 * r2
    #10 IR = {5'b00100, 5'd5, 5'd1, 1'b0, 5'd2, 11'd0};

    // finish simulation
    #20 $finish;
  end

endmodule
