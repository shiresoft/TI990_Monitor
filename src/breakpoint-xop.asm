        TITL '*** BREAKPOINT XOP ROUTINES ***'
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
        COPY    'registers.asm'
        PAGE
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     HITBRK
        REF     MONENT
*
        REF     MXOPST
        REF     BRKPNT
        REF     USRWRK
        REF     USRPC
        REF     USRST
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     BRKXOP
        PAGE
*
*************************************************************
*
* BREAKPOINT XOP INTERFACE
*
* THIS ROUTINE IS CALLED WHEN A BREAKPOINT IS HIT.  THE
* BREAKPOINT INSTRUCTION IS IMPLEMENTED AS AN XOP
* INSTRUCTION.
*
* INPUT:
*      NONE
*
* OUTPUT:
*      REPORTS IF THE BREAKPOINT WAS HIT.
*
*************************************************************
*
BRKXOP
*
* SETUP R10 AS THE STACK POINTER (ALL MONITOR XOP'S SHARE THE
* SAME STACK).  IT IS ESTABLISHED HERE IN CASE A PREVIOUS MONITOR
* XOP DID NOT CLEAN UP THE STACK BEFORE EXITING THE XOP.
*
        LI      R10, MXOPST       INITIALIZE STACK POINTER
*
* RESET THE BREAKPOINTS
*
        BL      @HITBRK
*
* COPY XOP'S WORKSPACE OVER TO USER'S WORKSPACE
*
        LI      R0, WSSIZE
        LI      R1, USRWRK
        MOV     R12, R2
BCLOOP
        MOV     *R2+, *R1+
        DECT    R0
        JNE     BCLOOP
*
* UPDATE THE PC THAT EXECUTED THE XOP
*
        DECT    R14
*
* SAVE USER'S PC AND ST
*
        MOV     R14, @USRPC
        MOV     R15, @USRST
*
* FIND THE BREAKPOINT THAT WAS HIT
*
        LI      R0, NUMBRK
        LI      R1, BRKPNT
BXLOOP
        C       R14, @BRKADR(R1)  THIS BREAKPOINT?
        JEQ     FNDBRK            YES -- DEAL WITH IT
        AI      R1, BRKLEN        NO -- MOVE TO NEXT BREAKPOINT
        DEC     R0                DONE?
        JNE     BXLOOP            NO -- CONTINUE
*
* MANUAL BREAKPOINT
*
        IOUTSTR NOBREAK           NO BREAKPOINT FOUND
BRKST
        IOUTWPS R13, R14, R15     OUTPUT WHERE XOP WAS FOUND
        B       @MONENT           GO TO MONITOR
*
* INDICATE BREAKPOINT WAS HIT
*
FNDBRK
        IOUTSTR BREAKS            INDICATE BREAKPOINT WAS HIT
        JMP     BRKST
*
NOBREAK TEXT    'BREAK'
        DATA    CR, LF, 0
*
BREAKS  TEXT    'BREAKPOINT'
        DATA    CR, LF, 0
*
        EVEN
*
        PEND
        END
