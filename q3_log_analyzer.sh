#!/bin/bash
#---------------------------------------------------------
#Script Name :q3_log_analyzer.sh
#Description:Log file analyzer
#Author:Tejaswini C
#---------------------------------------------------------

#Check if any argument is provided

if [ $# -eq 0 ]; then
    echo "Usage: ./q3_log_analyzer.sh <logfile>"
    exit 1
fi

LOGFILE=$1

#Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error:File does not exist."
    exit 1
fi

echo "======================================================"
echo "                     LOG FILE ANALYSIS                 "
echo "======================================================"
echo "Log File: $LOGFILE"

TOTAL_ENTRIES=$(wc -l < "$LOGFILE")
echo "Total Entries:$TOTAL_ENTRIES"

UNIQUE_IPS=$(awk '{print $1}' "$LOGFILE" | sort | uniq)

IP_COUNT=$(echo "$UNIQUE_IPS" |wc -l)

echo "Unique IP Addresses: $IP_COUNT"
echo "$UNIQUE_IPS"

echo "-------------------------------------------------------"
echo "Status Code Summary:"

awk '{print $NF}' "$LOGFILE" | sort | uniq -c | while read count code
do  
    echo "$code : $count requests"
done

echo "-------------------------------------------------------"

MOST_PAGE=$(awk -F'"' '{print $2}' "$LOGFILE" | awk '{print $2}' |sort | uniq -c | sort -nr | head -1)
echo "Most Frequently Accessed Page:"
echo "$MOST_PAGE"

echo "--------------------------------------------------------"
echo "Top 3 IP Addresses:"

awk '{print $1}' "$LOGFILE" | sort | uniq -c | sort -nr | head -3 | while read count ip
do
    echo "$ip - $count requests"
done