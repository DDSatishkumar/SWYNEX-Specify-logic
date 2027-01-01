`timescale 1ns/1ns
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire out;
    integer pass, fail, i;
    reg [7:0] tens, ones;  // ASCII digits for the case id

    digital_controller dut (.reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .out(out));

    task check(input [8*8:1] id, input [3:0] in, input expected);
        begin
            {reset, enable, input_a, input_b} = in;
            #10;
            if (out === expected) pass = pass + 1;
            else fail = fail + 1;
            $display("%0s | %b %b %b %b | expected=%b observed=%b | %0s",
                id, reset, enable, input_a, input_b, expected, out,
                (out === expected) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_digital_controller);
        pass = 0; fail = 0;
        $display("case | rst en a b | result");

        // 16 supplied cases T01..T16 (binary order; only T08 expects 1)
        for (i = 0; i < 16; i = i + 1) begin
            tens = 48 + (i+1)/10;
            ones = 48 + (i+1)%10;
            check({"T", tens, ones}, i[3:0], (i == 7));
        end

        // Synthetic edge cases (not part of the supplied data)
        check("MISSING", 4'b011x, 1'bx);  // input_b not driven
        check("INVALID", 4'b01z1, 1'bx);  // input_a floating: breaks 0/1 rule

        $display("TOTAL PASS=%0d FAIL=%0d", pass, fail);
        $finish;
    end
endmodule
