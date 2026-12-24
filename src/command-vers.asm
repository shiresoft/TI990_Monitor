        TITL '*** MONITOR VERSION COMMAND ***'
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
        REF     STRCMP          STRING COMPARE
        REF     HTOI            CONVERT HEX STRING TO BINARY
        REF     BANNER          OUTPUTS BANNER
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     VERSCMD
*
*************************************************************
*
* VERSION COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE VERSION COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
VERSCMD
        DATA    VCMDST
        DATA    VCMDSS
        DATA    0
        DATA    VERSFN
        DATA    VERSLS
        DATA    VERSSS
*
*************************************************************
*
* PROCESS VERSION COMMAND
*
* THIS ROUTINE WILL PROCESS THE VERSION COMMAND.  THE VERSION
* COMMAND WILL DISPLAY THE VERSION INFORMATION ABOUT THE ROM
* MONITOR.  IT ASSUMES THAT NARGS AND ARGS HAVE BEEN SETUP
* PRIOR TO THIS CALL.
*
* THE VERSION COMMAND HAS THE FOLLOWING FORM:
*      VERS
*      V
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
VERSFN
        SPUSH   R11
*
* OUTPUT BANNER WHICH HAS FULL VERSION INFORMATION
*
        BL      @BANNER
*
        SPOP    R11
        B       *R11
*
VCMDST  TEXT    'VERS'
        BYTE    0
*
VCMDSS  BYTE    'V', 0
*
*
VERSLS  TEXT    'VERS PRINTS OUT THE VERSION INFORMATION ABOUT THE'
        BYTE    CR, LF
        TEXT    'ROM MONITOR.'
        BYTE    CR, LF, 0
*
VERSSS  TEXT    '    VERS'
        BYTE    CR, LF,
        TEXT    '    V'
        BYTE    CR, LF, 0
*
        EVEN
*
        PEND
        END
