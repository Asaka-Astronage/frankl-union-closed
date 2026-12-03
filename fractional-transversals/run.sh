#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
n=${1:-6}
src=${ENUM_SRC:-$PWD/enum.c}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cc -O3 -std=c11 "$src" -o "$tmp/enum"
cc -O3 -std=c11 -Wall -Wextra check.c -o "$tmp/check"
# Respect an already lowered scheduling priority (e.g. a managed sandbox).
low=(env)
if [[ $(python3 -c 'import os; print(os.getpriority(os.PRIO_PROCESS, 0))') -le 0 ]]; then
    low=(nice -n 10)
fi
DUMP=1 "${low[@]}" "$tmp/enum" "$n" | "${low[@]}" "$tmp/check" "$n" | "${low[@]}" python3 audit.py "$n"
