        TITL '*** RAM START ***'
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
        PAGE
*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
        DEF     RAMST
        DEF     RSTWP
        DEF     MRAMST
*
*************************************************************
*
* RAM START
*
* USED TO MARK THE START OF RAM THAT CAN BE USED BY THE MONITOR.
* THIS MUST BE THE FIRST OBJECT IN THE LIST OF RAM OBJECTS.
*
*************************************************************
*
        DSEG
RAMST   EQU     $
*
*************************************************************
*
* RESET WORKSPACE
*
* LOADED AS PART OF RESET TO PROVIDE THE INITIAL WORKSPACE.
* IT MUST APPEAR AT THE START OF THE MONITOR RAM SO THAT IT
* CAN BE SKIPPED WHEN THE ENTIRETY OF THE MONITOR RAM IS
* CLEARED.
*
*************************************************************
RSTWP   WRKSPC                  RESET WORKSPACE
*
* MONITOR RAM START IS AFTER THE RESET WORKSPACE AREA SO THAT
* THE RESET WORKSPACE AREA IS NOT CLEARED WHEN THE MONITOR
* RAM AREAS ARE CLEARED.
*
MRAMST  EQU     $

*
        DEND
        END
