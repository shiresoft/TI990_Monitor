        TITL '*** MONITOR CONSOLE ROUTINES ***'
*
* Copyright 2026 Shiresoft, Inc.
*
* Redistribution and use in source and binary forms, with or without
* modification, are  permitted provided that the following conditions are met:
*
* 1. Redistributions of source code must retain the above copyright notice, this
*    list of conditions and the following disclaimer.
*
* 2. Redistributions in binary form must reproduce the above copyright notice,
*    this list of conditions and the following disclaimer in the documentation
*    and/or other materials provided with the distribution.
*
* 3. Neither the name of the copyright holder nor the names of its contributors
*    may be used to endorse or promote products derived from this software
*    without specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
* AND ANY  EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
* IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
* DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
* FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
* DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
* SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
* CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
* OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
* OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*
        COPY    'ascii.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     SERINIT         INITIALIZE SERIAL PORT
        REF     SERBAUD         SET BAUD RATE
        REF     SEROUT          OUTPUT A CHARACTER
        REF     SERGET          GET A CHARACTER
        REF     CONXOP          CONSOLE XOP INTERFACE
        REF     XOP2VEC         XOP 2 VECTOR
        REF     XOP2WP          XOP 2 WORKSPACE
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     CONINIT         INITIALIZE CONSOLE
        DEF     OUTCHAR         OUTPUT A CHARACTER
        DEF     GETCH           GET A CHARACTER
        DEF     GETCHNE         GET A CHARACTER NO ECHO
        DEF     GETLINE         GET A LINE OF DATA
        DEF     OUTSTR          OUTPUT A NUL TERMINATED STRING
        DEF     OUTCRLF         OUTPUT A CR/LF PAIR
*
* SERIAL PORT TO BE USED FOR THE CONSOLE
*
CONSOLE EQU     0               SERIAL PORT TO USE FOR CONSOLE
*
* CR/LF STRING
*
CRLFST  BYTE    CR, LF, 0
*
* STRING USED TO ERASE PREVIOUS CHARACTER
*
ERASE   BYTE    BS, SPC, BS, 0
        EVEN
        PAGE
*
*************************************************************
*
* CONSOLE INITIALIZATION
*
* THIS ROUTINE WILL INITIALIZE THE CONSOLE FOR USE AND
* ALSO CAUSES THE SERIAL PORTS TO BE INITIALIZED AS WELL.
*
* INPUT:
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* CONSOLE IS INITIALIZED
*
* REGISTERS AFFECTED:
* R10, R11
*
*************************************************************
*
CONINIT
        SPUSH   R11             SAVE RETURN ADDRESS
        BL      @SERINIT        INITIALIZE SERIAL PORTS
*
        SPOP    R11
        B       *R11              RETURN TO CALLER
        PAGE
*
*************************************************************
*
* OUTPUT A CHARACTER ON THE CONSOLE
*
* THIS ROUTINE WILL OUTPUT A CHARACTER ON THE CONSOLE SERIAL
* PORT.
*
* INPUT:
* R0:  CHARACTER TO BE SENT.  LOCATED IN THE LEAST SIGNIFICANT
*      BITS (BITS 8-15).
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* CHARACTER IS OUTPUT TO THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R10, R11
*
*************************************************************
*
OUTCHAR
        SPUSH   R11             SAVE RETURN ADDRESS
        SPUSH   R1
*
        LI      R1, CONSOLE     GET CONSOLE SERIAL PORT #
        BL      @SEROUT         OUTPUT THE CHARACTER
*
        SPOP    R1
        SPOP    R11	        RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
        PAGE
