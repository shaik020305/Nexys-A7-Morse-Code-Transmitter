# FPGA-Based Morse Code Translator and Scrolling Display System

## Project Overview

This project implements a Morse Code Translator using Verilog HDL on the Digilent Nexys A7-100T FPGA development board.

The system accepts Morse code input through push buttons, decodes the input into English letters, stores the decoded message, and displays the message on the onboard seven-segment display with scrolling functionality.

## Hardware and Software

- FPGA Board: Digilent Nexys A7-100T
- Design Language: Verilog HDL
- FPGA Design Tool: Xilinx Vivado 2024.2
- Clock: 100 MHz

## Push Button Operations

| Input | Function |
|---|---|
| BTNC | Dot |
| BTNR | Dash |
| BTNU | Submit Morse code |
| BTND | Clear message |
| CPU_RESETN | System reset |

## Project Features

- Push-button Morse code input
- Button debouncing
- Morse code decoding
- Message storage
- Multiplexed seven-segment display
- Scrolling message display

## RTL Modules

- button_control.v – Button synchronization and debouncing
- morse_storage.v – Stores Morse code input
- morse_decoder.v – Decodes Morse code into English letters
- message_storage.v – Stores decoded characters
- seven_segment.v – Display and scrolling control
- morse_top.v – Top-level module

## Tools

- Xilinx Vivado 2024.2
- Digilent Nexys A7-100T

## How to Run

1. Open the project in Vivado.
2. Add all Verilog files from RTL.
3. Add the XDC file from Constraints.
4. Set morse_top as the top module.
5. Run synthesis and implementation.
6. Generate the bitstream.
7. Program the FPGA board.

## Author

Shaik020305

## License

For educational purposes.
