# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Compile .cpp files to .o files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (placeholder - customize as needed)
test:
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./unit_tests
	# Or use a testing framework like Google Test, Catch2, etc.
	@echo "Tests completed!"

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean completed!"

# Additional clean target to remove test executables if needed
distclean: clean
	rm -f *.out *.log coverage*

.PHONY: all build test clean distclean