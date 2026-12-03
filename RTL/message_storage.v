`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:50:05 AM
// Design Name: 
// Module Name: message_Storage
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



module message_storage(
    input wire clk,
    input wire reset,
    input wire clear,
    input wire letter_valid,
    input wire [7:0] letter,

    output reg [255:0] message,
    output reg [5:0] message_count
);

    always @(posedge clk) begin
        if (reset || clear) begin
            message <= 256'b0;
            message_count <= 0;
        end
        else if (letter_valid && message_count < 32) begin
            message[message_count * 8 +: 8] <= letter;
            message_count <= message_count + 1'b1;
        end
    end

endmodule
