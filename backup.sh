
#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$BASE_DIR/source"
BACKUP_DIR="$BASE_DIR/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Starting backup..."

tar -czf "$BACKUP_DIR/$FILE" -C "$SOURCE" .

cd "$BACKUP_DIR"

sha256sum "$FILE" > "$FILE.sha256"

echo "Verifying backup integrity..."

sha256sum -c "$FILE.sha256"

echo "Removing backups older than 7 days..."

find "$BACKUP_DIR" -maxdepth 1 -type f \
    \( -name "backup_*.tar.gz" -o \
    -name "backup_*.tar.gz.sha256" \) \
    -mtime +7 -delete

echo "Backup completed: $FILE"
