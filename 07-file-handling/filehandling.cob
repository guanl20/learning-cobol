       IDENTIFICATION DIVISION.
           PROGRAM-ID. FILE-HANDLING.
           AUTHOR. Guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMPLOYEE-FILE
               ASSIGN TO "employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WS-FILE-STATUS.

       DATA DIVISION.
       FILE SECTION.
       FD  EMPLOYEE-FILE.
       01  EMPLOYEE-RECORD.
           05 EMP-ID            PIC 9(5).
           05 EMP-NAME          PIC X(25).
           05 EMP-DEPT          PIC X(15).
           05 EMP-SALARY        PIC 9(7)V99.

       WORKING-STORAGE SECTION.
           01 WS-FILE-STATUS    PIC X(2)     VALUE SPACES.
               88 FILE-OK                    VALUE "00".
               88 END-OF-FILE                VALUE "10".
           01 WS-RECORD-COUNT   PIC 9(4)     VALUE ZEROS.
           01 WS-TOTAL-SALARY   PIC 9(9)V99  VALUE ZEROS.
           01 WS-DISP           PIC $9,999,999.99.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL FILE HANDLING DEMO ====="
           DISPLAY SPACES
           PERFORM 1000-WRITE-FILE
           PERFORM 2000-READ-FILE
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.

       1000-WRITE-FILE.
           DISPLAY "--- WRITING RECORDS TO FILE ---"
           OPEN OUTPUT EMPLOYEE-FILE
           IF NOT FILE-OK
               DISPLAY "ERROR opening file for write: " WS-FILE-STATUS
               STOP RUN
           END-IF

           MOVE 10001          TO EMP-ID
           MOVE "Alice Johnson" TO EMP-NAME
           MOVE "ACCOUNTING"    TO EMP-DEPT
           MOVE 72000.50        TO EMP-SALARY
           WRITE EMPLOYEE-RECORD
           DISPLAY "Written: " EMP-NAME

           MOVE 10002          TO EMP-ID
           MOVE "Bob Smith"     TO EMP-NAME
           MOVE "IT"            TO EMP-DEPT
           MOVE 85000.00        TO EMP-SALARY
           WRITE EMPLOYEE-RECORD
           DISPLAY "Written: " EMP-NAME

           MOVE 10003          TO EMP-ID
           MOVE "Carol White"   TO EMP-NAME
           MOVE "HR"            TO EMP-DEPT
           MOVE 65000.75        TO EMP-SALARY
           WRITE EMPLOYEE-RECORD
           DISPLAY "Written: " EMP-NAME

           MOVE 10004          TO EMP-ID
           MOVE "David Brown"   TO EMP-NAME
           MOVE "FINANCE"       TO EMP-DEPT
           MOVE 91000.00        TO EMP-SALARY
           WRITE EMPLOYEE-RECORD
           DISPLAY "Written: " EMP-NAME

           MOVE 10005          TO EMP-ID
           MOVE "Eve Davis"     TO EMP-NAME
           MOVE "OPERATIONS"    TO EMP-DEPT
           MOVE 78500.25        TO EMP-SALARY
           WRITE EMPLOYEE-RECORD
           DISPLAY "Written: " EMP-NAME

           CLOSE EMPLOYEE-FILE
           DISPLAY "File written successfully!"
           DISPLAY SPACES.

       2000-READ-FILE.
           DISPLAY "--- READING RECORDS FROM FILE ---"
           OPEN INPUT EMPLOYEE-FILE
           IF NOT FILE-OK
               DISPLAY "ERROR opening file for read: " WS-FILE-STATUS
               STOP RUN
           END-IF

           MOVE ZEROS TO WS-RECORD-COUNT
           MOVE ZEROS TO WS-TOTAL-SALARY

           PERFORM UNTIL END-OF-FILE
               READ EMPLOYEE-FILE
               IF FILE-OK
                   ADD 1 TO WS-RECORD-COUNT
                   ADD EMP-SALARY TO WS-TOTAL-SALARY
                   MOVE EMP-SALARY TO WS-DISP
                   DISPLAY "ID: " EMP-ID
                            " Name: "   EMP-NAME
                            " Dept: "   EMP-DEPT
                            " Salary: " WS-DISP
               END-IF
           END-PERFORM

           CLOSE EMPLOYEE-FILE
           DISPLAY SPACES
           DISPLAY "Total Records : " WS-RECORD-COUNT
           MOVE WS-TOTAL-SALARY TO WS-DISP
           DISPLAY "Total Salary  : " WS-DISP
           DISPLAY SPACES.