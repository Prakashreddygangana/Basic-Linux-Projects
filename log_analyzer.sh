
#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT="$BASE_DIR/log_report_$(date +%F).txt"

TEMP_LOG=$(mktemp)
trap 'rm -f "$TEMP_LOG"' EXIT

journalctl --since "24 hours ago" \
    --no-pager -o short-iso > "$TEMP_LOG"

ERRORS=$(grep -Eic 'error|critical|fatal' \
    "$TEMP_LOG" || true)

WARNINGS=$(grep -Eic 'warning|warn:' \
    "$TEMP_LOG" || true)

FAILED=$(grep -Eic 'sshd.*Failed password' \
    "$TEMP_LOG" || true)

{
    echo "=============================="
    echo " LINUX LOG ANALYSIS REPORT"
    echo "=============================="
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "Total Errors: $ERRORS"
    echo "Total Warnings: $WARNINGS"
    echo "Failed SSH Password Logins: $FAILED"

    echo
    echo "RECENT ERROR MESSAGES:"
    grep -Ei 'error|critical|fatal' \
        "$TEMP_LOG" | tail -10 || true

    echo
    echo "FAILED SSH LOGIN DETAILS:"
    grep -Ei 'sshd.*Failed password' \
        "$TEMP_LOG" | tail -10 || true

    echo
    echo "TOP REPEATED ERROR MESSAGES:"
    grep -Ei 'error|critical|fatal' "$TEMP_LOG" |
        cut -d' ' -f4- |
        sort |
        uniq -c |
        sort -nr |
        head -10 || true

    echo "=============================="

} | tee "$REPORT"

echo "Report saved: $REPORT"
