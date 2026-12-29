
#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Run this script using sudo."
    exit 1
fi

umask 077

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT="$BASE_DIR/security_audit_$(date +%F).txt"

{
    echo "================================"
    echo " LINUX SERVER SECURITY AUDIT"
    echo "================================"
    echo "Hostname: $(hostname)"
    echo "Date: $(date)"

    echo
    echo "1. OPERATING SYSTEM"
    cat /etc/os-release

    echo
    echo "2. KERNEL VERSION"
    uname -r

    echo
    echo "3. LOGGED-IN USERS"
    who

    echo
    echo "4. ACCOUNTS WITH ROOT PRIVILEGES"
    getent passwd | awk -F: '$3 == 0 {print $1}'

    echo
    echo "5. ACCOUNT PASSWORD STATUS"
    passwd -Sa

    echo
    echo "6. LISTENING NETWORK PORTS"
    ss -tulnp

    echo
    echo "7. SSH SECURITY CONFIGURATION"

    if command -v sshd >/dev/null 2>&1; then
        sshd -T | grep -E \
            '^(permitrootlogin|passwordauthentication|maxauthtries|pubkeyauthentication) '
    else
        echo "OpenSSH server not installed."
    fi

    echo
    echo "8. WORLD-WRITABLE CONFIGURATION FILES"
    find /etc -xdev -type f -perm -0002 -print

    echo
    echo "9. FIREWALL STATUS"

    if command -v firewall-cmd >/dev/null 2>&1; then
        firewall-cmd --state
        firewall-cmd --list-all
    elif command -v ufw >/dev/null 2>&1; then
        ufw status verbose
    else
        echo "Check firewall configuration manually."
    fi

    echo
    echo "10. RECENT FAILED SSH PASSWORD LOGINS"

    journalctl --since "24 hours ago" --no-pager |
        grep -Ei 'sshd.*Failed password' |
        tail -20

    echo
    echo "11. SELINUX STATUS"

    if command -v getenforce >/dev/null 2>&1; then
        getenforce
    else
        echo "SELinux command unavailable."
    fi

    echo
    echo "12. FAILED SYSTEMD SERVICES"
    systemctl --failed --no-pager

    echo
    echo "SECURITY AUDIT COMPLETED"

} > "$REPORT" 2>&1

echo "Audit report saved: $REPORT"
