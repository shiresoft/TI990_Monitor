        TITL '*** MONITOR DUMP REGISTERS COMMAND ***'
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
        REF     OUTWPS          OUTPUT WP, PC, ST REGISTERS
        REF     OUTREGS         OUTPUT WORKSPACE REGISTERS
*
        REF     USRWS           USER'S WORKSPACE POINTER
        REF     USRPC           USER'S PC
        REF     USRST           USER'S ST
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     REGCMD
*
*************************************************************
*
* REGISTER COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE REGISTER COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
REGCMD
        DATA    RCMDST
        DATA    RCMDSS
        DATA    0
        DATA    REGSFN
        DATA    REGSLS
        DATA    REGSSS
*
*************************************************************
*
* PROCESS REGISTER COMMAND
*
* THIS ROUTINE WILL PROCESS THE REGISTER COMMAND.  THE REGISTER
* COMMAND WILL DISPLAY ALL OF THE 'USER' REGISTERS.
*
* IT ASSUMES THAT NARGS AND ARGS HAVE BEEN SETUP PRIOR TO THIS CALL.
*
* THE VERSION COMMAND HAS THE FOLLOWING FORM:
*      REGS
*      R
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R3, R11
*
*************************************************************
*
REGSFN
        SPUSH   R11
*
* OUTPUT THE WP, PC AND ST FIRST
*
        IOUTWPS @USRWS, @USRPC, @USRST
        IOUTCRLF
*
* OUTPUT THE REGISTERS
*
        IOUTREGS @USRWS
*
        SPOP    R11
        B       *R11
*
RCMDST  TEXT    'REGS'
        BYTE    0
*
RCMDSS  BYTE    'R', 0
*
*
REGSLS  TEXT    'REGS PRINTS OUT ALL OF THE USER REGISTERS'
        BYTE    CR, LF, 0
*
REGSSS  TEXT    '    REGS'
        BYTE    CR, LF,
        TEXT    '    R'
        BYTE    CR, LF, 0
*
        EVEN
*
        PEND
        END
