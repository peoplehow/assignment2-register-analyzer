# Assignment 2

# A. Project Overview
Develop program that would demonstrate how general-purpose and special-purpose registers are organized, how different memory addressing modes access data, how arithmetic instructions modify processor flags, and how bitwise operations manipulate individual bits.

It runs register size experiments, reads array elements using direct, register-indirect, based-indexed, and displacement addressing, tests "ZF", "CF", "SF", and "OF" flags, performs "AND", "OR", "XOR", and "NOT" on 8-bit values

# B. Register Organization
 General-purpose registers ("RAX", "RBX", "RCX", "RDX"): Used for arithmetic, logic, data movement, and memory addressing. Each 64-bit register contains smaller overlapping parts: 32-bit ("EAX", "EBX", "ECX", "EDX"), 16-bit ("AX", "BX", "CX", "DX"), high 8-bit ("AH", "BH", "CH", "DH"), and low 8-bit ("AL", "BL", "CL", "DL").
 Special-purpose registers:
  "RIP" : Holds the memory address of the next instruction to execute and automatically advances after each instruction runs.
  "RFLAGS" : Stores status flags (like "ZF", "CF", "SF", "OF") updated by arithmetic and logic instructions.
  "RSP" : Points to the top of the stack in memory.
  "RBP" : Used as a reference pointer for stack frames and local variables.

# C. Addressing Modes
 Register addressing ("mov rax, rbx"): Copies data directly from source register "RBX" to destination register "RAX".
 Immediate addressing ("mov rcx, 100", "mov rdx, 0x1234"): Loads a constant number directly into the destination register ("RCX", "RDX"). Unlike register operands, immediate operands is stores inside the instruction itself and cannot be used as a destination.

 Memory Addressing on "numbers dq 10, 20, 30, 40, 50":
 Effective address formula: Base + Index * Scale + Displacement. Since each "dq" element occupies 8 bytes, the scale (or step between elements) is 8.
  1. Direct Memory Addressing ("mov rax, [numbers]"): Loads "numbers[0]" ("10") directly using the variable label and stores it in "res_direct".
  2. Register Indirect Addressing ("lea rbx, [numbers]" then "mov rax, [rbx]"): Loads the starting address of the array into "RBX", then dereferences it to read "10" into "res_indirect".
  3. Based-Indexed Addressing ("mov rcx, 2" then "mov rax, [rbx + rcx*8]"): Uses base "RBX", index "RCX" ("2"), and scale "8" to read "numbers[2]" ("30") into "res_based_idx".
  4. Displacement Addressing: Reads "numbers[1]" ("20") using "[rbx + 8]" into "res_elem1", "numbers[2]" ("30") using "[rbx + 16]" into "res_elem2", and "numbers[4]" ("50") using "[rbx + 32]" into "res_elem4".

  # D. Processor Flags
 "ZF" (Zero Flag): Set to "1" when the result of an operation is zero.
 "CF" (Carry Flag): Indicates an unsigned carry out of the most significant bit or a borrow during unsigned subtraction.
 "SF" (Sign Flag): Mirrors the most significant bit (sign bit) of the result ("1" means negative in signed representation).
 "OF" (Overflow Flag): Set to "1" when a signed arithmetic operation produces a result too large or too small for the register size.

  # Flag Experiment Results
 "25 - 25" (64-bit): Result "0" | "ZF" = "1", "CF" = "0", "SF" = "0", "OF" = "0"
  Explanation: Subtracting a number from itself gives "0", so "ZF" becomes "1". No borrow or sign change happens.
 "3 - 5" (16-bit): Result "0xFFFE" | "ZF" = "0", "CF" = "1", "SF" = "1", "OF" = "0"
  Explanation: In unsigned math, "3" is smaller than "5", so subtraction needs a borrow ("CF" = "1"). The most significant bit of "0xFFFE" is "1", so "SF" = "1". In signed math, "3 - 5 = -2" fits in 16 bits, so "OF" = "0".
 "127 + 1" (8-bit): Result "0x80" | "ZF" = "0", "CF" = "0", "SF" = "1", "OF" = "1"
  Explanation: "127" ("0x7F") is the maximum positive signed 8-bit integer. Adding "1" wraps it to "-128" ("0x80"), flipping the sign bit from "0" to "1" ("SF" = "1") and causing signed overflow ("OF" = "1"). As an unsigned value, "128" fits in 8 bits, so "CF" = "0".

  # E. Bitwise Operations
  Operands: "bit_a" = "0x3C" ("00111100"), "bit_b" = "0x0F" ("00001111").
  "AND" ("0x3C & 0x0F"): Result "0x0C" ("00001100"). Keeps a bit set to "1" only where both operands have "1" (bits 2 and 3).
   "OR" ("0x3C | 0x0F"): Result "0x3F" ("00111111"). Sets a bit to "1" if at least one of the operands has "1" (bits 0 through 5).
  "XOR" ("0x3C ^ 0x0F"): Result "0x33" ("00110011"). Sets a bit to "1" where the corresponding bits differ (bits 0, 1, 4, and 5).
  "NOT" ("0x3C"): Result "0xC3" ("11000011"). Inverts every bit ("0" becomes "1" and "1" becomes "0"). 

  # F. Instructions to Assemble and Run
  1. Open SASM IDE.
  2. Go to Settings > Settings > Build and set:
    Mode: x64
    Assembler: NASM
  3. Open src/numeric_inspector.asm
  4. Press run to run the program.


  # G. Reflection
  Assignment made the relationship between assembly code and processor much clearer. Learned how "AL", "AX", and "EAX" overlap inside "RAX". Using addressing modes also showed how arrays in high-level languages actually map to base addresses, indexes, and byte offsets in memory.

  Testing processor flags with breakpoints was a useful reminder that instructions like "SUB" and "ADD" immediately overwrite "RFLAGS", so checking them at the right line in the debugger is essential. Understanding the difference between "CF" and "OF" and practicing bitwise operations ("AND", "OR", "XOR", "NOT") in 8-bit binary helped connect low-level bit manipulation to real-world tasks like masking bits, checking conditions, and manage flags.