*
*************************************************************
*
* GET A CHARACTER FROM THE CONSOLE
*
* THIS ROUTINE WILL WAIT FOR A CHARACTER TO BE READ FROM THE
* CONSOLE.  IT WILL ECHO THE CHARACTER PRIOR TO RETURNING.
* CONTROL CHARACTERS (THOSE CHARACTERS WHOSE ENCODING IS
* BELOW A SPACE) ARE NOT ECHOED.
*
* INPUT:
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  CHARACTER RECEIVED IF SUCCESSFUL.  LOCATED IN THE LEAST SIGNIFICANT
*      BITS (BITS 8-15).
*      FFFF IF THERE WAS AN ERROR RECEIVING THE CHARACTER.
*
* REGISTERS AFFECTED:
* R0, R1, R11
*
*************************************************************
*
GETCH
        SPUSH   R11             SAVE RETURN ADDRESS
*
        LI      R1, CONSOLE     GET CONSOLE SERIAL PORT #
        BL      @SERGET         GET A CHARACTER
        MOV     R0, R7          SAVE IT
        CI      R0, >FFFF       SUCCESS?
        JEQ     GETCEX          NO -- EXIT
        CI      R0, SPC         YES -- CONTROL CHARACTER?
        JL      GETCEX          YES -- DON'T ECHO IT
        LI      R1, CONSOLE
        BL      @SEROUT         NO -- ECHO THE CHARACTER
*
GETCEX
        MOV     R7, R0          RECOVER CHARACTER
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
        PAGE
*
*************************************************************
*
* GET A CHARACTER FROM THE CONSOLE, NO ECHO
*
* THIS ROUTINE WILL WAIT FOR A CHARACTER TO BE READ FROM THE
* CONSOLE.  IT WILL NOT ECHO THE CHARACTER PRIOR TO RETURNING.
*
* INPUT:
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  CHARACTER RECEIVED IF SUCCESSFUL.  LOCATED IN THE LEAST SIGNIFICANT
*      BITS (BITS 8-15).
*      FFFF IF THERE WAS AN ERROR RECEIVING THE CHARACTER.
*
* REGISTERS AFFECTED:
* R0, R1, R11
*
*************************************************************
*
GETCHNE
        SPUSH   R11             SAVE RETURN ADDRESS
*
        LI      R1, CONSOLE     GET CONSOLE SERIAL PORT #
        BL      @SERGET         GET A CHARACTER
*
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
        PAGE
*
*************************************************************
*
* STRING OUTPUT
*
* OUTPUT A STRING TO THE CONSOLE (SERIAL 0).  THE STRING IS
* TERMINATED BY A NUL CHARACTER.  A LF ( 0A ) WILL CAUSE
* BOTH CR ( 0D ) AND LF CHARACTERS TO BE EMITTED.
*
* INPUT:
* R0   - ADDRESS OF STRING TO BE OUTPUT
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* STRING IS OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R3, R11
*
*************************************************************
*
OUTSTR
        SPUSH   R11              SAVE RETURN ADDRESS
        MOV     R0, R2
        LI      R3, CONSOLE
OUTLOOP
        CLR     R0
        MOVB    *R2+, R0        GET CURRENT CHARACTER
        SWPB    R0              GET CHARACTER IN CORRECT HALF
        CI      R0, NUL         END OF STRING?
        JEQ     EXIT            YES -- EXIT
*       CI      R0, LF          NO -- LINE FEED?
*      JNE      OUTNEXT         NO -- JUST OUTPUT CHARACTER
*       LI      R0, CR          YES -- GET A CR CHARACTER
*       MOV     R3, R1
*       BL      @SEROUT         OUTPUT CR
*       LI      R0, LF          GET LINE FEED
OUTNEXT
        MOV     R3, R1
        BL      @SEROUT         OUTPUT CURRENT CHARACTER
        JMP     OUTLOOP         GO GET MORE
*
EXIT
        SPOP    R11               RECOVER RETURN ADDRESS
        B       *R11              RETURN TO CALLER
        PAGE
*
*************************************************************
*
* OUTPUT CR/LF PAIR OUTPUT
*
* OUTPUT A CR/LF PAIR TO THE CONSOLE (SERIAL 0).
*
* INPUT:
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* CR/LF IS OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
OUTCRLF
        LI      R0, CRLFST
        B       @OUTSTR           TAIL RECURSION
        PAGE
