#  ALU - 8-Bit Arithmetic Logic Unit in VHDL

Design of a modular **8-bit synchronous Arithmetic Logic Unit (ALU)** developed in **VHDL**. The project was synthesized using **Intel Quartus II** (Cyclone II family) and validated through *testbench* simulations in **ModelSim**, as part of the **Digital Systems Design** 

##  Overview

The ALU architecture was designed using a hierarchical and structural approach. All arithmetic and logic operations are processed in parallel over the 8-bit input vectors (`i_A` and `i_B`). An 8:1 multiplexer (`mux8_1bit`) selects the desired result based on the control bus (`i_sel`), forwarding it to an output register (`ffd`) controlled by *clock*, *enable*, and *clear* signals.

### Key Features

* **Architecture:** 8-bit (`std_logic_vector(7 downto 0)`) with *unsigned* operation.
* **Modular Design:** Each operation is isolated in an independent entity and interconnected within the top-level entity (`ula_top`).
* **Registered Output:** Implementation of an 8-bit D-Type Flip-Flop at the output with synchronous control (`i_clk`, `i_enable`) and asynchronous *reset* (`i_clr`).

##  Architecture and Project Structure

The top-level entity (`ula_top`) interconnects 10 internal modules (8 operation/transfer blocks, 1 multiplexer, and 1 output register), alongside the testbench (`tb_ula`):

```text

    ├── ula_top.vhd      # Top-level entity interconnecting all modules
    ├── soma.vhd         # Arithmetic block: A + B
    ├── subtracao.vhd    # Arithmetic block: A - B
    ├── a1.vhd           # Arithmetic block: Increment (A + 1)
    ├── aonly.vhd        # Transfer block: Pass-through A (Buffer)
    ├── aeb.vhd          # Logic block: A AND B
    ├── aorb.vhd         # Logic block: A OR B
    ├── axorb.vhd        # Logic block: A XOR B
    ├── notA.vhd         # Logic block: NOT A (Inverter)
    ├── mux8_1bit.vhd    # 8:1 Multiplexer for operation selection
    ├── ffd.vhd          # 8-bit Register (D Flip-Flop) for output storage
    └── tb_ula.vhd       # Automated testbench with assert verifications

  
```

##  Top-Level Entity Interface (`ula_top`)

| Signal | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `i_A` | Input | 8 bits | First operand (`i_A[7:0]`) |
| `i_B` | Input | 8 bits | Second operand (`i_B[7:0]`) |
| `i_sel` | Input | 3 bits | Operation selector (`i_sel[2:0]`) |
| `i_clk` | Input | 1 bit | *Clock* signal (rising-edge triggered) |
| `i_clr` | Input | 1 bit | Asynchronous *Clear* / *Reset* (active-high `'1'`) |
| `i_enable` | Input | 1 bit | Enables writing/updating the output register (`'1'`) |
| `o_S` | Output | 8 bits | Registered operation output (`o_S[7:0]`) |

##  Operations Table and *Testbench* Validation

The table below shows the selector mapping (`i_sel`) and the validated results from the *testbench* (`tb_ula`) using fixed stimuli **`i_A = 00000101` (5)** and **`i_B = 00001100` (10)**:

| `i_sel[2:0]` | Component | Operation | Description | Expected Output (`o_S`) | Decimal Value |
| :---: | :---: | :---: | :--- | :---: | :---: |
| `000` | `soma` | A + B | Unsigned arithmetic addition | `00010001` | 17 |
| `001` | `subtracao` | A - B | Arithmetic subtraction (8-bit *underflow*) | `11111001` | 249 |
| `010` | `a1` | A + 1 | Increments operand A by 1 | `00000110` | 6 |
| `011` | `aonly` | A | Mirrors input A directly to the output | `00000101` | 5 |
| `100` | `aeb` | A AND B | Bitwise logical AND operation | `00000100` | 4 |
| `101` | `aorb` | A OR B | Bitwise logical OR operation | `00001101` | 13 |
| `110` | `axorb` | A ⊕ B | Bitwise logical XOR operation | `00001001` | 9 |
| `111` | `notA` | Not A | Logical inversion (1's complement) of A | `11111010` | 250 |

##  Synthesis Summary (Quartus II - Cyclone II)

Results obtained after the *Analysis & Synthesis* stage in **Quartus II 13.0.1 Web Edition** for the `ULA_top` entity:

| Hardware Metric | Resource Usage |
| :--- | :---: |
| **Total logic elements** | 34 |
| **Total combinational functions** | 34 |
| **Dedicated logic registers** | 8 |
| **Total pins** | 30 |
| **Total memory bits / PLLs** | 0 |

## 🚀 How to Simulate in ModelSim

1. Clone this repository:
   ```bash
   git clone https://github.com/FerrareziVitor/ULA-VHDL.git
   cd ULA-VHDL
   ```
2. Open **ModelSim** and create a new project by adding all `.vhd` files from the `src/` folder and `tb_ula.vhd` from the `sim/` folder.
3. Compile all files in hierarchical order (individual components first, followed by `ula_top.vhd` and `tb_ula.vhd`).
4. Start the simulation by loading the `tb_ula` entity.
5. Run the simulation for at least **`100 ns`** (the *clock* runs with a `10 ns` period, and each operation is tested at `11 ns` intervals with automated `assert` checks).
