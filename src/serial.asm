        TITL '*** 9902 SERIAL ROUTINES ***'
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
        COPY    'tms9902-registers.asm'
        COPY    'TM990M101/cru-map.asm'
        COPY    'TM990M101/int-map.asm'
        COPY    'TM990M101/serial-config.asm'
        COPY    'stack.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************
        REF     INTEN           ENABLE AN INTERRUPT LEVEL
        REF     INTDIS          DISABLE AN INTERRUPT LEVEL
        REF     SETINT          SET INTERRUPT VECTOR
        REF     SER0ST          SERIAL 0 INTERRUPT STACK
        REF     SER1ST          SERIAL 1 INTERRUPT STACK
        REF     INT4WP          WORKSPACE POINTER FOR INT4
        REF     INT5WP          WORKSPACE POINTER FOR INT5
        REF     SER0DAT         DATA AREA FOR SERIAL 0
        REF     SER1DAT         DATA AREA FOR SERIAL 1
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     SERINIT         INITIALIZE SERIAL PORT
        DEF     SERBAUD         SET BAUD RATE
*       DEF     SERSTAT         SET STATE
*       DEF     SERSTS          GET STATUS
*       DEF     SERSMDM         SET MODEM CONTROLS
*       DEF     SERGMDM         GET MODEM STATUS
        DEF     SEROUT          OUTPUT A CHARACTER
        DEF     SERGET          GET A CHARACTER
        PAGE
*
*************************************************************
* BAUD RATE TABLE
*
* CONTAINS THE SUPPORTED BAUD RATES FOR THE SERIAL PORTS
*
* THE TABLE IS COMPOSED OF TWO 16-BIT WORDS PER ENTRY.
* THE FIRST WORD CONTAINS THE BAUD RATE AS EXPOSED (E.G. 300,
* 1200, ETC)
* THE SECOND WORD CONTAINS THE DIVISOR THAT WILL BE SET TO
* OBTAIN THE DESIRED BAUD RATE.  BIT 10 INDICATES IF THE
* 1MHZ INTERNAL CLOCK IS TO BE DIVIDED BY 1 OR 8.
*
*************************************************************
*
        DORG    0
BRATE   DATA    0               OFFSET OF THE BAUD RATE VALUE
CLKDIV  DATA    0               OFFSET OF THE CLOCK DIVISOR
        RORG
CLKMSK  EQU     >0400           MASK FOR THE DIVIDE BY 8
DIVBY8  EQU     >0400           DIVIDE 1MHZ BY 8
DIVBY1  EQU     >0000           DIVIDE 1MHZ BY 1
DIVMSK  EQU     >03FF           MASK FOR DIVISOR
*
BTABLE  DATA    19200, 26+DIVBY1
        DATA    9600,  52+DIVBY1
        DATA    4800, 104+DIVBY1
        DATA    2400, 208+DIVBY1
        DATA    1200, 417+DIVBY1
        DATA    300,  208+DIVBY8
        DATA    110,  568+DIVBY8
        DATA    0, 0            END OF TABLE
        PAGE
*
*************************************************************
*
* SERIAL TABLE
*
* TABLE THAT DEFINES THE PARTICULAR PARAMETERS FOR EACH
* SERIAL PORT.
*
*************************************************************
*
        DORG    0
SERDAT  DATA    0               OFFSET TO SERIAL PORT DATA AREA
SERCRU  DATA    0               OFFSET TO CRU BASE ADDRESS
SERINT  DATA    0               OFFSET TO INTERRUPT NUMBER
SERSTK  DATA    0               OFFSET OF THE INTERRUPT HANDLER'S STACK
SERWP   DATA    0               OFFSET OF THE INTERRUPT HANDLER'S WORKSPACE
SERIBR  DATA    0               OFFSET OF THE INITIAL BAUD RATE
SERICB  DATA    0               OFFSET OF THE INITIAL CONTROL BITS
        RORG
