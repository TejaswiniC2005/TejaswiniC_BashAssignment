#!/bin/bash
# -------------------------------------------------------------
# Script Name : q4_backup.sh
# Description : Automated backup script
# Author : Tejaswini C
# -------------------------------------------------------------

echo "========================================================="
echo "            AUTOMATED BACKUP SCRIPT                      "
echo "========================================================="

# Ask for source directory
read -p "Enter directory to backup: " SOURCE

# Check if source exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exists."
    exit 1
fi

# Ask for destination directory
read -p "Enter backup destination: " DEST

#Create destination if it does not exist
mkdir -p "$DEST"

# Backup type
echo "Select Backup Type:"
echo "1.Simple copy"
echo "2.Compressed Archove(tar.gz)"
read -p "Enter choice: " TYPE

# Generate timestamp
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Get start time
START_TIME=$(date +%s)

echo "------------------------------------------"
echo "Starting backup..."
echo "Source      : $SOURCE"
echo "Destination : $DEST"
echo "------------------------------------------"

case $TYPE in

    1)
        BACKUP_NAME="backup_${TIMESTAMP}"
        cp -r "$SOURCE" "$DEST/$BACKUP_NAME"
        ;;

    2)
        BACKUP_NAME="backup_${TIMESTAMP}.tar.gz"
        tar -czf "$DEST/$BACKUP_NAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"
        ;;

    *)
        echo "Invalid choice."
        exit 1
        ;;
esac

# Check if backup was created successfully
if [ $? -eq 0 ]; then
    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    echo "Backup completed successfully!"

    # Get backup size
    SIZE=$(du -sh "$DEST/$BACKUP_NAME" 2>/dev/null | awk '{print $1}')

    echo "------------------------------------------"
    echo "Backup Details:"
    echo "File Name : $BACKUP_NAME"
    echo "Location  : $DEST"
    echo "Size      : $SIZE"
    echo "Time Taken: $DURATION seconds"
    echo "------------------------------------------"
else
    echo "Backup failed."
fi
