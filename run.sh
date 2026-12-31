#!/bin/bash
set -e

# Use Verilator to compile and generate simulation files
verilator --binary -j 0 -Wall \
    counter.v alu.v mux.v mini_soc.v mini_soc_tb.v \
    --top mini_soc_tb --timing --CFLAGS "-std=c++20" --trace

# Run the generated simulation binary (produces dump.vcd)
./obj_dir/Vmini_soc_tb

# Open waveforms in GTKWave
gtkwave dump.vcd &
