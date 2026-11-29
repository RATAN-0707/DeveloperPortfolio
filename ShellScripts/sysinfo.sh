#!/bin/bash
# Author: Abhinav Chaudhary (Roll No. 2601730306)
# Script: sysinfo.sh - prints a formatted system information report

NAME="Abhinav Chaudhary"
ROLL="2601730306"
DATE=$(date)

# CPU model and number of cores
CPU_MODEL=$(lscpu | awk -F: '/^Model name/ {gsub(/^ +/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)

# Total and used memory
MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')

echo "=============================================="
echo "  System Information Report"
echo "  Name        : $NAME"
echo "  Roll Number : $ROLL"
echo "  Date        : $DATE"
echo "=============================================="
echo ""
echo "CPU"
echo "  Model : $CPU_MODEL"
echo "  Cores : $CPU_CORES"
echo ""
echo "Memory"
echo "  Total : $MEM_TOTAL"
echo "  Used  : $MEM_USED"
echo ""
echo "Top 3 Processes by CPU Usage"
printf "  %-8s %-25s %s\n" "PID" "COMMAND" "CPU%"
ps -eo pid,comm,%cpu --no-headers --sort=-%cpu | head -n 3 | \
    awk '{printf "  %-8s %-25s %s\n", $1, $2, $3}'
echo ""
echo "=============================================="
echo "Report generated successfully."
echo "=============================================="
