`timescale 1ns/1ns
// Simulated digital controller: output = 1 only when not in reset,
// enabled, and both inputs are 1. Reset has priority.
module controller(input wire reset, enable, input_a, input_b,
                  output wire out);
  assign out = ~reset & enable & input_a & input_b;
endmodule
