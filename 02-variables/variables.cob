       IDENTIFICATION DIVISION.
           PROGRAM-ID. VARIABLES.
           AUTHOR. guan.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.
       DATA DIVISION.
       WORKING-STORAGE SECTION.

      *> --- NUMERIC VARIABLES ---
           01 WS-AGE            PIC 9(3)     VALUE 25.
           01 WS-SALARY         PIC 9(7)V99  VALUE 55000.75.
           01 WS-TEMPERATURE    PIC S9(3)V9  VALUE -12.5.

      *> --- ALPHANUMERIC VARIABLES ---
           01 WS-NAME           PIC X(30)    VALUE "John Doe".
           01 WS-CITY           PIC X(20)    VALUE "Nairobi".
           01 WS-INITIAL        PIC A(1)     VALUE "J".

      *> --- EDITED DISPLAY VARIABLES (for formatted output) ---
           01 WS-SALARY-DISPLAY PIC $9,999,999.99.
           01 WS-DATE-DISPLAY   PIC 9(2)/9(2)/9(4).

      *> --- GROUP ITEM (like a struct) ---
           01 WS-EMPLOYEE.
               05 WS-EMP-ID     PIC 9(5)     VALUE 10001.
               05 WS-EMP-NAME   PIC X(30)    VALUE "Jane Smith".
               05 WS-EMP-DEPT   PIC X(15)    VALUE "ACCOUNTING".
               05 WS-EMP-SALARY PIC 9(7)V99  VALUE 72000.50.

      *> --- 88 LEVEL (condition names) ---
           01 WS-STATUS         PIC X(1)     VALUE "A".
               88 ACTIVE                     VALUE "A".
               88 INACTIVE                   VALUE "I".
               88 SUSPENDED                  VALUE "S".

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           DISPLAY "===== COBOL VARIABLES DEMO ====="
           DISPLAY SPACES

      *>   Display basic numeric variables
           DISPLAY "--- NUMERIC DATA ---"
           DISPLAY "Age         : " WS-AGE
           DISPLAY "Salary      : " WS-SALARY
           DISPLAY "Temperature : " WS-TEMPERATURE
           DISPLAY SPACES

      *>   Display alphanumeric variables
           DISPLAY "--- ALPHANUMERIC DATA ---"
           DISPLAY "Name        : " WS-NAME
           DISPLAY "City        : " WS-CITY
           DISPLAY "Initial     : " WS-INITIAL
           DISPLAY SPACES

      *>   Format salary using edited picture
           MOVE WS-SALARY TO WS-SALARY-DISPLAY
           DISPLAY "--- FORMATTED OUTPUT ---"
           DISPLAY "Formatted Salary: " WS-SALARY-DISPLAY
           DISPLAY SPACES

      *>   Display group item
           DISPLAY "--- EMPLOYEE GROUP ITEM ---"
           DISPLAY "Employee ID   : " WS-EMP-ID
           DISPLAY "Employee Name : " WS-EMP-NAME
           DISPLAY "Department    : " WS-EMP-DEPT
           DISPLAY "Salary        : " WS-EMP-SALARY
           DISPLAY SPACES

      *>   Test 88 level condition names
           DISPLAY "--- STATUS CHECK (88 LEVELS) ---"
           IF ACTIVE
               DISPLAY "Employee Status: ACTIVE"
           END-IF
           IF INACTIVE
               DISPLAY "Employee Status: INACTIVE"
           END-IF

           MOVE "I" TO WS-STATUS
           IF INACTIVE
               DISPLAY "Status changed to: INACTIVE"
           END-IF

           DISPLAY SPACES
           DISPLAY "===== END OF PROGRAM ====="
           STOP RUN.