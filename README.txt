Name: Tejaswini C
Course: Cybersecurity Internship – Bash Scripting Assignment
Total Questions Attempted: 5/5

------------------------------------------------------------
INTRODUCTION
------------------------------------------------------------

This assignment contains 5 bash scripts based on basic Linux
automation, file operations, log analysis, backup process,
and user account reporting.

All scripts were written and tested on Kali Linux.
Each script starts with #!/bin/bash and was made executable
using chmod +x.

------------------------------------------------------------
HOW TO RUN THE SCRIPTS
------------------------------------------------------------

1) Q1 – System Information Display
Command:
./q1_system_info.sh

Description:
Displays system details like username, hostname, date,
OS name, current directory, home directory, uptime,
disk usage and memory usage (bonus included).

------------------------------------------------------------

2) Q2 – File and Directory Manager
Command:
./q2_file_manager.sh

Description:
Menu-based script to:
- List files
- Create directory
- Create file
- Delete file (with confirmation)
- Rename file
- Search file
- Count files and directories

------------------------------------------------------------

3) Q3 – Log File Analyzer
Command:
./q3_log_analyzer.sh access.log

Description:
Analyzes a log file and displays:
- Total entries
- Unique IP addresses
- Status code summary
- Most accessed page
- Top 3 IP addresses

Error handling is included for missing file.

------------------------------------------------------------

4) Q4 – Automated Backup Script
Command:
./q4_backup.sh

Description:
Creates backup of a given directory.
User can choose:
1. Simple copy
2. Compressed archive (tar.gz)

Backup includes timestamp, size calculation,
and time taken for backup.

------------------------------------------------------------

5) Q5 – User Account Reporter
Command:
sudo ./q5_user_report.sh

Description:
Generates system user report including:
- Total users
- System and regular users
- Logged-in users
- User details table
- Group information
- Security checks (UID 0 users, no password users,
  inactive users)

------------------------------------------------------------

SAMPLE TESTING DONE
------------------------------------------------------------

- Tested Q2 by creating, renaming, deleting files.
- Tested Q3 using sample access.log file.
- Tested Q4 using test_backup directory.
- Tested Q5 using sudo for complete report.

All scripts were tested multiple times to avoid errors.

------------------------------------------------------------

CHALLENGES FACED
------------------------------------------------------------

- Extracting correct fields from log file in Q3.
- Formatting tables properly using printf.
- Handling inactive user detection without lastlog.
- Managing spacing and validation in case statements.

These challenges helped me understand awk,
file handling, and system commands better.

------------------------------------------------------------

CONCLUSION
------------------------------------------------------------

This assignment helped me improve my understanding of:
- Bash scripting basics
- File operations
- Text processing using awk, sort, uniq
- System administration commands
- Writing structured and clean scripts

All scripts are working correctly in Kali Linux.