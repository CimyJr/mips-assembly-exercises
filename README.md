# MIPS Assembly Exercises

A collection of **MIPS Assembly** exercises written during the **Computer Architecture** (*Arquitetura de Computadores*) course in Computer Engineering at **IFCE** (semester 2026.2).

## Repository structure

```text
mips-assembly-exercises/
├── src/
│   ├── 01_average_of_three.asm     # Integer average of 3 numbers
│   ├── 02_even_or_odd.asm          # Even or odd check using division remainder
│   └── 03_multiplication_table.asm # Multiplication table from 1 to 10
└── README.md
```

## Exercises

| File | Description | Concepts practiced |
| --- | --- | --- |
| [`src/01_average_of_three.asm`](src/01_average_of_three.asm) | Reads 3 integers, sums them, and prints their integer average. | I/O syscalls, `add`, `div` |
| [`src/02_even_or_odd.asm`](src/02_even_or_odd.asm) | Reads an integer and prints whether it is even or odd using the remainder of division by 2. | `div`, `mfhi`, conditional branch (`beq`), jump (`j`) |
| [`src/03_multiplication_table.asm`](src/03_multiplication_table.asm) | Reads an integer and prints its multiplication table from 1 to 10 separated by spaces. | Loops (`bne`), `mul`, `addi`, string printing |

> **Note:** In `02_even_or_odd.asm`, the `.data` string labels and the `j end` instruction were added to the original class notes so the file runs cleanly in MIPS simulators.

## How to run

You can run these files in any standard MIPS simulator, such as:

- **MARS** (MIPS Assembler and Runtime Simulator)
- **QtSpim**

Open the desired `.asm` file, **assemble** it, **run** it, and provide the integer input(s) in the simulator console.
