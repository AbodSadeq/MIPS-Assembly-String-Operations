# MIPS Assembly String & ASCII Manipulator ⚙️

A low-level programming project written in MIPS Assembly language. This project demonstrates fundamental concepts of computer architecture, including memory addressing, register manipulation, control flow, and character encoding.

## 🚀 Project Overview

The program explores how data is stored and manipulated at the hardware level by executing two main tasks:
1. **String Traversal:** Iterates through a stored string ("Free Palestine") byte by byte, displaying the decimal ASCII values of each character.
2. **Memory Addressing:** Extracts specific characters from a full name stored in memory using offsets, printing both the character and its corresponding integer ASCII value (e.g., A : 65).

## 🛠️ Technical Concepts Applied

* **System Calls:** Utilizing MARS syscalls (`$v0`) for input/output operations, including printing strings (`4`), integers (`1`), and characters (`11`).
* **Control Flow:** Implementing conditional branching (`beq`) and unconditional jumps (`j`) to create functional loops at the machine level.
* **Memory Management:** Loading base addresses (`la`) and reading individual bytes (`lb`) directly from the `.data` segment using accurate index offsets.
* **High-Level Comparison:** Bridging the gap between high-level logic and low-level execution.

## 📁 Files Included

* `String_Operations.asm`: The main and finalized MIPS assembly source code containing both string traversal and memory addressing logic.
* `Project_Documentation.pdf`: Comprehensive documentation detailing the high-level C++ logic equivalent, memory segments (Text and Data), hexadecimal addresses, and the Run I/O execution output.

## ⚙️ How to Run

1. Download and install the **MARS (MIPS Assembler and Runtime Simulator)**.
2. Open the `String_Operations.asm` file within the MARS environment.
3. Assemble the code by navigating to `Run -> Assemble` (or press `F3`).
4. Execute the program by navigating to `Run -> Go` (or press `F5`) and observe the output in the Run I/O tab.