*
SER0    DATA    SER0DAT, CRUSPA, INTPA, SER0ST, INT4WP, SER0BR, SER0CB
SER1    DATA    SER1DAT, CRUSPB, INTPB, SER1ST, INT5WP, SER1BR, SER1CB
*
*************************************************************
*
* SERIAL INDEX TABLE
*
* TABLE THAT ALLOWS THE SPECIFIC SERIAL PORT DATA TO BE SELECTED
* FROM AN INDEX.
*
*************************************************************
*
SERTBL  DATA    SER0
        DATA    SER1
        PAGE
*
*************************************************************
*
* SERIAL PORT INTERRUPT HANDLER
*
* WHEN THE SERIAL PORTS ARE INITIALIZED, THE WORKSPACE POINTER
* IS ALSO INITIALIZED TO BE SPECIFIC TO THE PARTICULAR SERIAL
* PORT.
*
* INPUT:
* R8:  POINTER TO THE SERIAL PORT'S DATA AREA (SET DURING
*      INITIALIZATION)
* R9:  POINTER TO THE SERIAL PORT'S DATA PARAMETERS (SET DURING
*      INITIALIZATION)
* R10: SERIAL PORT INTERRUPT STACK (SET DURING INITIALIZATION)
* R13: OLD WP
* R14: OLD PC
* R15: OLD ST
*
* OUTPUT:
* CONTROL RETURNS TO INTERRUPTED LOCATION
*
*************************************************************
*
IRQRTN
        MOV     R0, @SERINT(R9) DISABLE SERIAL INTERRUPTS
        BL      @INTDIS
*
* XXX: HANDLE INTERRUPT
*
        MOV     R0, @SERINT(R9) ENABLE SERIAL INTERRUPTS
        BL      @INTEN
        RTWP                    RETURN FROM INTERRUPT
        PAGE
*
*************************************************************
*
* SET BAUD RATE
*
* SETS THE BAUD RATE OF THE INDICATED SERIAL PORT.
* THE BAUD RATE VALUE WILL BE LOOKED UP IN A TABLE TO
* OBTAIN THE DIVISOR VALUE.  IF THE SUPPLIED BAUD RATE
* IS NOT IN THE TABLE, AN ERROR WILL BE RETURNED.
*
* INPUT:
* R0: BAUD RATE TO BE SET
* R1: SERIAL PORT WHOSE BAUD RATE IS TO BE SET
* R11: RETURN ADDRESS OF CALLER
*
*
* OUTPUT:
* R0   - 0 INDICATES SUCCESS
*      - FFFF INDICATES ERROR
*
* REGISTERS AFFECTED:
* R0, R1, R2, R3, R11, R12
*
*************************************************************
*
SERBAUD
        SPUSH   R11              SAVE RETURN ADDRESS
        MOV     R0, R3           SAVE REQUESTED BAUD RATE
*
        SLA     R1, 1            TURN INDEX INTO AN OFFSET
        MOV     @SERTBL(R1), R1  GET POINTER TO SERIAL PORT STRUCTURE
*
* DISABLE SERIAL INTERRUPTS
*
        MOV     @SERINT(R1), R0
        BL      @INTDIS
*
        MOV     @SERCRU(R1), R12 GET SERIAL PORT'S CRU BASE
*
* LOOKUP THE BAUD RATE IN THE TABLE
*
BDLOOP
        LI      R2, BTABLE
        MOV     @BRATE(R2), R0   GET THE BAUD RATE
        JEQ     BAUDER           NOT FOUND -- ERROR
        C       R0, R3           IS THIS THE BAUD RATE?
        JNE     NXTBD            NO -- GO TO NEXT ENTRY
        MOV     @CLKDIV(R2), R0  YES -- GET THE DIVISOR VALUE
        ORI     R0, CLRDR        LOAD THE RECEIVER DATA RATE REG
        LDCR    R0, 15
        MOV     @CLKDIV(R2), R0
        ORI     R0, CLXDR        LOAD THE TRANSMIT DATA RATE REG
        LDCR    R0, 15
        CLR     R0
*
* RE-ENABLE SERIAL INTERRUPTS
*
BDEXIT
        MOV     @SERINT(R6), R0
        BL      @INTEN
        SPOP    R11              RESTORE RETURN ADDRESS
        B       *R11             RETURN TO CALLER
