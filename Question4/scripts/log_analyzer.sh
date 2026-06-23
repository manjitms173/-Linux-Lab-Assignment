#!/bin/bash

# Log Analyzer Script - Analyzes system and application logs
# Author: manjitms173
# Date: 2024-12-22

OUTPUT_DIR="outputs"
REPORT_FILE="$OUTPUT_DIR/log_analysis_report.txt"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

mkdir -p "$OUTPUT_DIR"

# Function to create report header
create_header() {
    echo "========================================" | tee "$REPORT_FILE"
    echo "LOG ANALYSIS REPORT" | tee -a "$REPORT_FILE"
    echo "Generated: $(date)" | tee -a "$REPORT_FILE"
    echo "========================================" | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
}

# Analyze backup logs if they exist
analyze_backup_logs() {
    echo "BACKUP LOG ANALYSIS:" | tee -a "$REPORT_FILE"
    echo "-------------------" | tee -a "$REPORT_FILE"
    
    if [ -d "$HOME/backup_logs" ] && [ "$(ls -A $HOME/backup_logs 2>/dev/null)" ]; then
        local total_backups=$(grep -c "SUCCESS" $HOME/backup_logs/*.log 2>/dev/null || echo "0")
        local failed_backups=$(grep -c "ERROR" $HOME/backup_logs/*.log 2>/dev/null || echo "0")
        
        echo "Total successful backups: $total_backups" | tee -a "$REPORT_FILE"
        echo "Total failed backups: $failed_backups" | tee -a "$REPORT_FILE"
        echo "" | tee -a "$REPORT_FILE"
        
        echo "Recent backup activities:" | tee -a "$REPORT_FILE"
        tail -10 $HOME/backup_logs/*.log 2>/dev/null | tee -a "$REPORT_FILE"
    else
        echo "No backup logs found" | tee -a "$REPORT_FILE"
    fi
    echo "" | tee -a "$REPORT_FILE"
}

# Analyze system information
analyze_system() {
    echo "SYSTEM INFORMATION:" | tee -a "$REPORT_FILE"
    echo "------------------" | tee -a "$REPORT_FILE"
    echo "Hostname: $(hostname)" | tee -a "$REPORT_FILE"
    echo "Uptime: $(uptime -p 2>/dev/null || uptime)" | tee -a "$REPORT_FILE"
    echo "Current user: $(whoami)" | tee -a "$REPORT_FILE"
    echo "Current directory: $(pwd)" | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
}

# Analyze disk usage
analyze_disk() {
    echo "DISK USAGE ANALYSIS:" | tee -a "$REPORT_FILE"
    echo "-------------------" | tee -a "$REPORT_FILE"
    df -h | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
    
    echo "Top 5 directories by size:" | tee -a "$REPORT_FILE"
    du -h "$HOME" 2>/dev/null | sort -rh | head -5 | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
}

# Analyze running processes
analyze_processes() {
    echo "PROCESS ANALYSIS:" | tee -a "$REPORT_FILE"
    echo "----------------" | tee -a "$REPORT_FILE"
    echo "Total processes: $(ps aux | wc -l)" | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
    
    echo "Top 5 memory-consuming processes:" | tee -a "$REPORT_FILE"
    ps aux --sort=-%mem | head -6 | tee -a "$REPORT_FILE"
    echo "" | tee -a "$REPORT_FILE"
}

# Main execution
create_header
analyze_system
analyze_backup_logs
analyze_disk
analyze_processes

echo "========================================" | tee -a "$REPORT_FILE"
echo "Report saved to: $REPORT_FILE"
echo "========================================"

exit 0
