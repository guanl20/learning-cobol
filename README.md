# Learning COBOL — Structured Programming Journey

A comprehensive, hands-on journey through COBOL programming fundamentals,
built as a portfolio demonstrating practical knowledge of legacy enterprise
systems programming.

## Author
**Guan** | COBOL Developer Portfolio | 2025

---

## Why COBOL?
COBOL (Common Business-Oriented Language) powers over 95% of ATM transactions,
80% of in-person transactions globally, and processes over $3 trillion in
commerce daily. It remains the backbone of banking, insurance, and government
systems worldwide.

---

## Programs

### 01 — Hello World
> First COBOL program demonstrating basic program structure, IDENTIFICATION
> DIVISION, DATA DIVISION, WORKING-STORAGE, and PROCEDURE DIVISION.

**Concepts:** Program structure, DISPLAY, MOVE, STOP RUN

---

### 02 — Variables & PIC Clauses
> Deep dive into COBOL's data definition system — the foundation of all
> enterprise COBOL programming.

**Concepts:**
- `PIC 9(n)` — Numeric fields
- `PIC X(n)` — Alphanumeric fields
- `PIC A(n)` — Alphabetic fields
- `PIC S9(n)V99` — Signed decimal numbers
- `PIC $9,999.99` — Edited display fields
- Level numbers (`01`, `05`, `10`) — Group vs elementary items
- `88` level condition names — Named constants

---

### 03 — Arithmetic & COMPUTE
> Demonstrates all COBOL arithmetic operations including the powerful COMPUTE
> statement with a real-world payroll calculation.

**Concepts:** ADD, SUBTRACT, MULTIPLY, DIVIDE, COMPUTE, ROUNDED, payroll logic

---

### 04 — Conditionals
> Control flow in COBOL using IF/ELSE and the powerful EVALUATE statement
> (COBOL's equivalent of switch/case) with a banking interest calculator.

**Concepts:** IF/ELSE IF/ELSE, EVALUATE TRUE, 88-level conditions, nested logic

---

### 05 — Loops (PERFORM)
> COBOL loop constructs demonstrated with a 12-month compound interest
> calculator showing real-world financial batch processing patterns.

**Concepts:** PERFORM TIMES, PERFORM UNTIL, PERFORM VARYING, inline PERFORM

---

### 06 — Tables (Arrays)
> COBOL tables with OCCURS clause, indexed access, and linear search —
> demonstrating how enterprise systems manage in-memory data structures.

**Concepts:** OCCURS, INDEXED BY, table population, PERFORM VARYING search

---

### 07 — File Handling
> Sequential file I/O — the heart of COBOL batch processing. Writing and
> reading employee records with file status checking.

**Concepts:** SELECT/ASSIGN, FD, FILE STATUS, OPEN/CLOSE, READ, WRITE,
LINE SEQUENTIAL, batch totals

---

### 08 — Error Handling
> Enterprise-grade error handling patterns including file status codes,
> ON SIZE ERROR for arithmetic, insufficient funds detection, and
> invalid transaction type handling.

**Concepts:** FILE STATUS codes, 88-level error conditions, ON SIZE ERROR,
NOT ON SIZE ERROR, division by zero, overflow detection

---

## How to Run

### Prerequisites
```bash
sudo apt-get install gnucobol -y
```

### Compile and Run Any Program
```bash
cd 01-hello-world
cobc -x hello.cob -o hello
./hello
```

---

## Skills Demonstrated
- COBOL syntax and program structure
- Data Division design (PIC clauses, level numbers, 88-levels)
- Arithmetic operations and COMPUTE
- Conditional logic (IF/EVALUATE)
- Loop constructs (PERFORM)
- Table handling (OCCURS/INDEXED BY)
- Sequential file I/O
- Enterprise error handling patterns
- Batch processing fundamentals

---
