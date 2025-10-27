#!/bin/bash

# Create a random filename with .sh extension
random_name=$(mktemp --suffix=.sh)
random_name=$(basename "$random_name")  # Get just the filename without path

# Copy the memory check script to the random name
cp /workspace/memory_check.sh "/workspace/$random_name"

echo "Memory check script saved to: $random_name"