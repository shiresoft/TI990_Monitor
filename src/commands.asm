        TITL '*** MONITOR COMMAND TABLE ***'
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
        COPY    'command-table.asm'
        COPY    'monitor-xops.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     CMDLB           COMMAND LINE BUFFER
        REF     CMD             POINTER TO COMMAND
        REF     NARGS           NUMBER OF ARGUMENTS
        REF     ARGS            POINTERS TO ARGUMENTS
*
        REF     FINDWS          FIND WHITE-SPACE
        REF     SKIPWS          SKIP WHITE-SPACE
        REF     STRCMP          STRING COMPARE
        REF     UPPER           CONVERT STRING TO UPPER CASE
*
        REF     HELPCMD
        REF     DUMPCMD
        REF     EXAMCMD
        REF     GOCMD
        REF     BRKCMD
        REF     REGCMD
        REF     LOADCMD
        REF     CONTCMD
        REF     VERSCMD
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     CMDTBL          COMMAND TABLE
        DEF     CMND            COMMAND PROCESSOR
*
        DEF     BADUNC          UNKNOWN COMMAND STRING
        DEF     BADARG          BAD ARGUMENT STRING
*
*************************************************************
*
* COMMAND TABLE
*
* THE COMMAND TABLE IS A LIST OF POINTERS TO COMMAND
* ENTRY STRUCTURES THAT ARE PROVIDED BY EACH COMMAND.
* THE LIST IS TERMINATED BY AN ENTRY WITH 0.
*
*************************************************************
CMDTBL
        DATA    HELPCMD         HELP COMMAND
        DATA    DUMPCMD         DUMP MEMORY COMMAND
        DATA    EXAMCMD         MEMORY EXAMINE COMMAND
        DATA    GOCMD           GO COMMAND
        DATA    BRKCMD          BREAK POINT COMMAND
        DATA    REGCMD          DUMP REGISTER COMMAND
*       DATA    LOADCMD         LOAD COMMAND
        DATA    CONTCMD         CONTINUE COMMAND
        DATA    VERSCMD         VERSION COMMAND
        DATA    0               END OF TABLE
*
*************************************************************
*
* PROCESS A COMMAND LINE
*
* THIS ROUTINE WILL PROCESS A COMMAND LINE AND CALL THE
* APPROPRIATE ROUTINE TO PERFORM THE COMMAND.
*
* INPUT:
* CMDLB     COMMAND LINE BUFFER CONTAINING THE COMMAND LINE
*           TO BE PROCESSED
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* DETERMINED BY THE COMMAND
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
CMND
        SPUSH   R11
*
* INITIALIZE COMMAND PARAMETERS
*
        CLR     @CMD
        CLR     @NARGS
        LI      R0, 4
        LI      R1, ARGS
CLRARG
        CLR     *R1
        DEC     R0
        JNE     CLRARG
*
        LI      R0, CMDLB
        BL      @UPPER          CONVERT COMMAND LINE TO UPPER CASE
        LI      R0, CMDLB
        BL      @SKIPWS         SKIP OVER LEADING WHITE-SPACE
        MOVB    *R0, R1         EMPTY STRING?
        JEQ     CEXIT           YES -- EXIT
        MOV     R0, @CMD        NO -- SAVE POINTER TO COMMAND
        BL      @FINDWS         FIND WHITE-SPACE
        MOVB    *R0, R1         END OF LINE?
        JEQ     FCMD            YES -- FIND WHICH COMMAND IT IS
        CLR     R3
        MOVB    R3, *R0         NO -- PUT A NUL AT END OF COMMAND
        INC     R0
        LI      R8, 4           GET ARGUMENTS
        LI      R7, ARGS
CGARGS
        BL      @SKIPWS         SKIP OVER WHITE SPACE
        MOVB    *R0, R1         END OF LINE?
        JEQ     FCMD            YES -- HAVE ALL ARGUMENTS
        MOV     R0, *R7         NO -- SAVE POINTER TO ARGUMENT
        INCT    R7
        BL      @FINDWS
        CLR     R3
        MOVB    R3, *R0
        INC     R0
        INC     @NARGS
        DEC     R8
        JNE     CGARGS
*
FCMD
        LI      R8, CMDTBL      SEARCH FOR COMMAND
FCLOOP
        MOV     *R8, R7         POINT TO COMMAND STRUCTURE
        JEQ     NOTFND          NOT FOUND ERROR
        MOV     @CMDSTR(R7), R0 GET COMMAND STRING
        MOV     @CMD, R1        COMMAND FROM COMMAND LINE
        BL      @STRCMP         MATCH?
        MOV     R0, R0
        JEQ     CMDFND          YES -- GO DO THE COMMAND
        MOV     @CMDSHT(R7), R0 NO -- GET SHORT COMMAND STRING
        MOV     @CMD, R1        COMMAND FROM COMMAND LINE
        BL      @STRCMP         MATCH?
        MOV     R0, R0
        JEQ     CMDFND          YES -- GO DO THE COMMAND
        INCT    R8              NO -- GO TO NEXT COMMAND
        JMP     FCLOOP
CEXIT
        SPOP    R11
        B       *R11            RETURN TO CALLER
*
NOTFND
        IOUTSTR BADUNC          OUTPUT BAD COMMAND ERROR
        JMP     CEXIT
*
CMDFND
        MOV     R7, R0          POINT TO THE COMMAND TABLE ENTRY
        MOV     @CMDFN(R7), R3
        BL      *R3             CALL THE COMMAND PROCESSOR
        JMP     CEXIT
*
* GENERAL COMMAND ERROR STRINGS
*
BADUNC  TEXT    '*** ERROR: UNKNOWN COMMAND ***'
        BYTE    CR, LF, 0
*
BADARG  TEXT    '*** ERROR: UNKNOWN ARGUMENT ***'
        BYTE    CR, LF, 0
*
        EVEN
*
        PEND
        END
