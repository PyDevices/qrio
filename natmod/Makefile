# Build qrio as a native .mpy: make MPY_DIR=<micropython checkout> ARCH=x64
# SPDX-License-Identifier: MIT

# `make clean` needs MPY_DIR too: the build rules come from MicroPython.
ifeq ($(strip $(MPY_DIR)),)
$(error Set MPY_DIR to a MicroPython v1.29.0 checkout: make MPY_DIR=/path/to/micropython ARCH=x64)
endif

ARCH ?= x64
MOD = qrio
SRC = qrio_natmod.c qrio_core.c qrio_quirc.c
vpath qrio_core.c ../src
vpath qrio_quirc.c ../src

# The shared build kit, cloned here at the pinned tag on the first build.
# Set NATMOD_DIR to use a checkout of your own.
NATMOD_KIT_REF ?= v0.1.0
NATMOD_DIR ?= $(CURDIR)/.natmod-$(NATMOD_KIT_REF)/natmod
NATMOD_BINDINGS = ../src/mod_qrio.c
NATMOD_BINDING_OBJ = qrio_natmod.o
NATMOD_LIBM = 1
ifeq ($(ARCH),x64)
# The kit's x64 archive uses double-precision libm plus single-precision shims.
SRC += nearbyintf.c
vpath nearbyintf.c $(MPY_DIR)/lib/libm
endif
ifeq ($(ARCH),rv32imc)
MICROPY_FLOAT_IMPL = float
endif

QRIO_REVISION := $(shell git -C .. describe --always --dirty --abbrev=7 2>/dev/null || echo unknown)
CFLAGS += -I../src -DQRIO_REVISION='"$(QRIO_REVISION)"'
CFLAGS += -Wno-sign-compare

# The clone rule below must not become the default goal.
.DEFAULT_GOAL := all

$(NATMOD_DIR)/natmod.mk:
	git clone --quiet --depth 1 --branch $(NATMOD_KIT_REF) https://github.com/PyDevices/micropython-natmod $(dir $(NATMOD_DIR))
include $(NATMOD_DIR)/natmod.mk
