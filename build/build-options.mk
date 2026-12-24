#
# Copyright 2026 Shiresoft, Inc.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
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
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
# DISCLAIMED.  IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
# FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
# DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
# SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
# CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
# OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
# OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#

ifeq ($(VERBOSE), 1)
$(info Including:  build/build-options.mk)
endif

#
# Deal with options that are specified on the make command line
#


# GCID_REVISION		GCID recvision used to identify the build
#
# BUILT_ON		time that the build occurred.  Time is seconds from
#			01-01-1970 00:00:00 UTC
#
# VERBOSE		Build is to be verbose as opposed to a quiet build
#

#
# Include common default settings
#
# include $(BUILD_DIR)/defaults-common.mk

#
# Include the defaults that are specific to the build type
#
BUILD_TYPE_NAME := $(call LOWER,$(BUILD_TYPE))

# include $(BUILD_DIR)/defaults-$(BUILD_TYPE_NAME).mk

#
# Handle GCID_COMMIT option
#
ifndef $(GCID_COMMIT)
	GCID_COMMIT := $(shell git log -n1 --format=format:"%h")
endif

#
# Handle BUILT_ON option
#
ifndef $(BUILT_ON)
	BUILT_ON := $(shell date "+%s")
endif

#
# Handle BUILT_ON_STRING option
#
ifndef $(BUILT_ON_STRING)
	BUILT_ON_STRING := $(shell date "+%c")
endif

#
# Handle VERBOSE option
#
ifeq ($(VERBOSE), 1)
	export QUIET =
else
	export QUIET = @
endif
