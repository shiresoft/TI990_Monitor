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
* DEFINITIONS FOR REGISTER OFFSETS
* REGISTER OFFSETS WHEN ACCESSING REGISTERS AS MEMORY
*
*************************************************************
*
        DORG    0
R0OFF   DATA    0               R0 IN WORKSPACE
R1OFF   DATA    0               R1 IN WORKSPACE
R2OFF   DATA    0               R2 IN WORKSPACE
R3OFF   DATA    0               R3 IN WORKSPACE
R4OFF   DATA    0               R4 IN WORKSPACE
R5OFF   DATA    0               R5 IN WORKSPACE
R6OFF   DATA    0               R6 IN WORKSPACE
R7OFF   DATA    0               R7 IN WORKSPACE
R8OFF   DATA    0               R8 IN WORKSPACE
R9OFF   DATA    0               R9 IN WORKSPACE
R10OFF  DATA    0               R10 IN WORKSPACE
R11OFF  DATA    0               R11 IN WORKSPACE
R12OFF  DATA    0               R12 IN WORKSPACE
R13OFF  DATA    0               R13 IN WORKSPACE
R14OFF  DATA    0               R14 IN WORKSPACE
R15OFF  DATA    0               R15 IN WORKSPACE
WSSIZE  EQU     $               LENGTH OF WORKSPACE
        RORG
*
* MACRO FOR DEFINING A WORKSPACE
*
WRKSPC  $MACRO
        BSS     WSSIZE
        $END    WRKSPC
*
        PAGE
*************************************************************
*
* DEFINITIONS FOR STATUS REGISTER BITS
*
*************************************************************
*
LGTMSK  EQU     >8000           LOGICAL GREATER THAN MASK
AGTMSK  EQU     >4000           ARITHMETIC GREATER THAN MASK
EQMSK   EQU     >2000           EQUALITY MASK
CMSK    EQU     >1000           CARRY MASK
OVMSK   EQU     >0800           OVERFLOW MASK
OPMSK   EQU     >0400           ODD PARITY MASK
XMSK    EQU     >0200           EXTENDED OPERATION MASK
INTMSK  EQU     >000F           INTERRUPT LEVEL MASK
        PAGE
*************************************************************
*
* INSTRUCTION ENCODING NEEDED FOR BUILDING AN INSTRUCTION TO
* BE USED BY THE EXECUTE INSTRUCTION.
*
*************************************************************
*
LIMIOPC EQU     >0300           OP-CODE FOR LIMI INSTRUCTION
SBOOPC  EQU     >1D00           OP-CODE FOR SBO INSTRUCTION
SBZOPC  EQU     >1E00           OP-CODE FOR SBZ INSTRUCTION
        LIST
