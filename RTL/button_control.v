`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:41:20 AM
// Design Name: 
// Module Name: button_control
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



module button_control(
    input wire clk,
    input wire reset,
    input wire button,
    output reg pulse
);

    reg button_meta;
    reg button_sync;
    reg button_state;
    reg [19:0] count;

    always @(posedge clk) begin

        if (reset) begin
            button_meta  <= 0;
            button_sync  <= 0;
            button_state <= 0;
            count        <= 0;
            pulse        <= 0;
        end

        else begin
            button_meta <= button;
            button_sync <= button_meta;

            pulse <= 0;

            if (button_sync != button_state) begin

                if (count == 999999) begin
                    count <= 0;
                    button_state <= button_sync;

                    if (button_sync)
                        pulse <= 1;
                end

                else begin
                    count <= count + 1'b1;
                end

            end

            else begin
                count <= 0;
            end
        end
    end

endmodule
