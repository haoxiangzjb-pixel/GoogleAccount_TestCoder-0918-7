#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "========================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "========================"
    
    # Calculate and display memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
    
    echo "Memory Usage: $mem_percentage%"
}

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Write the memory information to the randomly named file
{
    echo "#!/bin/bash"
    echo "# Memory Usage Report - Generated on $(date)"
    echo ""
    check_memory_usage
} > "$random_filename"

echo "Memory usage information has been saved to: $random_filename"

# Make the file executable
chmod +x "$random_filename"

# Show the content of the generated file
echo ""
echo "Content of generated file:"
echo "=========================="
cat "$random_filename"
