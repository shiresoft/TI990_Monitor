        TITL '*** MONITOR BREAKPOINT COMMAND ***'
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
        COPY    'breakpoint.asm'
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
        REF     SETBRK
*
        REF     NARGS           NUMBER OF ARGUMENTS
        REF     ARGS            POINTERS TO ARGUMENTS
        REF     BADARG          BAD ARGUMENT STRING
*
        REF     BRKPNT          BREAKPOINT ARRAY
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     BRKCMD
*
*************************************************************
*
* BREAKPOINT COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE BREAKPOINT COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
BRKCMD
        DATA    BCMDST
        DATA    BCMDSS
        DATA    2
        DATA    BRKFN
        DATA    BRKLS
        DATA    BRKSS
*
*************************************************************
*
* PROCESS BREAKPOINT COMMAND
*
* THIS ROUTINE WILL PROCESS THE BREAKPOINT COMMAND.  THE
* BREAKPOINT COMMAND MANAGED BREAKPOINTS.
*
* IT ASSUMES THAT NARGS AND ARGS HAVE BEEN SETUP PRIOR
* TO THIS CALL.
*
* THE BREAKPOINT COMMAND HAS THE FOLLOWING FORMS:
*      BREAK LIST             LISTS BREAKPOINTS
*      BREAK N                CLEARS BREAKPOINT N
*      BREAK N ADDR           SETS BREAKPOINT N TO ADDR
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE INDICATED MEMORY IS DUMPED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
BRKFN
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
*
* DETERMINE IF FIRST ARGUMENT IS 'LIST'
*
        LI      R0, LISTST
        MOV     *R7, R1
        BL      @STRCMP
        JEQ     BRKLST
*
* ARG IS THE BREAK POINT NUMBER
*
        MOV     *R7, R0
        BL      @HTOI           GET VALUE
        CI      R1, NUMBRK      IN RANGE?
        JHE     NOARGS          NO -- ERROR
        INCT    R7              MOVE TO NEXT ARG
        DEC     @NARGS          ANY LEFT?
        JEQ     BRKCLR          NO -- MUST CLEAR THE BREAKPOINT
        MOV     R1, R5          YES -- SAVE THE BREAKPOINT NUMBER
*
* ARG IS ADDRESS OF BREAKPOINT
*
        MOV     *R7, R0         GET NEXT ADDRESS
        BL      @HTOI
        ANDI    R1, >FFFE       MAKE IT AN EVEN NUMBER
*
* SET THE BREAKPOINT
*
        MOV     R5, R0
SETIT
        BL      @SETBRK
*
BRKEXIT
        SPOP    R11
        B       *R11
*
BRKCLR
        MOV     R1, R0
        CLR     R1
        JMP     SETIT
*
* LIST OUT THE SET BREAKPOINTS
*
BRKLST
        CLR     R5
        LI      R6, BRKPNT
BLLOOP
        MOV     @BRKADR(R6), R7 GET BREAKPOINT ADDRESS
        JEQ     BLNEXT          NOT SET -- GO TO NEXT ONE
        IOUTHX1 R5              OUTPUT BREAKPOINT NUMBER
        IOUTSTR CLNSPC
        IOUTHEX R7	        OUTPUT BREAKPOINT'S ADDRESS
        IOUTCRLF
*
BLNEXT
        AI      R6, BRKLEN
        INC     R5
        CI      R5, NUMBRK      DONE?
        JL      BLLOOP          NO -- CONTINUE
        JMP     BRKEXIT         YES -- EXIT
*
NOARGS
        IOUTSTR BADARG          OUTPUT BAD ARGUMENT ERROR
        JMP     BRKEXIT
*
BCMDST  TEXT    'BREAK'
        BYTE    0
*
BCMDSS  BYTE    'B', 0
*
LISTST  TEXT    'LIST'
        BYTE    0
*
BRKLS   TEXT    'BREAK MANAGES BREAKPOINTS.  IT CAN TAKE SEVERAL FORMS.'
        BYTE    CR, LF
        TEXT    'UP TO 4 BREAKPOINTS ARE SUPPORTED (0-3)'
        BYTE    CR, LF, 0
*
BRKSS   TEXT     '    BREAK LIST'
        BYTE    CR, LF
        TEXT    '    BREAK N'
        BYTE    CR, LF
        TEXT    '    BREAK N ADDR'
        BYTE    CR, LF, 0
*
CLNSPC  TEXT    ':  '
        BYTE    0
*

        EVEN
*
        PEND
        END
