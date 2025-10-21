#!/bin/bash

# Script to create a backup of a specified file
# Usage: ./backup_script.sh <file_to_backup>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

# Check if the file exists
if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Create backup with a random suffix
backup_name="${file_to_backup}.backup.$(date +%s%N | cut -c1-10)"

# Copy the file to the backup name
cp "$file_to_backup" "$backup_name"

if [ $? -eq 0 ]; then
    echo "Backup created: $backup_name"
else
    echo "Error: Failed to create backup of '$file_to_backup'."
    exit 1
fi