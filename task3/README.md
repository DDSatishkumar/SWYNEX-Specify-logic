# Task 3: Simulate testbench (Digital controller, simulated)

## Files
- design.v: controller (device under test)
- testbench.v: self-checking testbench
- practice-data.csv: supplied input, retyped from the original (synthetic)

## Tool and steps
Icarus Verilog 12.0 on EDA Playground (edaplayground.com), options -Wall -g2012.
Workflow: practice-data.csv -> vectors in testbench.v -> simulation -> log and waveform.

## Result
Run on 2027-01-01: TOTAL PASS=18 FAIL=0 (16 supplied cases, 2 synthetic).
Simulation finished at 180 ns. One warning: design.v has no `timescale line.

## Assumptions
- reset is active-high and overrides everything.
- Logic is combinational (no clock): out = ~reset & enable & input_a & input_b.
  This matches all 16 supplied rows.
- Inputs must be 0 or 1.
- The baseline design was reconstructed from the supplied data.

## Validation cases
| Case | Type | rst en a b | Expected | Observed | Evidence |
|---|---|---|---|---|---|
| T08 | Normal | 0 1 1 1 | 1 | 1 | log, waveform |
| MISSING | Missing input (synthetic) | 0 1 1 x | x | x | log, waveform |
| INVALID | Breaks 0/1 rule (synthetic) | 0 1 z 1 | x | x | log, waveform |

For the two edge cases, PASS means the unknown value shows up at the output
as expected. It does not mean the input is valid.

## Limitations
- No clock, state or timing delays are modelled.
- A bad input can be hidden when another input already forces out to 0.
- Test vectors are written in the testbench, not read from the CSV file.
