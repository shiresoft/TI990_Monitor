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
* DEFINITIONS FOR SET VECTOR XOP ARGUMENT PASSED IN R11:
*      BIT 8-9: VECTOR TYPE TO BE SET/RETURNED
*           0:  INTERRUPT VECTOR
*           1:  XOP VECTOR
*           2:  LOAD VECTOR
*           3:  ERROR
*     BIT 12-15: VECTOR TO BE SET/RETURNED
*
*************************************************************
VECTYPM EQU     >0300           VECTOR TYPE MASK
VECTYPS EQU     8               VECTOR TYPE SHIFT
VECTYPI EQU     0               VECTOR TYPE: INTERRUPT
VECTYPX EQU     1               VECTOR TYPE: XOP
VECTYPL EQU     2               VECTOR TYPE: LOAD VECTOR
VECTYPE EQU     3               VECTOR TYPE: ERROR
VECNMM  EQU     >000F           VECTOR NUMBER MASK
*
        LIST
