#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "========================"
MEM_USAGE=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "Overall Memory Usage: $MEM_USAGE"

# Save to a randomly named file
RANDOM_NAME="memory_report_$(date +%s).sh"
echo ""
echo "Saving memory information to: $RANDOM_NAME"
{
    echo "# Memory Report Generated on: $(date)"
    echo "# Memory Usage Information:"
    free -h
    echo ""
    echo "# Detailed Memory Information:"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    echo ""
    echo "# Memory Usage Percentage:"
    echo "# Overall Memory Usage: $MEM_USAGE"
} > "$RANDOM_NAME"

echo "Report saved successfully!"