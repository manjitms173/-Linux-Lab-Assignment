#!/bin/bash

# Backup Script - Automated System Backup
# Author: manjitms173
# Date: 2024-12-22

# Configuration
BACKUP_DIR="$HOME/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
SOURCE_DIRS=("$HOME/SecureProject" "$HOME/project")
LOG_FILE="$HOME/backup_logs/backup_$TIMESTAMP.log"

# Create necessary directories
mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/backup_logs"

# Function to log messages
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Function to create backup
create_backup() {
    local source=$1
    local backup_name=$(basename "$source")_backup_$TIMESTAMP.tar.gz
    local backup_path="$BACKUP_DIR/$backup_name"
    
    log_message "Starting backup of $source"
    
    if [ -d "$source" ]; then
        tar -czf "$backup_path" -C "$(dirname "$source")" "$(basename "$source")" 2>> "$LOG_FILE"
        
        if [ $? -eq 0 ]; then
            local size=$(du -h "$backup_path" | cut -f1)
            log_message "SUCCESS: Backup created - $backup_name (Size: $size)"
            echo "$backup_path|$size|$(date '+%Y-%m-%d %H:%M:%S')" >> "$BACKUP_DIR/backup_index.txt"
        else
            log_message "ERROR: Failed to create backup of $source"
            return 1
        fi
    else
        log_message "WARNING: Source directory $source does not exist"
    fi
}

# Main execution
log_message "=== Backup Process Started ==="
log_message "Backup Directory: $BACKUP_DIR"

backup_count=0
for dir in "${SOURCE_DIRS[@]}"; do
    if create_backup "$dir"; then
        ((backup_count++))
    fi
done

log_message "=== Backup Process Completed ==="
log_message "Total successful backups: $backup_count"

# Display summary
echo ""
echo "Backup Summary:"
echo "==============="
echo "Backups created: $backup_count"
echo "Backup location: $BACKUP_DIR"
echo "Log file: $LOG_FILE"
echo ""
ls -lh "$BACKUP_DIR"

exit 0
