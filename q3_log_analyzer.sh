#!/bin/bash

# Script Name: q4_backup.sh
# Description: Automated backup script with timestamp
# Author: Your Name
# Date: 22 Feb 2026

echo "Enter source directory to backup:"
read source_dir

# Check if directory exists
if [ ! -d "$source_dir" ]; then
    echo "Directory does not exist."
    exit 1
fi

# Create backup directory if not exists
backup_dir="$HOME/backups"
mkdir -p "$backup_dir"

# Timestamp
timestamp=$(date +"%Y%m%d_%H%M%S")

# Backup filename
backup_file="$backup_dir/backup_$timestamp.tar.gz"

# Create backup
tar -czf "$backup_file" "$source_dir"

echo "Backup created successfully at:"
echo "$backup_file"