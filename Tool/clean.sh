#!/bin/bash
set -euo pipefail
source "$(dirname -- "$0")/paths.sh"

for i in "${!paths[@]}"; do
    backup=${backups[i]}
    if [[ -d ${paths[i]} && -d $backup && ! -L $backup ]]; then
        rm -r -- "$backup"
    elif [[ -f ${paths[i]} && -f $backup && ! -L $backup ]]; then
        rm -- "$backup"
    fi
done
