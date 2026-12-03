`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:47:18 AM
// Design Name: 
// Module Name: morse_decoder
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



module morse_decoder(
    input wire clk,
    input wire reset,
    input wire valid,
    input wire [4:0] morse_code,
    input wire [2:0] morse_length,

    output reg [7:0] letter,
    output reg letter_valid
);

    always @(posedge clk) begin

        if (reset) begin
            letter <= " ";
            letter_valid <= 0;
        end

        else begin
            letter_valid <= 0;

            if (valid) begin
                letter_valid <= 1;

                case ({morse_length, morse_code})

                    // 1-symbol Morse codes
                    {3'd1, 5'b00000}: letter <= "E";
                    {3'd1, 5'b00001}: letter <= "T";

                    // 2-symbol Morse codes
                    {3'd2, 5'b00000}: letter <= "I";
                    {3'd2, 5'b00001}: letter <= "A";
                    {3'd2, 5'b00010}: letter <= "N";
                    {3'd2, 5'b00011}: letter <= "M";

                    // 3-symbol Morse codes
                    {3'd3, 5'b00000}: letter <= "S";
                    {3'd3, 5'b00001}: letter <= "U";
                    {3'd3, 5'b00010}: letter <= "R";
                    {3'd3, 5'b00011}: letter <= "W";
                    {3'd3, 5'b00100}: letter <= "D";
                    {3'd3, 5'b00101}: letter <= "K";
                    {3'd3, 5'b00110}: letter <= "G";
                    {3'd3, 5'b00111}: letter <= "O";

                    // 4-symbol Morse codes
                    {3'd4, 5'b00000}: letter <= "H";
                    {3'd4, 5'b00001}: letter <= "V";
                    {3'd4, 5'b00010}: letter <= "F";
                    {3'd4, 5'b00011}: letter <= "L";
                    {3'd4, 5'b00100}: letter <= "P";
                    {3'd4, 5'b00101}: letter <= "J";
                    {3'd4, 5'b00110}: letter <= "B";
                    {3'd4, 5'b00111}: letter <= "X";
                    {3'd4, 5'b01000}: letter <= "C";
                    {3'd4, 5'b01001}: letter <= "Y";
                    {3'd4, 5'b01010}: letter <= "Z";
                    {3'd4, 5'b01011}: letter <= "Q";

                    default: letter <= "?";

                endcase
            end
        end
    end

endmodule

