# Shared by the color conversion scripts. Resolve input paths relative to Tool.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

paths=()
backups=()
while IFS= read -r line || [[ -n $line ]]; do
    line=${line%$'\r'}
    [[ $line =~ ^[[:space:]]*(#|$) ]] && continue
    path=$(realpath -e -- "$line")
    if [[ $path == / || ( ! -f $path && ! -d $path ) ]]; then
        echo "Invalid source: $line" >&2
        exit 1
    fi
    backup="$path.back"
    if [[ -d $path ]]; then
        backup="${path%/*}/.${path##*/}.back"
    fi
    for other in "${paths[@]}" "${backups[@]}"; do
        if [[ $path/ == "$other/"* || $other/ == "$path/"* || $other/ == "$backup/"* ]]; then
            echo "Overlapping sources or backups: $line and $other" >&2
            exit 1
        fi
    done
    paths+=("$path")
    backups+=("$backup")
done < source.txt
