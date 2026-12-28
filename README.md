
# Parameterized UART Transmitter

## Project Overview
A parameterized UART (Universal Asynchronous Receiver Transmitter) transmitter designed using Verilog HDL.

The project implements serial data transmission with configurable clock frequency and baud rate.

## Features
- Parameterized clock frequency
- Configurable baud rate
- 8-bit serial data transmission
- Start and stop bit generation
- TX Busy status indication
- TX Done completion signal
- Asynchronous active-high reset

## Design Parameters
| Parameter | Value |
|---|---|
| Clock Frequency | 1 MHz |
| Baud Rate | 100000 |
| Data Width | 8 bits |
| Clock Cycles per Bit | 10 |

## Project Structure

```text
Parameterized_UART_SPI_Controller/
|
|-- rtl/
|   |-- uart_tx.v
|
|-- testbench/
|   |-- uart_tx_tb.v
|
|-- simulation/
|   |-- uart_tx.vcd
|
|-- README.md
```

## Simulation Tools
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Verification Results

The following tests were performed:

1. Start bit verification
2. Eight data-bit verification
3. Stop bit verification
4. Multiple-byte transmission (A5, 3C, F0)
5. Reset functionality verification

### Test Results

All implemented test cases passed successfully.

## How to Run

Compile:

```bash
iverilog -g2012 -o uart_tx_tb.out rtl/uart_tx.v testbench/uart_tx_tb.v
```

Run:

```bash
vvp uart_tx_tb.out
```

View waveform:

```bash
gtkwave simulation/uart_tx.vcd
```

## Author
Jemima V
