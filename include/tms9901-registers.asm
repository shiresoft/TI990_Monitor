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
* TI TMS 9901 REGISTER DEFINITIONS
*
* CRU BITS FOR THE 9901 REGISTERS
*
*************************************************************
*
* WRITE BIT ADDRESSES
*
CCTLW   EQU     0                 CONTROL BIT: 0=INTERRUPT MODE, 1=CLOCK MODE
*
* INTERRUPT MODE BIT ADDRESSES
CMINT1  EQU     1                 INT1 MASK: 0=DISABLE, 1=ENABLE
CMINT2  EQU     2                 INT2 MASK: 0=DISABLE, 1=ENABLE
CMINT3  EQU     3                 INT3 MASK: 0=DISABLE, 1=ENABLE
CMINT4  EQU     4                 INT4 MASK: 0=DISABLE, 1=ENABLE
CMINT5  EQU     5                 INT5 MASK: 0=DISABLE, 1=ENABLE
CMINT6  EQU     6                 INT6 MASK: 0=DISABLE, 1=ENABLE
CMINT7  EQU     7                 INT7 MASK: 0=DISABLE, 1=ENABLE
CMINT8  EQU     8                 INT8 MASK: 0=DISABLE, 1=ENABLE
CMINT9  EQU     9                 INT9 MASK: 0=DISABLE, 1=ENABLE
CMINT10 EQU     10                INT10 MASK: 0=DISABLE, 1=ENABLE
CMINT11 EQU     11                INT11 MASK: 0=DISABLE, 1=ENABLE
CMINT12 EQU     12                INT12 MASK: 0=DISABLE, 1=ENABLE
CMINT13 EQU     13                INT13 MASK: 0=DISABLE, 1=ENABLE
CMINT14 EQU     14                INT14 MASK: 0=DISABLE, 1=ENABLE
CMINT15 EQU     15                INT15 MASK: 0=DISABLE, 1=ENABLE
*
* CLOCK MODE BIT ADDRESSES
CWCLK1  EQU     1
CWCLK2  EQU     2
CWCLK3  EQU     3
CWCLK4  EQU     4
CWCLK5  EQU     5
CWCLK6  EQU     6
CWCLK7  EQU     7
CWCLK8  EQU     8
CWCLK9  EQU     9
CWCLK10 EQU     10
CWCLK11 EQU     11
CWCLK12 EQU     12
CWCLK13 EQU     13
CWCLK14 EQU     14
CORST2  EQU     15
*
* OUTPUT PINS
COUTP0  EQU     16
COUTP1  EQU     17
COUTP2  EQU     18
COUTP3  EQU     19
COUTP4  EQU     20
COUTP5  EQU     21
COUTP6  EQU     22
COUTP7  EQU     23
COUTP8  EQU     24
COUTP9  EQU     25
COUTP10 EQU     26
COUTP11 EQU     27
COUTP12 EQU     28
COUTP13 EQU     29
COUTP14 EQU     30
COUTP15 EQU     31
        PAGE
*
* READ BIT ADDRESSES
*
CCTLR   EQU     0                 CONTROL BIT: 0=INTERRUPT MODE, 1=CLOCK MODE
*
* INTERRUPT MODE BIT ADDRESSES
CRINT1  EQU     1
CRINT2  EQU     2
CRINT3  EQU     3
CRINT4  EQU     4
CRINT5  EQU     5
CRINT6  EQU     6
CRINT7  EQU     7
CRINT8  EQU     8
CRINT9  EQU     9
CRINT10 EQU     10
CRINT11 EQU     11
CRINT12 EQU     12
CRINT13 EQU     13
CRINT14 EQU     14
CRINT15 EQU     15
*
* CLOCK MODE BIT ADDRESSES
CRCLK1  EQU     1
CRCLK2  EQU     2
CRCLK3  EQU     3
CRCLK4  EQU     4
CRCLK5  EQU     5
CRCLK6  EQU     6
CRCLK7  EQU     7
CRCLK8  EQU     8
CRCLK9  EQU     9
CRCLK10 EQU     10
CRCLK11 EQU     11
CRCLK12 EQU     12
CRCLK13 EQU     13
CRCLK14 EQU     14
CRINTRQ EQU     15
*
* INPUT PINS
CINP0   EQU     16
CINP1   EQU     17
CINP2   EQU     18
CINP3   EQU     19
CINP4   EQU     20
CINP5   EQU     21
CINP6   EQU     22
CINP7   EQU     23
CINP8   EQU     24
CINP9   EQU     25
CINP10  EQU     26
CINP11  EQU     27
CINP12  EQU     28
CINP13  EQU     29
CINP14  EQU     30
CINP15  EQU     31
*
        LIST
