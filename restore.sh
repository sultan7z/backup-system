#!/bin/bash

echo "=========================================="
echo "  Restore Backup"
echo "=========================================="
echo ""

BACKUP_DIR="$HOME/backup-system/backups"
RESTORE_DIR="$HOME/backup-system/restored"

echo "Available backups:"
echo ""
ls -1 "$BACKUP_DIR"/*.gpg 2>/dev/null

echo ""
read -p "Enter backup filename: " backup_file

if [ ! -f "$BACKUP_DIR/$backup_file" ]; then
    echo "Error: File not found!"
    exit 1
fi

mkdir -p "$RESTORE_DIR"

echo ""
echo "Decrypting..."
gpg --decrypt "$BACKUP_DIR/$backup_file" > "$RESTORE_DIR/temp.tar.gz"

if [ -f "$RESTORE_DIR/temp.tar.gz" ]; then
    echo "Extracting..."
    tar -xzf "$RESTORE_DIR/temp.tar.gz" -C "$RESTORE_DIR"
    rm "$RESTORE_DIR/temp.tar.gz"
    echo ""
    echo "Restored to: $RESTORE_DIR"
    echo ""
    ls -lh "$RESTORE_DIR"
else
    echo "Decryption failed!"
    exit 1
fi
