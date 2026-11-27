# 16-Operation ALU with Status Flags (RTL to Synthesis & PPA Comparison)

A synthesizable Verilog/SystemVerilog Arithmetic Logic Unit (ALU) supporting **16 arithmetic and logical operations** alongside real-time **status signal generation**, verified via RTL simulation and evaluated across standard-cell technology libraries (`gpdk045` and `sky130`) using Cadence EDA tools.

---

## Key Features

- **16-Operation Instruction Set:** Supports core arithmetic, bitwise logical, shift, and comparison operations selected via a 4-bit control input (`ALU_CONT[3:0]`).
- **Status Signal Generation:** Generates hardware status flags (such as Zero, Carry/Borrow, Overflow, and Negative/Sign) reflecting the ALU output state.
- **Synchronous Registered Interface:** Clean clocked pipeline/register boundaries (`SYS_CLOCK`) for deterministic timing closure and static timing analysis (STA).
- **Self-Checking Verification:** Verified using a directed and edge-case testbench covering all 16 opcodes and boundary conditions.
- **Multi-Library PPA Evaluation:** Synthesized and analyzed for Power, Performance, and Area (PPA) across `gpdk045` and `sky130` standard-cell libraries.

---

## Repository Structure

```text
ALU_16_Oprations_with_satus_signal/
├── rtl/            # Synthesizable RTL source files (.v / .sv)
├── tb/             # Testbench and verification stimulus files
├── constraints/    # SDC timing constraints (e.g., SYS_CLOCK definition)
├── scripts/        # Simulation and synthesis automation scripts (.sh / .tcl)
├── docs/           # Architecture diagrams, waveform captures, and timing screenshots
├── .gitignore      # Excludes proprietary PDK files, simulation databases, and tool logs
└── README.md       # Project documentation and PPA summary
```

> **Note:** Proprietary foundry PDK files (`.lib`, `.db`, `.lef`, `.gds`), large simulation databases (`xcelium.d/`, `*.shm/`, `*.vcd`), and raw tool logs are intentionally excluded via `.gitignore`.

---

## Synthesis & PPA Comparison Summary

The design was synthesized and analyzed under a `5000 ps` (`5 ns`, `200 MHz`) target clock constraint (`SYS_CLOCK`). All setup timing paths met timing requirements (`MET`) with positive setup slack.

| Metric | `gpdk045` | `sky130` (Cadence) | Notes / Units |
| :--- | :---: | :---: | :--- |
| **Worst Setup Slack** | `+3446 ps` | `+1993 ps` | Positive slack (`MET`); `WNS = 0 ps` (no setup violations) |
| **Critical Path Delay (CPD)** | `1554 ps` | `4808 ps` | Minimum clock period / critical path metric from timing report |
| **Max Clock Frequency ($f_{\max}$)** | `643.5 MHz` | `208.0 MHz` | Derived from $f_{\max} = 1 / T_{\min}$ |
| **Leakage (Static) Power** | `4.979e-09` | `1.64511e-07` | Static power reported by synthesis tool (verify tool unit scale) |
| **Switching (Dynamic) Power** | `2.00996e-06`* | `5.852e-05` | Dynamic switching power (*confirm exponent/unit scale in raw report) |
| **Total Cell Area** | `1868.347` | `1468.374` | Standard-cell area ($\mu\text{m}^2$) |

### Key Observations
- **Timing Closure:** Both technology targets achieved clean setup timing closure (`MET`) at the `200 MHz` (`5000 ps`) clock constraint, with `gpdk045` leaving `+3446 ps` of setup margin ($f_{\max} \approx 643.5\text{ MHz}$) and `sky130` leaving `+1993 ps` of setup margin.
- **Area & Power Trade-offs:** `sky130` achieved a smaller reported cell area (`1468.374` vs. `1868.347`), while `gpdk045` achieved significantly faster critical-path timing and lower static leakage power.

---

## How to Run Simulation (Cadence Xcelium)

1. Navigate to the project root directory in your Linux environment:
   ```bash
   cd ALU_16_Oprations_with_satus_signal
   ```
2. Run the simulation script (or invoke `xrun` directly):
   ```bash
   ./simulate.sh
   # Or manually:
   # xrun -sv rtl/*.sv tb/*.sv -access +rwc
   ```
3. Inspect the console log to confirm all 16 ALU operations and status flags pass verification.

---

## Author

**Eaz Ahammad**  
B.Sc. in Electrical & Electronic Engineering (EEE), American International University-Bangladesh (AIUB)  
- **GitHub:** [github.com/eazahammad](https://github.com/eazahammad)  
- **LinkedIn:** [linkedin.com/in/eaz-ahammmad-5a874a337](https://www.linkedin.com/in/eaz-ahammmad-5a874a337/)