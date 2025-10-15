# Compiler and flags
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++11 -Iinclude
DEBUG_FLAGS = -g
RELEASE_FLAGS = -O2

# Directories
SRC_DIR = src
INC_DIR = include
BUILD_DIR = build
BIN_DIR = bin

# Targets
TARGET = $(BIN_DIR)/calculator
LIBRARY = $(BUILD_DIR)/libcalculator.a

# Source files
SRCS = $(SRC_DIR)/calculator.cpp $(SRC_DIR)/main.cpp
OBJS = $(BUILD_DIR)/calculator.o $(BUILD_DIR)/main.o
LIB_OBJ = $(BUILD_DIR)/calculator.o

# Default target
all: $(TARGET)

# Create directories
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Build library
$(LIBRARY): $(LIB_OBJ) | $(BUILD_DIR)
	ar rcs $@ $^

# Build main executable
$(TARGET): $(OBJS) | $(BIN_DIR)
	$(CXX) $(OBJS) -o $@

# Compile source files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Debug build
debug: CXXFLAGS += $(DEBUG_FLAGS)
debug: $(TARGET)

# Release build
release: CXXFLAGS += $(RELEASE_FLAGS)
release: $(TARGET)

# Clean build artifacts
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

# Phony targets
.PHONY: all debug release clean
