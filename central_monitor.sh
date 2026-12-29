
#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
SERVER_LIST="$BASE_DIR/servers.txt"
REPORT="$BASE_DIR/monitoring_$(date +%F_%H-%M-%S).log"

if [ ! -f "$SERVER_LIST" ]; then
    echo "Server configuration file missing."
    exit 1
fi

while IFS= read -r SERVER || [ -n "$SERVER" ]; do

    SERVER="${SERVER%$'\r'}"

    if [[ -z "$SERVER" || "$SERVER" == \#* ]]; then
        continue
    fi

    if [[ ! "$SERVER" =~ ^[a-zA-Z0-9_][a-zA-Z0-9_-]*@[a-zA-Z0-9][a-zA-Z0-9.-]*$ ]]; then
        echo "Invalid server entry: $SERVER"
        continue
    fi

    echo "================================"
    echo "Monitoring: $SERVER"
    echo "================================"

    if OUTPUT=$(timeout 30s ssh -n \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        -o StrictHostKeyChecking=yes \
        "$SERVER" '
        export LC_ALL=C

        echo "Hostname: $(hostname)"
        echo "Uptime: $(uptime -p)"

        CPU=$(vmstat 1 2 | tail -1 |
            awk "{print 100-\$15}")

        RAM=$(free | awk "/^Mem:/ {
            printf \"%d\", (\$2-\$7)/\$2*100
        }")

        DISK=$(df -P / | awk "NR==2 {
            gsub(\"%\",\"\",\$5); print \$5
        }")

        echo "CPU Usage: $CPU%"
        echo "RAM Usage: $RAM%"
        echo "Disk Usage: $DISK%"

        if [ "$CPU" -ge 80 ] ||
           [ "$RAM" -ge 80 ] ||
           [ "$DISK" -ge 85 ]; then
            echo "Resource Status: WARNING"
        else
            echo "Resource Status: NORMAL"
        fi
    ' 2>&1); then

        echo "Connection Status: ONLINE"
        echo "$OUTPUT"

    else
        echo "Connection Status: UNREACHABLE OR ERROR"
        echo "$OUTPUT"
    fi

    echo

done < "$SERVER_LIST" | tee "$REPORT"

echo "Central report saved: $REPORT"
