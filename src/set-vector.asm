        TITL '*** SET VECTOR ROUTINES ***'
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
        PAGE
        COPY    'registers.asm'
        COPY    'xop-set-vec.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     XOPSTK            XOP STACK
        REF     LDVEC
        REF     LOADPC
        REF     INT1VEC           FIRST INSTALLABLE INTERRUPT VECTOR
        REF     XOP0VEC           FIRST INSTALLABLE XOP VECTOR
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     SETINT            SET INTERRUPT VECTOR
        DEF     SETXOP            SET XOP VECTOR
        DEF     SETLOAD           SET LOAD VECTOR
        DEF     SETVECE           XOP FOR SETTING VECTORS
        PAGE
*
*************************************************************
*
* SET INTERRUPT VECTOR
*
* SETS THE INTERRUPT VECTOR TO A PARTICULAR ROUTINE.  THE
* WORKSPACE POINTER IS ALREADY SET AND CANNOT BE
* CHANGED TO A DIFFERENT SPACE.
*
* INPUT:
* R0   - INDEX OF INTERRUPT VECTOR TO BE SET
* R1   - ADDRESS OF THE INTERRUPT ROUTINE
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
*
* REGISTERS AFFECTED:
* R0, R9
*
*************************************************************
*
SETINT
        CI      R0, 0             CANNOT SET THE RESET VECTOR
        JEQ     ERROR             TRIED TO SET RESET VECTOR
        CI      R0, 15            BEYOND VALID INTERRUPT NUMBER?
        JH      ERROR             YES -- ERROR
*
* COMPUTE ADDRESS OF INTERRUPT VECTOR
*
        DEC     R0
        SLA     R0, 1
        MOV     R0, R9
*
* SET THE VECTOR
*
        MOV     R1, @INT1VEC(R9)
*
EXIT
        CLR     R0
        B       *R11              RETURN TO CALLER
*
ERROR
        SETO    R0
        B       *R11
        PAGE
*
*************************************************************
*
* GET INTERRUPT VECTOR
*
* GETS THE INTERRUPT VECTOR TO A PARTICULAR ROUTINE.  THE
* WORKSPACE POINTER IS ALREADY SET AND CANNOT BE
* CHANGED TO A DIFFERENT SPACE.
*
* INPUT:
* R0   - INDEX OF INTERRUPT VECTOR TO BE RETRIEVED
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
* R1   - ADDRESS OF THE INTERRUPT ROUTINE
*
* REGISTERS AFFECTED:
* R0, R9
*
*************************************************************
*
GETINT
        CI      R0, 15            BEYOND VALID INTERRUPT NUMBER?
        JH      ERROR             YES -- ERROR
*
* COMPUTE ADDRESS OF INTERRUPT VECTOR
*
        SLA     R0, 1
        MOV     R0, R9
*
* SET THE VECTOR
*
        MOV     @INT1VEC(R9), R1
        JMP     EXIT
        PAGE
*
*************************************************************
*
* SET XOP VECTOR
*
* SETS THE XOP VECTOR TO A PARTICULAR ROUTINE.  THE
* WORKSPACE POINTER IS ALREADY SET AND CANNOT BE
* CHANGED TO A DIFFERENT SPACE.
*
* INPUT:
* R0   - INDEX OF XOP VECTOR TO BE SET
* R1   - ADDRESS OF THE XOP HANDLER
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
SETXOP
        CI      R0, 15            BEYOND VALID XOP NUMBER?
        JH      ERROR             YES -- ERROR
*
* COMPUTE ADDRESS OF XOP VECTOR
*
        SLA     R0, 1
        MOV     R0, R9
*
* SET THE VECTOR
*
        MOV     R1, @XOP0VEC(R9)
        JMP     EXIT
        PAGE
*
*************************************************************
*
* GET XOP VECTOR
*
* GETS THE XOP VECTOR OF A PARTICULAR ROUTINE.  THE
* WORKSPACE POINTER IS ALREADY SET AND CANNOT BE
* CHANGED TO A DIFFERENT SPACE.
*
* INPUT:
* R0   - INDEX OF XOP VECTOR TO BE SET
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
* R1   - ADDRESS OF THE XOP HANDLER
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
GETXOP
        CI      R0, 15            BEYOND VALID XOP NUMBER?
        JH      ERROR             YES -- ERROR
