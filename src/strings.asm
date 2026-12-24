        TITL '*** MONITOR STRING ROUTINES ***'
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
        COPY    'ascii.asm'
        PSEG
*************************************************************
*
* EXTERNAL REFERENCES
*
*************************************************************

*
*************************************************************
*
* EXPORTED REFERENCES
*
*************************************************************
*
        DEF     FINDWS            FIND WHITE-SPACE
        DEF     HTOI              HEX TO INTEGER
        DEF     SKIPWS            SKIP WHITE-SPACE
        DEF     STRCMP            STRING COMPARE
        DEF     UPPER             CONVERT STRING TO UPPER CASE
        DEF     GETNBL            CONVERT A CHARACTER TO A NIBBLE
*
*************************************************************
*
* CONVERT TO UPPER CASEOUTPUT A CHARACTER ON THE CONSOLE
*
* THIS ROUTINE WILL CONVERT A STRING TO UPPER CASE.
*
* INPUT:
* R0:  POINTER TO START OF NUL TERMINATED STRING
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* ALL LOWER CASE CHARACTERS ARE CONVERTED TO UPPER CASE.
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
UPPER
        LI      R2, SPC*256
        CLR     R1
ULOOP
        MOVB    *R0, R1          GET CHARACTER
        JEQ     UEXIT             END OF STRING
        CI      R1, 'a'*256       >= LOWER CASE A?
        JL      UNEXT             NO -- GO TO NEXT CHARACTER
        CI      R1, 'z'*256       <= LOWER CASE Z?
        JH      UNEXT             NO -- GO TO NEXT CHARACTER
        SB      R2, R1            YES -- CONVERT TO UPPER CASE
        MOVB    R1, *R0           SAVE CONVERTED CHARACTER
UNEXT
        INC     R0                MOVE TO NEXT CHARACTER
        JMP     ULOOP
*
UEXIT
        B       *R11              RETURN TO CALLER
*
*************************************************************
*
* COMPARE TWO STRINGS
*
* THIS ROUTINE WILL COMPARE TWO STRINGS TO DETERMINE IF THEY
* ARE EQUAL.
*
* INPUT:
* R0:  POINTER TO START OF NUL TERMINATED STRING 1
* R1:  POINTER TO START OF NUL TERMINATED STRING 2
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  0 IF STRINGS ARE IDENTICAL
*      FFFF IF STRINGS ARE NOT IDENTICAL
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
STRCMP
        C       R0, R1            ARE THE POINTERS THE SAME?
        JEQ     STREQ             YES -- STRINGS ARE IDENTICAL
        MOV     R0, R0            NO -- IS STRING 1 NULL?
        JEQ     STRNEQ            YES -- NOT THE SAME
        MOV     R1, R1            NO -- IS STRING 2 NULL?
        JEQ     STRNEQ            YES -- NOT THE SAME
        CLR     R2
STRCLP
        MOVB    *R0+, R2
        CB      *R1+, R2
        JNE     STRNEQ
        MOV     R2, R2            END OF STRING?
        JNE     STRCLP            NO -- CONTINUE
STREQ
        CLR     R0                YES -- INDICATE MATCH
STEXIT
        B       *R11              RETURN TO CALLER
*
STRNEQ
        SETO
        JMP     STEXIT
*
*************************************************************
*
* SKIP OVER WHITE SPACE
*
* THIS ROUTINE WILL SKIP OVER WHITE SPACE CHARACTERS UNTIL
* EITHER THE END OF THE STRING HAS BEEN REACHED OR A
* NON-WHITE SPACE CHARACTER HAS BEEN FOUND.
*
* WHITE SPACE IS ANY OF SPACE, TAB, CR, LF
*
* INPUT:
* R0:  POINTER TO START OF NUL TERMINATED STRING
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  POINTER TO FIRST NON-WHITE SPACE CHARACTER
*
* REGISTERS AFFECTED:
* R0, R1, R11
*
*************************************************************
*
SKIPWS
        MOVB    *R0+, R1
        JEQ     SKEND             END OF STRING?
        CI      R1, SPC*256       NO -- SPACE?
        JEQ     SKIPWS            YES -- CONTINUE
        CI      R1, HT*256        NO -- TAB?
        JEQ     SKIPWS            YES -- CONTINUE
        CI      R1, CR*256        NO -- CARRIAGE RETURN?
        JEQ     SKIPWS            YES -- CONTINUE
        CI      R1, LF*256        NO -- LINE FEED?
        JEQ     SKIPWS            YES -- CONTINUE
*                             NO -- NON-WHITESPACE...END
SKEND
        DEC     R0                BACKUP TO NON-WHITESPACE CHAR
        B       *R11              RETURN TO CALLER
