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
* DEFINES FOR THE TMS9902 SERIAL PORTS THAT ARE SPECIFIC TO THE
* TM990/101M AND REPRESENT THE CONFIGURATON TO BE USED.
*
*************************************************************
*
NUMSER  EQU     2               NUMBER OF SERIAL PORTS
*
* DEFAULT CONTFIGURATION FOR SERIAL PORT 0
*
SER0BR  EQU     19200           DEFAULT SPEED = 19200
SER0SB  EQU     CSTOP1          DEFAULT STOP BITS = 1
SER0BC  EQU     C8BITS          DEFAULT CHARACTER LENGTH = 8
SER0PE  EQU     0               DEFAULT PARITY = NONE
SER0PO  EQU     0               DEFAULT PARITY = EVEN (IF ENABLED)
SER0CB  EQU     (((SER0SB*64)+(SER0PE*32)+(SER0PO*16)+SER0BC)*256)
*
* DEFAULT CONTFIGURATION FOR SERIAL PORT 1
*
SER1BR  EQU     0               DON'T CONFIGURE PORT 1
SER1SB  EQU     0
SER1BC  EQU     0
SER1PE  EQU     0
SER1PO  EQU     0
SER1CB  EQU     (((SER1SB*64)+(SER1PE*32)+(SER1PO*16)+SER1BC)*256)

        LIST
