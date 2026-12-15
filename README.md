# Assignment 1 - Numeric Data Inspector
**Student:** Mukhammed Temirbek, IT-2605

## 1. Project Overview 
The objective of the assignment is to understand the basics and data representation of assembly language. I developed a Numeric Data Inspector using NASM x86-64 in SASM. The program transfers data between registers and memory and executes basic arithmetic operations. All results were checked using the debugger.
## 2. Environment and Program Structure
The program was developed in SASM using NASM, x86-64 architecture and Intel syntax.

It consists of three main sections: 
1. ".data" - declares variables
2. ".bss" - reserves memory
3. ".text" - contains instructions

The main function starts at the 'main' label. Registers hold values for calculations, while memory stores data and results.

## 3. Data Representation
### 3.1. Data Types and Sizes

NASM uses different directives to define data of different sizes

|Directives|Data type|Bytes|Bits|
|-|-|-|-|
|db|byte|1|8|
|dw|word|2|16|
|dd|doubleword|4|32|
|dq|quadword|8|64|
### 3.2. Number Systems
1. Binary (base 2): uses 0 and 1
2. Decimal (base 10): uses 0-9
3. Hexadecimal (base 16): uses 0-9 and A-F

The CPU represents data in binary, and hexadecimal is a shorter way to display binary values.

Example: byte_value in different number systems

| Number system | value |
|-------------|-----|
| Decimal | 42 |
| Binary | 00101010 |
| Hexadecimal | 0x2A |
### 3.3. Signed and Unsigned Integers
Unsigned integers represent zero and positive numbers, while signed integers can also represent negative numbers.

|Type|8-bit range|
|-|-|
|Unsigned|0 to 255|
|Signed|-128 to 127|

Representing -37 using two's complement
1. Positive : 00100101
2. Invert bits: 11011010
3. Add 1: 11011011

### 3.4. Little-Endian Byte Ordering
x86-64 uses little-endian byte ordering. The least significant byte is stored at the lowest memory address.

For qword_value = 0x1122334455667788:

| Byte offset | +0 | +1 | +2 | +3 | +4 | +5 | +6 | +7 |
|---|---|---|---|---|---|---|---|---|
| Value (hex) | 88 | 77 | 66 | 55 | 44 | 33 | 22 | 11 |

### 3.5. Variables and Constants
Variables occupy memory and can change during execution. A constant defined using equ has a fixed value and does not reserve memory. MULTIPLIER equ 3 defines the constant in this program.

## 4. Implementation and Results
### 4.1. Register and Memory Operations
MOV copies data between operands. MOVZX copies a smaller value into a larger register and fills the upper bits with zeros.

| Variable | Register | Size (bytes) |
|---|---|---:|
| byte_value | RAX | 1 |
| word_value | RCX | 2 |
| dword_value | R8D | 4 |
| qword_value | R9 | 8 |
| first_number | R10 | 8 |
| second_number | R11 | 8 |
| signed_number | RAX (signed addition) | 8 |

MOVZX is used for the byte and word values. MOV loads the doubleword into R8D, automatically clearing the upper 32 bits of R8. MOV is also used for the other values and to store the loaded data in memory reserved with resq.

### 4.2. Arithmetic Operations
- ADD: addition and signed addition.
- SUB: subtraction.
- IMUL: multiplication.
- DIV: unsigned division.

Before division, RAX holds the dividend and RDX is cleared using XOR. After division, RAX holds the quotient and RDX holds the remainder.

### 4.3. Expected and Actual Results

| Operation | Calculation | Expected | Actual |
|---|---|---:|---:|
| Addition | 125 + 8 | 133 | 133 |
| Subtraction | 125 - 8 | 117 | 117 |
| Multiplication | 125 × 8 | 1000 | 1000 |
| Division (quotient) | 125 / 8 | 15 | 15 |
| Division (remainder) | 125 % 8 | 5 | 5 |
| Signed addition | -37 + 8 | -29 | -29 |

All results and stored values match the expected values in the SASM debugger. The signed result -29 is displayed as 0xFFFFFFFFFFFFFFE3 in hexadecimal.

### 4.4. Verification Screenshots
**Register values:**

![Register values](docs/screenshots/registers.png)

**Memory values in decimal:**

![Decimal memory values](docs/screenshots/memory_decimal.png)

**Memory values in hexadecimal:**

![Hexadecimal memory values](docs/screenshots/memory_hex.png)

## 5. Instructions to Assemble and Run
1. Open SASM.
2. In Settings > Build, select NASM and x64 mode.
3. Open src/numeric_inspector.asm.
4. Build and run the program.
5. Set a breakpoint before the final xor rax, rax instruction.
6. Start debugging and inspect the Registers and Memory windows.

## 6. Reflection
I learned how registers, memory and instructions work together. The main challenges were choosing correct operand sizes and understanding division. Unlike C++, assembly requires direct control over registers and memory, giving me a better understanding of low-level programming.
