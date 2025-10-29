#!/bin/bash

# Script to check system memory usage and display it

echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo

echo ""
echo "Memory Usage Percentage:"
echo "========================"
# Calculate and show memory usage percentage (using bash arithmetic only)
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
if [ "$total_mem" -ne 0 ] && [ "$used_mem" -ne 0 ]; then
    # Using integer arithmetic to calculate percentage
    percentage=$((used_mem * 100 / total_mem))
    echo "Memory Usage: ${percentage}%"
else
    echo "Unable to calculate memory percentage"
fi