#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate a random filename
generate_random_filename() {
    local random_name="memory_check_$(date +%s%N | cut -c1-10).sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "# Memory Usage Report - $(date)"
    echo "# Generated on $(hostname)"
    echo ""
    echo "## Memory Information:"
    free -h
    echo ""
    echo "## Detailed Memory Information:"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"
    echo ""
    echo "## Top 10 Memory-Consuming Processes:"
    ps aux --sort=-%mem | head -11
}

# Generate random filename
random_filename=$(generate_random_filename)

# Get memory information and save to the randomly named file
get_memory_info > "$random_filename"

echo "Memory usage information has been saved to: $random_filename"

# Display the content of the created file
echo ""
echo "Content of $random_filename:"
echo "=============================="
cat "$random_filename"