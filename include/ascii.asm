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
        PAGE
*************************************************************
*
* DEFINITIONS OF ASCII CONTROL CHARACTERS
*
*************************************************************
NUL     EQU     >00             NULL
SOH     EQU     >01             START OF HEADING
STX     EQU     >02             START OF TEXT
ETX     EQU     >03             END OF TEXT
EOT     EQU     >04             END OF TRANSMISSION
ENQ     EQU     >05             ENQUIRY
ACK     EQU     >06             ACKNOWLEDGE
BEL     EQU     >07             BELL
BS      EQU     >08             BACKSPACE
HT      EQU     >09             HORIZONTAL TABULATION
LF      EQU     >0A             LINE FEED
VT      EQU     >0B             VERTICAL TAB
FF      EQU     >0C             FORM FEED
CR      EQU     >0D             CARRIAGE RETURN
SO      EQU     >0E             SHIFT OUT
SI      EQU     >0F             SHIFT IN
DLE     EQU     >10             DATA LINK ESCAPE
DC1     EQU     >11             DEVICE CONTROL 1
DC2     EQU     >12             DEVICE CONTROL 2
DC3     EQU     >13             DEVICE CONTROL 3
DC4     EQU     >14             DEVICE CONTROL 4 (STOP)
NAK     EQU     >15             NEGATIVE ACKNOWLEDGE
SYN     EQU     >16             SYNCHRONOUS IDLE
ETB     EQU     >17             END OF TRANSMISSION BLOCK
CAN     EQU     >18             CANCEL
EM      EQU     >19             END OF MEDIUM
SUB     EQU     >1A             SUBSTITUTE
ESC     EQU     >1B             ESCAPE
FS      EQU     >1C             FILE SEPARATOR
GS      EQU     >1D             GROUP SEPARATOR
RS      EQU     >1E             RECORD SEPARATOR
US      EQU     >1F             UNIT SEPARATOR
SPC     EQU     >20             SPACE
DEL     EQU     >7F             DELETE, RUBOUT
*
        LIST
