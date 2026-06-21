       IDENTIFICATION DIVISION.
           PROGRAM-ID. ARITHMETIC.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 WS-NUM1           PIC 9(5)V99  VALUE 1500.75.
           01 WS-NUM2           PIC 9(5)V99  VALUE 350.25.
           01 WS-RESULT         PIC 9(7)V99  VALUE ZEROS.
           01 WS-RESULT-DISP    PIC $9,999,999.99.

      *> --- PAYROLL FIELDS ---
           01 WS-HOURS-WORKED   PIC 9(3)V9   VALUE 45.5.
           01 WS-HOURLY-RATE    PIC 9(4)V99  VALUE 25.00.
           01 WS-GROSS-PAY      PIC 9(7)V99  VALUE ZEROS.
           01 WS-TAX-RATE       PIC 9(2)V99  VALUE 0.25.
           01 WS-TAX-AMOUNT     PIC 9(7)V99  VALUE ZEROS.
           01 WS-NET-PAY        PIC 9(7)V99  VALUE ZEROS.
           01 WS-PAY-DISP       PIC $9,999,999.99.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL ARITHMETIC DEMO ====="
           DISPLAY SPACES

      *>   Basic arithmetic
           DISPLAY "--- BASIC ARITHMETIC ---"
           ADD WS-NUM1 TO WS-NUM2 GIVING WS-RESULT
           MOVE WS-RESULT TO WS-RESULT-DISP
           DISPLAY "Addition    : " WS-RESULT-DISP

           SUBTRACT WS-NUM2 FROM WS-NUM1 GIVING WS-RESULT
           MOVE WS-RESULT TO WS-RESULT-DISP
           DISPLAY "Subtraction : " WS-RESULT-DISP

           MULTIPLY WS-NUM1 BY WS-NUM2 GIVING WS-RESULT ROUNDED
           MOVE WS-RESULT TO WS-RESULT-DISP
           DISPLAY "Multiply    : " WS-RESULT-DISP

           DIVIDE WS-NUM1 BY WS-NUM2 GIVING WS-RESULT ROUNDED
           MOVE WS-RESULT TO WS-RESULT-DISP
           DISPLAY "Division    : " WS-RESULT-DISP
           DISPLAY SPACES

      *>   COMPUTE statement - like a formula
           DISPLAY "--- COMPUTE STATEMENT ---"
           COMPUTE WS-RESULT ROUNDED =
               (WS-NUM1 + WS-NUM2) * 2 / WS-NUM2
           MOVE WS-RESULT TO WS-RESULT-DISP
           DISPLAY "Formula result: " WS-RESULT-DISP
           DISPLAY SPACES

      *>   Real world payroll calculation
           DISPLAY "--- PAYROLL CALCULATION ---"
           COMPUTE WS-GROSS-PAY ROUNDED =
               WS-HOURS-WORKED * WS-HOURLY-RATE
           COMPUTE WS-TAX-AMOUNT ROUNDED =
               WS-GROSS-PAY * WS-TAX-RATE
           COMPUTE WS-NET-PAY ROUNDED =
               WS-GROSS-PAY - WS-TAX-AMOUNT

           MOVE WS-GROSS-PAY  TO WS-PAY-DISP
           DISPLAY "Hours Worked : " WS-HOURS-WORKED
           DISPLAY "Hourly Rate  : " WS-HOURLY-RATE
           DISPLAY "Gross Pay    : " WS-PAY-DISP

           MOVE WS-TAX-AMOUNT TO WS-PAY-DISP
           DISPLAY "Tax (25%)    : " WS-PAY-DISP

           MOVE WS-NET-PAY    TO WS-PAY-DISP
           DISPLAY "Net Pay      : " WS-PAY-DISP

           DISPLAY SPACES
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.