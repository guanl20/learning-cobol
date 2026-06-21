       IDENTIFICATION DIVISION.
           PROGRAM-ID. ERROR-HANDLING.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT TRANSACTION-FILE
               ASSIGN TO "transactions.dat"
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WS-FILE-STATUS.

       DATA DIVISION.
       FILE SECTION.
       FD  TRANSACTION-FILE.
       01  TRANSACTION-RECORD.
           05 TXN-ID            PIC 9(8).
           05 TXN-TYPE          PIC X(1).
           05 TXN-AMOUNT        PIC 9(9)V99.
           05 TXN-STATUS        PIC X(1).

       WORKING-STORAGE SECTION.
           01 WS-FILE-STATUS    PIC X(2)     VALUE SPACES.
               88 FILE-OK                    VALUE "00".
               88 END-OF-FILE                VALUE "10".
               88 FILE-NOT-FOUND             VALUE "35".
               88 RECORD-LOCKED              VALUE "51".

           01 WS-BALANCE        PIC 9(9)V99  VALUE 50000.00.
           01 WS-NEW-BALANCE    PIC 9(9)V99  VALUE ZEROS.
           01 WS-DISP           PIC $9,999,999.99.
           01 WS-ERROR-MSG      PIC X(50)    VALUE SPACES.
           01 WS-DIVISOR        PIC 9(3)     VALUE ZEROS.
           01 WS-RESULT         PIC 9(9)V99  VALUE ZEROS.
           01 WS-ERROR-COUNT    PIC 9(4)     VALUE ZEROS.
           01 WS-SUCCESS-COUNT  PIC 9(4)     VALUE ZEROS.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL ERROR HANDLING DEMO ====="
           DISPLAY SPACES
           PERFORM 1000-WRITE-TRANSACTIONS
           PERFORM 2000-PROCESS-TRANSACTIONS
           PERFORM 3000-ARITHMETIC-ERRORS
           PERFORM 4000-DISPLAY-SUMMARY
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.

       1000-WRITE-TRANSACTIONS.
           DISPLAY "--- WRITING TEST TRANSACTIONS ---"
           OPEN OUTPUT TRANSACTION-FILE
           IF NOT FILE-OK
               DISPLAY "FATAL: Cannot open transaction file!"
               STOP RUN
           END-IF

           MOVE 20240001  TO TXN-ID
           MOVE "D"       TO TXN-TYPE
           MOVE 5000.00   TO TXN-AMOUNT
           MOVE "P"       TO TXN-STATUS
           WRITE TRANSACTION-RECORD

           MOVE 20240002  TO TXN-ID
           MOVE "W"       TO TXN-TYPE
           MOVE 200000.00 TO TXN-AMOUNT
           MOVE "P"       TO TXN-STATUS
           WRITE TRANSACTION-RECORD

           MOVE 20240003  TO TXN-ID
           MOVE "D"       TO TXN-TYPE
           MOVE 10000.00  TO TXN-AMOUNT
           MOVE "P"       TO TXN-STATUS
           WRITE TRANSACTION-RECORD

           MOVE 20240004  TO TXN-ID
           MOVE "X"       TO TXN-TYPE
           MOVE 500.00    TO TXN-AMOUNT
           MOVE "P"       TO TXN-STATUS
           WRITE TRANSACTION-RECORD

           CLOSE TRANSACTION-FILE
           DISPLAY "Transactions written."
           DISPLAY SPACES.

       2000-PROCESS-TRANSACTIONS.
           DISPLAY "--- PROCESSING TRANSACTIONS ---"
           MOVE 50000.00 TO WS-BALANCE
           OPEN INPUT TRANSACTION-FILE

           IF FILE-NOT-FOUND
               DISPLAY "ERROR: Transaction file not found!"
               STOP RUN
           END-IF

           IF NOT FILE-OK
               DISPLAY "ERROR opening file: " WS-FILE-STATUS
               STOP RUN
           END-IF

           PERFORM UNTIL END-OF-FILE
               READ TRANSACTION-FILE
               IF FILE-OK
                   EVALUATE TXN-TYPE
                       WHEN "D"
                           DISPLAY "TXN " TXN-ID ": DEPOSIT"
                           ADD TXN-AMOUNT TO WS-BALANCE
                               ON SIZE ERROR
                                   DISPLAY "ERROR: Balance overflow!"
                                   ADD 1 TO WS-ERROR-COUNT
                               NOT ON SIZE ERROR
                                   ADD 1 TO WS-SUCCESS-COUNT
                           END-ADD
                       WHEN "W"
                           DISPLAY "TXN " TXN-ID ": WITHDRAWAL"
                           IF TXN-AMOUNT > WS-BALANCE
                               DISPLAY "ERROR: Insufficient funds!"
                               ADD 1 TO WS-ERROR-COUNT
                           ELSE
                               SUBTRACT TXN-AMOUNT FROM WS-BALANCE
                               ADD 1 TO WS-SUCCESS-COUNT
                           END-IF
                       WHEN OTHER
                           DISPLAY "ERROR: Invalid transaction type: "
                                   TXN-TYPE
                           ADD 1 TO WS-ERROR-COUNT
                   END-EVALUATE
                   MOVE WS-BALANCE TO WS-DISP
                   DISPLAY "   Balance: " WS-DISP
               END-IF
           END-PERFORM

           CLOSE TRANSACTION-FILE
           DISPLAY SPACES.

       3000-ARITHMETIC-ERRORS.
           DISPLAY "--- ARITHMETIC ERROR HANDLING ---"

           MOVE 0 TO WS-DIVISOR
           DIVIDE 1000 BY WS-DIVISOR GIVING WS-RESULT
               ON SIZE ERROR
                   DISPLAY "ERROR: Division by zero caught!"
                   ADD 1 TO WS-ERROR-COUNT
               NOT ON SIZE ERROR
                   DISPLAY "Result: " WS-RESULT
           END-DIVIDE

           COMPUTE WS-RESULT = 9999999999.99 * 999.99
               ON SIZE ERROR
                   DISPLAY "ERROR: Numeric overflow caught!"
                   ADD 1 TO WS-ERROR-COUNT
               NOT ON SIZE ERROR
                   DISPLAY "Result: " WS-RESULT
           END-COMPUTE

           DISPLAY SPACES.

       4000-DISPLAY-SUMMARY.
           DISPLAY "--- ERROR HANDLING SUMMARY ---"
           DISPLAY "Successful Transactions: " WS-SUCCESS-COUNT
           DISPLAY "Failed Transactions    : " WS-ERROR-COUNT
           MOVE WS-BALANCE TO WS-DISP
           DISPLAY "Final Balance          : " WS-DISP
           DISPLAY SPACES.