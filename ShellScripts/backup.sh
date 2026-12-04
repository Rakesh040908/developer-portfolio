#!/bin/bash

# Author: Rakesh Gupta

echo "=================================="
echo "       DIRECTORY BACKUP TOOL"
echo "=================================="

echo "Enter directory path to backup:"
read source

echo "Enter backup destination:"
read destination

if [ -d "$source" ]; then
    mkdir -p "$destination"

    backup_name="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

    tar -czf "$destination/$backup_name" -C "$source" .

    echo "Backup created successfully!"
    echo "Backup file: $destination/$backup_name"
else
    echo "Error: Source directory does not exist."
fi
