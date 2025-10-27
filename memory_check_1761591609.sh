#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "================================"
    
    # Get memory information
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"
    
    echo ""
    echo "Top 10 Memory Consuming Processes:"
    echo "----------------------------------"
    ps aux --sort=-%mem | head -11
}

# Call the function
check_memory_usage