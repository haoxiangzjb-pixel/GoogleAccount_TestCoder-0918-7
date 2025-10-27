# Makefile for C++ project

# Compiler settings
CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -g
LDFLAGS = 

# Directories
SRCDIR = .
OBJDIR = obj
BINDIR = bin

# Source files and target
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/program

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@ $(LDFLAGS)

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
.PHONY: test
test: build
	@echo "Running tests..."
	@# Add your test commands here
	@# For example: ./$(TARGET) < test_input.txt
	@# Or run a separate test executable
	@if [ -f $(TARGET) ]; then \
		echo "Build successful, running program..."; \
		./$(TARGET); \
	else \
		echo "No executable found, please run 'make build' first"; \
	fi

# Clean target
.PHONY: clean
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean completed"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the program"
	@echo "  test  - Run tests (builds first if needed)"
	@echo "  clean - Remove build artifacts"
	@echo "  help  - Show this help message"