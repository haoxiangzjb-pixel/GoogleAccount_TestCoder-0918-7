#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [ -z "$source_file" ]; then
        echo "Error: No source file provided"
        echo "Usage: $0 <source_file>"
        exit 1
    fi
    
    # Check if source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: Source file '$source_file' does not exist"
        exit 1
    fi
    
    # Generate a random filename for the backup
    # Using date +%s%N for high uniqueness
    local backup_name="backup_$(date +%s%N)_$$"
    
    # Copy the source file to the backup file
    cp "$source_file" "$backup_name"
    
    if [ $? -eq 0 ]; then
        echo "Backup created successfully: $backup_name"
    else
        echo "Error: Failed to create backup"
        exit 1
    fi
}

# Call the function with the provided argument
create_backup "$1"