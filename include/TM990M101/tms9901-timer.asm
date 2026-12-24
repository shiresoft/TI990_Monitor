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
* DEFINES FOR THE TMS9901 TIMER THAT ARE SPECIFIC TO THE
* TM990/101M
*
*************************************************************
*
* CLOCK RATE OF THE TMS9901 IS 3MHZ/64 WHICH IS A PERIOD OF
* 21.33333 MICROSECONDS PER DECREMENT OF THE TMS9901 TIMER.
* WE WANT A SYSTEM TICK RATE OF 100HZ, THAT NEEDS TO BE 468.75
* DECREMENTS IN ORDER TO GET TO 100HZ.  SINCE WE CAN'T USE
* FRACTIONAL CLOCKS, THE VALUE LOADED INTO THE TMS9901 TIMER
* WILL BE 469.  WHICH WILL GIVE A SLIGHTLY SLOWER INTERRUPT
* RATE THAN 100HZ.
*
CLKR    EQU     469             VALUE TO GIVE ~100HZ
CLKVAL  EQU     2*CLKR+1        VALUE TO LOAD INTO TMS9901
        LIST
