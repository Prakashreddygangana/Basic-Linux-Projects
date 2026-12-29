
#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$BASE_DIR/backups"

FILE="${1:-}"

if [[ ! "$FILE" =~ ^backup_[0-9_-]+\.tar\.gz$ ]]; then
    echo "Usage: $0 backup_FILENAME.tar.gz"
    exit 1
fi

cd "$BACKUP_DIR"

if [ ! -f "$FILE" ]; then
    echo "Backup file not found!"
    exit 1
fi

sha256sum -c "$FILE.sha256"

mkdir -p "$BASE_DIR/restored"

DEST=$(mktemp -d "$BASE_DIR/restored/recovery.XXXXXX")

tar -xzf "$FILE" -C "$DEST"

echo "Recovery completed successfully."
echo "Restored files: $DEST"
