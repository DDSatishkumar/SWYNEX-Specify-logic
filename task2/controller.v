`timescale 1ns/1ps
// Combinational digital controller.
// y = 1 only when reset=0, enable=1, input_a=1, input_b=1.
module controller (
    input  wire reset,     // active high, has priority
    input  wire enable,    // active high
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = ~reset & enable & input_a & input_b;
endmodule
