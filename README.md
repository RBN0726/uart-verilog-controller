# UART Communication Controller (Verilog)

## Overview
This project implements a UART (Universal Asynchronous Receiver Transmitter)
communication controller in Verilog HDL. The design includes both
transmitter and receiver modules along with a baud rate generator.

The system was simulated using Icarus Verilog and waveform verification
was performed using Surfer waveform viewer.

## Architecture

Modules implemented:

- baud_generator.v → Generates UART baud clock
- uart_tx.v → Serial data transmitter
- uart_rx.v → Serial data receiver
- uart_top.v → Integrates TX and RX modules
- uart_tb.v → Testbench for verification

## System Block Diagram

+---------------------+
      |  Baud Generator     |
      +----------+----------+
                 |
        +--------v-------+
        |   UART TX      |
        +--------+-------+
                 |
             Serial Line
                 |
        +--------v-------+
        |   UART RX      |
        +--------+-------+
                 |
             Output Data

##Simulation Flow 
1.Compile Verilog Modules
2. Run simulation
3. View waveform

## Example Waveform

Simulation waveform confirming UART transmission.

## Applications

- FPGA communication interfaces
- Embedded systems
- Sensor data transmission
- Microcontroller communication

## Author

Rajat Nair  
B.Tech Electronics and Instrumentation  
VIT Vellore
