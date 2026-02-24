#!/bin/bash
#----------------------------------------------------------
#Script Name:q1_system_info.sh
#Description:Display system information
#Author:Tejaswini C
#-----------------------------------------------------------

# Define ANSI color codes
BLUE="\e[34m"
GREEN="\e[32m"
YELLOW="\e[33m"
RESET="\e[0m"

USERNAME=$(whoami)
HOSTNAME=$(hostname)
CURRENT_DATE=$(date "+%Y-%m-%d %H:%M:%S")
OS_NAME=$(uname -s)
CURRENT_DIR=$(pwd)
HOME_DIR=$HOME
USERS_ONLINE=$(who | wc -l)
UPTIME=$(uptime -p)
DISK_USAGE=$(df -h / | awk 'NR==2 {print $3 " used out of " $2}')
MEMORY_USAGE=$(free -h | awk '/Mem:/ {print $3 " used out of " $2}')

echo -e "${BLUE}============================================${RESET}"
echo -e "${BLUE}        SYSTEM INFORMATION DISPLAY          ${RESET}"
echo -e "${BLUE}============================================${RESET}"
echo -e "${GREEN}Username        :${RESET} $USERNAME"
echo -e "${GREEN}Hostname        :${RESET} $HOSTNAME"
echo -e "${GREEN}Date & Time     :${RESET} $CURRENT_DATE"
echo -e "${GREEN}Operating System:${RESET} $OS_NAME"
echo -e "${GREEN}Current Dir     :${RESET} $CURRENT_DIR"
echo -e "${GREEN}Home Dir        :${RESET} $HOME_DIR"
echo -e "${GREEN}Users Online    :${RESET} $USERS_ONLINE"
echo -e "${GREEN}Uptime          :${RESET} $UPTIME"
echo -e "${GREEN}Disk Usage      :${RESET} $DISK_USAGE"
echo -e "${GREEN}Memory Usage    :${RESET} $MEMORY_USAGE"
echo -e "${BLUE}============================================${RESET}"