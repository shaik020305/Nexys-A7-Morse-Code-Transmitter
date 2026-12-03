`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:45:08 AM
// Design Name: 
// Module Name: morse_storage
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



module morse_storage(
    input wire clk,
    input wire reset,
    input wire clear,
    input wire dot,
    input wire dash,
    input wire submit,

    output reg [4:0] morse_code,
    output reg [2:0] morse_length,
    output reg valid
);

    reg submitted;

    always @(posedge clk) begin

        if (reset || clear) begin
            morse_code   <= 0;
            morse_length <= 0;
            valid        <= 0;
            submitted    <= 0;
        end

        else begin
            valid <= 0;

            if (submit && morse_length != 0 && !submitted) begin
                valid     <= 1;
                submitted <= 1;
            end

            else if (dot && morse_length < 5) begin

                if (submitted) begin
                    morse_code   <= 0;
                    morse_length <= 1;
                end

                else begin
                    morse_code <= {morse_code[3:0], 1'b0};
                    morse_length <= morse_length + 1'b1;
                end

                submitted <= 0;
            end

            else if (dash && morse_length < 5) begin

                if (submitted) begin
                    morse_code   <= 1;
                    morse_length <= 1;
                end

                else begin
                    morse_code <= {morse_code[3:0], 1'b1};
                    morse_length <= morse_length + 1'b1;
                end

                submitted <= 0;
            end
        end
    end

endmodule
