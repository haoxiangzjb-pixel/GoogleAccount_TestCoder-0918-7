#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s%N | sha256sum | head -c 10).sh"

# Create the memory check script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "-------------------------"
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
mem_percentage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "Memory Usage: $mem_percentage"

echo ""
echo "Swap Usage Information:"
echo "-----------------------"
swapon --show
EOF

echo "Memory check script created: $random_filename"
echo "Making it executable..."
chmod +x "$random_filename"

echo "You can run the script with: ./$random_filename"