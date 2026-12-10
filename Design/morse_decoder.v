`timescale 1ns / 1ps

module morse_decoder #(
    parameter UNIT_CYCLES = 5_000_000
)(
    input wire clk,
    input wire reset_n,
    input wire b,
    output reg dot,
    output reg dash,
    output reg lg,
    output reg wg
);

    reg b_prev;
    reg started;
    reg [31:0] count;

    always @(posedge clk) begin
        if (!reset_n) begin
            b_prev <= 0;
            started <= 0;
            count <= 0;
            dot <= 0;
            dash <= 0;
            lg <= 0;
            wg <= 0;
        end
        else begin
            b_prev <= b;

            dot <= 0;
            dash <= 0;
            lg <= 0;
            wg <= 0;

            // Button pressed
            if (b && !b_prev) begin
                count <= 1;
                started <= 1;
            end

            // Button held
            else if (b && b_prev) begin
                if (count < 7 * UNIT_CYCLES)
                    count <= count + 1;
            end

            // Button released
            else if (!b && b_prev) begin
                if (count < 3 * UNIT_CYCLES)
                    dot <= 1;
                else if (count < 6 * UNIT_CYCLES)
                    dash <= 1;

                count <= 1;
            end

            // Detect gaps
            else if (!b && started) begin
                if (count < 7 * UNIT_CYCLES)
                    count <= count + 1;

                if (count == 3 * UNIT_CYCLES - 1)
                    lg <= 1;

                if (count == 7 * UNIT_CYCLES - 1)
                    wg <= 1;
            end
        end
    end

endmodule