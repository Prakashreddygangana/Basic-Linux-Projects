
#!/bin/bash

DIRECTORY="${1:-/var/log}"

echo "Files larger than 100 MB in $DIRECTORY"

find "$DIRECTORY" -xdev -type f \
    -size +100M -printf '%s %p\n' |
    sort -nr |
    head -20 |
    numfmt --field=1 --to=iec
