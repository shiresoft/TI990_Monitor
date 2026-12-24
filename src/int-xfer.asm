        TITL '*** INTERRUPT TRANSFER ROUTINES ***'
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
        PSEG
*************************************************************
*
* ROUTINES TO TRANSFER CONTROL FROM THE ROM BASED VECTORS TO
* VECTORS IN RAM THAT ALLOW FOR SOFTWARE OTHER THAN THE
* MONITOR TO HANDLE THE INTERRUPTS.
*
*************************************************************
        REF     INT1VEC
        DEF     INT1PC
INT1PC  MOV     @INT1VEC,R0
        B       *R0
*
        REF     INT2VEC
        DEF     INT2PC
INT2PC  MOV     @INT2VEC,R0
        B       *R0
*
        REF     INT3VEC
        DEF     INT3PC
INT3PC  MOV     @INT3VEC,R0
        B       *R0
*
        REF     INT4VEC
        DEF     INT4PC
INT4PC  MOV     @INT4VEC,R0
        B       *R0
*
        REF     INT5VEC
        DEF     INT5PC
INT5PC  MOV     @INT5VEC,R0
        B       *R0
*
        REF     INT6VEC
        DEF     INT6PC
INT6PC  MOV     @INT6VEC,R0
        B       *R0
*
        REF     INT7VEC
        DEF     INT7PC
INT7PC  MOV     @INT7VEC,R0
        B       *R0
*
        REF     INT8VEC
        DEF     INT8PC
INT8PC  MOV     @INT8VEC,R0
        B       *R0
*
        REF     INT9VEC
        DEF     INT9PC
INT9PC  MOV     @INT9VEC,R0
        B       *R0
*
        REF     INT10VEC
        DEF     INT10PC
INT10PC MOV     @INT10VEC,R0
        B       *R0
*
        REF     INT11VEC
        DEF     INT11PC
INT11PC MOV     @INT11VEC,R0
        B       *R0
*
        REF     INT12VEC
        DEF     INT12PC
INT12PC MOV     @INT12VEC,R0
        B       *R0
*
        REF     INT13VEC
        DEF     INT13PC
INT13PC MOV     @INT13VEC,R0
        B       *R0
*
        REF     INT14VEC
        DEF     INT14PC
INT14PC MOV     @INT14VEC,R0
        B       *R0
*
        REF     INT15VEC
        DEF     INT15PC
INT15PC MOV     @INT15VEC,R0
        B       *R0
*
        PEND
        END
