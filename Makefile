# Makefile for compilation and cleanup

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -g

# Source files
SOURCES = $(wildcard *.c)

# Object files
OBJECTS = $(SOURCES:.c=.o)

# Executable name
TARGET = program

# Default target
all: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Very clean target - also removes dependencies
veryclean: clean
	rm -f *.d

# Install target (example)
install: $(TARGET)
	@echo "Installing $(TARGET)..."
	@cp $(TARGET) /usr/local/bin/
	@echo "Installation complete."

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Build the program (default)"
	@echo "  clean     - Remove object files and executable"
	@echo "  veryclean - Remove object files, executable and dependencies"
	@echo "  install   - Install the executable"
	@echo "  help      - Show this help message"

# Phony targets
.PHONY: all clean veryclean install help