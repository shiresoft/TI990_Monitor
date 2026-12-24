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
* MACROS FOR MANIPULATING STACKS
*
* THESE MACROS ALL ASSUME THAT R10 CONTAINS THE CURRENT
* STACK POINTER.
*
* STACKS GROW "DOWN".  THAT IS, AS DATA IS PUSHED ONTO THE STACK
* EACH SUBSEQUENT "PUSH" WILL BE AT A LOWER ADDRESS.
*
* SDECL     DECLARES A STACK
*           SDECL <NAME>, <NELEMS>
*           DECLARES A STACK WITH <NAME> AS THE LABEL FOR THE TOP
*           OF THE STACK, AND <NELEMS> TO BE THE NUMBER OF ELEMENTS
*           (WORDS) IN THE STACK.
*
* SPUSH     PUSHES A 16-BIT VALUE ONTO THE STACK
*           SPUSH <ARG>
*           CAUSES <ARG> TO BE PLACED ONTO THE STACK AND THE STACK
*           POINTER TO BE MOVED DOWN TO THE NEXT STACK LOCATION
*
* SPOP      POPS A 16-BIT VALUE OFF OF THE STACK
*           SPOP <ARG>
*           CAUSES <ARG> TO BE REMOVED FROM THE STACK AND THE STACK
*           POINTER TO BE MOVED UP TO THE NEXT STACK LOCATION
*
*************************************************************
*
SDECL   $MACRO  NM, NE
        EVEN
:NM.S:  BES     :NE.V:*2
        $END
*
SPUSH   $MACRO  AD
        DECT    R10
        MOV     :AD.S:, *R10
        $END    SPUSH
*
SPOP    $MACRO  AD
        MOV     *R10, :AD.S:
        INCT    R10
        $END    SPOP
*
        LIST
