        UNL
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
*************************************************************
*
* TI TMS 9902 REGISTER DEFINITIONS
*
* CRU BITS FOR THE 9902 REGISTERS
*
*************************************************************
*
* OUTPUT BIT ADDRESSES
*
CRESET  EQU     31           RESETS THE DEVICE
CDSCENB EQU     21           DATA SET STATUS CHANGE INTERRUPT ENABLE
CTIMENB EQU     20           TIMER INTERRUPT ENABLE
CXBIENB EQU     19           TRANSMITTER INTERRUPT ENABLE
CRIENB  EQU     18           RECEIVER INTERRUPT ENABLE
CBRKON  EQU     17           BREAK ON
CRSTON  EQU     16           REQUEST TO SEND ON
CTSTMD  EQU     15           TEST MODE
CLDCTRL EQU     14           LOAD CONTROL REGISTER
CLDIR   EQU     13           LOAD INTERVAL REGISTER
CLRDR   EQU     12           LOAD RECEIVER DATA RATE REGISTER
CLXDR   EQU     11           LOAD TRANSMIT DATA RATE REGISTER
*
* CONTROL REGISTER BIT ADDRESSES
*
CCSBS1  EQU     7            STOP BIT SELECT
CCSBS2  EQU     6            STOP BIT SELECT
CCPENB  EQU     5            PARITY ENABLE
CCPODD  EQU     4            ODD PARITY SELECT
CCCLK4M EQU     3            CLOCK INPUT DIVIDE SELECT
CCRCL1  EQU     1            CHARACTER LENGTH SELECT
CCRCL0  EQU     0            CHARACTER LENGTH SELECT
*
* STOP BIT SELECTION ENCODING
*
CSTOP15 EQU     0            1.5 STOP BITS
CSTOP2  EQU     1            2 STOP BITS
CSTOP1  EQU     2            1 STOP BIT
CSTOP1A EQU     3            1 STOP BIT
*
* CHARACTER LENGTH ENCODING
*
C5BITS  EQU     0            5 BITS
C6BITS  EQU     1            6 BITS
C7BITS  EQU     2            7 BITS
C8BITS  EQU     3            8 BITS
        PAGE
*
* INPUT BIT ADDRESSES
*
CINT    EQU     31           INTERRUPT
CFLAG   EQU     30           REGISTER LOAD CONTROL FLAG SET
CCSCH   EQU     29           DATA SET STATUS CHANGE
CCTS    EQU     28           CLEAR TO SEND
CDSR    EQU     27           DATA SET READY
CRTS    EQU     26           REQUEST TO SEND
CTIMELP EQU     25           TIMER ELAPSED
CTIMERR EQU     24           TIMER ERROR
CXSRE   EQU     23           TRANSMIT SHIFT REGISTER EMPTY
CXBRE   EQU     22           TRANSMIT BUFFER REGISTER EMPTY
CRBRL   EQU     21           RECEIVE BUFFER REGISTER LOADED
CCSCINT EQU     20           DATA SET STATUS CHANGE INTERRUPT
CTIMINT EQU     19           TIMER INTERRUPT
CXBINT  EQU     17           TRANSMITTER INTERRUPT
XRBINT  EQU     16           RECEIVER INTERRUPT
CRIN    EQU     15           RECEIVE INPUT
CRSBD   EQU     14           RECEIVE START BIT DETECT
CRFBD   EQU     13           RECEIVE FULL BIT DETECT
CRFER   EQU     12           RECEIVE FRAMING ERROR
CROVER  EQU     11           RECEIVE OVERRUN ERROR
CRPER   EQU     10           RECEIVE PARITY ERROR
CRECVERR EQU    9            RECEIVE ERROR
CRBR7   EQU     7            MSB OF RECEIVE BUFFER REGISTER
CRBR0   EQU     0            LSB OF RECEIVE BUFFER REGISTER
        LIST
*
