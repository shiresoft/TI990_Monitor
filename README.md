ROM monitor for TI TMS9900 microprocessor

This ROM monitor is specificly set up for the TM990/101 single board
computer based upon the TI TMS9900 microprocessor.

External tools needed to build:
The cross tools are asm990, lnk990 and sim990.  They are available on Dave Pitts
website (https://cozx.com/dpitts/ti990.html).  Specifically:
asm990: https://cozx.com/dpitts/tarballs/ti990/asm990-2.4.9.tar.gz
lnk990: https://cozx.com/dpitts/tarballs/ti990/lnk990-2.3.3.tar.gz
sim990: https://cozx.com/dpitts/tarballs/ti990/sim990-3.6.1.tar.gz

The versions noted above (or later) are the versions to be used.  Earlier
versions will not work.  These versions have a few extensions that are used
by the monitor source that are not present in the SDSMAC assembler.

The srecord package is required to build the individual ROM images.
Install on Debian derived distributions using:
	apt install srecord

To build, the environment variable BUILD_TOP must be set to the top of
the source tree.  A typical make line is (assuming that the current director
is the top of the source tree):
       make BUILD_TOP=`pwd`

The products of the build are place in the directory OUT/mon990.  The ROM
images for the 4 ROMs on the TM990/101 are:
       mon990.rom.u42
       mon990.rom.u43
       mon990.rom.u44
       mon990.rom.u45

A file suitable for the simulator is:
       OUT/mon990/obj/mon990.obj

Running the ROM image in the simulator is:
	sim990 -m 5
	o t
	a c2/t 0x80 4 9900   <-- attaches a serial port and allows telnet
	ln 0 OUT/mon990/obj/mon990.obj

	It will display the original registers, use that to set the
	workspace pointer and PC.  An example is:
	PC 0000  WP 0000  ST 0000  FP 0000
	BREAK 000000  WATCH 000000
	Workspace:
 	R00 F000  R01 1274  R02 F1AA  R03 0FDE
 	R04 F1CA  R05 0FE4  R06 F1EA  R07 0FEA
 	R08 F20A  R09 0FF0  R10 F22A  R11 0FF6
 	R12 F24A  R13 0FFC  R14 F26A  R15 1002

	: w 0xf000  <-- value in R00
	: p 0x1274  <-- value in R01

	: g <-- start the simulation running

After attaching the serial port in the simulator, telnet to the port (9900
in the above example) to get the "console" for the ROM monitor.

At the monitor's prompt, a brief list of the commands and arguments can
be printed by the command 'help' or '?'.

NOTE: the simulator isn't an exact match for the TM990/101, notably there
is no 9901 timer/interrupt controller and parallel port.  So some aspects
of the ROM monitor do not work in the simulator.  So much so, that there
build must be configured to work on the simulator.

Basic build configuration is handled in:
      include/config.asm

Configuration for the TM990/101 board is handled by files in
      include/TM990M101 directory

Ideally a lot of configuration should be specified by the Makefile but
asm990 does not provide for defining symbols on the command line so
more options (like what platform to build for e.g. TM990/101 or sim990)
need to be specified in include file(s).
