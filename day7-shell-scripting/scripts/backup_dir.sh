#!/bin/bash
SRC="${1:-$HOME/linux-phase1/day7-shell-scripting/notes}"
DEST="$HOME/linux-phase1/day7-shell-scripting/outputs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

if [ ! -d "$SRC" ]; then
    echo "Error: Source directory '$SRC' not found."
    exit 1
fi

mkdir -p "$DEST"
BACKUP_FILE="$DEST/backup_${TIMESTAMP}.tar.gz"
tar -czf "$BACKUP_FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "Backup created: $BACKUP_FILE"
