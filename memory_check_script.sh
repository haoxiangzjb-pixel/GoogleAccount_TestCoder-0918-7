#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report - $(date)"
echo "================================="

# Show memory usage in a human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Swap Usage:"
echo "-----------"
swapon --show

# Save the output to a file with a random name
RANDOM_NAME="memory_report_$(date +%s).txt"
echo ""
echo "Saving detailed memory information to: $RANDOM_NAME"
free -h > "$RANDOM_NAME"
cat /proc/meminfo >> "$RANDOM_NAME"

echo "Report saved successfully!"