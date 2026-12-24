        TITL '*** MONITOR RELATED DATA AREAS ***'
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
        COPY    'registers.asm'
        COPY    'stack.asm'
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     MSTACK          MONITOR STACK
        DEF     MXOPST          MONITOR XOP STACK
        DEF     PSTATE          PREVIOUS MONITOR STATE
        DEF     STATE           CURRENT MONITOR STATE
        DEF     CMDLB           COMMAND LINE BUFFER
        DEF     CMD             POINTER TO COMMAND
        DEF     NARGS           NUMBER OF ARGUMENTS
        DEF     ARGS            POINTERS TO ARGUMENTS
        DEF     MONT1           MONITOR TEMPORARY VARIABLE
        DEF     MONT2           MONITOR TEMPORARY VARIABLE
        DEF     USRWS           POINTER TO USER'S WORKSPACE
        DEF     USRPC           USER'S PC
        DEF     USRWRK          USER'S INITIAL WORKSPACE
        DEF     USRST           USER'S ST
*
        DSEG
*
*************************************************************
*
* MONITOR STACKS
*
*************************************************************
        SDECL   MSTACK, 16
        SDECL   MXOPST, 16
*
*************************************************************
*
* MONITOR STATE VARIABLES
*
*************************************************************
PSTATE  DATA    0               PREVIOUS MONITOR STATE
STATE   DATA    0               CURRENT MONITOR STATE
*
*************************************************************
*
* MONITOR COMMAND PROCESSING
*
*************************************************************
CMDLB   BSS  81                 COMMAND LINE BUFFER
CMD     DATA 0                  POINTER TO COMMAND
NARGS   DATA 0                  NUMBER OF ARGUMENTS
ARGS    BSS  2*4                POINTERS TO ARGUMENTS
*
*************************************************************
*
* MONITOR TEMPORARY VARIABLES FOR USE BY COMMANDS
*
*************************************************************
MONT1   DATA    0               TEMPORARY VARIABLE
MONT2   DATA    0               TEMPORARY VARIABLE
*
*************************************************************
*
* WORKSPACE FOR CODE THAT IS TO BE RUN FROM THE MONITOR
*
*************************************************************
*
USRWS   DATA    0               POINTER TO USER'S WORKSPACE
USRPC   DATA    0               USER'S PC
USRST   DATA    0               UESR'S ST
*
USRWRK  WRKSPC
*
        DEND
        END
