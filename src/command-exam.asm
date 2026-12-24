        TITL '*** MONITOR MEMORY EXAM COMMAND ***'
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
        COPY    'monitor-xops.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     STRCMP          STRING COMPARE
        REF     HTOI            CONVERT HEX STRING TO BINARY
        REF     GETNBL          CONVERT A CHARACTER TO A NIBBLE
*
        REF     NARGS           NUMBER OF ARGUMENTS
        REF     ARGS            POINTERS TO ARGUMENTS
        REF     BADARG          BAD ARGUMENT STRING
*
        REF     MONT1           MONITOR TEMPORARY VARIABLE
        REF     MONT2           MONITOR TEMPORARY VARIABLE
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     EXAMCMD
        DEF     EXAMFN            XXX: DEBUG
        DEF     GETWRD            XXX: DEBUG
        DEF     PUTWRD            XXX: DEBUG
        DEF     SKPWRD            XXX: DEBUG
        DEF     GETBYT            XXX: DEBUG
        DEF     PUTBYT            XXX: DEBUG
        DEF     SKPWRD            XXX: DEBUG
        DEF     GETHEX            XXX: DEBUG
*
*************************************************************
*
* MEMORY EXAMINE COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE MEMORY EXAMINE COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
EXAMCMD
        DATA    ECMDST
        DATA    ECMDSS
        DATA    1
        DATA    EXAMFN
        DATA    EXAMLS
        DATA    EXAMSS
*
*************************************************************
*
* TABLE THAT DEFINES HOW THE EXAMINE COMMAND WILL OPERATE
* DEPENDING UPON IF WORDS OR BYTES ARE BEING EXAMINED.
*
*************************************************************
        DORG    0
GETFN  DATA     0               GET DATA FUNCTION
PUTFN  DATA     0               PUT DATA FUNCTION
SKIPFN DATA     0               SKIP LOCATION FUNCTION
NUMDIG DATA     0               NUMBER OF HEX DIGITS TO ACCEPT
        RORG
*
* TABLE WHEN EXAMINING WORDS
*
EXWRDS  DATA GETWRD, PUTWRD, SKPWRD, 4
*
* TABLE WHEN EXAMINING BYTES
*
EXBYTS  DATA GETBYT, PUTBYT, SKPBYT, 2
*
*************************************************************
*
* ROUTINE FOR GETTING A WORD
*
* THIS ROUTINE WILL GET HEX DIGITS (UP TO 4) AND RETURN THE
* BINARY VALUE.
*
* INPUT:
*      R6   ADDRESS OF MEMORY LOCATION TO BE EXAMINED
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
GETWRD
        SPUSH   R11
*
        IOUTHEX *R6
*
        SPOP    R11
        B    *R11
*
*************************************************************
*
* ROUTINE FOR PUTTING A WORD
*
* THIS ROUTINE WILL PUT A WORD INTO THE INDICATED MEMORY LOCATION.
*
* INPUT:
*      R0   WORD TO PUT INTO MEMORY
*      R6   ADDRESS TO BE STORED INTO
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R6   UPDATED TO NEXT ADDRESS
*
* REGISTERS AFFECTED:
* R6, R11
*
*************************************************************
*
PUTWRD
*
        MOV     R0, *R6+
*
        B       *R11
*
*************************************************************
*
* ROUTINE FOR SKIPPING A WORD
*
* THIS ROUTINE WILL SKIP A WORD WHEN A LOCATION ISN'T TO BE
* STORED INTO.
*
* INPUT:
*      R6   ADDRESS TO BE STORED INTO
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R6   UPDATED TO NEXT ADDRESS
*
* REGISTERS AFFECTED:
* R6, R11
*
*************************************************************
*
SKPWRD
*
        INCT    R6
*
        B       *R11
*
*************************************************************
*
* ROUTINE FOR GETTING A BYTE
*
* THIS ROUTINE WILL GET HEX DIGITS (UP TO 2) AND RETURN THE
* BINARY VALUE.
*
* INPUT:
*      R6   ADDRESS OF MEMORY LOCATION TO BE EXAMINED
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
GETBYT
        SPUSH   R11
