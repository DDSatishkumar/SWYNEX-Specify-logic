module controller(input reset, enable, a, b, output y);
  assign y = ~reset & enable & a & b;
endmodule

module tb;
  reg reset, enable, a, b;
  wire y;
  integer i, errors = 0;
  controller dut(reset, enable, a, b, y);
  initial begin
    for (i = 0; i < 16; i = i + 1) begin
      {reset, enable, a, b} = i; #1;
      $display("row T%0d in=%b y=%b", i+1, {reset,enable,a,b}, y);
      if (y !== (i == 7)) errors = errors + 1;
    end
    $display("errors=%0d", errors);
    {reset, enable, a, b} = 4'b011x; #1;
    $display("MISSING b: y=%b", y);
    {reset, enable, a, b} = 4'b1111; #1;
    $display("BAD ROW claims y=1: y=%b mismatch=%b", y, y !== 1'b1);
  end
endmodule
