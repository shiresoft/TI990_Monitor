        TITL '*** TIMER DATA AREAS ***'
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
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     TMRSTK            STACK FOR USE BY TIMER INTERRUPT
        DEF     CURTIME           CURRENT TIME IN TICKS
        DEF     SLPTIME           TICKS REMAINING TO SLEEP
        DEF     ALARM             ALARM COUNTER
        DEF     ALARMWP           ALARM HANDLER WORKSPACE POINTER
        DEF     ALARMPC           ALARM HANDLER PC
*
        DSEG
*
*************************************************************
*
* TIMER STACK
*
*************************************************************
        SDECL   TMRSTK, 16
*
*************************************************************
*
* CURRENT TIME
*
* THIS IS A 32-BIT COUNTER THAT MONOTONICALLY INCREASES.
* WRAP AROUND IS A POSSIBILITY IF THE SYSTEM IS RUNNING
* FOR MORE THAN ABOUT 12,000 HOURS (497 DAYS) IF THE CLOCK
* TICK IS SET AT 100HZ.
*
*************************************************************
        EVEN
CURTIME BSS     2
*
*************************************************************
*
* SLEEP COUNTER
*
* THIS IS A 16-BIT COUNTER THAT IS DECREMENTED.  IT IS USED
* TO ALLOW A PROGRAM TO "SLEEP" FOR A SPECIFIED PERIOD
* OF TIME.  THE SLEEP COUNTER IS "ARMED" WHEN IT IS
* NON-ZERO AND WILL BE DECREMENTED EACH CLOCK TICK.
* THIS ALLOWS FOR SLEEPS OF OVER 600 SECONDS.
*
*************************************************************
        EVEN
SLPTIME DATA    0
*
*************************************************************
*
* ALARM
*
* THE ALARM IS COMPOSED OF 3 FIELDS:
* A 16-BIT COUNTER THAT IS DECREMENTED ON EACH TICK
* A WORKSPACE POINTER TO BE USED BY THE ALARM HANDLER
* A PC THAT IS THE FIRST INSTRUCTION OF THE ALARM HANDLER
*
* ALARMS ALLOW FOR NON-ROM CODE TO BE RUN OFF OF THE TIMER
* TICK.
*
*************************************************************
        EVEN
ALARM   DATA    0
ALARMWP DATA    0
ALARMPC DATA    0
*
        DEND
        END
