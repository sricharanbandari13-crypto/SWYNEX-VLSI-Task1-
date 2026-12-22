`timescale 1ns/1ps

module digital_controller_tb;
    reg clk = 1'b0;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer failures = 0;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    task check_case;
        input [8*40-1:0] label;
        input expected;
        begin
            @(posedge clk);
            #1;
            if (output_y === expected)
                $display("PASS | %0s | expected=%b observed=%b", label, expected, output_y);
            else begin
                $display("FAIL | %0s | expected=%b observed=%b", label, expected, output_y);
                failures = failures + 1;
            end
        end
    endtask

    initial begin
        // Validation 1: normal valid input, matching supplied row T08.
        reset=0; enable=1; input_a=1; input_b=1;
        check_case("Normal input T08", 1'b1);

        // Validation 2: missing/unknown input A; expected fail-safe LOW.
        reset=0; enable=1; input_a=1'bx; input_b=1;
        check_case("Missing input A (X)", 1'b0);

        // Validation 3: invalid/unknown reset value; exact decode defaults LOW.
        reset=1'bx; enable=1; input_a=1; input_b=1;
        check_case("Constraint: reset is X", 1'b0);

        if (failures == 0)
            $display("SUMMARY | 3/3 validation cases passed");
        else
            $display("SUMMARY | %0d validation case(s) failed", failures);

        $finish;
    end
endmodule
