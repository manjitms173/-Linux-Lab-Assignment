# Question 2: File Permissions and Security

## Objective
Create a secure project workspace with proper file permissions to protect sensitive information.

## Directory Structure
SecureProject/ ├── Documents/ (750) │ └── project_plan.txt (640) ├── Code/ (770) │ └── app.py (660) └── Reports/ (755) └── status_report.txt (644)


## Permissions Applied

### Directories
- **Documents/**: `750` (rwxr-x---) - Confidential access
- **Code/**: `770` (rwxrwx---) - Team collaboration
- **Reports/**: `755` (rwxr-xr-x) - Public readable

### Files
- **project_plan.txt**: `640` (rw-r-----) - Owner write, group read
- **app.py**: `660` (rw-rw----) - Team read/write
- **status_report.txt**: `644` (rw-r--r--) - Public readable

## Security Rationale

| Item | Permission | Reason |
|------|-----------|--------|
| Documents/ | 750 | Confidential - limited access |
| Code/ | 770 | Team collaboration needed |
| Reports/ | 755 | Public information sharing |
| project_plan.txt | 640 | Sensitive planning data |
| app.py | 660 | Team development access |
| status_report.txt | 644 | Publicly shareable |

## Permission Notation

### Octal Values
- 7 = rwx (Read, Write, Execute)
- 6 = rw- (Read, Write)
- 5 = r-x (Read, Execute)
- 4 = r-- (Read only)
- 0 = --- (No access)
### Example: 750
- Owner: 7 (rwx) = Full access
- Group: 5 (r-x) = Read and execute
- Others: 0 (---) = No access

## Output Files
All command outputs and verifications stored in `outputs/` directory with 11 files documenting the entire process.

## Status
✅ **COMPLETED** - All permissions configured and verified