*
        MOVB    *R6, R0         GET THE BYTE
        IOUTHX2 		* OUTPUT THE BYTE
*
        SPOP    R11
        B       *R11
*
*************************************************************
*
* ROUTINE FOR PUTTING A BYTE
*
* THIS ROUTINE WILL PUT A BYTE INTO THE INDICATED MEMORY LOCATION.
*
* INPUT:
*      R0   BYTE TO PUT INTO MEMORY
*      R6   ADDRESS TO BE STORED INTO
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R6   UPDATED TO NEXT ADDRESS
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
PUTBYT
*
        SWPB    R0
        MOVB    R0, *R6+
*
        B       *R11
*
*************************************************************
*
* ROUTINE FOR SKIPPING A BYTE
*
* THIS ROUTINE WILL SKIP A BYTE WHEN A LOCATION ISN'T TO BE
* STORED INTO.
*
* INPUT:
*      R6   ADDRESS TO BE STORED INTO
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R6   UPDATED TO NEXT ADDRESS
*
* REGISTERS AFFECTED:
* R6, R11
*
*************************************************************
*
SKPBYT
*
        INC     R6
*
        B       *R11
*
*************************************************************
*
* ROUTINE FOR GETTING HEX DIGITS
*
* THIS ROUTINE WILL GET HEX DIGITS UP TO WHAT IS NEEDED FOR
* WORDS/BYTES.
*
* INPUT:
*      R8   FUNCTION TABLE TO BE USED
*      R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R0   BINARY VALUE OF HEX DIGITS
*      R1   0: INDICATES HEX DIGITS FOUND
*           NON-ZERO: INDICATES NO HEX DIGITS FOUND
*      R2   CHARACTER FOLLOWING HEX DIGITS
*
* REGISTERS AFFECTED:
* R0, R1, R2, R4, R5, R11
*
*************************************************************
*
GETHEX
*
        SPUSH   R11
*
        MOV     @NUMDIG(R8), R4
        CLR     R5
*
GHLOOP
        IGETCH
        CI      R0, >FFFF       ERROR?
        JEQ     GHERR           YES -- EXIT
        MOV     R0, R2          NO -- SAVE CHARACTER
        BL      @GETNBL         GET A NIBBLE
        MOV     R0, R0          WAS THERE ONE?
        JNE     GHDONE          NO -- EXIT
        SLA     R5, 4           YES -- MAKE ROOM
        SOC     R1, R5          OR IN THE NIBBLE
        DEC     R4              MAX DIGITS?
        JNE     GHLOOP          NO -- CONTINUE
*
        IGETCH      	        YES -- GET ANOTHER CHARACTER
        MOV     R0, R2
*
GHDONE
        CLR     R1
        C       R4, @NUMDIG(R8)
        JNE     GHAVE
        SETO    R1
GHAVE
        MOV     R5, R0
GHEXIT
        SPOP    R11
        B       *R11
*
GHERR
        CLR     R0
        SETO    R1
        CLR     R2
        JMP     GHEXIT
*
*************************************************************
*
* PROCESS MEMORY EXAM COMMAND
*
* THIS ROUTINE WILL PROCESS THE MEMORY EXAM COMMAND.  THE MEMORY
* EXAM COMMAND ALLOWS FOR THE EXAMINATION AND MODIFICATION OF
* MEMORY.  IT ASSUMES THAT NARGS AND ARGS HAVE BEEN SETUP PRIOR
* TO THIS CALL.
*
* THE MEMORY EXAMINE COMMAND HAS THE FOLLOWING FORM:
*      EXAM [WORDS | BYTES] START-ADDR
*      E [WORDS | BYTES] START-ADDR
*
* IT WILL DISPLAY A WORD OR BYTE STARTING AT THE INDICATED ADDRESS.
* IT WILL THEN WAIT FOR A VALUE TO BE ENTERED.  IF ENTERED, THE
* MEMORY LOCATION WILL BE CHANGED TO CONTAIN THE NEW VALUE.  IF A
* SPACE IS ENTERED, THE NEXT MEMORY LOCATION IS DISPLAYED.  IF NO
* VALUE IS ENTERED BEFORE THE SPACE, THE CURRENT MEMORY LOCATION IS
* NOT MODIFIED BEFORE DISPLAYING THE NEXT MEMORY LOCATION.  IF A
* CARRIAGE RETURN IS ENTERED, THE EXAMINE COMMAND IS TERMINATED.
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R3, R4, R6, R7, R8, R11
*
*************************************************************
*
EXAMFN
        SPUSH   R11
