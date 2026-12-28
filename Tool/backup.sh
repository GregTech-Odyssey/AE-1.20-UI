#!/bin/bash
set -euo pipefail
source "$(dirname -- "$0")/paths.sh"

for backup in "${backups[@]}"; do
    if [[ -e $backup || -L $backup ]]; then
        echo "Backup already exists: $backup" >&2
        exit 1
    fi
done
for i in "${!paths[@]}"; do
    cp -a -- "${paths[i]}" "${backups[i]}"
done
