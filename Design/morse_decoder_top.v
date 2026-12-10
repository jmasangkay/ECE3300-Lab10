`timescale 1ns / 1ps

module morse_decoder_top(
    input wire clk,
    input wire btnC,
    input wire btnD,
    output reg [7:0] an,
    output reg [6:0] sseg,
    output wire dp
);

    wire reset_n;
    wire [4:0] shift_reg;
    wire [2:0] count;

    reg [18:0] refresh_count;
    wire [2:0] digit_select;
    reg [3:0] digit;

    reg btn_sync1;
    reg btn_sync2;
    reg b;
    reg [18:0] debounce_count;

    assign reset_n = ~btnD;
    assign dp = 1'b1;

    // Button synchronization and debouncing
    always @(posedge clk) begin
        if (!reset_n) begin
            btn_sync1 <= 0;
            btn_sync2 <= 0;
            b <= 0;
            debounce_count <= 0;
        end
        else begin
            btn_sync1 <= btnC;
            btn_sync2 <= btn_sync1;

            if (btn_sync2 == b)
                debounce_count <= 0;
            else if (debounce_count == 499999) begin
                b <= btn_sync2;
                debounce_count <= 0;
            end
            else
                debounce_count <= debounce_count + 1;
        end
    end

    // Morse Decoder Application
    morse_decoder_app app (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .shift_reg(shift_reg),
        .count(count)
    );

    // Seven-segment refresh counter
    always @(posedge clk) begin
        if (!reset_n)
            refresh_count <= 0;
        else
            refresh_count <= refresh_count + 1;
    end

    assign digit_select = refresh_count[18:16];

    // Select display digit
    always @(*) begin
        an = 8'b11111111;
        digit = 4'hF;

        case (digit_select)

            3'd0: begin
                an = 8'b11111110;
                digit = {3'b000, shift_reg[0]};
            end

            3'd1: begin
                an = 8'b11111101;
                digit = {3'b000, shift_reg[1]};
            end

            3'd2: begin
                an = 8'b11111011;
                digit = {3'b000, shift_reg[2]};
            end

            3'd3: begin
                an = 8'b11110111;
                digit = {3'b000, shift_reg[3]};
            end

            3'd4: begin
                an = 8'b11101111;
                digit = {3'b000, shift_reg[4]};
            end

            3'd7: begin
                an = 8'b01111111;
                digit = {1'b0, count};
            end

            default: begin
                an = 8'b11111111;
                digit = 4'hF;
            end

        endcase
    end

    // Seven-segment decoder
    always @(*) begin
        case (digit)
            4'd0: sseg = 7'b1000000;
            4'd1: sseg = 7'b1111001;
            4'd2: sseg = 7'b0100100;
            4'd3: sseg = 7'b0110000;
            4'd4: sseg = 7'b0011001;
            4'd5: sseg = 7'b0010010;
            default: sseg = 7'b1111111;
        endcase
    end

endmodule