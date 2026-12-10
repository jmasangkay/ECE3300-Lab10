`timescale 1ns / 1ps

module morse_decoder_app_tb;

    parameter UNIT_CYCLES = 10;

    reg clk = 0;
    reg reset_n = 0;
    reg b = 0;

    wire [4:0] shift_reg;
    wire [2:0] count;

    integer errors = 0;
    integer tests = 0;

    morse_decoder_app #(
        .UNIT_CYCLES(UNIT_CYCLES)
    ) uut (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .shift_reg(shift_reg),
        .count(count)
    );

    always #5 clk = ~clk;

    // Send a Morse code symbol
    task send_symbol;
        input integer units;
        begin
            b = 1;

            repeat (units * UNIT_CYCLES)
                @(negedge clk);

            b = 0;

            repeat (2)
                @(negedge clk);
        end
    endtask

    // Check shift register and counter
    task check;
        input [511:0] name;
        input [4:0] expected_shift;
        input [2:0] expected_count;
        begin
            tests = tests + 1;

            if (shift_reg === expected_shift &&
                count === expected_count) begin

                $display("PASS: %0s", name);

            end
            else begin
                errors = errors + 1;

                $display("FAIL: %0s", name);
                $display("Shift: %b Expected: %b",
                    shift_reg, expected_shift);
                $display("Count: %d Expected: %d",
                    count, expected_count);
            end
        end
    endtask

    initial begin

        // Reset
        repeat (5) @(negedge clk);
        reset_n = 1;

        check("Initial reset", 5'b00000, 3'd0);

        // Symbol 1: Dot
        send_symbol(1);
        check("First dot", 5'b00000, 3'd1);
        repeat (8) @(negedge clk);

        // Symbol 2: Dash
        send_symbol(3);
        check("First dash", 5'b00001, 3'd2);
        repeat (8) @(negedge clk);

        // Symbol 3: Dash
        send_symbol(3);
        check("Second dash", 5'b00011, 3'd3);
        repeat (8) @(negedge clk);

        // Symbol 4: Dot
        send_symbol(1);
        check("Second dot", 5'b00110, 3'd4);
        repeat (8) @(negedge clk);

        // Symbol 5: Dash
        send_symbol(3);
        check("Fifth symbol", 5'b01101, 3'd5);

        // Automatic counter reset
        @(negedge clk);
        check("Automatic reset", 5'b01101, 3'd0);

        // Verify letter and word gaps
        repeat (80) @(negedge clk);
        check("Gap verification", 5'b01101, 3'd0);

        // Start counting again
        send_symbol(1);
        check("Restart counter", 5'b11010, 3'd1);

        // Manual reset
        reset_n = 0;
        repeat (2) @(negedge clk);
        check("Manual reset", 5'b00000, 3'd0);

        $display("----------------------------");
        $display("Total Tests: %0d", tests);
        $display("Total Errors: %0d", errors);
        $display("----------------------------");

        $finish;
    end

endmodule