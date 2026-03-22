#!/bin/bash

# Thresholds
DISK_THRESHOLD=80
MEM_THRESHOLD=80
LOG_FILE="monitor.log"

echo "===================================" | tee -a $LOG_FILE
echo "Run at: $(date)" | tee -a $LOG_FILE
echo "===== System Monitoring =====" | tee -a $LOG_FILE

# Disk Usage
DISK_USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//g')
echo "Disk Usage: $DISK_USAGE%" | tee -a $LOG_FILE

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: Disk usage is above $DISK_THRESHOLD%" | tee -a $LOG_FILE
fi

# Memory Usage
MEM_USAGE=$(free | grep Mem | awk '{print ($3/$2)*100}')
MEM_USAGE_INT=${MEM_USAGE%.*}
echo "Memory Usage: $MEM_USAGE_INT%" | tee -a $LOG_FILE

if [ "$MEM_USAGE_INT" -gt "$MEM_THRESHOLD" ]; then
    echo "ALERT: Memory usage is above $MEM_THRESHOLD%" | tee -a $LOG_FILE
fi

# Top Processes
echo "Top 5 CPU-consuming processes:" | tee -a $LOG_FILE
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6 | tee -a $LOG_FILE