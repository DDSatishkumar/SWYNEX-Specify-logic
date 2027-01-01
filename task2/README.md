# Task 2: Write Verilog (Digital Controller, simulated)

## Files
- controller.v: Verilog source (synthesizable)
- tb_controller.v: testbench
- practice-data.csv, data-dictionary.csv: supplied synthetic inputs
- validation-results.csv: created by the simulation
- sim.log, screenshots: evidence

## Workflow
practice-data.csv -> y = ~reset & enable & input_a & input_b -> controller.v -> testbench -> validation-results.csv

## How to run
- EDA Playground, Icarus Verilog 12.0, options -Wall -g2012
- Design pane: controller.v. Testbench pane: tb_controller.v
- The testbench reproduces the 16 practice rows internally; it does not read the CSV.

## Results
16 rows, 0 failures; validation cases T01 to T03 PASS.

## Assumptions and decisions
- All signals are 1-bit; reset and enable are active high.
- Reset has priority over enable.
- The data has no clock, so the design is combinational.
- Constraints: inputs are 0 or 1; enable should not be asserted during reset.
- No Task 1 output was used; the baseline was rebuilt from the supplied data.
- Missing input is modelled as z and not replaced; expected output is x.

## Limitations
- No clock, state or registered output.
- x/z behaviour is visible only in simulation.
- T02 gives x only because the other inputs allow the output.