        TITL '*** PANIC HANDLER ***'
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
        COPY    'monitor-states.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     STATE           CURRENT MONITOR STATE
        REF     PSTATE          PREVIOUS MONITOR STATE
        REF     PSTACK          PANIC STACK
        REF     OUTCRLF         OUTPUT A CR/LF PAIR
        REF     OUTHEX          OUTPUT A 4 DIGIT HEX NUMBER
        REF     OUTSTR          OUTPUT A STRING
        REF     OUTWPS          OUTPUT WP, PC, ST REGISTERS
        REF     OUTREGS         OUTPUT WORKSPACE REGISTERS
        REF     PANICW          PANIC WORKSPACE
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     PANIC           PANIC ENTRY POINT
*
*************************************************************
*
* STRINGS USED BY PANIC
*
*************************************************************
PANICS  TEXT    'PANIC: '       PANIC MESSAGE PREFIX
        BYTE 0
*
MONSST  TEXT    'MONITOR STATE: '
        BYTE    0
        EVEN
*
*************************************************************
*
* PANIC ENTRY POINT
*
* PRINTS A MESSAGE FOLLOWED BY THE REGISTER STATE WHEN THIS
* ROUTINE WAS CALLED.  IT IS CALLED WHEN AN UNRECOVERABLE
* PROBLEM OCCURS.
*
* IT IS EXPECTED THAT THIS ROUTINE IS CALLED THROUGH AN XOP
* INSTRUCTION.  THIS ROUTINE DOES NOT RETURN TO THE CALLER.
*
* THE WORD FOLLOWING THE XOP INSTRUCTION IS A POINTER TO
* THE PANIC MESSAGE.
*
* THE ARGUMENT TO THE XOP INSTRUCTION (OTHER THAN THE VECTOR
* NUMBER) IS NOT USED.
*
* A TYPICAL INVOCATION WILL LOOK LIKE:
*      IPANIC @STPAN
*      WHERE:    STPAN IS A SPECIFIC PANIC STRING
*
* ON INPUT THE REGISTERS ARE:
* R11: VALUE OF CALLER'S R0 (IGNORED)
* R13: WP OF CALLER
* R14: PC OF CALLER
* R15: ST OF CALLER
*
* NOTE: THE PANIC ROUTINE *ALWAYS* SETS R10 ON ENTRY TO
* ITS STACK RATHER THAN HAVING THE WORKSPACE BE INITIALIZED
* DURING INITIALIZATION.  THIS ENSURES (AS MUCH AS POSSIBLE)
* THAT THE PANIC ROUTINE WILL FUNCTION CORRECTLY IN LIGHT OF
* OTHER FAILURES.
*
*************************************************************
*
PANIC
        LIMI    0               DISABLE INTERRUPTS
        LI      R10, PSTACK     SETUP PANIC STACK
*
* SAVE THE CURRENT  MONITOR STATE AND SET THE CURRENT
* STATE TO PANIC
*
        MOV     @STATE, R1
        MOV     R1, @PSTATE
        LI      R1, STPANIC
        MOV     R1, @STATE
*
* OUTPUT THE 'PANIC: ' MESSAGE THAT PREFIXES THE
* SUPPLIED MESSAGE.
*
        LI      R0, PANICS
        BL      @OUTSTR
        BL      @OUTCRLF
*
* OUTPUT THE PANIC MESSAGE SUPPLIED BY THE CALLER
* ADDRESS OF THE STRING IS NOW IN THE WORD POINTED
* TO BY THE CALLER'S UPDATED PC.
*
        MOV     *R14, R0
        BL      @OUTSTR
*
* OUTPUT THE MONITOR STATE
*
        LI      R0, MONSST
        BL      @OUTSTR
        MOV     @PSTATE, R0
        BL      @OUTHEX
        BL      @OUTCRLF
*
* OUTPUT WP, PC AND ST REGISTERS
*
        MOV     R13, R0
        MOV     R14, R1
        MOV     R15, R2
        BL      @OUTWPS
*
* OUTPUT REGISTERS
*
        MOV     R13, R0
        BL      @OUTREGS
*
*************************************************************
*
* HALT THE CPU
*
* WITH INTERRUPTS DISABLED, ONLY A RESET CAN START EXECUTION
* AGAIN.
*
*************************************************************
*
HALT
        IDLE                     HALT
        JMP     HALT
*
        PEND
        END
