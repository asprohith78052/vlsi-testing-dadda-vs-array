# Comparison of Array and Dadda Multipliers using Yosys, ABC and Atalanta

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Yosys](https://img.shields.io/badge/Synthesis-Yosys-green)
![ABC](https://img.shields.io/badge/Logic%20Optimization-ABC-orange)
![Atalanta](https://img.shields.io/badge/ATPG-Atalanta-red)
![License](https://img.shields.io/badge/License-MIT-yellow)

---

## Overview

This project presents the implementation and Design-for-Testability (DFT) analysis of **2-bit Array**, **4-bit Array**, and **4-bit Dadda multipliers** using an open-source digital VLSI design flow.

The designs are implemented in **Verilog HDL**, synthesized using **Yosys**, converted into **BENCH** netlists using **ABC**, and analyzed for Automatic Test Pattern Generation (ATPG) using **Atalanta**.

The project compares the multiplier architectures based on:

- Hardware complexity
- Logic depth
- Fault coverage
- Redundant faults
- Number of generated ATPG test patterns

The primary objective is to study the trade-off between arithmetic performance and testability by comparing the regular Array Multiplier architecture with the more optimized Dadda Multiplier architecture.

---

# Project Objectives

- Design a **2-bit Array Multiplier** in Verilog HDL.
- Design a **4-bit Array Multiplier** in Verilog HDL.
- Design a **4-bit Dadda Multiplier** using Dadda reduction.
- Generate partial products using combinational logic.
- Implement a Carry Lookahead Adder (CLA) for final addition in the Dadda multiplier.
- Synthesize RTL using Yosys.
- Generate BLIF netlists.
- Convert BLIF netlists into BENCH format using ABC.
- Perform ATPG using Atalanta.
- Compare the architectures using ATPG metrics.

---

# Repository Structure

```text
vlsi-testing-dadda-vs-array
│
├── rtl/               # Verilog source files
├── scripts/           # Yosys and ABC scripts
├── synthesis/         # Generated BLIF, BENCH, DOT, SVG and structural netlists
├── results/           # ATPG reports, vectors and test patterns
├── images/            # Images used in README
├── report/            # Project presentation/report
│
├── README.md
├── LICENSE
└── .gitignore
```

---

# Tools Used

| Tool | Purpose |
|------|---------|
| Verilog HDL | RTL Design |
| Yosys | RTL Synthesis |
| ABC | Logic Optimization & BENCH Generation |
| Atalanta | Automatic Test Pattern Generation |
| Graphviz | Circuit Visualization |
| OSS CAD Suite | Open-source EDA Toolchain |

---

# Overall Design Flow

```text
Verilog RTL
      │
      ▼
Yosys
      │
      ├── Structural Verilog
      ├── BLIF
      ├── DOT
      └── SVG
              │
              ▼
ABC
              │
              ▼
BENCH
              │
              ▼
Atalanta
              │
              ├── ATPG Report (.log)
              ├── Test Patterns (.test)
              └── Test Vectors (.vec)
```

---

## Project Workflow

![PODEM Flow](images/podem_flow.png)

The project follows a complete digital VLSI workflow beginning with RTL implementation and ending with Automatic Test Pattern Generation (ATPG). The synthesized designs are optimized using ABC and evaluated using Atalanta to compare the testability of Array and Dadda multiplier architectures.

---

# Theory

## Array Multiplier

An Array Multiplier is a combinational circuit that performs binary multiplication by generating partial products and summing them using Half Adders (HA) and Full Adders (FA). The regular structure of an array multiplier makes it simple to design and suitable for VLSI implementation. However, as the operand size increases, the number of adders and the propagation delay also increase.

### 2-bit Array Multiplier

![2-bit Array Multiplier](images/array_multiplier_2bit.png)

The 2-bit Array Multiplier is implemented using four AND gates and two Half Adders. It serves as a simple example to understand binary multiplication and ATPG analysis.

### 4-bit Array Multiplier

![4-bit Array Multiplier](images/array_multiplier_4bit.png)

The 4-bit Array Multiplier extends the same concept by generating sixteen partial products and summing them using multiple Half Adders and Full Adders arranged in a regular array. Its uniform structure generally provides high fault coverage during ATPG but results in a larger circuit depth.

---

## Dadda Multiplier

The Dadda Multiplier is an optimized tree-based multiplier that reduces the number of addition stages by compressing partial products according to the Dadda reduction algorithm. Instead of adding every partial product immediately, it delays reductions until necessary, thereby reducing hardware and improving speed.

![4-bit Dadda Multiplier](images/dadda_multiplier_4bit.png)

### Advantages

- Uses fewer Full Adders than an equivalent Array Multiplier.
- Reduces the critical path delay.
- Achieves lower logic depth.
- Suitable for high-speed arithmetic circuits.
- Produces faster multiplication compared to a conventional Array Multiplier.

---

## Automatic Test Pattern Generation (ATPG)

Automatic Test Pattern Generation (ATPG) is the process of generating input test vectors capable of detecting faults in digital circuits. ATPG is widely used in Design-for-Testability (DFT) to improve manufacturing test quality.

In this project, ATPG is performed using **Atalanta**, which generates test vectors and reports:

- Fault coverage
- Number of detected faults
- Redundant faults
- Test patterns
- Test vectors

---

## PODEM Algorithm

Path-Oriented Decision Making (PODEM) is one of the most widely used ATPG algorithms. It searches for primary input assignments that activate a fault and propagate its effect to a primary output.

The algorithm performs backtracking whenever a selected assignment cannot propagate the fault to an observable output.

The high-level workflow of PODEM is shown below.

![PODEM Algorithm](images/podem_flow.png)


---

# RTL Implementation

The project consists of multiple Verilog modules implementing Array and Dadda multiplier architectures. Each module performs a specific function within the multiplication process.

## RTL Modules

| Module | Description |
|---------|-------------|
| `array_multiplier_2bit.v` | Implements a 2-bit combinational Array Multiplier. |
| `array_multiplier_4bit.v` | Implements a structural 4-bit Array Multiplier using Half Adders and Full Adders. |
| `dadda_multiplier.v` | Top-level implementation of the 4-bit Dadda Multiplier. |
| `partial_product_generator.v` | Generates all partial products using AND operations. |
| `half_adder.v` | One-bit Half Adder used during partial product reduction. |
| `full_adder.v` | One-bit Full Adder used during partial product reduction. |
| `carry_lookahead_adder_6bit.v` | Implements the final Carry Lookahead Adder (CLA) used in the Dadda multiplier. |

---

## Dadda Multiplier Architecture

The Dadda multiplier follows three major stages:

1. Generation of partial products.
2. Reduction of partial products using Half Adders and Full Adders according to the Dadda reduction algorithm.
3. Final addition using a 6-bit Carry Lookahead Adder (CLA).

The top-level module is implemented in:

```text
rtl/dadda_multiplier.v
```

The design instantiates:

- Partial Product Generator
- Half Adders
- Full Adders
- 6-bit Carry Lookahead Adder

to produce the final 8-bit multiplication result.

---

## Partial Product Generator

The module `partial_product_generator.v` generates all possible partial products using combinational AND operations.

For two 4-bit inputs:

```text
A = a3 a2 a1 a0
B = b3 b2 b1 b0
```

the generator produces:

```text
a0b0 a1b0 a2b0 a3b0
a0b1 a1b1 a2b1 a3b1
a0b2 a1b2 a2b2 a3b2
a0b3 a1b3 a2b3 a3b3
```

These partial products are then reduced in the Dadda reduction stages.

---

## Carry Lookahead Adder

The final addition stage of the Dadda multiplier uses a 6-bit Carry Lookahead Adder (CLA).

Unlike a Ripple Carry Adder, the CLA computes carry signals in parallel using Generate and Propagate logic, thereby reducing propagation delay.

The CLA module is implemented in:

```text
rtl/carry_lookahead_adder_6bit.v
```

---

# Synthesis Flow

RTL synthesis is performed using **Yosys**.

Each multiplier has a dedicated synthesis script located in the `scripts/` directory.

```text
scripts/
├── synth_am2.ys
├── synth_am4.ys
└── synth_dadda.ys
```

The synthesis process generates:

- Structural Verilog
- BLIF netlist
- DOT graph
- SVG schematic

These files are available in the `synthesis/` directory.

---

# Logic Optimization

The generated BLIF netlists are processed using **ABC**.

ABC converts the synthesized design into BENCH format for ATPG analysis.

Scripts used:

```text
scripts/
├── am2.abc
├── am4.abc
└── dadda.abc
```

---

# Automatic Test Pattern Generation

ATPG is performed using **Atalanta**.

The generated BENCH netlists are used to create:

- Test patterns
- Test vectors
- Fault coverage reports

The generated outputs are stored in:

```text
results/
├── *.log
├── *.test
└── *.vec
```
---

# Results and Analysis

The synthesized multiplier architectures were analyzed using Atalanta ATPG to evaluate their testability and structural characteristics. The generated reports include fault coverage, collapsed faults, redundant faults, and the number of generated test patterns.

## ATPG Output Files

The ATPG reports generated for each design are available in the `results/` directory.

```text
results/
├── am2.log
├── am2.test
├── am2.vec
├── am4.log
├── am4.test
├── am4.vec
├── dadda.log
├── dadda.test
└── dadda.vec
```

---

## Architectural Comparison

The Dadda Multiplier minimizes the number of Full Adders required during partial product reduction while maintaining the same number of Half Adders.

![Architecture Comparison](images/adder_comparison.png)

| Parameter | Dadda | Array |
|-----------|:------:|:-----:|
| Full Adders | 3 | 8 |
| Half Adders | 3 | 3 |

---

## ATPG Results

The following table summarizes the ATPG analysis obtained after synthesis and test pattern generation.

| Metric | Dadda Multiplier | Array Multiplier |
|--------|-----------------:|-----------------:|
| Circuit Level | 29 | 42 |
| Fault Coverage | 91.048% | 99.713% |
| Collapsed Faults | 458 | 348 |
| Redundant Faults | 41 | 1 |
| Test Patterns Generated | 26 | 16 |

![Results Comparison](images/results_comparison.png)

---

## Discussion

The experimental results indicate several trade-offs between the two multiplier architectures.

### Dadda Multiplier

**Advantages**

- Lower circuit depth (29 levels).
- Reduced number of Full Adders.
- Faster arithmetic implementation due to shorter critical path.
- More hardware-efficient reduction network.

**Limitations**

- Lower fault coverage during ATPG.
- Higher number of redundant faults.
- Requires more ATPG test patterns.

---

### Array Multiplier

**Advantages**

- Highly regular architecture.
- Excellent fault coverage.
- Very few redundant faults.
- Requires fewer ATPG test patterns.

**Limitations**

- Larger circuit depth.
- Greater number of Full Adders.
- Increased propagation delay.

---

## Key Observation

The Dadda Multiplier provides better arithmetic performance by reducing the number of addition stages and decreasing the overall logic depth. However, this optimization introduces additional complexity from a testing perspective, resulting in lower fault coverage and a higher number of redundant faults compared to the regular Array Multiplier architecture.

Therefore, the choice between the two architectures depends on the design priorities:

- **High-speed arithmetic applications:** Dadda Multiplier
- **Simpler testing and higher fault coverage:** Array Multiplier

---

# Reproducing the Project

## Prerequisites

- OSS CAD Suite
- Yosys
- ABC (included with OSS CAD Suite)
- Atalanta ATPG
- Graphviz

## Clone the Repository

```bash
git clone https://github.com/<your-username>/vlsi-testing-dadda-vs-array.git
cd vlsi-testing-dadda-vs-array
```

## Load OSS CAD Suite

```bash
cd ~/oss-cad-suite
source environment
```

## Run Yosys Synthesis

### Dadda Multiplier

```bash
yosys -s scripts/synth_dadda.ys
```

### 2-bit Array Multiplier

```bash
yosys -s scripts/synth_am2.ys
```

### 4-bit Array Multiplier

```bash
yosys -s scripts/synth_am4.ys
```

## Generate BENCH Netlists

### Dadda

```bash
yosys-abc -f scripts/dadda.abc
```

### 2-bit Array

```bash
yosys-abc -f scripts/am2.abc
```

### 4-bit Array

```bash
yosys-abc -f scripts/am4.abc
```

## Run ATPG

Example:

```bash
atalanta synthesis/dadda.bench -r 100 -l results/dadda.log
```

The generated outputs include:

- `.log`
- `.test`
- `.vec`

---

# Future Improvements

Possible extensions of this project include:

- Parameterized Dadda multiplier supporting arbitrary operand widths.
- Implementation of Wallace Tree Multiplier for comparison.
- Gate-level timing analysis using an open-source standard cell library.
- Power and area estimation using additional synthesis tools.
- Stuck-at fault simulation and fault injection studies.
- FPGA implementation and hardware verification.

---

# References

1. Luigi Dadda, "Some Schemes for Parallel Multipliers", Alta Frequenza, 1965.
2. Yosys Open SYnthesis Suite Documentation.
3. Berkeley ABC Documentation.
4. Atalanta ATPG User Manual.
5. Digital Design and Computer Architecture – David Harris & Sarah Harris.

---

# Author

**Addepalli Sai Prasanna Rohith**

B.Tech in Electronics and Communication Engineering

Indian Institute of Information Technology Kottayam (IIIT Kottayam)

GitHub: [@asprohith78052](https://github.com/asprohith78052)
---

# License

This project is released under the MIT License.
