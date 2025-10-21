# Makefile for C++ project

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Find all source files
SOURCES := $(wildcard $(SRCDIR)/*.cpp)
OBJECTS := $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test

.PHONY: all build test clean

all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
test: $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): $(TESTDIR)/*.cpp $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(TESTDIR)/*.cpp $(OBJECTS) -o $@

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Install target (if needed)
install: build
	cp $(TARGET) /usr/local/bin/