       IDENTIFICATION DIVISION.
           PROGRAM-ID. HELLO-WORLD.
           AUTHOR. guan.
           DATE-WRITTEN. "2025".

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
           SOURCE-COMPUTER. PC.
           OBJECT-COMPUTER. PC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
           01 WS-MESSAGE        PIC X(50) VALUE SPACES.

       PROCEDURE DIVISION.
       0000-MAIN-PARA.
           MOVE "Hello, World! Welcome to COBOL!" TO WS-MESSAGE
           DISPLAY WS-MESSAGE
           DISPLAY "COBOL is alive and running!"
           STOP RUN.