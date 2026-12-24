        TITL '*** INTERRUPT AND XOP TRANSFER VECTORS ***'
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
*************************************************************
*
* INTERRUPT AND XOP TRANSFER VECTORS
*
* THE TRANSFER VECTORS DEFINE THE WORKSPACE AREA FOR THE INDIVIDUAL
* INTERRUPT AND XOP VECTORS AS WELL AS A VECTOR THAT ALLOWS FOR THE
* ROM FUNCTION TO BE OVERWRITTEN.
*
*************************************************************
*
        DEF     INT1WP
        DEF     INT2WP
        DEF     INT3WP
        DEF     INT4WP
        DEF     INT5WP
        DEF     INT6WP
        DEF     INT7WP
        DEF     INT8WP
        DEF     INT9WP
        DEF     INT10WP
        DEF     INT11WP
        DEF     INT12WP
        DEF     INT13WP
        DEF     INT14WP
        DEF     INT15WP
*
        DEF     INT1VEC
        DEF     INT2VEC
        DEF     INT3VEC
        DEF     INT4VEC
        DEF     INT5VEC
        DEF     INT6VEC
        DEF     INT7VEC
        DEF     INT8VEC
        DEF     INT9VEC
        DEF     INT10VEC
        DEF     INT11VEC
        DEF     INT12VEC
        DEF     INT13VEC
        DEF     INT14VEC
        DEF     INT15VEC
*
        DEF     XOP0WP
        DEF     XOP1WP
        DEF     XOP2WP
        DEF     XOP3WP
        DEF     XOP4WP
        DEF     XOP5WP
        DEF     XOP6WP
        DEF     XOP7WP
        DEF     XOP8WP
        DEF     XOP9WP
        DEF     XOP10WP
        DEF     XOP11WP
        DEF     XOP12WP
        DEF     XOP13WP
        DEF     XOP14WP
        DEF     XOP15WP
*
        DEF     XOP0VEC
        DEF     XOP1VEC
        DEF     XOP2VEC
        DEF     XOP3VEC
        DEF     XOP4VEC
        DEF     XOP5VEC
        DEF     XOP6VEC
        DEF     XOP7VEC
        DEF     XOP8VEC
        DEF     XOP9VEC
        DEF     XOP10VEC
        DEF     XOP11VEC
        DEF     XOP12VEC
        DEF     XOP13VEC
        DEF     XOP14VEC
        DEF     XOP15VEC
*
        DEF     LOADWP            LOAD WORKSPACE
        DSEG
        PAGE
*
*************************************************************
*
* INTERRUPT WORKSPACE AREAS
*
*************************************************************
*
INT1WP  WRKSPC                INT1 WORKSPACE
INT2WP  WRKSPC                INT2 WORKSPACE
INT3WP  WRKSPC                INT3 WORKSPACE
INT4WP  WRKSPC                INT4 WORKSPACE
INT5WP  WRKSPC                INT5 WORKSPACE
INT6WP  WRKSPC                INT6 WORKSPACE
INT7WP  WRKSPC                INT7 WORKSPACE
INT8WP  WRKSPC                INT8 WORKSPACE
INT9WP  WRKSPC                INT9 WORKSPACE
INT10WP WRKSPC                INT10 WORKSPACE
INT11WP WRKSPC                INT11 WORKSPACE
INT12WP WRKSPC                INT12 WORKSPACE
INT13WP WRKSPC                INT13 WORKSPACE
INT14WP WRKSPC                INT14 WORKSPACE
INT15WP WRKSPC                INT15 WORKSPACE

*************************************************************
*
* XOP WORKSPACE AREAS
*
*************************************************************
XOP0WP  WRKSPC                XOP0 WORKSPACE
XOP1WP  WRKSPC                XOP1 WORKSPACE
XOP2WP  WRKSPC                XOP2 WORKSPACE
XOP3WP  WRKSPC                XOP3 WORKSPACE
XOP4WP  WRKSPC                XOP4 WORKSPACE
XOP5WP  WRKSPC                XOP5 WORKSPACE
XOP6WP  WRKSPC                XOP6 WORKSPACE
XOP7WP  WRKSPC                XOP7 WORKSPACE
XOP8WP  WRKSPC                XOP8 WORKSPACE
XOP9WP  WRKSPC                XOP9 WORKSPACE
XOP10WP WRKSPC                XOP10 WORKSPACE
XOP11WP WRKSPC                XOP11 WORKSPACE
XOP12WP WRKSPC                XOP12 WORKSPACE
XOP13WP WRKSPC                XOP13 WORKSPACE
XOP14WP WRKSPC                XOP14 WORKSPACE
XOP15WP WRKSPC                XOP15 WORKSPACE

        PAGE
*************************************************************
*
* INTERRUPT TRANSFER VECTORS
*
*************************************************************
INT1VEC  DATA   0               INT1 VECTOR
INT2VEC  DATA   0               INT2 VECTOR
INT3VEC  DATA   0               INT3 VECTOR
INT4VEC  DATA   0               INT4 VECTOR
INT5VEC  DATA   0               INT5 VECTOR
INT6VEC  DATA   0               INT6 VECTOR
INT7VEC  DATA   0               INT7 VECTOR
INT8VEC  DATA   0               INT8 VECTOR
INT9VEC  DATA   0               INT9 VECTOR
INT10VEC DATA   0               INT10 VECTOR
INT11VEC DATA   0               INT11 VECTOR
INT12VEC DATA   0               INT12 VECTOR
INT13VEC DATA   0               INT13 VECTOR
INT14VEC DATA   0               INT14 VECTOR
INT15VEC DATA   0               INT15 VECTOR
*
*************************************************************
*
* XOP TRANSFER VECTORS
*
*************************************************************
XOP0VEC  DATA   0               XOP0 VECTOR
XOP1VEC  DATA   0               XOP1 VECTOR
XOP2VEC  DATA   0               XOP2 VECTOR
XOP3VEC  DATA   0               XOP3 VECTOR
XOP4VEC  DATA   0               XOP4 VECTOR
XOP5VEC  DATA   0               XOP5 VECTOR
XOP6VEC  DATA   0               XOP6 VECTOR
XOP7VEC  DATA   0               XOP7 VECTOR
XOP8VEC  DATA   0               XOP8 VECTOR
XOP9VEC  DATA   0               XOP9 VECTOR
XOP10VEC DATA   0               XOP10 VECTOR
XOP11VEC DATA   0               XOP11 VECTOR
XOP12VEC DATA   0               XOP12 VECTOR
XOP13VEC DATA   0               XOP13 VECTOR
XOP14VEC DATA   0               XOP14 VECTOR
XOP15VEC DATA   0               XOP15 VECTOR
*
*************************************************************
*
* LOAD WORKSPACE AREA
*
*************************************************************
LOADWP  WRKSPC
*
        DEND
        END
