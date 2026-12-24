#
# Copyright 2026 Shiresoft, Inc.
#
# Redistribution and use in source and binary forms, with or without
# modification, are  permitted provided that the following conditions are met:
#
# 1. Redistributions of source code must retain the above copyright notice, this
#    list of conditions and the following disclaimer.
#
# 2. Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
#
# 3. Neither the name of the copyright holder nor the names of its contributors
#    may be used to endorse or promote products derived from this software
#    without specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY  EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
# DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
# FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
# DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
# SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
# CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
# OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
# OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#

#
# Top level Makefile for building the TMS9900 ROM monitor
#

ifeq ($(BUILD_TOP),)
$(error BUILD_TOP is not defined)
endif

#
# Default targets
#
.PHONY:	default all clean version

# NOTE: This needs to be the *first* rule in the makefile
default:	all

#
# Defines some toplevel variables
#
export TARGET_NAME	= mon990
export MONITOR_TOP	?= $(BUILD_TOP)
export MONITOR_TOOLS_TOP	?= $(MONITOR_TOP)/tools
export OUTDIR		?= $(MONITOR_TOP)/OUT
export TARGET_TOP	?= $(MONITOR_TOP)
export TARGET_SRC	?= $(TARGET_TOP)/src
export TARGET_INC	?= $(TARGET_TOP)/include
export TARGET_BUILD	?= $(TARGET_TOP)/build
export BUILD_DIR	=  $(TARGET_BUILD)
export INCLUDE_DIR	=  $(TARGET_INC)

include $(TARGET_BUILD)/build-macros.mk

#
# Get the "options" properly defined
#
include $(TARGET_BUILD)/build-options.mk

#
# Get the "tools" defined
#
include $(TARGET_BUILD)/host-tools.mk

#
# Get the version string defined
#
include $(BUILD_TOP)/project-version.mk

#
# Define the various output directories
#
export BUILD_OUTDIR	= $(OUTDIR)/$(TARGET_NAME)
export OBJDIR		= $(BUILD_OUTDIR)/obj
export LISTDIR		= $(BUILD_OUTDIR)/lst

OUT_DIRS		=
OUT_DIRS		+= $(BUILD_OUTDIR)
OUT_DIRS		+= $(OBJDIR)
OUT_DIRS		+= $(LISTDIR)

#
# Objects that are in ROM
#
ROM_OBJS		=
ROM_OBJS		+= $(OBJDIR)/vectors.obj	# must be first ROM object
ROM_OBJS		+= $(OBJDIR)/breakpoints.obj
ROM_OBJS		+= $(OBJDIR)/breakpoint-xop.obj
ROM_OBJS		+= $(OBJDIR)/command-brk.obj
ROM_OBJS		+= $(OBJDIR)/command-cont.obj
ROM_OBJS		+= $(OBJDIR)/command-dump.obj
ROM_OBJS		+= $(OBJDIR)/command-exam.obj
ROM_OBJS		+= $(OBJDIR)/command-go.obj
ROM_OBJS		+= $(OBJDIR)/command-help.obj
ROM_OBJS		+= $(OBJDIR)/command-regs.obj
ROM_OBJS		+= $(OBJDIR)/command-vers.obj
ROM_OBJS		+= $(OBJDIR)/commands.obj
ROM_OBJS		+= $(OBJDIR)/console.obj
ROM_OBJS		+= $(OBJDIR)/console-xop.obj
# ROM_OBJS		+= $(OBJDIR)/dummy.obj
ROM_OBJS		+= $(OBJDIR)/dummy-interrupt.obj
ROM_OBJS		+= $(OBJDIR)/dummy-xop.obj
ROM_OBJS		+= $(OBJDIR)/monitor.obj
ROM_OBJS		+= $(OBJDIR)/interrupts.obj
ROM_OBJS		+= $(OBJDIR)/int-xfer.obj
ROM_OBJS		+= $(OBJDIR)/out-hex.obj
ROM_OBJS		+= $(OBJDIR)/out-state.obj
ROM_OBJS		+= $(OBJDIR)/panic.obj
ROM_OBJS		+= $(OBJDIR)/reset.obj
ROM_OBJS		+= $(OBJDIR)/serial.obj
ROM_OBJS		+= $(OBJDIR)/serial-xop.obj
ROM_OBJS		+= $(OBJDIR)/set-vector.obj
ROM_OBJS		+= $(OBJDIR)/strings.obj
ROM_OBJS		+= $(OBJDIR)/timer.obj
ROM_OBJS		+= $(OBJDIR)/timer-xop.obj
ROM_OBJS		+= $(OBJDIR)/xop-xfer.obj
ROM_OBJS		+= $(OBJDIR)/$(TARGET_NAME)-version.obj
ROM_OBJS		+= $(OBJDIR)/rom-end.obj	# must be last ROM object

