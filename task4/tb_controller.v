`timescale 1ns/1ns
module tb_controller;
  reg reset, enable, input_a, input_b;
  wire out;
  integer i, errors;
  reg [3:0] v;

  controller dut(.reset(reset), .enable(enable), .input_a(input_a),
                 .input_b(input_b), .out(out));

  task check(input [8*8:1] id, input exp);
    begin
      #10;
      if (out !== exp) errors = errors + 1;
      $display("%0s t=%0t reset=%b en=%b a=%b b=%b exp=%b obs=%b %s",
        id, $time, reset, enable, input_a, input_b, exp, out,
        (out === exp) ? "PASS" : "FAIL");
    end
  endtask

  initial begin
    $dumpfile("dump.vcd"); $dumpvars(0, tb_controller);
    errors = 0;
    // 16 supplied vectors: {reset,enable,a,b} = 0..15
    for (i = 0; i < 16; i = i + 1) begin
      v = i; {reset, enable, input_a, input_b} = v;
      $write("case %0d: ", i + 1);
      check("DATA", i == 7);   // only supplied row T08 expects 1
    end
    // Validation cases (synthetic)
    {reset,enable,input_a,input_b} = 4'b0111; check("V-T01", 1'b1);
    {reset,enable,input_a,input_b} = 4'b01x1; check("V-T02", 1'bx);
    {reset,enable,input_a,input_b} = 4'b1111; check("V-T03", 1'b0);
    $display("Errors = %0d", errors);
    $finish;
  end
endmodule
