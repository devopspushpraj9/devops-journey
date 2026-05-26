#!/bin/bash

mkdir -p logs 

# System Health Check Script
# Author: Pushpraj
# Date: $(date)

DATE=$(date "+%Y-%m-%d %H:%M:%S")
LOGFILE="logs/health.log"

echo "=====================================" >> $LOGFILE
echo "Health Check at: $DATE" >> $LOGFILE
echo "-------------------------------------" >> $LOGFILE

# Disk usage
echo "DISK USAGE:" >> $LOGFILE
df -h >> $LOGFILE

# Memory usage
echo "MEMORY USAGE:" >> $LOGFILE
free -h >> $LOGFILE

# Top 5 processes by CPU
echo "TOP 5 PROCESSES BY CPU:" >> $LOGFILE
ps aux --sort=-%cpu | head -6 >> $LOGFILE

echo "=====================================" >> $LOGFILE
echo "" >> $LOGFILE

echo "Health check completed at $DATE"
