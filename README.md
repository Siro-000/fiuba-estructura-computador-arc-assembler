# ARC / SPARC Assembler — Computer Architecture Exercises

> A collection of low-level assembly programs written for the ARC architecture (a SPARC subset) during the *Estructura del Computador* course at FIUBA.

![Course](https://img.shields.io/badge/Course-Estructura%20del%20Computador-blue)
![University](https://img.shields.io/badge/University-FIUBA-lightgrey)
![Year](https://img.shields.io/badge/Year-2023-lightgrey)
![Architecture](https://img.shields.io/badge/Arch-ARC%20%2F%20SPARC-orange)
![Language](https://img.shields.io/badge/Language-Assembly%20%2B%20C-green)

---

## Context

This repository collects the assembler exercises I wrote for **Estructura del Computador** (*Computer Architecture*) at the **University of Buenos Aires — Faculty of Engineering (FIUBA)** during 2023.

The target machine is **ARC** (*A RISC Computer*), the educational architecture introduced by Murdocca in *Principles of Computer Architecture* — essentially a teaching subset of **SPARC**. It is the architecture used by the course to teach the gap between high-level languages and the hardware they run on.

Working at this level forced me to think explicitly about things that high-level languages hide: register allocation, the stack pointer, the link register, sign extension, two's-complement overflow, and the cost of every memory access.

---

## What the architecture looks like

A few quick conventions that show up everywhere in the code:

| Element | Meaning |
|---|---|
| `%r0` | Always reads as 0 (hard-wired) |
| `%r1`–`%r13` | General-purpose registers |
| `%r14` | Stack pointer |
| `%r15` | Link register (return address) |
| `addcc` | Add and set condition codes |
| `bvs`, `bne`, `be`, `ba` | Conditional / unconditional branches |
| `jmpl %r15 + 4, %r0` | Return from subroutine |
| `.begin` / `.org N` / `.end` | Assembler directives (program origin, end of file) |

---

## Repository layout

```
fiuba-estructura-computador-arc-assembler/
├── ejercicios-clase/        # Class exercises (numbered 5 through 30)
├── tp6/                     # Assignment 6 — assembly + C analysis
├── practica-final/          # Final-exam practice programs
├── README.md
├── LICENSE
└── .gitignore
```

### Class exercises (`ejercicios-clase/`)

Standalone programs that build up the toolbox: stack manipulation, two's-complement arithmetic, branching, looping, and addressing modes.

Selected highlights:

- **Ejercicio 5** — Adding two numbers passed through the stack (introduction to `%r14`)
- **Ejercicio 7 (parts A, B, C)** — Three variants of the same problem to compare addressing styles
- **Ejercicio 10** — Detect whether the sum of two 32-bit two's-complement numbers overflows (uses the `V` flag with `bvs`)
- **Ejercicio 12–16** — Memory access patterns and array traversal
- **Ejercicio 17–24** — Subroutines, parameter passing, recursion
- **Ejercicio 28, 30** — More involved control flow

### Assignment 6 (`tp6/`)

This assignment mixes assembly with C to study what the **compiler does on your behalf**. The four `.c` files (`Ejercicio6.c`–`Ejercicio9.c`) explore how preprocessor directives, constant folding, and operator order influence the generated machine code and execution time. The `.asm` files are the related hand-written counterparts.

### Final-exam practice (`practica-final/`)

Seven medium-sized programs (`PracticaFinal.asm`, `PracticaFinal2.asm`, …) written as preparation for the final. The most representative one is the first, which implements a **byte-by-byte array decoder** using user-defined `push`/`pop` macros and nested subroutine calls — it touches almost everything covered in the course (macros, the stack convention, parameter passing, looping with condition codes, bit manipulation).

---

## How to run an exercise

The course uses the **ARCTools simulator** (the Murdocca textbook companion). Most exercises also assemble fine under any SPARC-compatible toolchain.

With ARCTools:

1. Open the simulator (Windows / Java).
2. Load any `.asm` file from this repo.
3. Assemble (`Build → Assemble`).
4. Run, single-step, or set breakpoints to inspect registers and memory.

For the C files in `tp6/`, any standard C compiler (`gcc`, `clang`) will compile them — the goal there is to read the code (and the comments) more than to execute it.

---

## What I learned

- **Calling conventions are a language of their own.** Once you internalize that `%r14` is the stack pointer and `%r15` carries the return address, you start reading assembly the way you read C — but you also realize how much work the compiler is doing for free.
- **The flags register is your friend.** Detecting overflow in *Ejercicio 10* by checking the `V` flag after `addcc`, instead of reasoning about it in software, is a great example of "let the hardware do it".
- **Macros bridge the gap.** Writing `push` and `pop` macros (see *PracticaFinal.asm*) makes the assembly much more readable without giving up control — and shows where the abstractions in higher-level languages come from.
- **C is closer to assembly than you think.** Comparing the `.c` files in TP6 with their hand-written `.asm` counterparts makes the cost of every C construct visible.

---

## Possible improvements

- Add comments at the top of each file with a one-line problem statement (the original course handouts are not included here)
- Group exercises by topic instead of by number (stack, arithmetic, arrays, control flow, …)
- Write the missing `Tp7Ejercicio1.asm` (left empty in the original folder)
- Add expected register/memory state at the end of each program for easier verification

---

## A note on completeness

The original assignment statements (*consignas*) for these exercises are not included in this repo — only the solutions. Each filename references the exercise number from the course handouts.

---

## License

Released under the [MIT License](LICENSE).

---

<sub>Made by [Siro Fatala](https://github.com/Siro-000) · Computer Engineering @ UBA · 2023</sub>