*
*************************************************************
*
* GET A LINE FROM THE CONSOLE
*
* THIS ROUTINE WILL GET A LINE OF CHARACTERS FROM THE CONSOLE
* AND WILL CONTINUE UNTIL EITHER THE BUFFER IS FULL OR A
* CARRIAGE RETURN IS RECEIVED.
*
* INPUT:
* R0:  POINTER TO BUFFER TO FILL
* R1:  LENGTH OF BUFFER
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  0    INDICATES THAT END OF BUFFER REACHED
*      000D INDICATES THAT A CARRIAGE RETURN CAUSED RETURN
*      FFFF INDICATES THAT THERE WAS AN ERROR
*
* REGISTERS AFFECTED:
* R0, R1, R2, R3, R4, R5, R6, R7, R8, R11
*
*************************************************************
*
* A VECTOR OF 32-BYTES THAT INDICATE IF A CONTROL CHARACTER IS
* TO CAUSE GETLINE TO EXIT.
* BY HAVING A VECTOR OF BYTES SIMPLIFIES THE CODE VERSUS
* USING OTHER REPRESENTATIONS.
*
GLTERM  BYTE    0               NUL
        BYTE    0               SOH (^A)
        BYTE    0               STX (^B)
        BYTE    1               ETX (^C)
        BYTE    0               EOT (^D)
        BYTE    0               ENQ (^E)
        BYTE    0               ACK (^F)
        BYTE    0               BEL (^G)
        BYTE    0               BS  (^H)
        BYTE    0               HT  (^I)
        BYTE    0               LF  (^J)
        BYTE    0               VT  (^K)
        BYTE    0               FF  (^L)
        BYTE    1               CR  (^M)
        BYTE    0               SO  (^N)
        BYTE    0               SI  (^O)
        BYTE    0               DLE (^P)
        BYTE    0               DC1 (^Q)
        BYTE    0               DC2 (^R)
        BYTE    0               DC3 (^S)
        BYTE    0               DC4 (^T)
        BYTE    0               NAK (^U)
        BYTE    0               SYN (^V)
        BYTE    0               ETB (^W)
        BYTE    0               CAN (^X)
        BYTE    0               EM  (^Y)
        BYTE    0               SUB (^Z)
        BYTE    1               ESC
        BYTE    0               FS
        BYTE    0               GS
        BYTE    0               RS
        BYTE    0               US
*
GETLINE
        SPUSH   R11             SAVE RETURN ADDRESS
*
        MOV     R0, R5          SAVE BUFFER ADDRESS
        MOV     R1, R8          SAVE BUFFER LENGTH
        CLR     R6              SET CURRENT CHARACTER COUNT
*
* PUT 0'S IN THE BUFFER
*
        MOV     R0, R2
        CLR     R0
GCLOOP
        MOVB    R0, *R2+
        DEC     R1
        JNE     GCLOOP
*
* INITIALIZE LOOP FOR GETTING CHARACTERS
*
* R4 = SERIAL PORT # OF CONSOLE
* R5 = CURRENT POINTER TO NEXT CHARACTER TO BE STORED
* R6 = NUMBER OF CHARACTERS REMAINING IN BUFFER
* R8 = BUFFER LENGTH
* R9 = LAST CHARACTER RECEIVED
*
        LI      R4, CONSOLE
        DEC     R8              LEAVE ROOM FOR TRAILING 0
        LI      R9, >00FF
*
GLOOP1
*
* SEE IF THE LAST CHARACTER CAUSES AN EXIT
*
        CI      R9, SPC         IS IT A CONTROL CHARACTER?
        JHE     GLCFUL          NO -- CHECK FOR FULL
        MOVB    @GLTERM(R9), R0 DOES IT CAUSE AN EXIT?
        JNE     GLEXIT          YES
*
* SEE IF BUFFER IS FULL
*
GLCFUL
        C       R6, R8          IS BUFFER FULL?
        JHE     GLFULL          YES -- EXIT, NO MORE ROOM
