
#!/bin/bash

WARNING="${WARNING:-75}"
CRITICAL="${CRITICAL:-90}"

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$BASE_DIR/disk_alerts.log"

export LC_ALL=C

monitor() {
    local metric="$1"

    while read -r usage mountpoint; do
        usage="${usage%\%}"

        [[ "$usage" =~ ^[0-9]+$ ]] || continue

        if [ "$usage" -ge "$CRITICAL" ]; then
            status="CRITICAL"
        elif [ "$usage" -ge "$WARNING" ]; then
            status="WARNING"
        else
            status="NORMAL"
        fi

        echo "$(date '+%F %T') | $status | \
$metric | $mountpoint | $usage%" |
            tee -a "$LOG"

        if [ "$status" != "NORMAL" ]; then
            logger -t disk_monitor \
                "$status: $metric $mountpoint at $usage%"
        fi

    done
}

echo "FILESYSTEM USAGE"
df -P -l -x tmpfs -x devtmpfs |
    awk 'NR>1 {print $5, $6}' |
    monitor "DISK"

echo "INODE USAGE"
df -Pi -l -x tmpfs -x devtmpfs |
    awk 'NR>1 {print $5, $6}' |
    monitor "INODE"
