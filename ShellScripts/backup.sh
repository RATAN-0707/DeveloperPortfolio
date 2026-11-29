#!/bin/bash
# Author: Abhinav Chaudhary | Roll No: 2601730306

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SRC="$1"
if [ ! -d "$SRC" ]; then
  echo "Error: Folder '$SRC' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$TS.tar.gz"
tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"

SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
echo "Backup successful: $BACKUP_DIR/$FILE (Size: $SIZE)"
echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $FILE | $SIZE" >> "$BACKUP_DIR/backup.log"