*
        MOV     R4, R1          NO -- GET ANOTHER CHARACTER
        BL      @SERGET
*
        CI      R0, >FFFF       ERROR?
        JEQ     GLRETN          YES -- EXIT
*
        MOV     R0, R1
        SLA     R1, 8
        MOVB    R1, *R5         NO -- STORE THE CHARACTER
        INC     R5
        INC     R6
*
        MOV     R0, R9          SAVE IT FOR LATER
        CI      R0, SPC         CONTROL CHARACTER?
        JL      GLCTL           YES -- FIGURE OUT HOW TO ECHO IT
*
        CI      R0, DEL         NO -- DELETE?
        JEQ     GLBS            YES -- PROCESS BACKSPACE
*
        MOV     R4, R1
        BL      @SEROUT
        JMP     GLOOP1
*
* ECHO CONTROL CHARACTERS
* MOST CONTROL CHARACTERS ARE ECHOED BY OUTPUTTING A ^<CHAR>
* WHERE <CHAR> IS THE CHARACTER RECIEVED ADDED WITH '@'
*
* THERE ARE SEVERAL CONTROL CHARACTERS THAT ARE HANDLED
* DIFFERENTLY.  THOSE ARE:
* CR: CAUSES THIS ROUTINE TO EXIT
* ESC: ECHO'S A '$'
* BS: IF CCNT > 0, THEN THE STRING BS, SPC, BS IS ECHOED AND THE
*     CURRENT POINTER IS DECREMENTED AS WELL AS THE CHARACTER COUNT
*
GLCTL
        CI      R0, CR          CARRIAGE RETURN?
        JEQ     GLCRLF          YES -- PROCESS CARRIAGE RETURN
        CI      R0, ESC         NO -- ESCAPE?
        JEQ     GLESC           YES -- PROCESS ESCAPE
        CI      R0, BS          NO -- BACKSPACE?
        JEQ     GLBS            YES -- PROCESS BACKSPACE
*
* EVERYTHING ELSE IS ^<CHAR>
*
        AI      R0, '@'         ADD IN '@' TO MAKE IT PRINTABLE
        MOV     R0, R7          SAVE IT
        MOV     R4, R1
        LI      R0, '^'         OUTPUT A '^' CHARACTER
        BL      @SEROUT
        MOV     R4, R1
        MOV     R7, R0          OUTPUT PRINTABLE CONTROL CHARACTER
GLCOUT
        BL      @SEROUT
        JMP     GLOOP1
*
* OUTPUT CR/LF FOR CARRIAGE RETURN
*
GLCRLF
        BL      @OUTCRLF
        JMP     GLOOP1
*
* OUTPUT '$' FOR ESCAPE
*
GLESC
        LI      R0, '$'
        MOV     R4, R1
        JMP     GLCOUT
*
* OUTPUT BS, SPC, BS TO ERASE THE PREVIOUS CHARACTER
* FIRST WE HAVE TO BACK UP OVER THE BS CHARACTER THAT
* WAS STORED IN THE BUFFER
*
GLBS
        DEC     R5
        CLR     R0
        MOV     R0, *R5
        DEC     R6
*
* SEE IF THERE ARE ANY CHARACTERS IN THE BUFFER
*
        JEQ     GLOOP1            BUFFER IS EMPTY
*
* ERASE PREVIOUS CHARACTER IN BUFFER
*
        DEC     R5
        DEC     R6
        MOV     R0, *R5
*
* ERASE PREVIOUS CHARACTER ON THE CONSOLE
*
        LI      R0, ERASE       OUTPUT A BS, SPC, BS STRING
        BL      @OUTSTR
        JMP     GLOOP1
*
GLFULL
        BL      @OUTCRLF        AUTOMATICALLY OUTPUT A CR/LF
        CLR     R0              INDICATE BUFFER FULL
        JMP     GLRETN          RETURN
*
GLEXIT
        MOV     R9, R0          RETURN TERMINATING CHARACTER
GLRETN
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
*
        PEND
        END
