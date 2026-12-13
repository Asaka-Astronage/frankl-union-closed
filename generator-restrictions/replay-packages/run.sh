#!/bin/sh
set -eu
cd "$(dirname "$0")"
root=$(cd ../.. && pwd)
case "${1:-}" in
  pairs)
    (cd "$root/two-point-avoidance/structural-quarter" && zsh run_finish.sh && shasum -a 256 -c original_hashes.log)
    (cd "$root/two-point-avoidance/pair-converse" && bash run.sh)
    (cd "$root/generator-restrictions/antichain-retention" && bash run.sh) ;;
  boundary)
    (cd "$root/entropy-and-boundary/integer-s1-first-band" && bash run.sh)
    (cd "$root/entropy-and-boundary/integer-s1-degree-four" && bash run.sh)
    (cd "$root/entropy-and-boundary/unrestricted-cover-flow" && bash run.sh) ;;
  *) echo 'Usage: sh run.sh pairs|boundary' >&2; exit 2 ;;
esac
