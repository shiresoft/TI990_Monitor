        TITL '*** INTERRUPT AND XOP VECTORS ***'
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
* INTERRUPT AND XOP VECTORS
*
* NOTE: THESE VECTORS MUST BE THE FIRST PROGRAM SEGMENT LINKED
* AS THEY ARE REQUIRED TO BE AT LOCATION 0.
*
*************************************************************
        PAGE
*************************************************************
*
* EXTERNAL INTERRUPT REFERENCES
*
*************************************************************
        REF     RAMST
        REF     RSTWP, RSTPC      REFERENCES TO RESET WP & PC
        REF     INT1WP, INT1PC    REFERENCES TO INT1 WP & PC
        REF     INT2WP, INT2PC    REFERENCES TO INT2 WP & PC
        REF     INT3WP, INT3PC    REFERENCES TO INT3 WP & PC
        REF     INT4WP, INT4PC    REFERENCES TO INT4 WP & PC
        REF     INT5WP, INT5PC    REFERENCES TO INT5 WP & PC
        REF     INT6WP, INT6PC    REFERENCES TO INT6 WP & PC
        REF     INT7WP, INT7PC    REFERENCES TO INT7 WP & PC
        REF     INT8WP, INT8PC    REFERENCES TO INT8 WP & PC
        REF     INT9WP, INT9PC    REFERENCES TO INT9 WP & PC
        REF     INT10WP, INT10PC  REFERENCES TO INT10 WP & PC
        REF     INT11WP, INT11PC  REFERENCES TO INT11 WP & PC
        REF     INT12WP, INT12PC  REFERENCES TO INT13 WP & PC
        REF     INT13WP, INT13PC  REFERENCES TO INT14 WP & PC
        REF     INT14WP, INT14PC  REFERENCES TO INT15 WP & PC
        REF     INT15WP, INT15PC  REFERENCES TO INT16 WP & PC
*
*************************************************************
*
* INTERRUPT VECTORS
*
*************************************************************
*
        DATA    RSTWP, RSTPC      RESET
        DATA    INT1WP, INT1PC    INT1
        DATA    INT2WP, INT2PC    INT2
        DATA    INT3WP, INT3PC    INT3
        DATA    INT4WP, INT4PC    INT4
        DATA    INT5WP, INT5PC    INT5
        DATA    INT6WP, INT6PC    INT6
        DATA    INT7WP, INT7PC    INT7
        DATA    INT8WP, INT8PC    INT8
        DATA    INT9WP, INT9PC    INT9
        DATA    INT10WP, INT10PC  INT10
        DATA    INT11WP, INT11PC  INT11
        DATA    INT12WP, INT12PC  INT12
        DATA    INT13WP, INT13PC  INT13
        DATA    INT14WP, INT14PC  INT14
        DATA    INT15WP, INT15PC  INT15
        PAGE
*************************************************************
*
* EXTERNAL XOP REFERENCES
*
*************************************************************
        REF     XOP0WP, XOP0PC    REFERENCES TO XOP 0 WP & PC
        REF     XOP1WP, XOP1PC    REFERENCES TO XOP 1 WP & PC
        REF     XOP2WP, XOP2PC    REFERENCES TO XOP 2 WP & PC
        REF     XOP3WP, XOP3PC    REFERENCES TO XOP 3 WP & PC
        REF     XOP4WP, XOP4PC    REFERENCES TO XOP4 WP & PC
        REF     XOP5WP, XOP5PC    REFERENCES TO XOP5 WP & PC
        REF     XOP6WP, XOP6PC    REFERENCES TO XOP6 WP & PC
        REF     XOP7WP, XOP7PC    REFERENCES TO XOP7 WP & PC
        REF     XOP8WP, XOP8PC    REFERENCES TO XOP8 WP & PC
        REF     XOP9WP, XOP9PC    REFERENCES TO XOP9 WP & PC
        REF     XOP10WP, XOP10PC  REFERENCES TO XOP10 WP & PC
        REF     XOP11WP, XOP11PC  REFERENCES TO XOP11 WP & PC
        REF     XOP12WP, XOP12PC  REFERENCES TO XOP13 WP & PC
        REF     XOP13WP, XOP13PC  REFERENCES TO XOP14 WP & PC
        REF     XOP14WP, XOP14PC  REFERENCES TO XOP15 WP & PC
        REF     XOP15WP, XOP15PC  REFERENCES TO XOP16 WP & PC
*
*************************************************************
*
* XOP VECTORS
*
*************************************************************
        DATA    XOP0WP, XOP0PC    XOP0
        DATA    XOP1WP, XOP1PC    XOP1
        DATA    XOP2WP, XOP2PC    XOP2
        DATA    XOP3WP, XOP3PC    XOP3
        DATA    XOP4WP, XOP4PC    XOP4
        DATA    XOP5WP, XOP5PC    XOP5
        DATA    XOP6WP, XOP6PC    XOP6
        DATA    XOP7WP, XOP7PC    XOP7
        DATA    XOP8WP, XOP8PC    XOP8
        DATA    XOP9WP, XOP9PC    XOP9
        DATA    XOP10WP, XOP10PC  XOP10
        DATA    XOP11WP, XOP11PC  XOP11
        DATA    XOP12WP, XOP12PC  XOP12
        DATA    XOP13WP, XOP13PC  XOP13
        DATA    XOP14WP, XOP14PC  XOP14
        DATA    XOP15WP, XOP15PC  XOP15
*
        PEND
        END
