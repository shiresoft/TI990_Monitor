        TITL '*** MONITOR MAIN LOOP ***'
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
        REF     CMND            COMMAND PROCESSOR
*
        REF     CMDLB
*
        REF     BUILTON
        REF     VERSION
        REF     AUTHOR
        REF     COPYRIGHT
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     MONENT          MAIN MONITOR ENTRY POINT
        DEF     BANNER          ROUTINE TO OUTPUT BANNER
*
*************************************************************
*
* MONITOR MAIN LOOP
*
* THIS ROUTINE IS THE MONITOR'S MAIN LOOP FOR PROCESSING
* COMMANDS.
*
* INPUT:
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0, R11
*
* NOTE: THIS ROUTINE DOES NOT NORMALLY RETURN
*
*************************************************************
*
MONENT
*
* OUTPUT THE BANNER
*
        BL      @BANNER
*
MLOOP
        IOUTSTR PROMPT
        IGETLINE CMDLB, 81
        CI      R0, CR          CARRIAGE RETURN?
        JEQ     DOCMND          YES -- DO COMMAND
        CI      R0, LF          NO -- LINE FEED?
        JEQ     DOCMND          YES -- DO COMMAND
        JMP     MLOOP           NO -- GO PROMPT AGAIN
*
* PROCESS THE COMMAND
*
DOCMND
        BL      @CMND
        JMP     MLOOP
*
*************************************************************
*
* OUTPUT A BANNER
*
* THIS ROUTINE OUTPUTS A BANNER WITH INFORMATION ABOUT THE
* MONITOR.
*
* INPUT:
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0, R11
*
*************************************************************
*
BANNER
        SPUSH   R11
*
        IOUTSTR HEADER
        IOUTSTR COPYRIGHT
        IOUTCRLF
        IOUTSTR VERSTR
        IOUTSTR VERSION
        IOUTCRLF
        IOUTSTR AUTHST
        IOUTSTR AUTHOR
        IOUTCRLF
        IOUTSTR BUILDST
        IOUTSTR BUILTON
        IOUTCRLF
*
        SPOP    R11
        B       *R11
*
HEADER  TEXT    'TI TMS9900 ROM MONITOR'
        BYTE    CR, LF, 0
*
VERSTR  TEXT    'VERSION '
        BYTE    0
*
AUTHST  TEXT    'AUTHOR '
        BYTE    0
*
BUILDST TEXT    'BUILT ON '
        BYTE    0
*
PROMPT  BYTE    CR, LF
        TEXT    '> '
        BYTE    0
*
        PEND
        END
