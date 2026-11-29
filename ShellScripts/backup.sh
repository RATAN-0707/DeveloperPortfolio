#!/bin/bash
# Author: Abhinav Chaudhary (Roll No. 2601730306)
# Script: backup.sh - compresses a source folder into a timestamped archive
# Usage:  ./backup.sh <source-folder>

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# 1. Check that an argument was provided
if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"

# 2. Check that the provided folder exists
if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

# Make sure the backup directory exists
mkdir -p "$BACKUP_DIR"

# 3. Build the archive name using the current timestamp
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

# Create the compressed archive (store the folder by its name, not its full path)
if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SRC")" "$(basename "$SRC")" 2>/dev/null; then
    SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)

    # 4. Success message with filename and size
    echo "Backup successful!"
    echo "  File : $ARCHIVE_NAME"
    echo "  Size : $SIZE"

    # 5. Append one log line with timestamp and result
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS - $ARCHIVE_NAME ($SIZE)" >> "$LOG_FILE"
else
    echo "Error: backup of '$SRC' failed."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED - source: $SRC" >> "$LOG_FILE"
    exit 1
fi