*
*************************************************************
*
* FIND WHITE SPACE
*
* THIS ROUTINE WILL SKIP OVER NON-WHITE SPACE CHARACTERS UNTIL
* EITHER THE END OF THE STRING HAS BEEN REACHED OR A
* WHITE SPACE CHARACTER HAS BEEN FOUND.
*
* WHITE SPACE IS ANY OF SPACE, TAB, CR, LF
*
* INPUT:
* R0:  POINTER TO START OF NUL TERMINATED STRING
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  POINTER TO FIRST WHITE SPACE CHARACTER
*
* REGISTERS AFFECTED:
* R0, R1, R11
*
*************************************************************
*
FINDWS
        MOVB    *R0+, R1
        JEQ     FNDEND            END OF STRING?
        CI      R1, SPC*256       NO -- SPACE?
        JEQ     FNDEND            YES -- DONE
        CI      R1, HT*256        NO -- TAB?
        JEQ     FNDEND            YES -- DONE
        CI      R1, CR*256        NO -- CARRIAGE RETURN?
        JEQ     FNDEND            YES -- DONE
        CI      R1, LF*256        NO -- LINE FEED?
        JNE     FINDWS            NO -- CONTINUE
*
FNDEND
        DEC     R0                BACKUP TO NUL
        B       *R11              RETURN TO CALLER
*
*
*************************************************************
*
* CONVERT A HEX CHARACTER TO A NIBBLE
*
* THIS ROUTINE WILL CONVERT A CHARACTER TO A NIBBLE.  IF THE
* CHARACTER IS NOT A HEX CHARACTER AN INDICATION IS RETURNED
* TO INDICATE THAT.
*
* A HEX CHARACTER IS ONE OF:
*      0-9, A-Z, a-z
*
* INPUT:
*      R0:  CHARACTER TO BE CONVERTED
*      R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
*      R0:  0: CHARACTER WAS A HEX CHARACTER.
*           NON-ZERO: CHARACTER WAS NOT A HEX CHARACTER
*      R1:  NIBBLE THAT REPRESENTS THE CONVERTED HEX CHARACTER
*
*************************************************************
*
GETNBL
        CI      R0, '0'
        JL      NOTHEX
        CI      R0, ':'
        JL      DECDIG
        CI      R0, 'A'
        JL      NOTHEX
        CI      R0, 'G'
        JL      HEXUDIG
        CI      R0, 'a'
        JL      NOTHEX
        CI      R0, 'g'
        JL      HEXLDIG
*
NOTHEX
        SETO    R0
        B       *R11
*
DECDIG
        AI      R0, -'0'
NBLEXT
        MOV     R0, R1
        CLR     R0
        B       *R11
*
HEXUDIG
        AI      R0, (-'A')+10
        JMP     NBLEXT
*
HEXLDIG
        AI      R0, (-'a')+10
        JMP     NBLEXT
*
*************************************************************
*
* HEX TO INTEGER
*
* THIS ROUTINE WILL CONVERT A STRING OF UPTO 4 HEX DIGITS
* TO A BINARY INTEGER VALUE.
*
* THE CONVERSION STOPS WHEN:
* - A NON-HEX DIGIT IS FOUND
* - END OF STRING
* - 4 DIGITS HAVE BEEN CONVERTED
*
* INPUT:
* R0:  POINTER TO START OF NUL TERMINATED STRING
* R11: RETURN ADDRESS OF CALLER
*
* OUTPUT:
* R0:  POINTER TO FIRST CHARACTER AFTER HEX DIGITS
* R1:  CONVERTED VALUE
*
* REGISTERS AFFECTED:
* R0, R1, R2, R11
*
*************************************************************
*
HTOI
        CLR     R1
HLOOP
        CLR     R2
        MOVB    *R0, R2           GET NEXT CHARACTER
        SWPB    R2
        JEQ     HEXIT             END OF STRING?
        CI      R2, '0'           NO -- >= '0'?
        JL      HEXIT             NO -- DONE
        CI      R2, '9'           YES -- <= '9'?
        JLE     HDECDG            YES -- DECIMAL DIGIT
        CI      R2, 'A'           NO -- >= 'A'?
        JL      HEXIT             NO -- DONE
        CI      R2, 'F'           YES -- <= 'F'?
        JH      HEXIT             NO -- DONE
        AI      R2, (-'A')+10     YES -- CONVERT TO BINARY
HADDIG
        SLA     R1, 4             MAKE ROOM FOR NEW DIGIT
        SOC     R2, R1            OR IN NEW DIGIT
        INC     R0
        JMP     HLOOP             CONTINUE
*
HDECDG
        AI      R2, -('0')        CONVERT TO BINARY
        JMP     HADDIG            ADD IN DIGIT
HEXIT
        B       *R11              RETURN TO CALLER
*
        PEND
        END
