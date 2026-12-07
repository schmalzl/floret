# floret - makefile v1.3
# make			generate windows and mac debug build
# make help		show help page with useful commands

# Copyright (c) 2026 Kian Schmalzl
# NOTE: This makefile is tested on my main development environment which is a Macbook Air M2
# + having all necessary compilers installed. Open a new issue with the MAKEFILE tag for build
#   errors on different platforms.

.DEFAULT_GOAL := all
APP_NAME := floret

# Directories
SRC_DIR     := src
VENDOR_DIR  := vendor
RAYLIB_DIR  := $(VENDOR_DIR)/raylib
RAYLIB_SRC  := $(RAYLIB_DIR)/src
BIN_DIR     := bin
# Build configuration
PLATFORM ?= mac
CONFIG   ?= debug

# PLATFORM CONFIGURATION
ifeq ($(PLATFORM),mac)

CC  := clang
CXX := clang++
PLATFORM_DIR := $(BIN_DIR)/mac

PLATFORM_FLAGS := \
	-DPLATFORM_DESKTOP \
	-DGRAPHICS_API_OPENGL_33

PLATFORM_LIBS := \
	-framework OpenGL \
	-framework Cocoa \
	-framework IOKit \
	-framework CoreVideo \
	-framework CoreAudio \
	-framework AudioToolbox \
	-framework CoreFoundation \
	-framework QuartzCore

else ifeq ($(PLATFORM),win)

CC  := x86_64-w64-mingw32-gcc
CXX := x86_64-w64-mingw32-g++

PLATFORM_DIR := $(BIN_DIR)/win

PLATFORM_FLAGS := \
	-DPLATFORM_DESKTOP \
	-DGRAPHICS_API_OPENGL_33

PLATFORM_LIBS := \
	-lopengl32 \
	-lgdi32 \
	-lwinmm \
	-luser32 \
	-lshell32

else

$(error Unsupported platform: $(PLATFORM))

endif


# CONFIG FLAGS
ifeq ($(CONFIG),debug)

CONFIG_FLAGS := \
	-O0 \
	-g3 \
	-DDEBUG

else ifeq ($(CONFIG),release)

CONFIG_FLAGS := \
	-O2 \
	-DNDEBUG

else

$(error Unsupported configuration: $(CONFIG))

endif


# COMPILER FLAGS
CPPFLAGS := \
	-Isrc \
	-Ivendor \
	-I$(RAYLIB_SRC) \
	$(PLATFORM_FLAGS)

CXXFLAGS := \
	-std=c++20 \
	-Wall \
	-Wextra \
	$(CONFIG_FLAGS)

# Used for raylib's C source files.
# Third-party warnings are suppressed to keep build output clean.
RAYLIB_CFLAGS := \
	-std=c99 \
	$(CONFIG_FLAGS) \
	-w


# SOURCE FILES
# Application C++ sources (recursive)
APP_SOURCES := $(shell find $(SRC_DIR) -type f -name '*.cpp')

# Raylib sources
RAYLIB_SOURCES := \
	$(RAYLIB_SRC)/rcore.c \
	$(RAYLIB_SRC)/rshapes.c \
	$(RAYLIB_SRC)/rtextures.c \
	$(RAYLIB_SRC)/rtext.c \
	$(RAYLIB_SRC)/rmodels.c \
	$(RAYLIB_SRC)/raudio.c \
	$(RAYLIB_SRC)/rglfw.c


# OBJECT FILES
OBJ_DIR := $(PLATFORM_DIR)/obj/$(CONFIG)

APP_OBJECTS := \
	$(patsubst %.cpp,$(OBJ_DIR)/%.o,$(APP_SOURCES))

RAYLIB_OBJECTS := \
	$(patsubst $(RAYLIB_SRC)/%.c,$(OBJ_DIR)/raylib/%.o,$(RAYLIB_SOURCES))

OBJECTS := $(APP_OBJECTS) $(RAYLIB_OBJECTS)

DEPS := $(OBJECTS:.o=.d)

# OUTPUT
ifeq ($(PLATFORM),win)
EXT := .exe
else
EXT :=
endif

TARGET := $(PLATFORM_DIR)/$(APP_NAME)-$(CONFIG)$(EXT)

# BUILD RULES
.PHONY: all build clean help
.PHONY: mac-debug mac-release win-debug win-release

# Default: build both debug versions
all: mac-debug win-debug

build: $(TARGET)

# Link executable
$(TARGET): $(OBJECTS)
	@mkdir -p $(dir $@)
	@echo ""
	@echo "Linking $@..."
	$(CXX) $(CXXFLAGS) $(LDFLAGS) -o $@ $(OBJECTS) $(PLATFORM_LIBS)
	@echo "Build complete: $@"

# Compile application C++ files
$(OBJ_DIR)/%.o: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

# Compile ordinary raylib C files
$(OBJ_DIR)/raylib/%.o: $(RAYLIB_SRC)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(RAYLIB_CFLAGS) -MMD -MP -c $< -o $@

# macOS GLFW implementation requires Objective-C
ifeq ($(PLATFORM),mac)

$(OBJ_DIR)/raylib/rglfw.o: $(RAYLIB_SRC)/rglfw.c
	@mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(RAYLIB_CFLAGS) -x objective-c -MMD -MP -c $< -o $@

endif

# Include generated header dependencies
-include $(DEPS)

# MACOS BUILD
mac-debug:
	$(MAKE) PLATFORM=mac CONFIG=debug build

mac-release:
	$(MAKE) PLATFORM=mac CONFIG=release build

# WINDOWS BUILD
win-debug:
	$(MAKE) PLATFORM=win CONFIG=debug build

win-release:
	$(MAKE) PLATFORM=win CONFIG=release build


# CLEANUP
clean:
	rm -rf $(BIN_DIR)/mac $(BIN_DIR)/win
	@echo ""
	@echo "Build files cleaned."


# HELP PAGE
help:
	@echo ""
	@echo "Floret build system"
	@echo ""
	@echo "Available commands:"
	@echo ""
	@echo "  make              Build macOS + Windows debug"
	@echo "  make mac-debug    Build macOS debug"
	@echo "  make mac-release  Build macOS release"
	@echo "  make win-debug    Build Windows debug"
	@echo "  make win-release  Build Windows release"
	@echo "  make clean        Remove all build files"
	@echo "  make help         Show this help"
	@echo ""
