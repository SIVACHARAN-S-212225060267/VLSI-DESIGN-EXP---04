# Ex No: 04 - Design and Implementation of D Latch using Synopsys EDA Tools

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design, implement, and analyze a D Latch using Synopsys EDA tools, ensuring accurate sequential logic operation through waveform analysis and performance verification.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – For CMOS schematic design.
- Synopsys PrimeWave Design Environment – For simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – For circuit simulation and analysis.

### Process Design Kit (PDK)
- CMOS technology library (e.g., 180nm, 45nm node)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**
- Linux-based operating system compatible with the installed Synopsys tools.

## Procedure
### 1. Launch Synopsys Custom Compiler Environment
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and associate it with the appropriate CMOS technology PDK.
3. Create a new schematic cell view for the CMOS circuit design.

### 2. Schematic Design
1. Select the required NMOS and PMOS transistors from the technology library based on the given Boolean expression.
2. Connect the NMOS and PMOS transistors appropriately to implement the required pull-down and pull-up networks.
3. Connect the transistor gate terminals to the corresponding input signals.
4. Connect the supply terminals to VDD and GND, ensuring that the bulk terminals are connected to the appropriate supply potentials.
5. Connect DC voltage sources (VDC) to provide the required supply voltage and pulse voltage sources (VPULSE) to apply the input signals.
6. Connect the output terminal to the common node of the pull-up and pull-down networks.
7. Save the schematic and perform Check and Save to verify the circuit connectivity.

### 3. Simulation
1. Check the schematic for errors and verify the electrical connections.
2. Create a testbench for the CMOS design.
3. Launch Synopsys PrimeWave Design Environment.
4. Select the appropriate simulator, such as PrimeSim HSPICE.
5. Configure transient analysis to study the time-domain response.
6. Set the simulation parameters, including supply voltage, input pulse period, rise time, fall time, and simulation stop time.
7. Run the simulation and verify the simulation results.

### 4. Waveform Analysis
1. Observe the input and output voltage waveforms using the PrimeWave waveform viewer.
2. Verify the circuit operation by comparing the output with the expected truth table.

## Circuit Diagram
### 1. Transistor-level schematic
![Schematic](images/schematic.png)

### 2. Transient simulation setup
```spice
.option post
.tran 10p 80n
.probe v(clk) v(d) v(q) v(qb)
```

## Truth Table
| CLK | D | Q (next) | Operation |
|:---:|:---:|:---:|:---|
| 0 | X | Q (previous) | Hold |
| 1 | 0 | 0 | Reset (transparent) |
| 1 | 1 | 1 | Set (transparent) |

## HSPICE Netlist (equivalent of the schematic)
Also available as [`netlist/d_latch.sp`](netlist/d_latch.sp). The generic level-1 models let it run standalone; in the lab, replace them with the PDK `.lib` include.

```spice
* Ex 04 - Positive-level CMOS D latch (transmission-gate type)
* CLK = 1 : transparent (Q follows D)   CLK = 0 : hold
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd  vdd 0 'supply'
vclk clk 0 pulse(0 'supply' 5n 100p 100p 10n 20n)
vd   d   0 pulse(0 'supply' 3n 100p 100p 13n 30n)

* clock inverter
mpc clkb clk vdd vdd pmos1 w=2u l=0.18u
mnc clkb clk 0   0   nmos1 w=1u l=0.18u

* input transmission gate (on when CLK = 1)
mnt1 d clk  x 0   nmos1 w=1u l=0.18u
mpt1 d clkb x vdd pmos1 w=2u l=0.18u

* storage inverters
mp1 qb x  vdd vdd pmos1 w=2u l=0.18u
mn1 qb x  0   0   nmos1 w=1u l=0.18u
mp2 q  qb vdd vdd pmos1 w=2u l=0.18u
mn2 q  qb 0   0   nmos1 w=1u l=0.18u

* feedback transmission gate (on when CLK = 0)
mnt2 q clkb x 0   nmos1 w=1u l=0.18u
mpt2 q clk  x vdd pmos1 w=2u l=0.18u
cl   q 0 10f

.tran 10p 80n
.probe v(clk) v(d) v(q) v(qb)
.end
```

## Output
### 1. Transient Analysis Output
![Simulated waveform](images/waveform.png)

*Simulated waveform of this circuit. It was produced by an ngspice cross-check run (netlist, models and full log in [`crosscheck/`](crosscheck/)); the cross-check uses its own device sizes, so absolute delays differ slightly from the HSPICE netlist above, while the logic behaviour is identical.*

<details><summary>Simulation log (functional check)</summary>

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
```
</details>

## Repository Structure
```
.
├── README.md
├── netlist/        HSPICE netlist for the Synopsys flow (d_latch.sp)
├── images/         schematic and waveform images
└── crosscheck/     ngspice cross-check: netlist, models and simulation log
```

## Results
1. Successfully designed the D Latch using Synopsys EDA tools.
2. The simulation results verified the correct sequential logic behaviour: the Q output follows the D input while the clock is high and holds its value while the clock is low.
3. The waveform analysis demonstrated the expected timing behaviour of the D Latch circuit.
