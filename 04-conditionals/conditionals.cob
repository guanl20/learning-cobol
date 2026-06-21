       IDENTIFICATION DIVISION.
           PROGRAM-ID. CONDITIONALS.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 WS-SCORE          PIC 9(3)     VALUE 85.
           01 WS-GRADE          PIC X(2)     VALUE SPACES.
           01 WS-AGE            PIC 9(3)     VALUE 20.
           01 WS-ACCOUNT-TYPE   PIC X(1)     VALUE "S".
               88 SAVINGS                    VALUE "S".
               88 CHECKING                   VALUE "C".
               88 INVESTMENT                 VALUE "I".
           01 WS-BALANCE        PIC 9(7)V99  VALUE 1500.00.
           01 WS-INTEREST-RATE  PIC 9(2)V99  VALUE ZEROS.
           01 WS-INTEREST       PIC 9(7)V99  VALUE ZEROS.
           01 WS-DISP           PIC $9,999,999.99.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL CONDITIONALS DEMO ====="
           DISPLAY SPACES

      *>   Basic IF statement
           DISPLAY "--- IF / ELSE IF / ELSE ---"
           IF WS-SCORE >= 90
               MOVE "A+" TO WS-GRADE
           ELSE IF WS-SCORE >= 80
               MOVE "A"  TO WS-GRADE
           ELSE IF WS-SCORE >= 70
               MOVE "B"  TO WS-GRADE
           ELSE IF WS-SCORE >= 60
               MOVE "C"  TO WS-GRADE
           ELSE
               MOVE "F"  TO WS-GRADE
           END-IF
           DISPLAY "Score : " WS-SCORE
           DISPLAY "Grade : " WS-GRADE
           DISPLAY SPACES

      *>   EVALUATE (like switch/case)
           DISPLAY "--- EVALUATE STATEMENT ---"
           EVALUATE TRUE
               WHEN WS-AGE < 13
                   DISPLAY "Category: Child"
               WHEN WS-AGE < 18
                   DISPLAY "Category: Teenager"
               WHEN WS-AGE < 65
                   DISPLAY "Category: Adult"
               WHEN OTHER
                   DISPLAY "Category: Senior"
           END-EVALUATE
           DISPLAY SPACES

      *>   88 level with EVALUATE - banking example
           DISPLAY "--- BANKING ACCOUNT TYPE ---"
           EVALUATE TRUE
               WHEN SAVINGS
                   MOVE 3.50 TO WS-INTEREST-RATE
                   DISPLAY "Account : Savings"
               WHEN CHECKING
                   MOVE 1.00 TO WS-INTEREST-RATE
                   DISPLAY "Account : Checking"
               WHEN INVESTMENT
                   MOVE 7.50 TO WS-INTEREST-RATE
                   DISPLAY "Account : Investment"
               WHEN OTHER
                   DISPLAY "Account : Unknown"
           END-EVALUATE

           COMPUTE WS-INTEREST ROUNDED =
               WS-BALANCE * WS-INTEREST-RATE / 100
           MOVE WS-BALANCE  TO WS-DISP
           DISPLAY "Balance  : " WS-DISP
           DISPLAY "Rate     : " WS-INTEREST-RATE "%"
           MOVE WS-INTEREST TO WS-DISP
           DISPLAY "Interest : " WS-DISP

           DISPLAY SPACES
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.