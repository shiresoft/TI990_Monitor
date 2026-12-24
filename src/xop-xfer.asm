        TITL '*** XOP TRANSFER ROUTINES ***'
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
* MONITOR TO HANDLE THE XOP.
*
*************************************************************
        REF     XOP0VEC
        DEF     XOP0PC
XOP0PC  MOV     @XOP0VEC,R0
        B       *R0
*
        REF     XOP1VEC
        DEF     XOP1PC
XOP1PC  MOV     @XOP1VEC,R0
        B       *R0
*
        REF     XOP2VEC
        DEF     XOP2PC
XOP2PC  MOV     @XOP2VEC,R0
        B       *R0
*
        REF     XOP3VEC
        DEF     XOP3PC
XOP3PC  MOV        @XOP3VEC,R0
        B       *R0
*
        REF     XOP4VEC
        DEF     XOP4PC
XOP4PC  MOV        @XOP4VEC,R0
        B       *R0
*
        REF     XOP5VEC
        DEF     XOP5PC
XOP5PC  MOV     @XOP5VEC,R0
        B       *R0
*
        REF     XOP6VEC
        DEF     XOP6PC
XOP6PC  MOV     @XOP6VEC,R0
        B       *R0
*
        REF     XOP7VEC
        DEF     XOP7PC
XOP7PC  MOV     @XOP7VEC,R0
        B       *R0
*
        REF     XOP8VEC
        DEF     XOP8PC
XOP8PC  MOV     @XOP8VEC,R0
        B       *R0
*
        REF     XOP9VEC
        DEF     XOP9PC
XOP9PC  MOV     @XOP9VEC,R0
        B       *R0
*
        REF     XOP10VEC
        DEF     XOP10PC
XOP10PC MOV     @XOP10VEC,R0
        B       *R0
*
        REF     XOP11VEC
        DEF     XOP11PC
XOP11PC MOV     @XOP11VEC,R0
        B       *R0
*
        REF     XOP12VEC
        DEF     XOP12PC
XOP12PC MOV     @XOP12VEC,R0
        B       *R0
*
        REF     XOP13VEC
        DEF     XOP13PC
XOP13PC MOV     @XOP13VEC,R0
        B       *R0
*
        REF     XOP14VEC
        DEF     XOP14PC
XOP14PC MOV     @XOP14VEC,R0
        B       *R0
*
        REF     XOP15VEC
        DEF     XOP15PC
XOP15PC MOV     @XOP15VEC,R0
        B       *R0
*
        PEND
        END
