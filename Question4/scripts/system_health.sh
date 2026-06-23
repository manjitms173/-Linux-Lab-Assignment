#!/bin/bash

# System Health Monitor
# Author: manjitms173
# Date: 2024-12-22

OUTPUT_FILE="outputs/health_check_$(date +%Y%m%d_%H%M%S).txt"
ALERT_FILE="outputs/health_alerts.txt"

mkdir -p outputs

# Color codes for output (if terminal supports it)
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to check and report status
check_status() {
    local component=$1
    local status=$2
    local details=$3
    
    echo "[$component]" | tee -a "$OUTPUT_FILE"
    echo "Status: $status" | tee -a "$OUTPUT_FILE"
    echo "Details: $details" | tee -a "$OUTPUT_FILE"
    echo "" | tee -a "$OUTPUT_FILE"
    
    if [ "$status" != "OK" ]; then
        echo "[ALERT] $component: $status - $details" >> "$ALERT_FILE"
    fi
}

# Header
echo "========================================" | tee "$OUTPUT_FILE"
echo "SYSTEM HEALTH CHECK REPORT" | tee -a "$OUTPUT_FILE"
echo "Date: $(date)" | tee -a "$OUTPUT_FILE"
echo "Host: $(hostname)" | tee -a "$OUTPUT_FILE"
echo "========================================" | tee -a "$OUTPUT_FILE"
echo "" | tee -a "$OUTPUT_FILE"

# Check disk space
echo "Checking Disk Space..." | tee -a "$OUTPUT_FILE"
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
if [ "$disk_usage" -lt 80 ]; then
    check_status "Disk Space" "OK" "Usage: ${disk_usage}%"
elif [ "$disk_usage" -lt 90 ]; then
    check_status "Disk Space" "WARNING" "Usage: ${disk_usage}%"
else
    check_status "Disk Space" "CRITICAL" "Usage: ${disk_usage}%"
fi

# Check memory
echo "Checking Memory..." | tee -a "$OUTPUT_FILE"
mem_available=$(free | awk 'NR==2 {print $7}')
mem_total=$(free | awk 'NR==2 {print $2}')
if [ "$mem_available" -gt 0 ]; then
    mem_percent=$((100 * mem_available / mem_total))
    if [ "$mem_percent" -gt 20 ]; then
        check_status "Memory" "OK" "Available: ${mem_percent}%"
    else
        check_status "Memory" "WARNING" "Available: ${mem_percent}%"
    fi
else
    check_status "Memory" "OK" "Memory check completed"
fi

# Check system load
echo "Checking System Load..." | tee -a "$OUTPUT_FILE"
load_avg=$(uptime | awk -F'load average:' '{print $2}' | awk '{print $1}' | sed 's/,//')
check_status "System Load" "OK" "Load Average: $load_avg"

# Check number of processes
echo "Checking Processes..." | tee -a "$OUTPUT_FILE"
process_count=$(ps aux | wc -l)
check_status "Processes" "OK" "Running processes: $process_count"

# Check for zombie processes
zombie_count=$(ps aux | awk '{print $8}' | grep -c Z)
if [ "$zombie_count" -eq 0 ]; then
    check_status "Zombie Processes" "OK" "No zombie processes found"
else
    check_status "Zombie Processes" "WARNING" "Found $zombie_count zombie process(es)"
fi

# Summary
echo "========================================" | tee -a "$OUTPUT_FILE"
echo "HEALTH CHECK SUMMARY" | tee -a "$OUTPUT_FILE"
echo "========================================" | tee -a "$OUTPUT_FILE"

if [ -f "$ALERT_FILE" ] && [ -s "$ALERT_FILE" ]; then
    alert_count=$(wc -l < "$ALERT_FILE")
    echo "Status: WARNING - $alert_count alert(s) detected" | tee -a "$OUTPUT_FILE"
    echo "Check $ALERT_FILE for details" | tee -a "$OUTPUT_FILE"
else
    echo "Status: HEALTHY - All systems operational" | tee -a "$OUTPUT_FILE"
fi

echo "" | tee -a "$OUTPUT_FILE"
echo "Report saved to: $OUTPUT_FILE"

exit 0