*
* SEE IF THERE ARE ARGUMENTS
*
        MOV     @NARGS, R0      ANY ARGUMENTS?
        JEQ     NOARGS          NO -- ERROR
*
* ASSUME OUTPUT IS FOR WORDS
*
        LI      R7, ARGS
        LI      R8, EXWRDS
*
* DETERMINE IF FIRST ARGUMENT IS 'WORDS'
*
        LI      R0, WORDST
        MOV     *R7, R1
        BL      @STRCMP
        JNE     ECHBYT
        INCT    R7              MOVE TO NEXT ARG
        DEC     @NARGS
        JEQ     NOARGS          MISSING ARGUMENTS
        JMP     EGSTAD          GET START ADDRESS
ECHBYT
        LI      R0, BYTEST
        MOV     *R7, R1
        BL      @STRCMP
        JNE     EGSTAD          GET START ADDRESS
        LI      R8, EXBYTS
        INCT    R7
        DEC     @NARGS
        JEQ     NOARGS
*
* GET THE STARTING ADDRESS
*
EGSTAD
        MOV     *R7, R0
        BL      @HTOI
        CI      R8, EXWRDS      DOING WORDS?
        JNE     ELPINI          NO -- KEEP ADDR AS-IS
        ANDI    R1, >FFFE       YES -- MAKE SURE IT'S EVEN
ELPINI
        MOV     R1, R6
        LI      R2, ' '
        MOV     R2, R3
*
ELOOP
        IOUTCRLF
*
        C       R2, R3          DONE?
        JEQ     DONE            YES -- EXIT
        IOUTHEX R6              NO -- DISPLAY ADDRESS
        IOUTSTR COLNSP
        MOV     @GETFN(R8), R4
        BL      *R4             GET AND DISPLAY OLD VALUE
*
        LI      R0, ' '
        IOUTCH
*
* GET HEX DIGITS UNTIL A NON-HEX DIGIT IS ENCOUNTERED
*
        BL      @GETHEX         GET HEX DIGITS
        MOV     R1, R1          WERE ANY ENTERED?
        JNE     NOSTOR          NO -- SKIP CURRENT ADDRESS
        MOV     @PUTFN(R8), R4
        BL      *R4             YES -- STORE IT
        JMP     ELOOP
*
DONE
        IOUTCRLF
*
        SPOP    R11
        B       *R11
*
NOSTOR
        CI      R2, ' '         SKIP THE ADDRESS
        JNE     DONE
        MOV     @SKIPFN(R8), R4
        BL      *R4             SKIP THE ADDRESS
        JMP     ELOOP
*
NOARGS
        IOUTSTR BADARG          OUTPUT BAD ARGUMENT ERROR
        JMP     DONE
*
ECMDST  TEXT    'EXAM'
        BYTE    0
*
ECMDSS  BYTE    'E', 0
*
BYTEST  TEXT    'BYTES'
        BYTE    0
*
WORDST  TEXT    'WORDS'
        BYTE    0
*
EXAMLS  TEXT    'EXAM PROVIDES FOR EXAMINING/MODIFYING MEMORY AT A'
        BYTE    CR, LF
        TEXT    'STARTING ADDRESS.  IT ALLOWS FOR EXAMINING MEMORY'
        BYTE    CR, LF
        TEXT    'AS BYTES OR WORDS.  IF NOT SPECIFIED, WORDS WILL'
        BYTE    CR, LF
        TEXT    'BE EXAMINED.'
        BYTE    CR, LF, 0
*
EXAMSS  TEXT    '    EXAM [WORDS | BYTES] START-ADDR'
        BYTE    CR, LF,
        TEXT    '    D [WORDS | BYTES] START-ADDR'
        BYTE    CR, LF, 0
*
COLNSP  BYTE    ':'
SPACE   BYTE    ' ', 0
*
        EVEN
*
        PEND
        END
