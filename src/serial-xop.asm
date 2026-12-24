        TITL '*** SERIAL XOP ROUTINES ***'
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
        PAGE
        COPY    'registers.asm'
        PAGE
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     SERBAUD           SET BAUD RATE
        REF     SEROUT            OUTPUT CHARACTER ON SERIAL PORT
        REF     SERGET            GET A CHARACTER FROM A SERIAL PORT
        REF     MXOPST            MONITOR XOP STACK
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     SERXOP            SERIAL XOP INTERFACE
        PAGE
*
* SERIAL FUNCTION TABLE
*
SERFN   DATA    SERBAUD
        DATA    SEROUT
        DATA    SERGET
NUMFNS  EQU     ($-SERFN)/2      NUMBER OF FUNCTIONS IN TABLE

*
*************************************************************
*
* SERIAL XOP INTERFACE
*
* THIS ROUTINE PROVIDES ACCESS TO THE SERIAL ROUTINES VIA
* AN XOP INSTRUCTION.
*
* INPUT:
* R11: ARGUMENT TO XOP INSTRUCTION.  CONTAINS THE CONSOLE FUNCTION
*      TO BE IMPLEMENTED
*
* OUTPUT:
* INDICATED CONSOLE OPERATION IS PERFORMED.
*
*************************************************************
*
SERXOP
        CI      R11, NUMFNS       IS FUNCTION INDEX WITHIN RANGE?
        JHE     ERROR             NO -- INDICATE AN ERROR
        SLA     R11, 1            YES -- MAKE INTO AN INDEX
*
* COPY CALLER'S REGISTERS INTO CURRENT REGISTERS
* R0 AND R1 ARE ALWAYS COPIED REGARDLESS OF WHAT THE
* UNDERLYING CONSOLE ROUTINE REQUIRES.
*
        MOV     @R0OFF(R13), R0
        MOV     @R1OFF(R13), R1
*
* SETUP R10 AS THE STACK POINTER (ALL MONITOR XOP'S SHARE THE
* SAME STACK).  IT IS ESTABLISHED HERE IN CASE A PREVIOUS MONITOR
* XOP DID NOT CLEAN UP THE STACK BEFORE EXITING THE XOP.
*
        LI      R10, MXOPST       INITIALIZE STACK POINTER
*
        MOV     @SERFN(R11), R11
        BL      *R11              CALL THE INDICATED CONSOLE ROUTINE
*
* CURRENT R0 IS PLACED BACK IN CALLER'S R0
*
EXIT
        MOV     R0, @R0OFF(R13)
        RTWP                     RETURN TO CALLER
*
ERROR
        SETO    R0                INDICATE AN ERROR
        JMP     EXIT
*
        PEND
        END
