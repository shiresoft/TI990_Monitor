        TITL '*** MONITOR DUMP COMMAND ***'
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
        DEF     DUMPCMD
*
        DEF     DUMPFN            XXX: DEBUG
        DEF     DMPWRDS           XXX: DEBUG
        DEF     DMPBYTS           XXX: DEBUG
        DEF     DMPCHR            XXX: DEBUG
*
*************************************************************
*
* DUMP COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE DUMP COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
DUMPCMD
        DATA    DCMDST
        DATA    DCMDSS
        DATA    3
        DATA    DUMPFN
        DATA    DUMPLS
        DATA    DUMPSS
*
*************************************************************
*
* PROCESS DUMP COMMAND
*
* THIS ROUTINE WILL PROCESS THE DUMP COMMAND.  THE DUMP
* COMMAND DUMPS MEMORY.  IT ASSUMES THAT NARGS AND ARGS
* HAVE BEEN SETUP PRIOR TO THIS CALL.
*
* THE DUMP COMMAND HAS THE FOLLOWING FORM:
*      DUMP [WORDS | BYTES] START-ADDR [NUM-BYTES]
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R5, R6, R7, R8, R11
*
*************************************************************
*
DUMPFN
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
        LI      R8, DMPWRDS
        LI      R5, 256         DEFAULT NUMBER OF BYTES TO DUMP
*
* DETERMINE IF FIRST ARGUMENT IS 'WORDS'
*
        LI      R0, WORDST
        MOV     *R7, R1
        BL      @STRCMP
        JNE     DCHBYT
        INCT    R7              MOVE TO NEXT ARG
        DEC     @NARGS
        JEQ     NOARGS          MISSING ARGUMENTS
        JMP     DGSTAD          GET START ADDRESS
DCHBYT
        LI      R0, BYTEST
        MOV     *R7, R1
        BL      @STRCMP
        JNE     DGSTAD          GET START ADDRESS
        LI      R8, DMPBYTS
        INCT    R7
        DEC     @NARGS
        JEQ     NOARGS
*
* GET THE STARTING ADDRESS
*
DGSTAD
        MOV     *R7, R0
        BL      @HTOI
        CI      R8, DMPWRDS
        JNE     DGNXTA
        ANDI    R1, >FFFE
DGNXTA
        MOV     R1, R6
        INCT    R7
        DEC     @NARGS
        JEQ     DADDR           ACTUALLY DUMP THE INDICATED MEMORY
*
* GET THE NUMBER OF BYTES/WORDS TO DUMP
*
        MOV     *R7, R0
        BL      @HTOI
        MOV     R1, R5
*
* DUMP INDICATED MEMORY RANGE
*
DADDR
        IOUTHEX R6              OUTPUT ADDRESS
        IOUTSTR  COLNST         OUTPUT :
        MOV     R6, R0
        MOV     R5, R1
        BL      *R8             DUMP 16 BYTES OF MEMORY
*
* DUMP CHARACTER VERSION OF MEMORY
*
        MOV     R6, R0
        MOV     R5, R1
        BL      @DMPCHR         DUMP CHARACTERS
        CI      R5, 16          DONE?
        JLE     DONE            YES -- EXIT
        AI      R6, 16          NO -- MOVE TO NEXT ADDRESS
        AI      R5, -16         DECREMENT BYTES REMAINING
        JMP     DADDR
*
DONE
        SPOP    R11
        B       *R11
*
NOARGS
        IOUTSTR BADARG          OUTPUT BAD ARGUMENT ERROR
        JMP     DONE
*
*************************************************************
*
* DUMP 16 BYTES OF MEMORY AS WORDS
*
* THIS ROUTINE WILL DUMP 16 BYTES OF MEMORY AS WORDS.
*
* INPUT:
* R0   POINTER TO MEMORY TO BE DUMPED
* R1   REMAINING COUNT OF BYTES TO BE DUMPED
* R10  STACK POINTER
* R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R10, R11
*
* MONITOR VARIABLES USED:
* MONT1     USED FOR LINE CHARACTER COUNT
*
*************************************************************
*
DMPWRDS
        SPUSH   R11
