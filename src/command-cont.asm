        TITL '*** MONITOR CONTINUE COMMAND ***'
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
        REF     RUNBRK          SET BREAKPOINTS PRIOR TO RUNNING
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
        DEF     CONTCMD
*
*************************************************************
*
* CONTINUE COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE CONTINUE COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
CONTCMD
        DATA    CCMDST
        DATA    CCMDSS
        DATA    0
        DATA    CONTFN
        DATA    CONTLS
        DATA    CONTSS
*
*************************************************************
*
* PROCESS CONTINUE COMMAND
*
* THIS ROUTINE WILL PROCESS THE CONTINUE COMMAND.  THE
* CONTINUE COMMAND WILL RESUME EXECUTION FROM ITS PREVIOUS
* POINT.  IF THIS IS NOT A CONTINUATION, AN ERROR WILL
* BE RETURNED.
*
* THE CONINTUE COMMAND HAS THE FOLLOWING FORM:
*      CONTINUE
*      C
*
* IT WILL START EXECUTION AT THE PREVIOUS ADDRESS.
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
CONTFN
        SPUSH   R11
*
* SET BREAKPOINTS
*
        BL      @RUNBRK
*
* START EXECUTION AT THE PREVIOUS ADDRESS
*
        MOV     @USRWS, R13
        MOV     @USRPC, R14
        MOV     @USRST, R15
        RTWP
*
        SPOP    R11
        B       *R11
*
CCMDST  TEXT    'CONTINUE'
        BYTE    0
*
CCMDSS  BYTE    'C', 0
*
*
CONTLS  TEXT    'CONTINUE RESUMES EXECUTION FROM THE PREVIOUS ADDRESS'
        BYTE    CR, LF, 0
*
CONTSS TEXT     '    CONTINUE'
        BYTE    CR, LF,
        TEXT    '    C'
        BYTE    CR, LF, 0
*
        EVEN
        PEND
        END
