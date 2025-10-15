# Makefile for compiling and cleaning a simple C/C++ project

# Compiler
CC = gcc
CXX = g++

# Compiler flags
CFLAGS = -Wall -Wextra -std=c99
CXXFLAGS = -Wall -Wextra -std=c++11
LDFLAGS = 

# Source files (adjust as needed)
SOURCES = $(wildcard *.c *.cpp)
OBJECTS = $(SOURCES:.c=.o)
OBJECTS = $(OBJECTS:.cpp=.o)
TARGET = program

# Default target
all: $(TARGET)

# Linking
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including any additional build artifacts)
clean-all: clean
	rm -f *.o *.obj *.exe *~

# Phony targets
.PHONY: all clean clean-all