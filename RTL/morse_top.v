`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:52:57 AM
// Design Name: 
// Module Name: morse_top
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



module morse_top(
    input wire CLK100MHZ,
    input wire CPU_RESETN,
    input wire BTNC,
    input wire BTNR,
    input wire BTNU,
    input wire BTND,

    output wire [7:0] AN,
    output wire CA,
    output wire CB,
    output wire CC,
    output wire CD,
    output wire CE,
    output wire CF,
    output wire CG,
    output wire DP
);

    wire reset;

    wire dot_pulse;
    wire dash_pulse;
    wire submit_pulse;
    wire clear_pulse;

    wire [4:0] morse_code;
    wire [2:0] morse_length;
    wire valid;

    wire [7:0] letter;
    wire letter_valid;

    wire [255:0] message;
    wire [5:0] message_count;

    assign reset = ~CPU_RESETN;

    // Button control
    button_control b1(
        CLK100MHZ, reset, BTNC, dot_pulse
    );

    button_control b2(
        CLK100MHZ, reset, BTNR, dash_pulse
    );

    button_control b3(
        CLK100MHZ, reset, BTNU, submit_pulse
    );

    button_control b4(
        CLK100MHZ, reset, BTND, clear_pulse
    );

    // Morse code storage
    morse_storage ms(
        .clk(CLK100MHZ),
        .reset(reset),
        .clear(clear_pulse),
        .dot(dot_pulse),
        .dash(dash_pulse),
        .submit(submit_pulse),
        .morse_code(morse_code),
        .morse_length(morse_length),
        .valid(valid)
    );

    // Morse code decoder
    morse_decoder md(
        .clk(CLK100MHZ),
        .reset(reset),
        .valid(valid),
        .morse_code(morse_code),
        .morse_length(morse_length),
        .letter(letter),
        .letter_valid(letter_valid)
    );

    // Message storage
    message_storage msg(
        .clk(CLK100MHZ),
        .reset(reset),
        .clear(clear_pulse),
        .letter_valid(letter_valid),
        .letter(letter),
        .message(message),
        .message_count(message_count)
    );

    // Seven-segment display
    seven_segment ss(
        .clk(CLK100MHZ),
        .reset(reset),
        .message(message),
        .message_count(message_count),
        .AN(AN),
        .CA(CA),
        .CB(CB),
        .CC(CC),
        .CD(CD),
        .CE(CE),
        .CF(CF),
        .CG(CG),
        .DP(DP)
    );

endmodule
