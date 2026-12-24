        TITL '*** 9901 TIMER ROUTINES ***'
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
        COPY    'registers.asm'
        COPY    'tms9901-registers.asm'
        COPY    'TM990M101/cru-map.asm'
        COPY    'TM990M101/int-map.asm'
        COPY    'TM990M101/tms9901-timer.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     INTEN             ENABLE AN INTERRUPT LEVEL
        REF     INTDIS            DISABLE AN INTERRUPT LEVEL
        REF     SETINT            SET INTERRUPT VECTOR
        REF     TMRSTK            TIMER INTERRUPT STACK
        REF     CURTIME           TIME IN TICKS FROM BOOT
        REF     SLPTIME           TICKS TO SLEEP
        REF     INT3WP            WORKSPACE POINTER FOR INT3
        REF     ALARM             TICKS TO ALARM
        REF     ALARMWP           ALARM HANDLER WORKSPACE POINTER
        REF     ALARMPC           ALARM HANDLER PC
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     TMRINIT           INITIALIZE TIMER
        DEF     TMRINT            TIMER INTERRUPT HANDLER
        DEF     SLEEP             SLEEP FOR INDICATED NUMBER OF TICKS
        DEF     SETALRM           SET AN ALARM
        DEF     GETTIME           GET CURRENT TIME
        PAGE
