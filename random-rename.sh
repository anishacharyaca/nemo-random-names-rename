#!/usr/bin/env bash
set -euo pipefail

random_name() {
    if command -v uuidgen >/dev/null 2>&1; then
        uuidgen
        return
    fi

    if [[ -r /proc/sys/kernel/random/uuid ]]; then
        cat /proc/sys/kernel/random/uuid
        return
    fi

    # Portable fallback when uuidgen is unavailable.
    openssl rand -hex 16
}

for file in "$@"; do
    [[ -e "$file" ]] || continue
    [[ -f "$file" ]] || continue

    dir=$(dirname -- "$file")
    base=$(basename -- "$file")

    if [[ "$base" == *.* && "$base" != .* ]]; then
        ext=".${base##*.}"
    else
        ext=""
    fi

    newname="$(random_name)$ext"
    while [[ -e "$dir/$newname" ]]; do
        newname="$(random_name)$ext"
    done

    mv -- "$file" "$dir/$newname"
done
