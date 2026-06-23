# Question 1: Linux Environment Verification

## Objective
Verify Linux environment and user account details before accessing company resources.

## Files Included
- `commands.txt` - List of all commands executed
- `Environment_Report.txt` - Detailed report with outputs and explanations
- `outputs/` - Directory containing all command outputs as text files

## Commands Executed
1. `whoami` - Display current username → **coder**
2. `groups` - Show user groups → **coder**
3. `id` - Display user and group IDs → **uid=997(coder)**
4. `echo $SHELL` - Show current shell → **/bin/bash**
5. `pwd` - Display current directory
6. `ls -la` - List all files with details
7. `ping -c 4 google.com` - Test network (command not available)

## Key Findings
- ✅ User: coder (UID: 997)
- ✅ Shell: Bash (/bin/bash)
- ✅ Environment: VS Code containerized environment
- ✅ File permissions: Properly configured
- ⚠️ Network testing unavailable (ping command not found)

## Output Files
All command outputs stored in `outputs/` directory:
- `whoami.txt`
- `groups.txt`
- `id.txt`
- `shell.txt`
- `pwd.txt`
- `ls.txt`
- `ping.txt`

## Status
✅ **COMPLETED** - All available commands executed successfully
