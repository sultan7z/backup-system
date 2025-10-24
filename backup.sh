#!/bin/bash

BACKUP_SOURCE="$HOME/Documents"
BACKUP_DEST="$HOME/backup-system/backups"
GPG_EMAIL="sultan@gmail.com"
LOG_FILE="$HOME/backup-system/backup.log"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="backup_${DATE}"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

check_tools() {
    echo "Checking tools..."
    if command -v tar > /dev/null 2>&1; then
        echo "tar found"
        log "tar found"
    else
        echo "tar not found"
        log "ERROR: tar not found"
        exit 1
    fi
    if command -v gpg > /dev/null 2>&1; then
        echo "gpg found"
        log "gpg found"
    else
        echo "gpg not found"
        log "ERROR: gpg not found"
        exit 1
    fi
}

prepare_dirs() {
    if [ ! -d "$BACKUP_DEST" ]; then
        mkdir -p "$BACKUP_DEST"
        echo "Created backup folder"
        log "Created backup folder"
    fi
}

create_backup() {
    echo "Creating backup..." >&2
    log "Creating backup..."
    local temp_file="$BACKUP_DEST/${BACKUP_NAME}.tar.gz"
    tar -czf "$temp_file" "$BACKUP_SOURCE" 2>/dev/null
    if [ -f "$temp_file" ]; then
        echo "Backup created" >&2
        log "Backup created: $temp_file"
        echo "$temp_file"
    else
        echo "Backup failed" >&2
        log "ERROR: Backup failed"
        exit 1
    fi
}

encrypt_backup() {
    local input_file="$1"
    local output_file="${input_file}.gpg"
    echo "Encrypting backup..." >&2
    log "Encrypting: $input_file"
    gpg --encrypt --recipient "$GPG_EMAIL" --output "$output_file" "$input_file" 2>/dev/null
    if [ -f "$output_file" ]; then
        echo "Encrypted successfully" >&2
        log "Encrypted: $output_file"
        rm "$input_file"
        echo "$output_file"
    else
        echo "Encryption failed" >&2
        log "ERROR: Encryption failed"
        exit 1
    fi
}

get_file_size() {
    du -h "$1" | cut -f1
}

main() {
    clear
    echo "=========================================="
    echo "  Backup System"
    echo "=========================================="
    echo ""
    log "=== Backup Started ==="
    
    check_tools
    prepare_dirs
    
    echo ""
    backup_file=$(create_backup)
    echo ""
    encrypted_file=$(encrypt_backup "$backup_file")
    file_size=$(get_file_size "$encrypted_file")
    
    echo ""
    echo "=========================================="
    echo "Backup completed!"
    echo "=========================================="
    echo ""
    echo "File: $encrypted_file"
    echo "Size: $file_size"
    echo ""
    
    log "=== Backup Completed ==="
    log "File: $encrypted_file"
    log "Size: $file_size"
}

main
