#!/bin/bash
#---------------------------------------------------------
# Script Name : q5_user_report.sh
# Description : User Account Reporter
# Author      : Tejaswini C
#---------------------------------------------------------

echo "===================================================="
echo "               USER ACCOUNT REPORT                  "
echo "===================================================="

# Total users
TOTAL_USERS=$(awk -F: 'END {print NR}' /etc/passwd)

# System users (UID < 1000)
SYSTEM_USERS=$(awk -F: '$3 < 1000 {count++} END {print count}' /etc/passwd)

# Regular users (UID >= 1000)
REGULAR_USERS=$(awk -F: '$3 >= 1000 {count++} END {print count}' /etc/passwd)

# Currently logged in users
LOGGED_IN=$(who | awk '{print $1}' | sort -u | wc -l)

echo "================ USER STATISTICS ==================="
echo "Total Users              : $TOTAL_USERS"
echo "System Users (UID <1000) : $SYSTEM_USERS"
echo "Regular Users (>=1000)   : $REGULAR_USERS"
echo "Currently Logged In      : $LOGGED_IN"
echo "===================================================="

echo
echo "================ REGULAR USER DETAILS ================"
printf "%-15s %-8s %-25s %-20s\n" "Username" "UID" "Home Directory" "Shell"
echo "------------------------------------------------------"

awk -F: '$3 >= 1000 {printf "%-15s %-8s %-25s %-20s\n", $1, $3, $6, $7}' /etc/passwd

echo
echo "================ GROUP INFORMATION ==================="
printf "%-20s %-10s\n" "Group Name" "Members"
echo "------------------------------------------------------"

awk -F: '{
    group=$1
    if ($4 == "")
        count=0
    else
        count=split($4, members, ",")
    printf "%-20s %-10d\n", group, count
}' /etc/group

echo
echo "================ SECURITY CHECKS ====================="

echo "Users with root privileges (UID 0):"
ROOT_USERS=$(awk -F: '$3 == 0 {print $1}' /etc/passwd)

if [ -z "$ROOT_USERS" ]; then
    echo "None"
else
    echo "$ROOT_USERS"
fi

echo
echo "Users without passwords:"

NO_PASS=$(awk -F: '$2 == "" {print $1}' /etc/passwd)

if [ -z "$NO_PASS" ]; then
    echo "All users have passwords set."
else
    echo "$NO_PASS"
fi

echo
echo "Inactive Users (Never Logged In):"

ALL_USERS=$(awk -F: '{print $1}' /etc/passwd)

for user in $ALL_USERS
do
    if ! last "$user" | grep -q "pts\|tty"; then
        echo "$user"
    fi
done