#
# Objects that are in RAM
#
RAM_OBJS		=
RAM_OBJS		+= $(OBJDIR)/ram-start.obj	# must be first RAM object
RAM_OBJS		+= $(OBJDIR)/breakpoint-data.obj
RAM_OBJS		+= $(OBJDIR)/monitor-data.obj
RAM_OBJS		+= $(OBJDIR)/panic-data.obj
RAM_OBJS		+= $(OBJDIR)/serial-data.obj
RAM_OBJS		+= $(OBJDIR)/timer-data.obj
RAM_OBJS		+= $(OBJDIR)/vector-xfer.obj
RAM_OBJS		+= $(OBJDIR)/xop-data.obj
RAM_OBJS		+= $(OBJDIR)/load-vector.obj	# must be last RAM object

#
# Name of the generated version file
#
GENERATED_VERSION_FILE	:= $(BUILD_OUTDIR)/$(TARGET_NAME)-version.asm

#
# Name of the generated config file
#
GENERATED_CONFIG_FILE	:= $(BUILD_OUTDIR)/$(TARGET_NAME)-config.asm

#
VPATH			=
VPATH			+= $(TARGET_SRC)
VPATH			+= $(BUILD_OUTDIR)		# for generated files

#
# Build target
#
TARGET := $(TARGET_NAME).bin

BUILD_TARGET := $(BUILD_OUTDIR)/$(TARGET)
LINK_TARGET  := $(OBJDIR)/$(TARGET_NAME).out
OBJ_TARGET   := $(OBJDIR)/$(TARGET_NAME).obj
MAP_TARGET   := $(BUILD_OUTDIR)/$(TARGET_NAME).map
ROM1_TARGET  := $(BUILD_OUTDIR)/$(TARGET_NAME).rom1
ROM2_TARGET  := $(BUILD_OUTDIR)/$(TARGET_NAME).rom2
U42_ROM	     := $(BUILD_OUTDIR)/$(TARGET_NAME).rom.u42
U43_ROM	     := $(BUILD_OUTDIR)/$(TARGET_NAME).rom.u43
U44_ROM      := $(BUILD_OUTDIR)/$(TARGET_NAME).rom.u44
U45_ROM      := $(BUILD_OUTDIR)/$(TARGET_NAME).rom.u45

ALL_DEPS =
ALL_DEPS += $(BUILD_TARGET)
ALL_DEPS += $(ROM1_TARGET)
ALL_DEPS += $(ROM2_TARGET)
ALL_DEPS += $(U42_ROM)
ALL_DEPS += $(U43_ROM)
ALL_DEPS += $(U44_ROM)
ALL_DEPS += $(U45_ROM)

OUTOBJS =
OUTOBJS += $(ROM_OBJS)
OUTOBJS += $(RAM_OBJS)

.SECONDARY:

all:	dirs version $(ALL_DEPS)

clean:
	$(QUIET) $(RM) -r -f $(BUILD_OUTDIR)

dirs:
	@echo [CREATING DIRECTORIES]
	$(QUIET) $(MKDIR) -p $(OUT_DIRS)

$(OBJDIR)/%.obj: %.asm | dirs
	@echo [ASM] $(subst $(BUILD_TOP)/,,$<)
	$(QUIET) $(ASM) -I $(INCLUDE_DIR) -l $(LISTDIR)/$(@F:.obj=.lst) -o $@ $<