*
NXTBD
        AI      R2, 4            MOVE TO NEXT ENTRY
        JMP     BDLOOP
*
BAUDER
        SETO    R0
        JMP     BDEXIT
        PAGE
*
*************************************************************
*
* OUTPUT A CHARACTER ON A SERIAL PORT
*
* WRITES A CHARACTER TO BE TRANSMITTED ON THE SERIAL PORT.
* IF THE SERIAL PORT IS NOT ABLE TO TAKE THE CHARACTER,
* THIS ROUTINE WILL WAIT UNTIL IT IS ABLE TO TAKE IT.
*
* THIS ROUTINE POLLS THE 9902 FOR WHEN A CHARACTER
* CAN BE SENT.  IT DOES NOT RELY UPON INTERRUPTS.
*
* INPUT:
* R0:  CHARACTER TO BE SENT.  LOCATED IN THE LEAST SIGNIFICANT
*      BITS (BITS 8-15).
* R1:  SERIAL PORT ON WHICH CHARACTER IS TO BE SENT
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
*
* OUTPUT:
* CHARACTER IS SENT
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11, R12
*
*************************************************************
*
SEROUT
        SPUSH   R11              SAVE RETURN ADDRESS
        SPUSH   R2
*
        MOV     R0, R2
        SLA     R1, 1             TURN INDEX INTO AN OFFSET
        MOV     @SERTBL(R1), R1   GET POINTER TO SERIAL PORT STRUCTURE
*
* DISABLE SERIAL INTERRUPTS
*
        MOV     @SERINT(R1), R0
        BL      @INTDIS
*
        MOV     @SERCRU(R1), R12  GET SERIAL PORT'S CRU BASE
        SBO     CRSTON            TURN ON REQUEST TO SEND
*
* WAIT UNTIL CHARACTER CAN BE SENT
*
XWAIT
        TB      CXBRE             IS XMIT BUFFER EMPTY?
        JNE     XWAIT             NO -- WAIT UNTIL IT IS
*
        SLA     R2, 8             YES -- GET CHARACTER INTO HIGH BITS
        LDCR    R2, 8             SEND CHARACTER TO UART
*
        SBZ     CRSTON            TURN OFF REQUEST TO SEND
*
* RE-ENABLE SERIAL INTERRUPTS
*
        MOV     @SERINT(R1), R0
        BL      @INTEN
*
        SPOP    R2
        SPOP    R11               RESTORE RETURN ADDRESS
        B       *R11
        PAGE
*
*************************************************************
*
* GET A CHARACTER FROM THE SERIAL PORT
*
* WAITS UNTIL A CHARACTER IS PRESENT ON THE UART AND
* RETURNS THAT CHARACTER.
*
* THIS ROUTINE POLLS THE 9902 FOR WHEN A CHARACTER
* IS PRESENT.  IT DOES NOT RELY UPON INTERRUPTS.
*
* INPUT:
* R1:  SERIAL PORT ON WHICH CHARACTER IS TO BE RECEIVED FROM.
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
*
* OUTPUT:
* R0:  CHARACTER RECEIVED IF SUCCESSFUL.  LOCATED IN THE LEAST SIGNIFICANT
*      BITS (BITS 8-15).
*      FFFF IF THERE WAS AN ERROR RECEIVING THE CHARACTER.
*
* REGISTERS AFFECTED:
* R0, R1, R11, R12
*
*************************************************************
*
SERGET
        SPUSH   R11              SAVE RETURN ADDRESS
*
        SLA     R1, 1             TURN INDEX INTO AN OFFSET
        MOV     @SERTBL(R1), R1   GET POINTER TO SERIAL PORT STRUCTURE
*
* DISABLE SERIAL INTERRUPTS
*
        MOV     @SERINT(R1), R0
        BL      @INTDIS
*
        MOV     @SERCRU(R1), R12  GET SERIAL PORT'S CRU BASE
