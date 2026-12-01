#!/usr/bin/env bash
# Link every skill in this repository into a Claude Code skills folder.
set -euo pipefail

usage() {
    echo "Usage: ${0##*/} [target-dir]"
    echo "Default target: \${CLAUDE_CONFIG_DIR:-\$HOME/.claude}/skills"
}

case "${1:-}" in
    -h | --help) usage; exit 0 ;;
    -*) usage >&2; exit 2 ;;
esac

repo=$(cd -- "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")" && pwd)
target=${1:-${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills}

mkdir -p -- "$target"

skipped=0
for skill in "$repo"/skills/*/; do
    skill=${skill%/}
    [[ -f $skill/SKILL.md ]] || continue
    name=${skill##*/}
    link=$target/$name

    if [[ -L $link && $(readlink -f -- "$link") == "$skill" ]]; then
        echo "ok       $name (already installed)"
    elif [[ -e $link || -L $link ]]; then
        # Never overwrite something this script did not create.
        echo "skipped  $name: $link already exists" >&2
        skipped=1
    else
        ln -s -- "$skill" "$link"
        echo "linked   $name"
    fi
done

exit "$skipped"
