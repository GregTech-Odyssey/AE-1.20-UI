#!/bin/bash
set -euo pipefail

root=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
out="$root/pack"
themes=(LightMode DarkMode)
for tool in zip unzip; do
    if ! command -v "$tool" >/dev/null; then
        echo "Missing required command: $tool" >&2
        exit 127
    fi
done
for theme in "${themes[@]}"; do
    if [[ ! -f $root/$theme/pack.mcmeta || ! -d $root/$theme/assets ]]; then
        echo "Incomplete resource pack: $theme" >&2
        exit 1
    fi
    if [[ -d $out/$theme.zip ]]; then
        echo "Expected a file: $out/$theme.zip" >&2
        exit 1
    fi
done

mkdir -p "$out"
stage=$(mktemp -d "$out/.build.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
for theme in "${themes[@]}"; do
    (cd "$root/$theme" && zip -q -r -MM -T "$stage/$theme.zip" .)
done
# If publishing the second archive fails, restore the first one.
light="$out/LightMode.zip"
if [[ -f $light ]]; then
    cp -p "$light" "$stage/previous.zip"
fi
mv -f "$stage/LightMode.zip" "$light"
mv -f "$stage/DarkMode.zip" "$out/DarkMode.zip" || {
    status=$?
    if [[ -f $stage/previous.zip ]]; then
        mv -f "$stage/previous.zip" "$light" || {
            trap - EXIT
            echo "Restore the previous LightMode archive from $stage/previous.zip" >&2
        }
    else
        rm -f "$light"
    fi
    exit "$status"
}