*
* WAIT FOR A CHARACTER
*
RXWAIT
        TB      CRECVERR          HAVE ERROR?
        JEQ     RXERR             YES -- EXIT
        TB      CRBRL             NO -- HAVE CHARACTER?
        JNE     RXWAIT            NO -- WAIT
        STCR    R1, 8             YES -- GET CHARACTER
        SBZ     CRIENB            CLEAR INTERRUPT
*
        SRL     R1, 8             PUT CHAR IN LOW 8-BITS
*
* RE-ENABLE SERIAL INTERRUPTS
*
RXEXIT
        MOV     @SERINT(R1), R0
        BL      @INTEN
*
        MOV     R1, R0
        SPOP    R11               RESTORE RETURN ADDRESS
        B       *R11
*
RXERR
        SETO    R1
        JMP     RXEXIT
*
*************************************************************
*
* SERIAL PORT INITIALIZATION
*
* INITIALIZES THE SERIAL PORTS
*
* INPUT:
* R10: POINTER TO TOP OF STACK
* R11: RETURN ADDRESS OF CALLER
*
*
* OUTPUT:
* SERIAL PORTS ARE INITIALIZED
*
* REGISTERS AFFECTED:
* R0, R1, R5, R6, R10, R11, R12
*
*************************************************************
*
SERINIT
        SPUSH   R11              SAVE RETURN ADDRESS
*
* SETUP LOOP FOR INITIALIZING THE NUMBER OF SERIAL PORTS
*
        CLR     R5
*
ILOOP
        MOV     R5, R6
        SLA      R6, 1             TURN INDEX INTO AN OFFSET
*
* GET POINTER TO SERIAL PORT DATA STRUCTURE
*
        MOV     @SERTBL(R6), R6
*
* GET POINTER TO INTERRUPT HANDLER'S WORKSPACE
*
        MOV     @SERWP(R6), R1
*
* INITIALIZE THE WORKSPACE
*
        MOV     @SERDAT(R6), @R8OFF(R1)  ADDR OF DATA AREA IN R8
        MOV     R6, @R9OFF(R1)           ADDR OF PARAMETERS AREA IN R9
        MOV     @SERSTK(R6), @R10OFF(R1) ADDR OF INTERRUPT STACK IN R10
*
* SET INTERRUPT VECTOR
*
        MOV     @SERINT(R6), R0
        LI      R1, IRQRTN
        BL      @SETINT
*
* RESET THE 9902
*
        MOV     @SERCRU(R6), R12
        SBO     CRESET
*
* SKIP OVER SERIAL PORT IF BAUD RATE IS 0
*
        MOV     @SERIBR(R6), R0
        JEQ     INEXT
*
* SET INITIAL CONTROL BITS
* THIS DOESN'T CALL THE SERSTAT ROUTINE TO SET THE
* CONTROL BITS SINCE THE BITS HAVE ALREADY BEEN
* ASSEMBLED AT BUILD TIME.
*
        MOV     @SERICB(R6), R1
        ORI     R1, CLDCTRL       SET THE 'LOAD CONTROL REGISTER BIT'
        LDCR    R1, 8
*
* SET INITIAL BAUD RATE
*
        MOV     R5, R1
        BL      @SERBAUD
*
* ENABLE INDIVIDUAL SERIAL INTERRUPTS
*
        MOV     @SERCRU(R6), R12
        ASMIF   SIMCONF=0
        SBO     CDSCENB           DATA SET STATUS CHANGE INTERRUPT ENABLE
        SBO     CXBIENB           TRANSMIT INTERRUPT ENABLE
        SBO     CRIENB            RECEIVE INTERRUPT ENABLE
        ASMEND
        SBO     CRSTON            REQUEST TO SEND ON
*
* ENABLE SERIAL INTERRUPTS
*
        MOV     @SERINT(R6), R0
        BL      @INTEN
*
* LOOP TO NEXT SERIAL PORT TO INITIALIZE
*
INEXT
        INC     R5
        CI      R5, NUMSER        ALL INITIALIZED?
        JH      ILOOP             NO -- INITIALIZE NEXT ONE
*
        SPOP    R11               YES -- RESTORE RETURN ADDRESS
        B       *R11              RETURN TO CALLER
*
        PEND
        END
