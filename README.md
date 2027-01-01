# Write Verilog: Simulated Digital Controller (Task 02)

Practice project using the supplied synthetic data. Not a real client system.

## What this is
`controller.v` is a small synthesizable Verilog module built from the Task 01 specification:

`y = (NOT reset) AND enable AND input_a AND input_b`

## Design decisions (same as Task 01)
- One clock `clk`; `y` is a register updated on the rising edge.
- `reset` is synchronous, active-high, and has priority over `enable`.
- `enable = 0` forces `y = 0`.
- Only synthesizable constructs are used: `always @(posedge clk)`, non-blocking assignments, no delays.

## Files
| File | Purpose |
|---|---|
| `controller.v` | The Verilog source (main deliverable) |
| `tb_controller.v` | Self-checking testbench |
| `make_vectors.py` | Converts `practice-data.csv` into `vectors.mem` |
| `vectors.mem` | Test vectors generated from the practice data |
| `practice-data.csv`, `data-dictionary.csv`, `validation-template.csv` | Original supplied inputs, unchanged |
| `test-log.txt` | Simulation output (the evidence) |
| `compile-log.txt` | Compiler output (empty means no warnings) |
| `validation-results.csv` | Validation table |

## Workflow (original to output)
1. Started from the Task 01 specification and `practice-data.csv`.
2. Wrote `controller.v`.
3. `python3 make_vectors.py` creates `vectors.mem` from the CSV.
4. `iverilog -Wall -g2005 -o sim.out controller.v tb_controller.v`
5. `vvp sim.out > test-log.txt`

Tools: Icarus Verilog 12.0 and Python 3.

## Validation
- All 16 practice-data cases match the expected output.
- V01 normal case, V02 missing input, V03 constraint violation, V04 reset priority, V05 reset with unknown input. See `validation-results.csv` and `test-log.txt`.
- A missing or invalid input is modelled as an unknown value (`x`). The design does not hide it: `y` becomes `x`, except when `reset=1`, which forces `y=0`.

## Limitations
- Checked by simulation only. No synthesis, timing analysis or hardware test was done.
- A single-bit port cannot hold a value like 2, so "constraint violation" is tested with unknown (`x`) inputs.
- Behaviour before the first clock edge is unknown (`x`).
- V02 and V03 use synthetic inputs created for testing.