*
* COMPUTE ADDRESS OF XOP VECTOR
*
        SLA     R0, 1
        MOV     R0, R1
*
* GET THE VECTOR
*
        MOV     @XOP0VEC(R1), R1
        JMP     EXIT
        PAGE
*
*************************************************************
*
* SET LOAD VECTOR
*
* SETS THE LOAD VECTOR TO A PARTICULAR ROUTINE.  THE
* WORKSPACE POINTER CAN BE OPTIONALLY SET.
*
* INPUT:
* R0   - ADDRESS OF THE WORKSPACE POINTER.  IF 0, THE
*        WORKSPACE POINTER WILL NOT BE SET.
* R1   - ADDRESS OF THE LOAD HANDLER
* R11  - RETURN ADDRESS OF THE CALLER
*
* OUTPUT:
*
* REGISTERS AFFECTED:
* R0, R2
*
*************************************************************
*
SETLOAD
        LI      R2, LDVEC
        CI      R0, 0             IS WORKSPACE POINTER 0?
        JEQ     SKIPWP            YES -- SKIP SETTING IT
        MOV     R0, *R2           NO -- SET WORKSPACE POINTER
SKIPWP
        INCT     R2
        MOV     R1, *R2
*
        JMP     EXIT
        PAGE
*
*************************************************************
*
* GET/SET VECTOR XOP
*
* XOP HANDLER FOR SETTING A VECTOR.
*
* INPUT:
* OLD R0: VALUE TO BE PUT INTO SPECIFIED VECTOR.  IF VALUE IS
*         0, THEN THE VECTOR IS NOT SET BUT ITS CURRENT VALUE
*         IS RETURNED IN CALLER'S R1.
* R11: FUNCTION TO BE PERFORMED AND WHICH VECTOR
*      BIT 8-9: VECTOR TYPE TO BE SET/RETURNED
*           0:  INTERRUPT VECTOR
*           1:  XOP VECTOR
*           2:  LOAD VECTOR
*           3:  ERROR
*     BIT 12-15: VECTOR TO BE SET/RETURNED
* R13: OLD WP
* R14: OLD PC
* R15: OLD ST
*
* OUTPUT:
* R0:  0: SUCCESS
*      FFFF: FAILURE
* R1:  VALUE IN THE SPECIFIED VECTOR
*
*************************************************************
*
SETVECE
        LI      R10, XOPSTK       LOAD THE STACK POINTER
        MOV     @R0OFF(R13), R0   GET THE VALUE TO PUT IN THE VECTOR
        ANDI    R0, >FFFE         MAKE SURE ADDRESS IS EVEN
        MOV     R11, R2           GET WHAT'S SUPPOSED TO BE DONE
        ANDI    R2, VECTYPM       MASK OFF THE VECTOR TYPE
        SRL     R2, VECTYPS       SHIFT TYPE TO LSB
        MOV     R11, R1           GET THE VECTOR TO BE OPERATED ON
        ANDI    R1, VECNMM        MASK OFF THE VECTOR NUMBER
        CI      R2, VECTYPE       IS IT AN ERROR?
        JHE     XOPERR            YES -- EXIT
        C       R0, R0            NO -- IS IT A GET OPERATION?
        JEQ     GETVEC            YES -- READ THE VECTOR AND RETURN IT
        BL      @SETTBL(R2)       NO -- CALL THE APPROPRIATE SET ROUTINE
SETVECR
        MOV     R0, @R0OFF(R13)   SAVE THE RETURN CODE
        MOV     R1, @R1OFF(R13)   SAVE THE VALUE THAT'S IN THE VECTOR
        RTWP                      RETURN TO CALLER
*
GETVEC
        BL      @GETTBL(R2)       CALL THE APPROPRIATE GET ROUTINE
        JMP     SETVECR           RETURN TO CALLER
*
XOPERR
        SETO    R0                INDICATE AN ERROR
        JMP     SETVECR           RETURN TO CALLER
*
* DISPATCH TABLE FOR WHAT FUNCTION TO CALL
*
SETTBL  DATA    SETINT
        DATA    SETXOP
*       DATA    SETLOAD
        DATA     ERROR
*
GETTBL  DATA    GETINT
        DATA    GETXOP
*       DATA    GETLOAD
        DATA    ERROR
*
        PEND
        END
