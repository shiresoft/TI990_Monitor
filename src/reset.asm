        TITL '*** GENERAL RESET AND INIT ***'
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
        COPY    'ram-end.asm'
        COPY    'xop-numbers.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     MONENT          ENTRY POINT FOR MONITOR
        REF     MRAMST          FIRST LOCATION OF MONITOR RAM
        REF     RSTWP           RESET WORKSPACE REGISTERS
        REF     INT1VEC         FIRST INTERRUPT VECTOR
        REF     INT15VEC        LAST INTERRUPT VECTOR
        REF     DMYINT          DUMMY INTERRUPT HANDLER
        REF     XOP0VEC         FIRST XOP VECTOR
        REF     XOP1VEC
        REF     XOP2VEC
        REF     XOP3VEC
        REF     XOP4VEC
        REF     XOP15VEC        LAST XOP VECTOR
        REF     DMYXOP          DUMMY XOP HANDLER
        REF     LOADWP          LOAD WORKSPACE
        REF     LOADPC          DEFAULT LOAD HANDLER
        REF     PANIC           PANIC ROUTINE
        REF     LDVEC           LOAD VECTOR WP
        REF     LOADPC          LOAD VECTOR HANDLER
        REF     INTINIT         INITIALIZE INTERRUPTS
        REF     CONINIT         INITIALIZE CONSOLE SERIAL
        REF     TMRINIT         INITIALIZE TIMER
        REF     MSTACK          MONITOR STACK
        REF     BRKXOP          BREAKPOINT XOP HANDLER
        REF     SERXOP          SERIAL XOP HANDLER
        REF     CONXOP          CONSOLE XOP HANDLER
        REF     TMRXOP          TIMER XOP HANDLER
        REF     SETVECE         GET/SET VECTOR
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     RSTPC           RESET ENTRY POINT
*
*************************************************************
*
* RESET ENTRY POINT
*
*************************************************************
RSTPC
        LIMI    0               DISABLE INTERRUPTS
        LWPI    RSTWP           SETUP WORKSPACE
*
* INITIALIZE STACK POINTER
*
        LI      R10, MSTACK
*
*************************************************************
*
* CLEAR MONITOR RAM
*
* NOTE: THE WORKSPACE FOR RESET CANNOT BE INCLUDED IN THE
*       RAM THAT GETS CLEARED.
*
* MRAMST IS THE FIRST LOCATION TO BE CLEARED
* RAMEND IS PAST THE LAST LOCATION TO BE CLEARED
* R0 IS USED TO POINT TO THE NEXT LOCATION TO BE CLEARED
*
*************************************************************
*
        LI      R0, MRAMST      FIRST LOCATION OF MONITOR RAM TO CLEAR
CLOOP
        CLR     *R0+            CLEAR THE LOCATION
        CI      R0, RAMEND      DONE?
        JNE     CLOOP           NO -- CONTINUE
*
*************************************************************
*
* SETUP DUMMY INTERRUPT VECTORS
*
* SETS ALL INTERRUPT VECTORS TO POINT TO A DUMMY HANDLER
* SO THAT SOMETHING RATIONAL HAPPENS IF AN INTERRUPT IS
* RECEIVED ON A VECTOR THAT HASN'T HAD AN ACTUAL HANDLER
* INSTALLED.
*
* INT1VEC IS THE FIRST INTERRUPT VECTOR TO BE INSTALLED
* INT15VEC IS THE LAST INTERRUPT VECTOR TO BE INSTALLED
* R0 IS USED TO POINT TO THE NEXT VECTOR TO BE INSTALLED
* R1 CONTAINS THE ADDRESS OF THE DUMMY INTERRUPT HANDLER
*
*************************************************************
*
        LI      R0, INT1VEC     FIRST INTERRUPT VECTOR
        LI      R1, DMYINT      DUMMY INTERRUPT HANDLER
