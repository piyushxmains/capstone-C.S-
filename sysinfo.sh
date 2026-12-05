#!/usr/bin/env bash
# Author: [Your Name] ([Your Roll Number])
# Description: Prints a formatted system information report.

echo "============================================================"
echo "System Report | Name: [Your Name] | Roll No: [Your Roll Number]"
echo "Date: $(date)"
echo "============================================================"

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model : ${CPU_MODEL:-Unknown}"
echo "CPU Cores : ${CPU_CORES}"

MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')
echo "Memory    : ${MEM_INFO}"

echo "------------------------------------------------------------"
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "============================================================"
echo "Report generated successfully."
