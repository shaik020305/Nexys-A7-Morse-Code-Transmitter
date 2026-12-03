`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:51:54 AM
// Design Name: 
// Module Name: seven_segment
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module seven_segment(
    input wire clk,
    input wire reset,
    input wire [255:0] message,
    input wire [5:0] message_count,

    output reg [7:0] AN,
    output reg CA, CB, CC, CD,
    output reg CE, CF, CG, DP
);

    reg [25:0] scroll_count;
    reg [5:0] scroll_position;

    reg [19:0] refresh_count;
    reg [2:0] digit;

    reg [7:0] current_letter;
    reg [7:0] segments;

    integer index;

    // Scrolling control
    always @(posedge clk) begin
        if (reset || message_count == 0) begin
            scroll_count <= 0;
            scroll_position <= 0;
        end
        else begin
            if (scroll_count >= 49999999) begin
                scroll_count <= 0;

                if (message_count > 8) begin
                    if (scroll_position < message_count - 8)
                        scroll_position <= scroll_position + 1'b1;
                    else
                        scroll_position <= 0;
                end
                else begin
                    scroll_position <= 0;
                end
            end
            else begin
                scroll_count <= scroll_count + 1'b1;
            end
        end
    end

    // Display refresh control
    always @(posedge clk) begin
        if (reset) begin
            refresh_count <= 0;
            digit <= 0;
        end
        else begin
            refresh_count <= refresh_count + 1'b1;

            if (refresh_count >= 100000) begin
                refresh_count <= 0;
                digit <= digit + 1'b1;
            end
        end
    end

    // Character selection and seven-segment decoding
    always @(*) begin

        index = scroll_position + (7 - digit);

        if (index < message_count)
            current_letter = message[index * 8 +: 8];
        else
            current_letter = " ";

        case (current_letter)

            "A": segments = 8'b10001000;
            "B": segments = 8'b10000011;
            "C": segments = 8'b11000110;
            "D": segments = 8'b10100001;
            "E": segments = 8'b10000110;
            "F": segments = 8'b10001110;
            "G": segments = 8'b10000010;
            "H": segments = 8'b10001001;
            "I": segments = 8'b11111001;
            "J": segments = 8'b11100001;
            "K": segments = 8'b10001001;
            "L": segments = 8'b11000111;
            "M": segments = 8'b10101011;
            "N": segments = 8'b10101011;
            "O": segments = 8'b11000000;
            "P": segments = 8'b10001100;
            "Q": segments = 8'b10011000;
            "R": segments = 8'b10101111;
            "S": segments = 8'b10010010;
            "T": segments = 8'b10000111;
            "U": segments = 8'b11000001;
            "V": segments = 8'b11100011;
            "W": segments = 8'b11100011;
            "X": segments = 8'b10001001;
            "Y": segments = 8'b10010100;
            "Z": segments = 8'b10100100;

            " ": segments = 8'b11111111;

            default: segments = 8'b11111111;

        endcase

        {DP, CG, CF, CE, CD, CC, CB, CA} = segments;

        AN = ~(8'b00000001 << digit);

    end

endmodule
