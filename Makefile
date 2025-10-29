# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -O2

# Source directory
SRC_DIR = src

# Build directory
BUILD_DIR = build

# Test directory
TEST_DIR = test

# Main executable name
TARGET = main

# Source files
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Executable file
EXECUTABLE = $(BUILD_DIR)/$(TARGET)

# Test executable
TEST_TARGET = test_runner
TEST_EXECUTABLE = $(BUILD_DIR)/$(TEST_TARGET)

# Default target
all: build

# Build target
build: $(EXECUTABLE)

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Link executable
$(EXECUTABLE): $(OBJECTS) | $(BUILD_DIR)
	$(CXX) $(OBJECTS) -o $(EXECUTABLE)

# Compile source files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: $(TEST_EXECUTABLE)
	@echo "Running tests..."
	./$(TEST_EXECUTABLE)

# Build test executable (example - assumes test files exist)
$(TEST_EXECUTABLE): $(OBJECTS) $(wildcard $(TEST_DIR)/*.cpp) | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(wildcard $(TEST_DIR)/*.cpp) -o $(TEST_EXECUTABLE)

# Clean target
clean:
	rm -rf $(BUILD_DIR)

# Rebuild target
rebuild: clean build

# Phony targets
.PHONY: all build test clean rebuild