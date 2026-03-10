# UART Communication Controller (Verilog)

## Overview

This project implements a **UART (Universal Asynchronous Receiver Transmitter) controller** in Verilog HDL.  
The design supports serial communication with configurable baud rate generation and includes both **transmitter and receiver modules**.

The system was verified using **Icarus Verilog simulation**, and waveform analysis was performed using a VCD viewer.

---

## Features

- UART Transmitter
- UART Receiver
- Baud Rate Generator
- Loopback Echo System
- Verilog Testbench for verification
- Waveform simulation using VCD

---

## System Architecture

+---------------------+
           |  Baud Generator     |
           +----------+----------+
                      |
             +--------v--------+
             |   UART TX       |
             +--------+--------+
                      |
                Serial Line
                      |
             +--------v--------+
             |   UART RX       |
             +--------+--------+
                      |
                Output Data
---

## Project Structure

uart-verilog-controller
│
├── rtl
│   ├── baud_generator.v
│   ├── uart_tx.v
│   ├── uart_rx.v
│   └── uart_top.v
│
├── tb
│   └── uart_tb.v
│
├── sim
│   └── uart_wave.vcd
│
├── docs
│   └── images
│       └── uart_waveform.png
│
└── README.md


---

## Simulation Flow

### Compile Design

### Run Simulation

### View Waveform

---

## Example UART Waveform

![UART Waveform](docs/images/uart_waveform.png)

The waveform confirms correct UART frame transmission including:

- Start bit
- 8 data bits
- Stop bit

---

## Applications

UART communication is widely used in:

- Embedded systems
- Microcontroller debugging
- Sensor communication
- FPGA-based data transmission
- Industrial automation systems

---

## Author

**Rajat Nair**  
B.Tech Electronics and Instrumentation  
VIT Vellore

