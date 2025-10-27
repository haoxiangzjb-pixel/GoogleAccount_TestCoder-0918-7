#!/bin/bash

# Function to check memory usage
check_memory() {
    echo "Memory Usage Report - $(date)"
    echo "=================================="
    
    # Display memory information in a human-readable format
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree)" | while read line; do
        echo "$line"
    done
    
    echo ""
    echo "Top 10 Memory-Consuming Processes:"
    echo "-----------------------------------"
    
    # Show top 10 memory-consuming processes
    ps aux --sort=-%mem | head -11
}

# Call the function to check memory
check_memory