$(BUILD_TARGET):	$(OUTOBJS) | dirs
	@echo [LINK] $(notdir $@)
	$(QUIET) $(LINK) -a -D 0xF000 -C 0xFFFC -m $(MAP_TARGET) -o $(LINK_TARGET) $(OUTOBJS)
	$(QUIET) $(LINK) -D 0xF000 -C 0xFFFC -o $(OBJ_TARGET) $(OUTOBJS)
	$(QUIET) $(DD) if=$(LINK_TARGET) of=$(BUILD_TARGET) bs=16 skip=1 > /dev/null 2>&1

$(ROM1_TARGET):		$(BUILD_TARGET) | dirs
	@echo [ROM 1] $(notdir $@)
	$(QUIET) $(DD) if=$(BUILD_TARGET) of=$(ROM1_TARGET) bs=4096 count=1 conv=sync > /dev/null 2>&1

$(ROM2_TARGET):		$(BUILD_TARGET) | dirs
	@echo [ROM 2] $(notdir $@)
	$(QUIET) $(DD) if=$(BUILD_TARGET) of=$(ROM2_TARGET) bs=4096 skip=1 count=1 conv=sync > /dev/null 2>&1

$(U42_ROM):		$(ROM1_TARGET) | dirs
	@echo [ROM U42] $(notdir $@)
	$(QUIET) $(SREC_CAT) $(ROM1_TARGET) -binary -split 2 0 -o $(U42_ROM) -binary

$(U43_ROM):		$(ROM2_TARGET) | dirs
	@echo [ROM U43] $(notdir $@)
	$(QUIET) $(SREC_CAT) $(ROM2_TARGET) -binary -split 2 0 -o $(U43_ROM) -binary

$(U44_ROM):		$(ROM1_TARGET) | dirs
	@echo [ROM U44] $(notdir $@)
	$(QUIET) $(SREC_CAT) $(ROM1_TARGET) -binary -split 2 1 -o $(U44_ROM) -binary

$(U45_ROM):		$(ROM2_TARGET) | dirs
	@echo [ROM U45] $(notdir $@)
	$(QUIET) $(SREC_CAT) $(ROM2_TARGET) -binary -split 2 1 -o $(U45_ROM) -binary


version: | dirs
	@echo [VERSION INFO]
	@echo " " > $(GENERATED_VERSION_FILE)
	@echo "	PSEG" >> $(GENERATED_VERSION_FILE)
	@echo "	DEF	BUILTON" >> $(GENERATED_VERSION_FILE)
	@echo "	DEF	GCOMMIT" >> $(GENERATED_VERSION_FILE)
	@echo "	DEF	VERSION" >> $(GENERATED_VERSION_FILE)
	@echo "	DEF	AUTHOR" >> $(GENERATED_VERSION_FILE)
	@echo "	DEF	COPYRIGHT" >> $(GENERATED_VERSION_FILE)
	@echo "*" >> $(GENERATED_VERSION_FILE)
	@echo "BUILTON	TEXT	'$(BUILT_ON_STRING)'" >> $(GENERATED_VERSION_FILE)
	@echo "	BYTE    0" >> $(GENERATED_VERSION_FILE)
	@echo "GCOMMIT	TEXT	'$(GCID_COMMIT)'" >> $(GENERATED_VERSION_FILE)
	@echo "	BYTE    0" >> $(GENERATED_VERSION_FILE)
	@echo "VERSION	TEXT	'$(VERSION)'" >> $(GENERATED_VERSION_FILE)
	@echo "	BYTE    0" >> $(GENERATED_VERSION_FILE)
	@echo "AUTHOR	TEXT	'$(AUTHOR)'" >> $(GENERATED_VERSION_FILE)
	@echo "	BYTE    0" >> $(GENERATED_VERSION_FILE)
	@echo "COPYRIGHT	TEXT	'$(COPYRIGHT)'" >> $(GENERATED_VERSION_FILE)
	@echo "	BYTE    0" >> $(GENERATED_VERSION_FILE)
	@echo "*" >> $(GENERATED_VERSION_FILE)
	@echo "	PEND" >> $(GENERATED_VERSION_FILE)
	@echo "	        END" >> $(GENERATED_VERSION_FILE)

