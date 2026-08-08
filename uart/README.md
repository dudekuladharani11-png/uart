# UART (Universal Asynchronous Receiver/Transmitter) using Verilog

## Overview

This project implements a simple UART Transmitter (TX) and Receiver (RX) in Verilog HDL. The transmitter sends an 8-bit data frame consisting of a start bit, 8 data bits (LSB first), and a stop bit. The receiver reconstructs the transmitted byte.

## Features

- UART Transmitter (TX)
- UART Receiver (RX)
- 8-bit data transfer
- Start bit and stop bit support
- Parameterized clocks-per-bit
- Self-contained testbench
- GTKWave-compatible waveform generation

## Project Files

- `uart_tx.v` – UART transmitter
- `uart_rx.v` – UART receiver
- `uart_tb.v` – Testbench
- `uart.vcd` – Waveform file (generated during simulation)
- `simulation.png` – Waveform screenshot
- `README.md` – Documentation

## Requirements

- Verilog HDL simulator
- Icarus Verilog
- GTKWave (optional)
- ModelSim or Vivado (optional)

## Simulation

Compile:

```bash
iverilog -o uart uart_tx.v uart_rx.v uart_tb.v
```

Run:

```bash
vvp uart
```

Open waveform:

```bash
gtkwave uart.vcd
```

## Expected Behavior

- Reset initializes TX and RX.
- TX sends the byte `0xA5`.
- RX receives the same byte.
- `rx_done` becomes HIGH after successful reception.
- `rx_data` should equal `8'hA5`.

## Applications

- FPGA communication
- Embedded systems
- Microcontroller interfaces
- Serial communication
- Debug interfaces

## Future Improvements

- Configurable baud rate
- Parity bit support
- Multiple stop bits
- FIFO buffers
- UART loopback testing

## License

MIT License

## Author

Your Name