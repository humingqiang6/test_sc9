# Makefile with executable name variable

# Executable name
TARGET = my_executable

# Default target
all: $(TARGET)

# Example target (dummy implementation)
$(TARGET):
	@echo "Building $(TARGET)"
	@touch $(TARGET)
	@echo "Created executable: $(TARGET)"

clean:
	@rm -f $(TARGET)
	@echo "Cleaned executable: $(TARGET)"

.PHONY: all clean