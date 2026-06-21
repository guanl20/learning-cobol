       IDENTIFICATION DIVISION.
           PROGRAM-ID. TABLES.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

      *>   Simple table
           01 WS-MONTHLY-SALES.
               05 WS-SALES OCCURS 12 TIMES
                            PIC 9(7)V99.

      *>   Table with index for SEARCH
           01 WS-ACCOUNT-TABLE.
               05 WS-ACCOUNT OCCURS 5 TIMES
                              INDEXED BY WS-IDX.
                   10 WS-ACC-ID     PIC 9(5).
                   10 WS-ACC-NAME   PIC X(20).
                   10 WS-ACC-BAL    PIC 9(7)V99.

           01 WS-SEARCH-ID      PIC 9(5)     VALUE 10003.
           01 WS-FOUND          PIC X(1)     VALUE "N".
               88 FOUND                      VALUE "Y".
               88 NOT-FOUND                  VALUE "N".
           01 WS-TOTAL          PIC 9(9)V99  VALUE ZEROS.
           01 WS-IDX2           PIC 9(2)     VALUE 1.
           01 WS-DISP           PIC $9,999,999.99.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL TABLES DEMO ====="
           DISPLAY SPACES

      *>   Load monthly sales data
           MOVE 15000.00 TO WS-SALES(1)
           MOVE 18500.50 TO WS-SALES(2)
           MOVE 22000.75 TO WS-SALES(3)
           MOVE 19800.00 TO WS-SALES(4)
           MOVE 25000.00 TO WS-SALES(5)
           MOVE 21500.25 TO WS-SALES(6)
           MOVE 28000.00 TO WS-SALES(7)
           MOVE 30000.50 TO WS-SALES(8)
           MOVE 27500.00 TO WS-SALES(9)
           MOVE 32000.75 TO WS-SALES(10)
           MOVE 35000.00 TO WS-SALES(11)
           MOVE 40000.00 TO WS-SALES(12)

      *>   Display and total sales
           DISPLAY "--- MONTHLY SALES REPORT ---"
           PERFORM VARYING WS-IDX2 FROM 1 BY 1
               UNTIL WS-IDX2 > 12
               MOVE WS-SALES(WS-IDX2) TO WS-DISP
               DISPLAY "Month " WS-IDX2 ": " WS-DISP
               ADD WS-SALES(WS-IDX2) TO WS-TOTAL
           END-PERFORM
           MOVE WS-TOTAL TO WS-DISP
           DISPLAY "TOTAL SALES : " WS-DISP
           DISPLAY SPACES

      *>   Load account table
           MOVE 10001 TO WS-ACC-ID(1)
           MOVE "Alice Johnson"    TO WS-ACC-NAME(1)
           MOVE 5000.00           TO WS-ACC-BAL(1)

           MOVE 10002 TO WS-ACC-ID(2)
           MOVE "Bob Smith"       TO WS-ACC-NAME(2)
           MOVE 12000.50          TO WS-ACC-BAL(2)

           MOVE 10003 TO WS-ACC-ID(3)
           MOVE "Carol White"     TO WS-ACC-NAME(3)
           MOVE 8750.25           TO WS-ACC-BAL(3)

           MOVE 10004 TO WS-ACC-ID(4)
           MOVE "David Brown"     TO WS-ACC-NAME(4)
           MOVE 3200.00           TO WS-ACC-BAL(4)

           MOVE 10005 TO WS-ACC-ID(5)
           MOVE "Eve Davis"       TO WS-ACC-NAME(5)
           MOVE 22500.75          TO WS-ACC-BAL(5)

      *>   Search for account
           DISPLAY "--- ACCOUNT SEARCH ---"
           DISPLAY "Searching for Account ID: " WS-SEARCH-ID
           MOVE "N" TO WS-FOUND

           PERFORM VARYING WS-IDX FROM 1 BY 1
               UNTIL WS-IDX > 5 OR FOUND
               IF WS-ACC-ID(WS-IDX) = WS-SEARCH-ID
                   MOVE "Y" TO WS-FOUND
               END-IF
           END-PERFORM

           IF FOUND
               MOVE WS-ACC-BAL(WS-IDX) TO WS-DISP
               DISPLAY "Found    : " WS-ACC-NAME(WS-IDX)
               DISPLAY "Balance  : " WS-DISP
           ELSE
               DISPLAY "Account not found!"
           END-IF

           DISPLAY SPACES
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.