       IDENTIFICATION DIVISION.
           PROGRAM-ID. LOOPS.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 WS-COUNTER        PIC 9(3)     VALUE 0.
           01 WS-TOTAL          PIC 9(7)V99  VALUE ZEROS.
           01 WS-INDEX          PIC 9(3)     VALUE 1.
           01 WS-MONTH          PIC 9(2)     VALUE 1.
           01 WS-BALANCE        PIC 9(7)V99  VALUE 10000.00.
           01 WS-INTEREST       PIC 9(7)V99  VALUE ZEROS.
           01 WS-DISP           PIC $9,999,999.99.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL LOOPS DEMO ====="
           DISPLAY SPACES

      *>   PERFORM TIMES
           DISPLAY "--- PERFORM TIMES ---"
           MOVE 0 TO WS-TOTAL
           PERFORM 5 TIMES
               ADD 100 TO WS-TOTAL
               DISPLAY "Running total: " WS-TOTAL
           END-PERFORM
           DISPLAY SPACES

      *>   PERFORM UNTIL
           DISPLAY "--- PERFORM UNTIL ---"
           MOVE 1 TO WS-COUNTER
           PERFORM UNTIL WS-COUNTER > 5
               DISPLAY "Counter: " WS-COUNTER
               ADD 1 TO WS-COUNTER
           END-PERFORM
           DISPLAY SPACES

      *>   PERFORM VARYING
           DISPLAY "--- PERFORM VARYING ---"
           PERFORM VARYING WS-INDEX FROM 1 BY 1
               UNTIL WS-INDEX > 5
               DISPLAY "Index: " WS-INDEX
           END-PERFORM
           DISPLAY SPACES

      *>   Real world - monthly compound interest
           DISPLAY "--- MONTHLY INTEREST CALCULATOR ---"
           MOVE 10000.00 TO WS-BALANCE
           PERFORM VARYING WS-MONTH FROM 1 BY 1
               UNTIL WS-MONTH > 12
               COMPUTE WS-INTEREST ROUNDED =
                   WS-BALANCE * 0.005
               ADD WS-INTEREST TO WS-BALANCE
               MOVE WS-BALANCE TO WS-DISP
               DISPLAY "Month " WS-MONTH ": " WS-DISP
           END-PERFORM

           DISPLAY SPACES
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.