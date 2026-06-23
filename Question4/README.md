# Question 4: Shell Scripting and Automation

## Objective
Create practical shell scripts to automate system administration tasks including backups, log analysis, and system health monitoring.

## Scripts Created

### 1. backup_script.sh
**Purpose:** Automated backup of critical directories

**Features:**
- Creates timestamped compressed archives (.tar.gz)
- Logs all operations
- Maintains backup index
- Error handling and reporting

### 2. log_analyzer.sh
**Purpose:** Analyze system and application logs

**Features:**
- Backup log analysis
- System information reporting
- Disk usage analysis
- Process monitoring

### 3. system_health.sh
**Purpose:** Monitor system health and generate alerts

**Features:**
- Disk space monitoring
- Memory usage tracking
- System load analysis
- Zombie process detection

## Bash Scripting Concepts Demonstrated

- Variables and Arrays
- Functions
- Conditional Logic (if/elif/else)
- Loops (for loops)
- Command Substitution
- Error Handling

## Automation Benefits

✓ Consistency: Scripts execute tasks identically every time
✓ Efficiency: Reduces manual effort and time
✓ Reliability: Minimizes human error
✓ Scalability: Easy to extend and modify
✓ Documentation: Self-documenting with comments

## Output Files

- backup_execution.txt - Backup script output
- log_analysis_report.txt - Log analyzer report
- health_check_*.txt - System health reports
- health_alerts.txt - System alerts (if any)

## Backup Location

Backups stored in: ~/backups/
Backup logs stored in: ~/backup_logs/

## Status
✅ COMPLETED - All scripts created, tested, and documented
