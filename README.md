# VLSI-DESIGN-EXP-04

# Ex No: 04 - Design and Implementation of a D Latch using Synopsys EDA Tools

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design, implement and analyse a level-sensitive D latch using Synopsys EDA tools and verify its sequential behaviour (transparent when CLK = 1, hold when CLK = 0) through waveform analysis.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – CMOS schematic design.
- Synopsys PrimeWave Design Environment – simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – circuit simulation.

### Process Design Kit (PDK)
- CMOS technology library (e.g. 180 nm / 45 nm node).

### Computer System
- Minimum **4 GB RAM**, multi-core processor, Linux OS compatible with the Synopsys tools.

### Cross-check used for the results in this repository
- `ngspice-42` with the generic 180 nm Level-1 models in `models.inc` (VDD = 1.8 V). The netlist is plain SPICE, so it can be run unchanged in PrimeSim HSPICE after pointing `.include` to the PDK models.

## Circuit description
| Block | Description |
|---|---|
| Input TG (Mn1/Mp1) | ON when CLK = 1, passes D to node X |
| Inverter 1 (Mp2/Mn2) | X → NQ |
| Inverter 2 (Mp3/Mn3) | NQ → Q |
| Feedback TG (Mn4/Mp4) | ON when CLK = 0, connects Q back to X (holds the value) |
| Clock inverter (Mpc/Mnc) | generates CLKB |

## Truth table
| CLK | D | Q (next) | Mode |
|---|---|---|---|
| 1 | 0 | 0 | transparent |
| 1 | 1 | 1 | transparent |
| 0 | X | Q (hold) | latched |

## Procedure

### 1. Launch Synopsys Custom Compiler
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and attach the CMOS technology PDK.
3. Create a new schematic cell view for the design.

### 2. Schematic design
1. Build the clock inverter to generate `CLKB`.
2. Place the input transmission gate (NMOS gate = CLK, PMOS gate = CLKB) between `D` and node `X`.
3. Connect two inverters in series from `X` to `Q`.
4. Place the feedback transmission gate (NMOS gate = CLKB, PMOS gate = CLK) from `Q` back to `X`.
5. Add VDC, VPULSE (CLK, period 20 ns), a VPWL source for D and small capacitors on `X` and `Q`.

### 3. Simulation
1. Check and save the schematic; verify the electrical connections.
2. Create a testbench (VDC supply + VPULSE sources, load capacitor on the output).
3. Launch PrimeWave Design Environment and select PrimeSim HSPICE.
4. Configure **transient analysis** (stop time, rise/fall time, pulse width and period as in the netlist).
5. Run the simulation and view the waveforms.

### 4. Command used for the cross-check
```
ngspice -b -o sim.log dlatch.sp
```

## Files
| File | Description |
|---|---|
| `dlatch.sp` | SPICE netlist / testbench of the circuit |
| `models.inc` | generic 180 nm MOS models |
| `simulation_output.txt` | simulation report (same as below) |

## Output (transient analysis)
```
Ex 04 - D Latch (transparent while CLK = 1)
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V)

Phase checks at 9.5 ns into each 10 ns half-cycle (end of transparent / end of hold phase)
  t(ns) | CLK | D | Q(V)  | Q | expected Q | mode        | result
  ----------------------------------------------------------------------
    9.5 |   1 | 0 | 0.000 | 0 |          0 | transparent | PASS
   19.5 |   0 | 1 | 0.000 | 0 |          0 | hold        | PASS
   29.5 |   1 | 1 | 1.800 | 1 |          1 | transparent | PASS
   39.5 |   0 | 0 | 1.800 | 1 |          1 | hold        | PASS
   49.5 |   1 | 1 | 1.800 | 1 |          1 | transparent | PASS
   59.5 |   0 | 0 | 1.800 | 1 |          1 | hold        | PASS
   69.5 |   1 | 0 | 0.000 | 0 |          0 | transparent | PASS
   79.5 |   0 | 1 | 0.000 | 0 |          0 | hold        | PASS

Functional check: 8/8 phases PASS (in HOLD phases Q ignores changes of D)

Digital waveform (1 ns per character, ▔ = 1, ▁ = 0)
 CLK ▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁
   D ▁▁▁▔▔▔▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔
   Q ▁▁▁▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁
```

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`simulation_output.txt`, ngspice).*

## Results
1. The D latch was designed using Synopsys EDA tools.
2. Q follows D while CLK = 1 and keeps its value while CLK = 0, even though D changes during the hold phases (8/8 phase checks PASS).
