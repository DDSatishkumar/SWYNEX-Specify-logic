# SWYNEX Task 1: Specify Logic

Tool: Icarus Verilog 12.0 on EDA Playground
Logic: y = ~reset & enable & input_a & input_b

## Truth table (X = 0 or 1)
| reset | enable | a | b | y |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

## Steps
Studied the synthetic practice data, wrote the logic,
simulated all 16 cases, then tested 2 extra cases.

## Assumptions
Combinational logic (no clock), active-high reset.

## Limitations
Simulation only. Expected values are coded in the
testbench, not read from the CSV.