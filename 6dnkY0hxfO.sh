#!/bin/bash

# Function to display usage
usage() {
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "Example: $0 /home/user/documents /backup/location"
    exit 1
}

# Check if source directory is provided
if [ $# -lt 1 ]; then
    echo "Error: Source directory not provided"
    usage
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"  # Default to ./backups if not specified

# Validate source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist"
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp in YYYY-MM-DD_HH-MM-SS format
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup directory with timestamp
BACKUP_DIR="$DEST_DIR/backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

# Perform the backup using rsync for efficiency
if command -v rsync >/dev/null 2>&1; then
    echo "Creating backup of '$SOURCE_DIR' to '$BACKUP_DIR'..."
    rsync -av --progress "$SOURCE_DIR/" "$BACKUP_DIR/"
else
    # Fallback to cp if rsync is not available
    echo "Creating backup of '$SOURCE_DIR' to '$BACKUP_DIR'..."
    cp -r "$SOURCE_DIR" "$BACKUP_DIR/"
fi

echo "Backup completed successfully!"
echo "Backup location: $BACKUP_DIR"