# Makefile for C++ project
# Contains build, test, and clean targets

# Compiler settings
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Source files and target names
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@ $(LDFLAGS)

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create necessary directories
$(OBJDIR) $(BINDIR):
	mkdir -p $@

# Test target
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

$(TEST_TARGET): $(TESTDIR)/*.cpp $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(TESTDIR)/*.cpp $(OBJECTS) -o $@ $(LDFLAGS)

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Phony targets
.PHONY: all build test clean