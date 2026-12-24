        TITL '*** INTERRUPT CONTROLLER ROUTINES ***'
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
        COPY    'config.asm'
        COPY    'registers.asm'
        COPY    'tms9901-registers.asm'
        COPY    'TM990M101/cru-map.asm'
        COPY    'TM990M101/int-map.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     INTMASK         MASK OF ENABLED INTERRUPTS
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     INTINIT         INITIALIZE INTERRUPTS
        DEF     INTEN           ENABLE AN INTERRUPT LEVEL
        DEF     INTDIS          DISABLE AN INTERUPT LEVEL
        PAGE
*
*************************************************************
*
* INITIALIZE INTERRUPT CONTROLLER
*
* INITIALIZES THE TMS9901 INTERRUPT CONTROLLER.  IT ASSUMES THAT
* ALL CPU INTERRUPTS HAVE BEEN DISABLED PRIOR TO CALLING THIS
* ROUTINE.
*
* INPUT:
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* 9901 INTERRUPT CONTROLLER IS READY FOR USE
*
* REGISTERS AFFECTED:
* R0
* R12
*
*************************************************************
*
INTINIT
        ASMIF   SIMCONF=0
        CLR     R0              MARK ALL INTERRUPTS AS DISABLED
        LI      R12, CRUPTI     BASE CRU ADDRESS OF 9901
        LDCR    R0, 15          CLEAR THE FULL SET OF BITS
        ASMEND
        B       *R11            RETURN TO CALLER
        PAGE
*
*************************************************************
*
* ENABLE A SPECIFIC LEVEL ON THE TMS9901 INTERRUPT CONTROLLER
*
* BEFORE MAKING ANY CHANGES TO THE TMS9901, THIS ROUTINE WILL
* DISABLE ALL INTERRUPTS.  INTERRUPTS WILL BE RE-ENABLED
* PRIOR TO THIS ROUTINE RETURNING.
*
* INPUT:
* R0   - LEVEL TO ENABLE
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
*
* REGISTERS AFFECTED:
* R0
* R2
* R3
* R12
*
*************************************************************
*
INTEN
*
* CHECK VECTOR RANGE
*
        CI      R0, INTLOW      LOWEST VALID VECTOR
        JL      ERROR
        CI      R0, INTHI       HIGHEST VALID VECTOR
        JH      ERROR
*
* DISABLE ALL CPU INTERRUPTS
*
        ASMIF   SIMCONF=0
        STST    R3              SAVE STATUS THAT CONTAINS INTERRUPT LEVEL
        LIMI    0               DISABLE ALL INTERRUPTS
*
        LI      R12, CRUPTI     BASE CRU ADDRESS OF 9901
*
* CONSTRUCT THE SBO INSTRUCTION
*
        ORI     R0, SBOOPC
        X       R0              EXECUTE THE APPROPRIATE SBO INSTRUCTION
*
* RE-ENABLE INTERRUPTS
*
        ANDI    R3, INTMSK      ISOLATE THE PREVIOUS INTERRUPT LEVEL
        LI      R2, LIMIOPC     GET THE LIMI OP-CODE
        X       R2              RE-ENABLE INTERRUPTS AT PREVIOUS LEVEL
        ASMEND
*
DONE
        CLR     R0
EXIT
        B       *R11
*
ERROR
        SETO    R0
        JMP     EXIT
        PAGE
*
*************************************************************
*
* DISABLE A SPECIFIC LEVEL ON THE TMS9901 INTERRUPT CONTROLLER
*
* BEFORE MAKING ANY CHANGES TO THE TMS9901, THIS ROUTINE WILL
* DISABLE ALL INTERRUPTS.  INTERRUPTS WILL BE RE-ENABLED
* PRIOR TO THIS ROUTINE RETURNING.
*
*
* INPUT:
* R0   - LEVEL TO DISABLE
* R10  - CURRENT POINTER IN THE STACK
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*       - FFFF INDICATES ERROR
*
* REGISTERS AFFECTED:
* R0
* R2
* R3
* R12
*
*************************************************************
*
INTDIS
*
* CHECK VECTOR RANGE
*
        CI      R0, INTLOW      LOWEST VALID VECTOR
        JL      ERROR
        CI      R0, INTHI       HIGHEST VALID VECTOR
        JH      ERROR
*
* DISABLE ALL CPU INTERRUPTS
*
        ASMIF   SIMCONF=0
        STST    R3              SAVE STATUS THAT CONTAINS INTERRUPT LEVEL
        LIMI    0               DISABLE ALL INTERRUPTS
*
        LI      R12, CRUPTI     BASE CRU ADDRESS OF 9901
*
* CONSTRUCT THE SBZ INSTRUCTION
*
        ORI     R0, SBZOPC
*
        X       R0              EXECUTE THE SBZ INSTRUCTION
        ASMEND
*
        JMP     DONE            RE-ENABLE CPU INTERRUPTS
*
        PEND
        END
