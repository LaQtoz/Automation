#!/usr/bin/bash

# Variables
BACKUP_SRC="/tmp"
BACKUP_DST="/backups"
BACKUP_DATE="/backups"
BACKUP_DATE=$(date+%Y%m%d%H%M%S)
BACKUP_FILENAME="backuo_$BACKUP_DATE.tar.gz"


mkdir -p "$BACKUP_DST/$BACKUP_DATE"


# Archive for the source directory
tar -czf "$BACKUP_DST/$BACKUP_DATE_/$BACKUP_FILENAME" "$BACKUP_SRC"


# Verify the backup was created successfully
if [$? -eq 0]; then
        echo "Backup successful: $BACKUP_FILENAME"
    else
        echo "Backup failed"