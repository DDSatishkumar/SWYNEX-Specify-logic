// Digital controller: output is 1 only when not in reset,
// enabled, and both inputs are 1. reset is active-high.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    assign out = ~reset & enable & input_a & input_b;
endmodule
