# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Executable name
TARGET = main

# Source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Test source files
TEST_SOURCES = $(wildcard $(TESTDIR)/*.cpp)

# Test object files
TEST_OBJECTS = $(TEST_SOURCES:$(TESTDIR)/%.cpp=$(BUILDDIR)/%_test.o)

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build-tests run-tests

build-tests: $(OBJECTS) $(TEST_OBJECTS)
	@echo "Building tests..."
	@for test_file in $(TEST_SOURCES); do \
		test_name=$$(basename $$test_file .cpp); \
		$(CXX) $(CXXFLAGS) $(OBJECTS) $(BUILDDIR)/$${test_name}_test.o -o $(BUILDDIR)/$${test_name}_test; \
	done

$(BUILDDIR)/%_test.o: $(TESTDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

run-tests:
	@echo "Running tests..."
	@for test_file in $(TEST_SOURCES); do \
		test_name=$$(basename $$test_file .cpp); \
		if [ -f "$(BUILDDIR)/$${test_name}_test" ]; then \
			echo "Running $$test_name..."; \
			$(BUILDDIR)/$${test_name}_test; \
		fi \
	done

# Clean target
clean:
	rm -rf $(BUILDDIR)/*
	@echo "Build directory cleaned."

# Phony targets
.PHONY: all build test run-tests clean build-tests