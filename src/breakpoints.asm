        TITL '*** BREAKPOINT UTILITY ROUTINES ***'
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
        COPY    'breakpoint.asm'
        PAGE
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     BRKPNT          BREAKPOINT ARRAY
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     SETBRK
        DEF     RUNBRK
        DEF     HITBRK
*
*************************************************************
*
* SET A BREAKPOINT
*
* THIS ROUTINE WILL SET A BREAKPOINT IN THE BREAKPOINT ARRAY.
* IT ONLY SETS THE ADDRESS.  THE INSTRUCTION IS NOT REPLACED
* BY THIS ROUTINE.
*
* INPUT:
*      R0:  BREAKPOINT NUMBER TO BE SET
*      R1:  ADDRESS WHERE THE BREAKPOINT WILL BE SET TO
*      R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R0:  0 - INDICATES THAT THE BREAKPOINT WAS SET
*           NON-ZERO - INDICATES THAT THE BREAKPOINT WAS NOT
*                      SET
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
SETBRK
        MOV     R0, R2
        CI      R2, NUMBRK      IN RANGE?
        JHE     BADBRK          NO -- RETURN AN ERROR
*
        SLA     R2, 2           TURN NUMBER INTO AN OFFSET
        AI      R2, BRKPNT      MAKE IT AN ADDRESS
        MOV     R1, *R2+        STORE ADDRESS
        CLR     *R2             CLEAR INSTRUCTION
*
        CLR     R0
        B       *R11            RETURN TO CALLER
*
BADBRK
        SETO    R0              INDICATE FAILURE
        B       *R11
*
*************************************************************
*
* SET BREAKPOINTS PRIOR TO RUNNING
*
* THIS ROUTINE WILL SET THE BREAKPOINTS FOR ALL BREAKPOINTS.
* THAT IS, IT WILL REPLACE THE INSTRUCTION INDICATED BY
* EACH BREAKPOINT WITH AN LREX INSTRUCTION.  PRIOR TO
* THAT IT WILL SAVE THE INSTRUCTION AT EACH BREAKPOINT
* ADDRESS.
*
* INPUT:
*      R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      NONE
*
* REGISTERS AFFECTED:
*      R0, R1, R2, R3, R11
*
*************************************************************
*
RUNBRK
*
        LI      R0, NUMBRK
        LI      R1, BRKPNT
RBLOOP
        MOV     @BRKADR(R1), R2   GET BREAKPOINT ADDRESS
        JEQ     RBNEXT
        MOV     *R2, @BRKINS(R1)  SAVE INSTRUCTION
        LI      R3, BRKXOP        GET XOP INSTRUCTION
        MOV     R3, *R2           SAVE IT IN PLACE OF ORIGINAL
RBNEXT
        AI      R1, BRKLEN        MOVE TO NEXT BREAKPOINT
        DEC     R0                DONE?
        JNE     RBLOOP            NO -- CONTINUE
*
        B       *R11              RETURN TO CALLER
*
*************************************************************
*
* RESET BREAKPOINTS AFTER A BREAK
*
* THIS ROUTINE WILL RESET ALL BREAKPOINTS ONCE EXECUTION HAS
* STOPPED.  IT WILL REPLACE ALL OF THE LDEX INSTRUCTIONS WITH
* THE ORIGINAL INSTRUCTIONS.
*
*
* INPUT:
*      R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      NONE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
HITBRK
*
        LI      R0, NUMBRK
        LI      R1, BRKPNT
HBLOOP
        MOV     @BRKADR(R1), R2   GET BREAKPOINT ADDRESS
        JEQ     HBNEXT
        MOV     @BRKINS(R1), *R2  PUT INSTRUCTION BACK
HBNEXT
        AI      R1, BRKLEN        MOVE TO NEXT BREAKPOINT
        DEC     R0                DONE?
        JNE     HBLOOP            NO -- CONTINUE
*
        B       *R11              RETURN TO CALLER
*
        PEND
        END