*
* CONVERT BYTE COUNT TO WORDS.  ROUND UP IN CASE COUNT
* IS ODD.
*
        INC     R1
        SRL     R1, 1
*
* DUMP AT MOST 8 WORDS.
*
        LI      R2, 8
        MOV     R2, @MONT1      INITIALIZE WORD COUNT
        CLR     @MONT2          INITIALIZE REMAINING COUNT
*
        C       R1, R2          8 OR MORE WORDS TO DUMP?
        JHE     DWGO            YES -- COUNTS ALREADY DONE.
*
* COMPUTE REMAINDER IF COUNT < 8
*
        MOV     R1, @MONT1      SAVE WORD COUNT
        S       R2, R1
        MOV     R1, @MONT2      SAVE REMAINING COUNT
*
DWGO
        MOV     R0, R2
DWLOOP
        IOUTHEX *R2+            OUTPUT A WORD AS 4 HEX DIGITS
        LI      R0, ' '         OUTPUT A SPACE
        IOUTCH
*
        DEC     @MONT1          DONE?
        JNE     DWLOOP          NO -- CONTINUE
*
* OUTPUT SPACES IF THE ORIGINAL COUNT WAS NOT 8
*
DWSPCS
        MOV     @MONT2, @MONT2  ANY REMAINDER TO FILL OUT?
        JEQ     DWDONE
DWSLP
        IOUTSTR @DW5SPC         OUTPUT 5 SPACES
        DEC     @MONT2
        JNE     DWSLP
*
DWDONE
        SPOP    R11
        B       *R11
        JMP     DONE
*
*************************************************************
*
* DUMP 16 BYTES OF MEMORY AS BYTES
*
* THIS ROUTINE WILL DUMP 16 BYTES OF MEMORY AS BYTES.
*
* INPUT:
* R0   POINTER TO MEMORY TO BE DUMPED
* R1   REMAINING COUNT OF BYTES TO BE DUMPED
* R10  STACK POINTER
* R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R10, R11
*
* MONITOR VARIABLES USED:
* MONT1     USED FOR LINE BYTE COUNT
* MONT2     USED FOR REMAINING COUNT
*
*************************************************************
*
DMPBYTS
        SPUSH   R11
*
* DUMP AT MOST 16 BYTES.
*
        LI      R2, 16
        MOV     R2, @MONT1      INITIALIZE BYTE COUNT
        CLR     @MONT2          INITIALIZE REMAINING COUNT
*
        C       R1, R2          16 OR MORE BYTES TO DUMP?
        JHE     DBGO            YES -- COUNTS ALREADY DONE.
*
* COMPUTE REMAINDER IF COUNT < 16
*
        MOV     R1, @MONT1      SAVE BYTE COUNT
        S       R2, R1
        MOV     R1, @MONT2      SAVE REMAINING COUNT
*
DBGO
        MOV     R0, R2
DBLOOP
        MOVB    *R2+, R0
        SWPB    R0
        IOUTHX2 R0              OUTPUT A BYTE AS 2 HEX DIGITS
        LI      R0, ' '         OUTPUT A SPACE
        IOUTCH
*
        DEC     @MONT1          DONE?
        JNE     DBLOOP          NO -- CONTINUE
*
* OUTPUT SPACES IF THE ORIGINAL COUNT WAS NOT 16
*
DBSPCS
        MOV     @MONT2, @MONT2  ANY REMAINDER TO FILL OUT?
        JEQ     DBDONE
DBSLP
        IOUTSTR @DB3SPC         OUTPUT 3 SPACES
        DEC     @MONT2
        JNE     DBSLP
*
DBDONE
        SPOP    R11
        B       *R11