ILOOP
        MOV     R1, *R0+        SET THE VECTOR
        CI      R0, INT15VEC+2  END OF INTERRUPT VECTORS?
        JNE     ILOOP           NO -- CONTINUE
*
*************************************************************
*
* SETUP DUMMY XOP VECTORS
*
* SETS ALL XOP VECTORS TO POINT TO A DUMMY HANDLER SO THAT
* SOMETHING RATIONAL HAPPENS IF AN XOP INSTRUCTION IS EXECUTED
* THAT HASN'T HAD AN ACTUAL HANDLER INSTALLED.
*
* XOP0VEC IS THE FIRST XOP VECTOR TO BE INSTALLED
* XOP15VEC IS THE LAST XOP VECTOR TO BE INSTALLED
* R0 IS USED TO POINT TO THE NEXT XOP VECTOR TO BE INSTALLED
* R1 CONTAINS THE ADDRESS OF THE DUMMY XOP HANDLER
*
*************************************************************
*
        LI      R0, XOP0VEC     FIRST XOP VECTOR
        LI      R1, DMYXOP      DUMMY XOP HANDLER
XLOOP
        MOV     R1, *R0+        SET THE VECTOR
        CI      R0, XOP15VEC+2  END OF XOP VECTORS?
        JNE     XLOOP           NO -- CONTINUE
*
*************************************************************
*
* SETUP PANIC XOP VECTOR
*
* SETS UP XOP 0 TO CALL THE PANIC ROUTINE SO THAT OTHER CODE
* DOESN'T NEED TO KNOW THE ADDRESS OF THE PANIC ROUTINE.
*
*************************************************************
*
        LI      R1, XOPANC*2
        MOV     @PANIC, @XOP0VEC(R1)
*
*************************************************************
*
* SETUP DEFAULT LOAD VECTOR
*
* SETS THE LOAD VECTOR TO THE DEFAULT MONITOR HANDLER.
* SINCE THE LOAD VECTOR IS IN RAM, OTHER SOFTWARE CAN
* CHANGE THIS WITHOUT ADDITIONAL ROM INFRASTRUCTURE.
*
*************************************************************
*
        LI      R0, LDVEC       LOAD VECTOR
        MOV     @LOADWP, *R0+   SET THE LOAD VECTOR WORKSPACE
        MOV     @LOADPC, *R0    SET THE LOAD VECTOR ROUTINE
*
*************************************************************
*
* INITIALIZE INTERRUPT CONTROLLER
*
*************************************************************
        BL      @INTINIT
*
*************************************************************
*
* INITIALIZE CONSOLE SERIAL PORT
*
*************************************************************
       BL   @CONINIT
*
*************************************************************
*
* INITIALIZE TIMER
*
*************************************************************
        ASMIF   SIMCONF=0
        BL      @TMRINIT
        ASMEND
*
*************************************************************
*
* INITIALIZE OTHER DEVICES
*
*************************************************************
*
*************************************************************
*
* SETUP VARIOUS XOP VECTORS
*
*************************************************************
*
        LI      R0, BRKXOP
        LI      R1, XOPBRK*2        BREAKPOINT
        MOV     R0, @XOP0VEC(R1)
*
        LI      R0, SERXOP
        LI      R1, XOPSER*2
        MOV     R0, @XOP0VEC(R1)    SERIAL
*
        LI      R0, CONXOP
        LI      R1, XOPCON*2
        MOV     R0, @XOP0VEC(R1)    CONSOLE
*
        LI      R0, TMRXOP
        LI      R1, XOPTMR*2
        MOV     R0, @XOP0VEC(R1)    TIMER
*
        LI      R0, SETVECE
        LI      R1, XOPSVC*2
        MOV     R0, @XOP0VEC(R1)    GET/SET VECTOR
*
*************************************************************
*
* ENTER MONITOR
*
*************************************************************
*
        B       @MONENT
*
        PEND
        END
