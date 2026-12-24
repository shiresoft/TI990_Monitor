        TITL '*** MONITOR HELP COMMAND ***'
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
        REF     STRCMP          STRING COMPARE
*
        REF     NARGS           NUMBER OF ARGUMENTS
        REF     ARGS            POINTERS TO ARGUMENTS
        REF     CMDTBL          COMMAND TABLE
        REF     BADARG          BAD ARGUMENT STRING
*
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     HELPCMD
*
*************************************************************
*
* HELP COMMAND TABLE ENTRY
*
* COMMAND TABLE ENTRY FOR THE HELP COMMAND.
*
* ENTRY IS LAID OUT AS SPECIFIED IN COMMAND-TABLE.ASM
*
*************************************************************
HELPCMD
        DATA    HCMDST
        DATA    HCMDSS
        DATA    1
        DATA    HELPFN
        DATA    HELPLS
        DATA    HELPSS
*
*************************************************************
*
* PROCESS HELP COMMAND
*
* THIS ROUTINE WILL PROCESS THE HELP COMMAND.  IT ASSUMES THAT
* NARGS AND ARGS HAVE BEEN SETUP PRIOR TO THIS CALL.
*
* INPUT:
* R7        POINTER TO THE COMMAND TABLE ENTRY FOR THIS ROUTINE
* R11       RETURN ADDRESS OF CALLER
*
* OUTPUT:
* THE APPROPRIATE HELP STRING IS OUTPUT.
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
HELPFN
        SPUSH   R11
*
* SEE IF THERE ARE ARGUMENTS
*
        MOV     @NARGS, R0      ANY ARGUMENTS?
        JEQ     HELPGEN         NO -- OUTPUT GENERAL HELP
*
* SEARCH THROUGH COMMAND TABLE LOOKING FOR COMMAND
*
        LI      R8, CMDTBL
HCLOOP
        MOV     *R8, R7         POINT TO COMMAND STRUCTURE
        JEQ     HELPGEN         NOT FOUND -- GIVE GENERIC HELP
        MOV     @CMDSTR(R7), R0 GET COMMAND STRING
        MOV     @ARGS, R1
        BL      @STRCMP         MATCH WITH ARG?
        INCT    R8
        MOV     R0, R0
        JNE     HCLOOP          NO -- CONTINUE LOOKING
*
* PRINT OUT THE COMMAND'S LONG HELP STRING
*
        IOUTSTR @CMDHLP(R7)
        IOUTSTR USEGS
        IOUTSTR @CMDSH(R7)
HEXIT
        SPOP    R11
        B       *R11            RETURN TO CALLER
*
* OUTPUT SHORT HELP STRING FOR EACH COMMAND
*
HELPGEN
        IOUTCRLF
        LI      R7, CMDTBL
HGLOOP
        MOV     *R7+, R6        GET COMMAND TABLE ENTRY
        MOV     R6, R6          END OF TABLE?
        JEQ     HEXIT           YES -- DONE
        IOUTSTR @CMDSH(R6)      NO -- OUTPUT SHORT HELP STRING
        JMP     HGLOOP
*
NOTFND
        IOUTSTR BADARG          OUTPUT BAD COMMAND ERROR
        JMP     HEXIT
*
HCMDST  TEXT    'HELP'
        BYTE    0
*
HCMDSS  BYTE    '?', 0
*
HELPLS  TEXT    'HELP PROVIDES A SHORT DESCRIPTION OF EACH COMMAND.'
        BYTE    CR, LF
        TEXT    'AN OPTIONAL ARGUMENT ALLOWS FOR HELP FOR EACH COMMAND.'
        BYTE    CR, LF
        TEXT    'NO ARGUMENT LISTS ALL COMMANDS AND WHAT ARGUMENTS THEY TAKE.'
        BYTE    CR, LF, 0
*
USEGS   TEXT    'USAGE:'
        BYTE    CR, LF, 0

*
HELPSS  TEXT    '    HELP [COMMAND]'
        BYTE    CR, LF
        TEXT    '    ? [COMMAND]'
        BYTE    CR, LF, 0
        EVEN
*
        PEND
        END
