#!/bin/sh
set -eu

cd "$(dirname "$0")"
exec lake env sh -eu -c '
  build_dir=$(mktemp -d)
  trap "rm -rf -- \"$build_dir\"" EXIT
  export LEAN_PATH="$build_dir${LEAN_PATH:+:$LEAN_PATH}"
  for module do
    lean -o "$build_dir/$module.olean" "$module.lean"
  done
' sh CyclicReduction LayerCounts Preparing MixedPower ProductTemplate \
  PermutationMoments PermutationTemplate TwoSizeGate TraceFibres TraceGate \
  BalancedTraces PoonenEquality
