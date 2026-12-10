`timescale 1ns / 1ps

module morse_decoder_app #(
    parameter UNIT_CYCLES = 5_000_000
)(
    input wire clk,
    input wire reset_n,
    input wire b,
    
    output reg [4:0] shift_reg,
    output reg [2:0] count
);

    wire dot;
    wire dash;
    wire lg;
    wire wg;
    wire shift_en;

    // Morse Decoder
    morse_decoder #(
        .UNIT_CYCLES(UNIT_CYCLES)
    ) decoder (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .dot(dot),
        .dash(dash),
        .lg(lg),
        .wg(wg)
    );

    // XOR gate
    assign shift_en = dot ^ dash;

    // 5-bit shift register
    always @(posedge clk) begin
        if (!reset_n)
            shift_reg <= 5'b00000;
        else if (shift_en)
            shift_reg <= {shift_reg[3:0], dash};
    end

    // 3-bit counter
    always @(posedge clk) begin
        if (!reset_n)
            count <= 3'b000;
        else if (count == 3'd5)
            count <= 3'b000;
        else if (shift_en)
            count <= count + 1'b1;
    end

endmodule