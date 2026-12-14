# Resource-Shared 16-bit ALU

**RTL Design · Hardware Arithmetic · Resource Sharing · Logic Synthesis**

A comparative Verilog HDL implementation of a signed 16-bit arithmetic logic unit, exploring behavioral descriptions and a structural datapath centered on a shared adder.

## Design

The behavioral ALU supports addition with carry-in, shifted arithmetic, increment, multiplication by three through shift/add, AND, OR and NOT. The structural implementation routes operands through a shared arithmetic unit and includes a carry output. Opcode `111` is unspecified in the behavioral model. The two interfaces are not identical; full functional equivalence is not established by this portfolio.

## Recorded Synthesis Comparison

The following measurements are reported in the original Yosys synthesis results (report pages 7 and 15). Area is the tool/library-reported metric, not measured physical die area.

| Metric | Behavioral | Structural | Reduction |
|---|---:|---:|---:|
| Cells | 884 | 600 | 32.1% |
| Reported area (library units) | 3,378 | 2,288 | 32.3% |
| Wires | 1,391 | 988 | 29.0% |

The report discusses resource-sharing trade-offs and post-synthesis simulation. These figures are historical report results; synthesis and simulation were not rerun for publication.

## Repository Structure

| Path | Purpose |
|---|---|
| `part1/a/` | Behavioral RTL and stimulus testbench |
| `part2/a/` | Structural RTL, shared adder and stimulus testbench |
| `part1/c/`, `part2/c/` | Archived Yosys netlists and gate-level testbenches |
| `part1/`, `part2/` | Archived synthesis graph SVGs |
| [Report.pdf](Report.pdf) | Original 18-page English report (student ID removed) |

## Simulation

Use ModelSim or a compatible Verilog simulator. For RTL, compile the files within the appropriate `a/` directory and run its testbench (the structural design also requires `myAdder.v`). Compile the behavioral and structural variants separately. Gate-level reproduction requires the original compatible cell models, which are not distributed in this public edition because redistribution permission was not established. The `c/` folders contain the archived netlists and testbenches, not a complete standalone gate-level environment.

## Academic Context

Digital Systems, CA 3 — University of Tehran  
Hasan Nasiri
