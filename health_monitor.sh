
#!/bin/bash

CPU_LIMIT=80
RAM_LIMIT=80
DISK_LIMIT=85

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$BASE_DIR/health_report.log"

export LC_ALL=C

CPU=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

RAM=$(free | awk '/^Mem:/ {
    printf "%d", ($2-$7)/$2*100
}')

DISK=$(df -P / | awk 'NR==2 {
    gsub("%","",$5); print $5
}')

{
    echo "================================"
    echo "LINUX SERVER HEALTH REPORT"
    echo "================================"
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime -p)"
    echo "CPU Usage: $CPU%"
    echo "RAM Usage: $RAM%"
    echo "Root Disk Usage: $DISK%"

    if [ "$CPU" -ge "$CPU_LIMIT" ]; then
        echo "WARNING: High CPU Usage"
    fi

    if [ "$RAM" -ge "$RAM_LIMIT" ]; then
        echo "WARNING: High Memory Usage"
    fi

    if [ "$DISK" -ge "$DISK_LIMIT" ]; then
        echo "WARNING: High Disk Usage"
    fi

    echo "Top 5 CPU-consuming processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -6

    echo "================================"
} | tee -a "$LOG_FILE"
