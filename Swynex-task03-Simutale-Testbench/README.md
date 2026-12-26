# Swynex VLSI Design Internship — Task 3: Simulate Testbench

## Overview
This project builds on the combinational `digital_controller` module from Task 2 to run a self-checking testbench simulation and compare expected versus observed outputs against the supplied synthetic dataset (`practice-data.csv`).

## Tools & Environment
- **Platform:** EDA Playground
- **Simulator:** Icarus Verilog 12.0 (`-Wall -g2012`)
- **Waveform Viewer:** EPWave (`dump.vcd`)
- **Simulation Link:** https://www.edaplayground.com/x/jyis

## Files Included
- `digital_controller.v` — Combinational digital controller DUT (`out = (~reset) & enable & input_a & input_b`)
- `tb_simulate_controller.v` — Testbench applying all 16 cases (`T01`–`T16`) and the synthetic unknown/missing input test (`SYN_MISSING`)
- `practice-data.csv` — Supplied synthetic practice dataset (16 records, 6 fields)
- `data-dictionary.csv` — Field definitions and notes
- `validation-template.csv` — Completed validation record (`T01`–`T03`)
- `task3_console.png` — Screenshot of the simulation log showing `MATCH` for all 16 cases and `X_PROPAGATED` for `SYN_MISSING`
- `task3_waveform.png` — Screenshot of the EPWave waveform traces

## Results Summary
- **All 16 dataset cases (`T01`–`T16`):** `MATCH` between expected CSV output and observed DUT output (including `T08`: `0 1 1 1 -> 1` and `T12`: `1 0 1 1 -> 0`).
- **Missing/unknown input (`SYN_MISSING`):** Driving `4'b01x1` propagates `x` to the output (`X_PROPAGATED`) instead of silently filling `0`.

## Assumptions & Limitations
- **Synthetic data only:** All inputs and expected values come from the fictional `practice-data.csv` dataset (not real client/hardware data).
- **Combinational logic:** No clock signal is included in the dataset, so timing is purely combinational with `#1` ns steps between test vectors.
- **T12 alignment:** In Task 3's `practice-data.csv`, `T12` (`reset=1, enable=0, input_a=1, input_b=1`) has `expected_output = 0`, which matches the active-high reset logic directly.
-