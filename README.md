# SWYNEX VLSI Design Internship — Task 1: Specify Logic

## Project
Simulated digital controller. The supplied synthetic practice data contains
16 records and the output is HIGH only for reset=0, enable=1, input_a=1,
input_b=1.

## Logic specification
Boolean equation: `output_y = ~reset & enable & input_a & input_b`

Inputs: `clk`, `reset`, `enable`, `input_a`, `input_b`
Output: `output_y`

## Truth table
See `truth-table.csv`. It preserves the 16 combinations and expected outputs
from the supplied `practice-data.csv`.

## Clock/reset assumptions and decisions
- The output is registered and updates on the rising edge of `clk`.
- Reset is active HIGH and synchronous (sampled at the rising edge).
- Reset has priority in the specification: when reset is HIGH, output is LOW.
- The output is LOW for all combinations except reset=0, enable=1, A=1, B=1.
- The design uses a complete exact case decode. In simulation, X/unknown
  values take the default LOW branch.
- Inputs are assumed to be single-bit binary signals in normal hardware use.

## Files
- `practice-data-original.csv`: unchanged working copy of supplied practice data.
- `data-dictionary.csv`: supplied field definitions.
- `truth-table.csv`: required truth table.
- `digital_controller.v`: synthesizable RTL source.
- `digital_controller_tb.v`: simulation testbench with three checks.
- `validation-results.csv`: expected/observed validation record.
- `simulation-evidence.txt`: expected testbench log format, not a captured run.

## How to run
With Icarus Verilog installed, from this directory run:
```bash
iverilog -g2012 -o controller_sim digital_controller.v digital_controller_tb.v
vvp controller_sim
```
The simulator should print three PASS lines and a 3/3 summary.
Save the actual terminal output as fresh evidence after running the commands.

## Validation
1. Normal input: reset=0, enable=1, A=1, B=1 -> expected output 1.
2. Missing input: A=X -> expected output 0 (simulation fail-safe default).
3. Constraint violation: reset=X -> expected output 0 (simulation default branch).

## Limitations
- X is a four-state simulation value, not a physical voltage level.
- The X-handling checks demonstrate simulator behavior; they do not replace
  hardware input synchronizers, reset conditioning, or metastability analysis.
- The supplied CSV has no clock field, so the rising-edge registered behavior
  is an explicitly documented design assumption.
- No FPGA/ASIC synthesis, timing analysis, or hardware testing is claimed.
- All supplied practice records are treated as synthetic training data.
