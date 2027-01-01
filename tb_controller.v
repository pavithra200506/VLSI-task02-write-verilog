// tb_controller.v : self-checking testbench. Prints PASS/FAIL per test.
`timescale 1ns/1ps
module tb_controller;
    reg clk = 0, reset, enable, input_a, input_b;
    wire y;
    reg [4:0] vec [0:15];
    integer i, fails = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));
    always #5 clk = ~clk;

    task apply(input r, input e, input a, input b);
        begin
            reset = r; enable = e; input_a = a; input_b = b;
            @(posedge clk); #1;      // y is valid just after the rising edge
        end
    endtask

    initial begin
        $readmemb("vectors.mem", vec);
        // Part 1: all 16 practice-data cases
        for (i = 0; i < 16; i = i + 1) begin
            apply(vec[i][4], vec[i][3], vec[i][2], vec[i][1]);
            if (y === vec[i][0]) $display("T%02d | reset=%b enable=%b a=%b b=%b | expected %b | observed %b | PASS",
                                          i+1, vec[i][4], vec[i][3], vec[i][2], vec[i][1], vec[i][0], y);
            else begin fails = fails + 1;
                $display("T%02d | expected %b | observed %b | FAIL", i+1, vec[i][0], y); end
        end
        // Part 2: extra validation cases (synthetic)
        apply(0,1,1,1);
        $display("V01 | Normal: reset=0 enable=1 a=1 b=1 | expected 1 | observed %b | %s", y, (y===1'b1)?"PASS":"FAIL");
        apply(0,1,1,1'bx);
        $display("V02 | Missing input (synthetic): input_b unknown | expected x | observed %b | %s", y, (y===1'bx)?"PASS":"FAIL");
        apply(0,1'bx,1,1);
        $display("V03 | Constraint violation (synthetic): enable unknown | expected x | observed %b | %s", y, (y===1'bx)?"PASS":"FAIL");
        apply(1,1,1,1);
        $display("V04 | Reset priority: reset=1 enable=1 a=1 b=1 | expected 0 | observed %b | %s", y, (y===1'b0)?"PASS":"FAIL");
        apply(1,1,1,1'bx);
        $display("V05 | Reset hides unknown input: reset=1 b=x | expected 0 | observed %b | %s", y, (y===1'b0)?"PASS":"FAIL");
        $display("Practice-data failures: %0d", fails);
        $finish;
    end
endmodule
