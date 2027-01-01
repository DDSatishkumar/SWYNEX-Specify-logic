`timescale 1ns/1ps
module tb_controller;
    reg reset, enable, input_a, input_b;
    wire y;
    reg exp_y;
    integer i, fout, errors;

    controller dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    task check(input [8*3-1:0] tid, input [8*32-1:0] name,
               input r, input e, input a, input b, input expv);
        begin
            reset = r; enable = e; input_a = a; input_b = b;
            #10;
            $display("%0s expected=%b observed=%b %0s",
                     tid, expv, y, (y === expv) ? "PASS" : "FAIL");
            $fdisplay(fout, "%0s,%0s,%b,%b,%0s,sim log line %0s",
                      tid, name, expv, y,
                      (y === expv) ? "PASS" : "FAIL", tid);
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_controller);

        // 16 practice-data rows; only T08 (index 7) expects 1
        errors = 0;
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i;
            exp_y = (i == 7);
            #10;
            if (y !== exp_y) errors = errors + 1;
            $display("DATA T%02d expected=%b observed=%b %0s",
                     i + 1, exp_y, y, (y === exp_y) ? "PASS" : "FAIL");
        end
        $display("Practice data: 16 rows, %0d failures", errors);

        fout = $fopen("validation-results.csv", "w");
        $fdisplay(fout, "test_id,test_case,expected,observed,pass_fail,evidence");
        check("T01", "Normal input",                 0, 1, 1, 1,    1'b1);
        check("T02", "Missing input (input_b = z)",  0, 1, 1, 1'bz, 1'bx);
        check("T03", "Enable asserted during reset", 1, 1, 1, 1,    1'b0);
        $fclose(fout);
        $finish;
    end
endmodule