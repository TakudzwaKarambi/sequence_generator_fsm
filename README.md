# Sequence Generator FSM

This is a Verilog project that implements a finite state machine (FSM) to generate a binary sequence.

## 🔧 Files

- `sequence_generator.v` – Verilog RTL design of the FSM
- `testbench.v` – Testbench to simulate the FSM
- `waveform.vcd` – Output waveform for GTKWave (generated after simulation)
- `run.sh` – Script to compile and simulate (optional)

## 🛠 Tools

- Icarus Verilog (compiler: `iverilog`, runner: `vvp`)
- GTKWave (to visualize waveforms)

## 🚀 Run Instructions

```bash
iverilog -o sequence_gen.vvp sequence_generator.v testbench.v
vvp sequence_gen.vvp
gtkwave waveform.vcd
"#
