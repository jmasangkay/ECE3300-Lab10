`timescale 1ns / 1ps

module morse_decoder_tb;

    parameter UNIT_CYCLES = 10;

    reg clk = 0;
    reg reset_n = 0;
    reg b = 0;

    wire dot;
    wire dash;
    wire lg;
    wire wg;

    integer errors = 0;
    integer tests = 0;

    integer dots = 0;
    integer dashes = 0;
    integer letter_gaps = 0;
    integer word_gaps = 0;

    morse_decoder #(
        .UNIT_CYCLES(UNIT_CYCLES)
    ) uut (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .dot(dot),
        .dash(dash),
        .lg(lg),
        .wg(wg)
    );

    always #5 clk = ~clk;

    // Count detected signals
    always @(posedge clk) begin
        #1;
        if (reset_n) begin
            if (dot)  dots = dots + 1;
            if (dash) dashes = dashes + 1;
            if (lg)   letter_gaps = letter_gaps + 1;
            if (wg)   word_gaps = word_gaps + 1;
        end
    end

    // Simulate button press or release
    task send;
        input level;
        input integer units;
        begin
            b = level;
            repeat (units * UNIT_CYCLES)
                @(negedge clk);
        end
    endtask

    // Check expected results
    task check;
        input [511:0] name;
        input integer d;
        input integer da;
        input integer l;
        input integer w;
        begin
            tests = tests + 1;

            if (dots == d &&
                dashes == da &&
                letter_gaps == l &&
                word_gaps == w) begin

                $display("PASS: %0s", name);

            end
            else begin
                errors = errors + 1;

                $display("FAIL: %0s", name);
                $display("Actual: %0d %0d %0d %0d",
                    dots, dashes, letter_gaps, word_gaps);
                $display("Expected: %0d %0d %0d %0d",
                    d, da, l, w);
            end
        end
    endtask

    initial begin

        repeat (5) @(negedge clk);
        reset_n = 1;

        // Test 1: Idle
        send(0, 8);
        check("Idle", 0, 0, 0, 0);

        // Test 2: Dot and short gap
        send(1, 1);
        send(0, 1);
        check("Dot detection", 1, 0, 0, 0);

        // Test 3: Dash and letter gap
        send(1, 3);
        send(0, 3);
        check("Dash and letter gap", 1, 1, 1, 0);

        // Test 4: Dot and word gap
        send(1, 2);
        send(0, 7);
        check("Word gap", 2, 1, 2, 1);

        // Test 5: Extended dash and gap
        send(1, 5);
        send(0, 10);
        check("Extended dash and gap", 2, 2, 3, 2);

        // Test 6: Invalid long press
        send(1, 6);
        send(0, 1);
        check("Invalid long press", 2, 2, 3, 2);

        $display("----------------------------");
        $display("Total Tests: %0d", tests);
        $display("Total Errors: %0d", errors);
        $display("----------------------------");

        $finish;
    end

endmodule