*
*************************************************************
*
* TIMER INTERRUPT HANDLER
*
* HANDLES AN INTERRUPT WHEN THE 9901 TIMER EXPIRES.  IT INCREMENTS
* THE 32-BIT TIMER VALUE.
*
* IT ALSO DECREMENTS THE 16-BIT SLEEP COUNTER (IF IT WAS NON-ZERO)
* AND CALLS THE SLEEP CALLBACK IF THE SLEEP COUNTER REACHES 0.
*
* IT ALSO DECREMENTS A 16-BIT ALARM COUNTER (IF IT WAS NON-ZERO)
* AND CALLS A REGISTERED ALARM HANDLER (IF THE ALARM HANDLER IS
* NON-ZERO.
*
* INPUT:
* R10: TIMER INTERRUPT STACK (SET DURING INITIALIZATION)
* R13: OLD WP
* R14: OLD PC
* R15: OLD ST
*
* OUTPUT:
* CONTROL RETURNS TO INTERRUPTED LOCATION
*
*************************************************************
*
TMRINT
        LI      R0, INTTMR
        BL      @INTDIS           DISABLE TIMER INTERRUPTS
        INC     @CURTIME          INCREMENT CURRENT TIME
        JNC     SLPCHK            CARRY OUT?
        INC     @CURTIME+2        YES -- INCREMENT HIGH ORDER WORD
SLPCHK
        MOV     @SLPTIME, R0      GET SLEEP TIMER
        JEQ     NOSLEEP           IS IT SET?
        DEC     @SLPTIME          YES -- DECREMENT REMAINING SLEEP TIME
NOSLEEP
        MOV     @ALARM, R0        GET ALARM TIMER
        JEQ     NOALARM           IS IT SET?
        DEC     @ALARM            YES -- DECREMENT ALARM
        JNE     NOALARM           HAS ALARM EXPIRED?
        MOV     @ALARMPC, R0      IS THERE AN ALARM HANDLER?
        SOC     @ALARMWP, R0
        JEQ     NOALARM           NO -- SKIP IT
        BLWP    @ALARMWP          YES -- CALL ALARM HANDLER
NOALARM
        LI      R0, INTTMR
        BL      @INTEN            ENABLE TIMER INTERRUPTS
        RTWP                      RETURN FROM INTERRUPT
        PAGE
*
*************************************************************
*
* SLEEP FOR A SPECIFIED PERIOD
*
* WAITS IN THIS ROUTINE UNTIL THE SPECIFIED NUMBER OF TICKS HAS
* OCCURRED.  IT WILL CHECK THE NUMBER OF TICKS REMAINING IN THE
* SLEEP TIMER AND WILL ONLY RETURN ONCE THE REMAINING TICKS
* REACHES 0.
*
* IF THE TICKS TO SLEEP IN R0 IS 0, ANY PREVIOUS SLEEP WILL BE
* CANCELLED AND THIS ROUTINE WILL RETURN IMMEDIATELY.
*
* INPUT:
* R0:  NUMBER OF TICKS TO SLEEP FOR
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
SLEEP
        MOV     R0, @SLPTIME      SET SLEEP TIME
*
* WAIT FOR SLEEP TO EXPIRE
*
WAIT
        MOV     @SLPTIME, R0      EXPIRED?
        JEQ     WAIT              NO -- KEEP WAITING
        B       *R11              YES -- RETURN
        PAGE
*
*************************************************************
*
* SET AN ALARM
*
* THIS ROUTINE SETS UP AN ALARM TO BE CALLED WHEN THE
* SPECIFIED NUMBER OF TICKS HAS ELAPSED
*
* IF THE TICKS TO THE ALARM IS 0, THEN A PREVIOUSLY SET
* ALARM WILL BE CANCELLED.
*
* INPUT:
* R0:  NUMBER OF TICKS BEFORE ALARM HANDLER IS CALLED
* R1:  WORKSPACE POINTER TO BE USED FOR THE ALARM HANDLER
* R2:  PC OF THE ALARM HANDLER
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* NONE
*
* REGISTERS AFFECTED:
* R0
*
*************************************************************
*
SETALRM
        ANDI    R2, >FFFE         MAKE SURE PC IS EVEN
        MOV     R0, @ALARM        SET ALARM
        MOV     R1, @ALARMWP      SET ALARM HANDLER'S WORKSPACE PONTER
        MOV     R2, @ALARMPC      SET ALARM HANDLER'S PC
*
        B       *R11              RETURN
        PAGE
*
*************************************************************
*
* GET TIME
*
* THIS ROUTINE RETURNS THE CURRENT TIME.  SINCE THE TIME CANNOT
* BE READ ATOMICALLY, IT WILL CHECK TO MAKE SURE THAT NO OVERFLOW
* FROM THE LEAST SIGNIFICANT WORD TO MOST SIGNIFICANT WORD HAS
* OCCURRED.
*
* INPUT:
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  LEAST SIGNIFICANT WORD OF TIME
* R1:  MOST SIGNIFICANT WORD OF TIME
*
* REGISTERS AFFECTED:
* R0, R1, R2
*
*************************************************************
*
GETTIME
        MOV     @CURTIME+2, R1
        MOV     @CURTIME, R0
        MOV     @CURTIME+2, R2
        C       R1, R2            OVERFLOW?
        JNE     GETTIME           YES -- TRY AGAIN
*
        B       *R11              RETURN
        PAGE
*
*************************************************************
*
* TIMER INITIALIZATION
*
* INITIALIZES THE TMS9901 TIMER AND SETS IT RUNNING.  IT WILL
* ALSO INITIALIZE THE WORKSPACE FOR THE INTERRUPT HANDLER.
*
* INPUT:
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
*
* OUTPUT:
* TMS9901 TIMER INITIALIZED AND SET RUNNING
*
* REGISTERS AFFECTED:
* R12
*
*************************************************************
*
TMRINIT
        SPUSH   R11              SAVE RETURN ADDRESS
*
* INITIALIZE TIMER INTERRUPT'S WORKSPACE
*
        LI      R1, INT3WP        GET POINTER TO INT3'S WORKSPACE
        LI      R0, TMRSTK        GET ADDRESS OF THE STACK FOR THE TIMER
        MOV     R0, @R10OFF(R1)   STORE STACK ADDRESS IN R10
*
* SET INTERRUPT VECTOR
*
        LI      R0, INTTMR        TIMER VECTOR NUMBER
        LI      R1, TMRINT        TIMER INTERRUPT HANDLER
        BL      @SETINT
*
* SET DECREMENTER VALUE
*
        LI      R12, CRUPTI       GET CRU ADDRESS OF TMS9901
        LI      R1, CLKVAL        GET THE VALUE TO LOAD
        LDCR    R1, 15            SET THE VALUE
*
* ENABLE INTERRUPT FOR TIMER
*
        LI      R0, INTTMR        VECTOR THE TIMER IS ON
        BL      @INTEN            ENABLE THE TIMER INTERRUPT
*
        SPOP    R11               RECOVER RETURN ADDRESS
        B       *R11              RETURN TO CALLER
*
        PEND
        END
