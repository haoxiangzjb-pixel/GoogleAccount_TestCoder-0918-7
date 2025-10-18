#!/bin/bash

# Get disk usage percentage (remove % symbol)
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}%"
    # You could add more alerting mechanisms here (email, logging, etc.)
else
    echo "Disk usage is ${usage}% - within acceptable limits"
fi