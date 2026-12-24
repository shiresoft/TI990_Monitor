        TITL '*** MONITOR GO COMMAND ***'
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
        COPY    'registers.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     STRCMP          STRING COMPARE
        REF     HTOI            CONVERT HEX STRING TO BINARY
        REF     RUNBRK          SET BREAKPOINTS PRIOR TO RUNNING
*
        REF     NARGS           NUMBER OF ARGUMENTS
        REF     ARGS            POINTERS TO ARGUMENTS
        REF     BADARG          BAD ARGUMENT STRING
*
        REF     USRWS           POINTER TO USER'S INITIAL WORKSPACE
        REF     USRPC           USER'S INITIAL PC
        REF     USRST           USER'S INITIAL STATUS
        REF     USRWRK          USER'S INITIAL WORKSPACE
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     GOCMD
*
*************************************************************
*
* GO COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE GO COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
GOCMD
        DATA    GCMDST
        DATA    GCMDSS
        DATA    1
        DATA    GOFN
        DATA    GOLS
        DATA    GOSS
*
*************************************************************
*
* PROCESS GO COMMAND
*
* THIS ROUTINE WILL PROCESS THE GO COMMAND.  THE GO COMMAND
* STARTS EXECUTION OF A PROGRAM.  IT ASSUMES THAT NARGS AND
* ARGS HAVE BEEN SETUP PRIOR TO THIS CALL.
*
* THE GO COMMAND HAS THE FOLLOWING FORM:
*      GO ADDR
*      G ADDR
*
* IT WILL START EXECUTION AT THE SPECIFIED ADDRESS.
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
GOFN
        SPUSH   R11
*
* SEE IF THERE ARE ARGUMENTS
*
        MOV     @NARGS, R0      ANY ARGUMENTS?
        JEQ     NOARGS          NO -- ERROR
        LI      R7, ARGS
*
* GET THE STARTING ADDRESS
*
        MOV     *R7, R0
        BL      @HTOI
        ANDI    R1, >FFFE       MAKE IT EVEN
        MOV     R1, @USRPC
*
* SET STATUS
*
        STST    R0
        ANDI    R0, INTMSK
        MOV     R0, @USRST
*
* SETUP WORKSPACE FOR CODE THAT IS TO BE RUN
*
        CLR     R0
        LI      R1, USRWRK
        MOV     R1, @USRWS
        LI      R2, WSSIZE
GOCLR
        MOV     R0, *R1+
        DECT    R2
        JNE     GOCLR
*
* SET BREAKPOINTS
*
        BL      @RUNBRK
*
* START EXECUTION AT ADDRESS SPECIFIED IN THE COMMAND
*
        MOV     @USRWS, R13
        MOV     @USRPC, R14
        MOV     @USRST, R15
        RTWP
*
DONE
        SPOP    R11
        B       *R11
*
NOARGS
        IOUTSTR BADARG          OUTPUT BAD ARGUMENT ERROR
        JMP     DONE
*
GCMDST  TEXT    'GO'
        BYTE    0
*
GCMDSS  BYTE    'G', 0
*
*
GOLS   TEXT     'GO PROVIDES FOR A MEANS OF STARTING EXECUTION AT A'
        BYTE    CR, LF
        TEXT    'SPECIFIED ADDRESS.'
        BYTE    CR, LF, 0
*
GOSS   TEXT     '    GO ADDR'
        BYTE    CR, LF,
        TEXT    '    G ADDR'
        BYTE    CR, LF, 0
*
        EVEN
*
        PEND
        END
