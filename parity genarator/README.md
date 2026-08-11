# 4-bit Parity Generator using Verilog HDL

## 📌 Description

This project implements a **4-bit Parity Generator using Verilog HDL**. A Parity Generator is a combinational logic circuit that generates an additional parity bit for a binary data word. The parity bit is used for simple error detection during data transmission and storage.

This project supports both **Even Parity** and **Odd Parity** generation.

## ⚙️ Working Principle

For a 4-bit input data `D[3:0]`:

* **Even parity** makes the total number of `1`s, including the parity bit, even.
* **Odd parity** makes the total number of `1`s, including the parity bit, odd.

The parity equations are:

```text
Even Parity = D3 ⊕ D2 ⊕ D1 ⊕ D0

Odd Parity = ~(D3 ⊕ D2 ⊕ D1 ⊕ D0)
```

## 📊 Example

For:

```text
Data = 1011
```

Number of `1`s = 3

Therefore:

```text
Even Parity = 1
Odd Parity  = 0
```

The transmitted data becomes:

```text
Even Parity: 10111
Odd Parity : 10110
```

## 🔌 Inputs and Outputs

### Input

* `data_in[3:0]` – 4-bit binary input data

### Outputs

* `even_parity` – Generated even parity bit
* `odd_parity` – Generated odd parity bit

## 🧪 Verification

The testbench verifies the parity generator using different 4-bit input combinations, including:

* `0000`
* `0001`
* `0011`
* `0111`
* `1011`
* `1111`

The simulation output confirms that the generated parity bits are correct.

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 📂 Project Files

```text
Parity-Generator/
│
├── README.md
├── parity_generator.v
├── parity_generator_tb.v
└── simulation/
    └── waveform.png
```

## 🎯 Applications

Parity Generators are commonly used in:

* Digital communication systems
* Data transmission
* Error detection circuits
* Memory systems
* UART communication
* Computer networks
* Digital systems

## ⭐ Key Learning

This project demonstrates:

* XOR logic
* Combinational circuit design
* Error detection concepts
* Verilog continuous assignments
* Testbench-based verification
* Simulation using GTKWave

## 👩‍💻 Author

Sravani
