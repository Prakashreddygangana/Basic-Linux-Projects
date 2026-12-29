
#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$BASE_DIR/service_monitor.log"

# Add only services approved for auto-restart.
SERVICES=("demo-monitor.service")

log_message() {
    echo "$(date '+%F %T') | $1" | tee -a "$LOG"
}

for SERVICE in "${SERVICES[@]}"; do

    STATE=$(systemctl is-active "$SERVICE" 2>/dev/null || true)

    case "$STATE" in
        active)
            log_message "$SERVICE is RUNNING"
            ;;
        failed)
            log_message "ALERT: $SERVICE has failed"
            log_message "Attempting restart..."

            if systemctl restart "$SERVICE" &&
               systemctl is-active --quiet "$SERVICE"; then
                log_message "SUCCESS: $SERVICE restarted"
            else
                log_message "CRITICAL: Restart failed"
            fi
            ;;
        *)
            log_message "$SERVICE state: $STATE"
            log_message "No automatic restart attempted"
            ;;
    esac
done
