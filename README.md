# ECE 3300 - Lab 10: Morse Decoder

## Overview

This lab focuses on designing and implementing a Morse code decoder using Verilog and the Nexys A7-100T FPGA board.

## Part 1 - Morse Decoder

The Morse decoder uses a timer and counter to measure the duration of an input signal. Each unit of time represents 50 ms.

### Output Signals

| Signal | Description |
|---|---|
| dot | Detects a short press |
| dash | Detects a long press |
| lg | Detects a letter gap |
| wg | Detects a word gap |

### Block Diagram

![Morse Decoder Block Diagram](./Diagrams/lab10-block-diagram.png)

### Simulation Results

**Testbench: morse_decoder_tb.v**

![Simulation 1](./Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165029.png)

![Simulation 2](./Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165041.png)

Part 1 does not require FPGA implementation.

---

## Part 2 - Morse Decoder Application

The Morse decoder is connected to a 5-bit shift register and a 3-bit counter. An XOR gate enables the shift register and counter whenever a dot or dash is detected.

- A dot is stored as 0.
- A dash is stored as 1.
- The shift register stores the five most recent symbols.
- The counter automatically resets after five symbols.

### Block Diagram

![Morse Decoder Application Diagram](./Diagrams/lab10%20-%20decoder-application-diagram.png)

### Simulation Results

**Testbench: morse_decoder_app_tb.v**

![Simulation 3](./Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165407.png)

![Simulation 4](./Simulation/Simulation_Lab%2010/Screenshot%202026-12-09%20165417.png)

---

## FPGA Implementation

The Morse decoder application was implemented and tested on the Nexys A7-100T FPGA board.

### Board Controls

| Component | Function |
|---|---|
| BTNC | Enter dots and dashes |
| BTND | Reset the system |
| AN0-AN4 | Display shift register |
| AN5-AN6 | Unused |
| AN7 | Display counter |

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

---

## Verilog Files

| File | Description |
|---|---|
| morse_decoder.v | Morse decoder design |
| morse_decoder_tb.v | Part 1 testbench |
| morse_decoder_app.v | Shift register and counter design |
| morse_decoder_app_tb.v | Part 2 testbench |
| morse_decoder_top.v | FPGA top module |
| XDC Constraints | FPGA pin assignments |

## Tools Used

- Vivado 2022.2
- Verilog HDL
- Nexys A7-100T FPGA
- GitHub

## Conclusion

The Morse decoder was successfully designed, simulated, and implemented on the FPGA. The system detects dots and dashes, stores the symbols in a shift register, and displays the symbol count using the seven-segment display.
