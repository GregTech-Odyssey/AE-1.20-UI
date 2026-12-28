#!/bin/bash
set -euo pipefail
source "$(dirname -- "$0")/paths.sh"

declare -A colorMap=(
  ["#cbccd4"]="#40414a"
  ["#f2f2f2"]="#8f8f8f"
  ["#adb0c4"]="#2d2f3c"
  ["#9a9fb4"]="#242631"
  ["#878fa5"]="#1d2029"
  ["#696d89"]="#14151d"
)

# Finish every conversion before writing to any source.
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
for i in "${!paths[@]}"; do
    backup=${backups[i]}
    if [[ -L $backup || ( -d ${paths[i]} && ! -d $backup ) || ( -f ${paths[i]} && ! -f $backup ) ]]; then
        echo "Missing or invalid backup: $backup" >&2
        exit 1
    fi
    if [[ -d $backup ]]; then
        link=$(find "$backup" "${paths[i]}" -type l -print -quit)
        if [[ -n $link ]]; then
            echo "Symbolic link in image directory: $link" >&2
            exit 1
        fi
    fi
    mkdir "$stage/$i"
    copy="$stage/$i/${paths[i]##*/}"
    cp -a -- "$backup" "$copy"
    for key in "${!colorMap[@]}"; do
        ./ImagePixelEditor/ImagePixelEditor --source "$key" --target "${colorMap[$key]}" -r --bias 1 "$copy"
    done
done

for i in "${!paths[@]}"; do
    path=${paths[i]}
    copy="$stage/$i/${path##*/}"
    if [[ -d $path ]]; then
        cp -R -- "$copy/." "$path/"
    else
        cp -- "$copy" "$path"
    fi
done
