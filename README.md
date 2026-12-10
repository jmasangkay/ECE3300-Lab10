# ECE 3300 - Lab 10: Morse Decoder

## Overview

The purpose of this lab is to design and implement a Morse code decoder using Verilog and the Nexys A7-100T FPGA board. The decoder identifies dots, dashes, letter gaps, and word gaps based on the duration of an input signal.

## Part 1 - Morse Decoder

The Morse decoder uses a timer and counter to measure how long the input signal is asserted or released. The base unit of time is 50 ms.

### Output Signals

| Signal | Description |
|---|---|
| dot | Detects a short press |
| dash | Detects a long press |
| lg | Detects a letter gap |
| wg | Detects a word gap |

### Block Diagram
[[![Morse Decoder Block Diagram](lab10-block-diagram.png)](https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Diagrams/lab10%20-%20decoder-application-diagram.png)


### Simulation Results

The testbench verifies dot detection, dash detection, letter gaps, word gaps, and invalid button presses.

[![Part 1 Simulation](lab10-part1-simulation.png)](https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165029.png)
[![Part 1 Simulation](lab10-part1-simulation.png)](https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165041.png)
## Part 2 - Morse Decoder Application

The Morse decoder is connected to a 5-bit shift register and a 3-bit counter. An XOR gate generates the enable signal whenever a dot or dash is detected.

- A dot is stored as 0.
- A dash is stored as 1.
- The shift register stores the five most recent symbols.
- The counter tracks the number of symbols entered.
- The counter automatically resets after five symbols.

### Application Block Diagram

[![Morse Decoder Application](lab10-decoder-application-diagram.png)(https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Diagrams/lab10%20-%20decoder-application-diagram.png) ]

### Simulation Results

The testbench verifies the shift register, counter, automatic reset, and manual reset functionality.

[![Part 2 Simulation](lab10-part2-simulation.png)](https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165407.png)
[![Part 2 Simulation](lab10-part2-simulation.png)](https://github.com/jmasangkay/ECE3300-Lab10/blob/main/Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165417.png)

## FPGA Implementation

The design was implemented and tested on the Nexys A7-100T FPGA board.

### Board Controls

| Component | Function |
|---|---|
| BTNC | Enter dots and dashes |
| BTND | Reset the system |
| AN0-AN4 | Display the shift register |
| AN5-AN6 | Unused |
| AN7 | Display the counter |

### FPGA Testing

| Input | Counter | Shift Register |
|---|---|---|
| Reset | 0 | 00000 |
| Dot | 1 | 00000 |
| Dash | 2 | 00001 |
| Dash | 3 | 00011 |
| Dot | 4 | 00110 |
| Dash | 0 | 01101 |

### FPGA Demonstration Video

[Watch Lab 10 FPGA Demonstration](https://drive.google.com/file/d/1h73cTo2r2B8sbivu9WkVPW1CXURLJVPy/view?usp=drivesdk)

## Verilog Files

| File | Description |
|---|---|
| morse_decoder.v | Morse code timing and detection logic |
| morse_decoder_tb.v | Morse decoder testbench |
| morse_decoder_app.v | Shift register and counter implementation |
| morse_decoder_app_tb.v | Application testbench |
| morse_decoder_top.v | FPGA implementation and seven-segment display |
| XDC constraints file | FPGA pin assignments |

## Tools Used

- Vivado 2022.2
- Verilog HDL
- Nexys A7-100T FPGA
- Vivado Behavioral Simulation
- GitHub

## Conclusion

The Morse decoder was successfully designed, simulated, and implemented on the FPGA. The physical board correctly detected dots and dashes, stored the symbols in a shift register, and displayed the symbol count. This lab demonstrated the use of timers, counters, shift registers, XOR logic, and seven-segment displays in digital system design.
