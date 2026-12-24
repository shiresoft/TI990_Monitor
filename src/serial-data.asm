        TITL '*** SERIAL DATA AREAS ***'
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
        DEF     SER0DAT
        DEF     SER0ST
        DEF     SER1DAT
        DEF     SER1ST
*
        DSEG
*
*************************************************************
*
* SERIAL PORT 0 STACK
*
* STACK USED BY THE SERIAL 0 INTERRUPT HANDLER
*
*************************************************************
        SDECL   SER0ST, 16
*
*************************************************************
*
* SERIAL PORT 1 STACK
*
* STACK USED BY THE SERIAL 1 INTERRUPT HANDLER
*
*************************************************************
        SDECL   SER1ST, 16
*
*************************************************************
*
* SERIAL PORT 0 DATA AREA
*
* DATA AREAS USED BY SERIAL PORT 0
* CURRENTLY THIS IS UNUSED
*
*************************************************************
        EVEN
SER0DAT DATA    0
*
*************************************************************
*
* SERIAL PORT 1 DATA AREA
*
* DATA AREAS USED BY SERIAL PORT 1
* CURRENTLY THIS IS UNUSED
*
*************************************************************
        EVEN
SER1DAT DATA    0
*
        DEND
        END
