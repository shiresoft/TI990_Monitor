        TITL '*** STATE OUTPUT ROUTINES ***'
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
        COPY    'monitor-states.asm'
        COPY    'registers.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     OUTHX1          OUTPUT A SINGLE HEX DIGIT
        REF     OUTHX2          OUTPUT 2 DIGIT HEX NUMBER
        REF     OUTHEX          OUTPUT 4 DIGIT HEX NUMBER
        REF     OUTSTR          OUTPUT A STRING
        REF     OUTCRLF         OUTPUT A CR/LF
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     OUTWPS          OUTPUT WP, PC, ST REGISTERS
        DEF     OUTREGS         OUTPUT WORKSPACE REGISTERS
        PAGE
*
*************************************************************
*
* STRINGS FOR FORMATTING THE VARIOUS STATUS
*
*************************************************************
*
MONSST  TEXT    'MONITOR STATE: '
        BYTE    0
*
WPSTR   TEXT    'WP:  '
        BYTE    0
*
PCSTR   TEXT    '    PC:  '
        BYTE    0
*
STSTR   TEXT    '    ST:  '
        BYTE    0
*
R0STR   TEXT    'R0:  '
        BYTE    0
R1STR   TEXT    '    R1:  '
        BYTE    0
R2STR   TEXT    '    R2:  '
        BYTE    0
R3STR   TEXT    '    R3:  '
        BYTE    0
R4STR   TEXT    'R4:  '
        BYTE    0
R5STR   TEXT    '    R5:  '
        BYTE    0
R6STR   TEXT    '    R6:  '
        BYTE    0
R7STR   TEXT    '    R7:  '
        BYTE    0
R8STR   TEXT    'R8:  '
        BYTE    0
R9STR   TEXT    '    R9:  '
        BYTE    0
R10STR  TEXT    '    R10: '
        BYTE    0
R11STR  TEXT    '    R11: '
        BYTE    0
R12STR  TEXT    'R12: '
        BYTE    0
R13STR  TEXT    '    R13: '
        BYTE    0
R14STR  TEXT    '    R14: '
        BYTE    0
R15STR  TEXT    '    R15: '
        BYTE    0
LFST    BYTE    CR, LF, 0
        EVEN
*
* TABLE FOR OUTPUTTING REGISTER CONTENTS
*
REGLST
        DATA    R0STR, R0OFF
        DATA    R1STR, R1OFF
        DATA    R2STR, R2OFF
        DATA    R3STR, R3OFF
        DATA    LFST, >FFFF
        DATA    R4STR, R4OFF
        DATA    R5STR, R5OFF
        DATA    R6STR, R6OFF
        DATA    R7STR, R7OFF
        DATA    LFST, >FFFF
        DATA    R8STR, R8OFF
        DATA    R9STR, R9OFF
        DATA    R10STR, R10OFF
        DATA    R11STR, R11OFF
        DATA    LFST, >FFFF
        DATA    R12STR, R12OFF
        DATA    R13STR, R13OFF
        DATA     R14STR, R14OFF
        DATA    R15STR, R15OFF
        DATA    LFST, >FFFF
        DATA    0, 0
        EVEN
        PAGE
*
*************************************************************
*
* OUTPUT WP, PC AND ST REGISTERS
*
* OUTPUT THE CONTENTS OF THE WP, PC AND ST REGISTERS
*
* INPUT:
* R0   - WP TO BE REPORTED
* R1   - PC TO BE REPORTED
* R2   - ST TO BE REPORTED
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* CONTENTS OF WP, PC AND ST PRINTED ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R6, R7, R8
*
*************************************************************
*
OUTWPS
        SPUSH   R11             SAVE RETURN ADDRESS
        MOV     R0, R6
        MOV     R1, R7
        MOV     R2, R8
        LI      R0, WPSTR       OUTPUT WP
        BL      @OUTSTR
        MOV     R6, R0
        BL      @OUTHEX
*
        LI      R0, PCSTR       OUTPUT PC
        BL      @OUTSTR
        MOV     R7, R0
        BL      @OUTHEX
*
        LI      R0, STSTR       OUTPUT ST
        BL      @OUTSTR
        MOV     R8, R0
        BL      @OUTHEX
*
        BL      @OUTCRLF        OUTPUT A CR/LF PAIR
*
        SPOP    R11             RESTORE RETURN ADDRESS
        B       *R11            RETURN TO CALLER
        PAGE
*
*************************************************************
*
* OUTPUT REGISTER LIST
*
* OUTPUT ALL OF THE REGISTERS POINTED TO
*
* INPUT:
* R0   - POINTER TO REGISTER WORKSPACE TO BE OUTPUT
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* REGISTER CONTENTS ARE OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1, R3, R4, R5
*
*************************************************************
*
OUTREGS
        SPUSH   R11             SAVE RETURN ADDRESS
        MOV     R0, R5          SAVE POINTER TO WORKSPACE TO BE OUTPUT
        CLR     R4              INDEX = 0
*
ORLOOP
        MOV     @REGLST(R4), R0 GET STRING ADDRESS
        JEQ     OREXIT          DONE
        INCT    R4
        BL      @OUTSTR         OUTPUT THE STRING
        MOV     @REGLST(R4), R3 GET REGISTER OFFSET
        INCT    R4              MOVE TO NEXT ENTRY
        CI      R3, >FFFF       SKIP REGISTER?
        JEQ     ORLOOP          YES -- GO TO NEXT NEXT ENTRY
        A       R5, R3          COMPUTE ADDRESS OF REGISTER TO DISPLAY
        MOV     *R3, R0         GET REGISTER'S CONTENTS
        BL      @OUTHEX         OUTPUT THE REGISTER
        JMP     ORLOOP          NEXT

OREXIT
        SPOP    R11             RESTORE RETURN ADDRESS
        B       *R11            RETURN TO CALLER

*
        PEND
        END