$(GENERATED_VERSION_FILE):	version

$(GENERATED_CONFIG_FILE):	config

#
# Dependencies
# These are manually maintained
#
$(OBJDIR)/breakpoint-data.obj:	breakpoint-data.asm \
				$(INCLUDE_DIR)/breakpoint.asm

$(OBJDIR)/breakpoint-xop.obj:	breakpoint-xop.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/breakpoint.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/breakpoints.obj:	breakpoints.asm \
				$(INCLUDE_DIR)/breakpoint.asm

$(OBJDIR)/command-brk.obj:	command-brk.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/breakpoint.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-cont.obj:	command-cont.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-dump.obj:	command-dump.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-exam.obj:	command-exam.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-go.obj:	command-go.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-help.obj:	command-help.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/command-table.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-regs.obj:	command-regs.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/command-vers.obj:	command-vers.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/commands.obj:		commands.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/command-table.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/console.obj:		console.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/console-xop.obj:	console-xop.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/dummy.obj:		dummy.asm

$(OBJDIR)/dummy-interrupt.obj:	dummy-interrupt.asm \
				$(INCLUDE_DIR)/monitor-xops.asm

$(OBJDIR)/dummy-xop.obj:	dummy-xop.asm \
				$(INCLUDE_DIR)/monitor-xops.asm

$(OBJDIR)/interrupts.obj:	interrupts.asm \
				$(INCLUDE_DIR)/config.asm \
				$(INCLUDE_DIR)/tms9901-registers.asm \
				$(INCLUDE_DIR)/TM990M101/cru-map.asm \
				$(INCLUDE_DIR)/TM990M101/int-map.asm

$(OBJDIR)/int-xfer.obj:		int-xfer.asm

$(OBJDIR)/load-vector.obj:	load-vector.asm

$(OBJDIR)/monitor.obj:		monitor.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-xops.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/monitor-data.obj:	monitor-data.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/out-hex.obj:		out-hex.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/out-state.obj:	out-state.asm \
				$(INCLUDE_DIR)/ascii.asm \
				$(INCLUDE_DIR)/monitor-states.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/panic.obj:		panic.asm \
				$(INCLUDE_DIR)/monitor-states.asm

$(OBJDIR)/panic-data.obj:	panic-data.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/reset.obj:		reset.asm \
				$(INCLUDE_DIR)/config.asm \
				$(INCLUDE_DIR)/ram-end.asm

$(OBJDIR)/ram-start.obj:	ram-start.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/rom-end.obj:		rom-end.asm

$(OBJDIR)/serial.obj:		serial.asm \
				$(INCLUDE_DIR)/config.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/tms9902-registers.asm \
				$(INCLUDE_DIR)/TM990M101/cru-map.asm \
				$(INCLUDE_DIR)/TM990M101/int-map.asm \
				$(INCLUDE_DIR)/TM990M101/serial-config.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/serial-data.obj:	serial-data.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/serial-xop.obj:	serial-xop.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/set-vector.obj:	set-vector.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/xop-set-vec.asm

$(OBJDIR)/strings.obj:		strings.asm \
				$(INCLUDE_DIR)/ascii.asm

$(OBJDIR)/timer.obj:		timer.asm \
				$(INCLUDE_DIR)/registers.asm \
				$(INCLUDE_DIR)/tms9901-registers.asm \
				$(INCLUDE_DIR)/TM990M101/cru-map.asm \
				$(INCLUDE_DIR)/TM990M101/int-map.asm \
				$(INCLUDE_DIR)/TM990M101/tms9901-timer.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/timer-data.obj:	timer-data.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/timer-xop.obj:	timer-xop.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/vectors.obj:		vectors.asm

$(OBJDIR)/vector-xfer.obj:	vector-xfer.asm \
				$(INCLUDE_DIR)/registers.asm

$(OBJDIR)/xop-data.obj:		xop-data.asm \
				$(INCLUDE_DIR)/stack.asm

$(OBJDIR)/xop-xfer.obj:		xop-xfer.asm

$(OBJDIR)/$(TARGET_NAME)-version.obj:	$(TARGET_NAME)-version.asm
