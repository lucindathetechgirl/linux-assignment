#!/bin/bash

SRC="$HOME/projects"
DEST="$HOME/backups"
LOG="$DEST/backup.log"

mkdir -p "$DEST"

STAMP=$(date '+%Y%m%d_%H%M%S')
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
ARCHIVE="$DEST/projects_${STAMP}.tar.gz"

if tar -czf "$ARCHIVE" -C "$HOME" projects; then
echo "$TIMESTAMP SUCCESS $ARCHIVE" >> "$LOG"
else
rm -f "$ARCHIVE"
echo "$TIMESTAMP FAILED $ARCHIVE" >> "$LOG"
exit 1
fi
