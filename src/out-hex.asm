        TITL '*** HEX OUTPUT ROUTINES ***'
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
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     OUTCHAR         OUTPUT A SINGLE CHARACTER
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     OUTHX1          OUTPUT 1 DIGIT HEX NUMBER
        DEF     OUTHX2          OUTPUT 2 DIGIT HEX NUMBER
        DEF     OUTHEX          OUTPUT 4 DIGIT HEX NUMBER
        PAGE
*
*************************************************************
*
* OUTPUT A SINGLE HEX NUMBER
*
* OUTPUT A 1 DIGIT HEX NUMBER ON THE CONSOLE (SERIAL 0).
*
* INPUT:
* R0   - NUMBER TO BE OUTPUT AS HEX (VALUE IN BITS 12-15...LSB)
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* CHARACTER IS OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
OUTHX1
        SPUSH   R11             SAVE RETURN ADDRESS
        ANDI    R0, >000F       MAKE SURE IT'S JUST 4 BITS
        CI      R0, 9           GREATER THAN 9?
        JH      ALPHA           YES
        AI      R0, '0'         NO -- ADD IN '0' TO MAKE IT A CHARACTER
OUTNBL
        BL      @OUTCHAR        OUTPUT THE NIBLLE
*
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
*
ALPHA
        AI      R0, 'A'-10
        JMP     OUTNBL
*
*************************************************************
*
* OUTPUT 2 DIGIT HEX NUMBER
*
* OUTPUT A 2 DIGIT HEX NUMBER ON THE CONSOLE (SERIAL 0).
*
* INPUT:
* R0   - NUMBER TO BE OUTPUT AS HEX
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* STRING IS OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1
*
*************************************************************
*
OUTHX2
        SPUSH   R11             SAVE RETURN ADDRESS
        MOV     R0, R1          SAVE THE VALUE
        SRL     R0, 4           GET HIGH NIBBLE
        BL      @OUTHX1         OUTPUT IT
        MOV     R1, R0          RECOVER VALUE
        BL      @OUTHX1         OUTPUT LOW NIBBLE
*
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
*
*************************************************************
*
* OUTPUT 4 DIGIT HEX NUMBER
*
* OUTPUT A 4 DIGIT HEX NUMBER ON THE CONSOLE (SERIAL 0).
*
* INPUT:
* R0   - NUMBER TO BE OUTPUT AS HEX
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* STRING IS OUTPUT ON THE CONSOLE
*
* REGISTERS AFFECTED:
* R0, R1
*
*************************************************************
*
OUTHEX
        SPUSH   R11             SAVE RETURN ADDRESS
        MOV     R0, R2          SAVE THE VALUE
        SRL     R0, 8           GET HIGH BYTE
        BL      @OUTHX2         OUTPUT IT
        MOV     R2, R0          RECOVER VALUE
        BL      @OUTHX2         OUTPUT LOW BYTE
*
        SPOP    R11             RECOVER RETURN ADDRESS
        B       *R11            RETURN TO CALLER
*
        PEND
        END