*
*************************************************************
*
* DUMP 16 BYTES OF MEMORY AS CHARACTERS
*
* THIS ROUTINE WILL DUMP 16 BYTES OF MEMORY AS CHARACTERS.
* IF THE CHARACTER IS A CONTROL CHARACTER A '.' WILL BE
* OUTPUT.  IF THE NUMBER OF BYTES IS LESS THAN 16, THE
* REMAINING CHARACTERS ARE FILLED WITH SPACES.
*
* INPUT:
* R0   POINTER TO MEMORY TO BE DUMPED
* R1   REMAINING COUNT OF BYTES TO BE DUMPED
* R10  STACK POINTER
* R11  RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R10, R11
*
* MONITOR VARIABLES USED:
* MONT1     USED FOR LINE CHARACTER COUNT
*
*************************************************************
*
DMPCHR
        SPUSH   R11
*
        SPUSH   R0
        SPUSH   R1
        IOUTSTR VBARST
        SPOP    R1
        SPOP    R0
*
        LI      R2, 16
        MOV     R2, @MONT1
        CLR     @MONT2
*
        C       R1, R2          16 OR MORE CHARACTERS TO DUMP?
        JHE     DCGO            YES -- COUNTS ALREADY DONE.
*
* COMPUTE REMAINDER IF COUNT < 16
*
        MOV     R1, @MONT1      SAVE BYTE COUNT
        S       R2, R1
        MOV     R1, @MONT2      SAVE REMAINING COUNT
*
DCGO
        MOV     R0, R2
DMPCHL
        CLR     R0
        MOVB    *R2, R0        GET A CHARACTER
        SWPB    R0
        CI      R0, ' '        CONTROL CHARACTER?
        JL      DCTLC          YES
        CI      R0, DEL        NO -- LAST PRINTABLE CHARACTER?
        JHE     DCTLC          YES
DMPCH
        IOUTCH  R0             OUTPUT THE CHARACTER
*
        INC     R2
        DEC     @MONT1         DONE?
        JNE     DMPCHL         NO -- CONTINUE
*
* CHECK FOR ANY REMAINDER
*
        MOV     @MONT2, R2
        JEQ     DCDONE
*
* HAVE SOME REMAINDER, SO OUTPUT THE REQUISIT NUMBER OF SPACES
*
DCSPCL
        LI      R0, ' '
        IOUTCH
        DEC     @MONT2
        JNE     DCSPCL
*
DCDONE
        IOUTSTR VBAREN
*
        SPOP    R11
        B       *R11
*
DCTLC
        LI      R0, '.'         OUTPUT A '.'
        JMP     DMPCH
*
DCMDST  TEXT    'DUMP'
        BYTE    0
*
DCMDSS  BYTE    'D', 0
*
BYTEST  TEXT    'BYTES'
        BYTE    0
*
WORDST  TEXT    'WORDS'
        BYTE    0
*
DUMPLS  TEXT    'DUMP OUTPUTS A MEMORY RANGE OF BYTES OR WORDS AT A'
        BYTE    CR, LF
        TEXT    'STARTING ADDRESS AND FOR AN INDICATED NUMBER OF BYTES.'
        BYTE    CR, LF
        TEXT    'IF NOT SPECIFIED, IT WILL DUMP WORDS.  IF COUNT OF'
        BYTE    CR, LF
        TEXT    'BYTES IS NOT SPECIFIED, IT WILL ASSUME 256.'
        BYTE    CR, LF, 0
*
DUMPSS  TEXT    '    DUMP [WORDS | BYTES] START-ADDR [NUM-BYTES]'
        BYTE    CR, LF,
        TEXT    '    D [WORDS | BYTES] START-ADDR [NUM-BYTES]'
        BYTE    CR, LF, 0
*
COLNST  TEXT    ':  '
        BYTE    0
*
VBARST  TEXT    ' |'
        BYTE    0
*
VBAREN  BYTE    '|', CR, LF, 0
*
DW5SPC  TEXT    '     '
        BYTE    0
*
DB3SPC  TEXT    '   '
        BYTE    0
        EVEN
*
        PEND
        END
