#!/bin/sh
# Rebuild the local proof in a fresh directory using the pinned Lake dependencies.
set -eu
work=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$work"
exec lake env sh -eu -c '
  work=$1
  lean --version
  git -C .lake/packages/mathlib rev-parse HEAD
  build=$(mktemp -d "$work/.verify-XXXXXXXX")
  trap '\''for obj in "$build"/*.olean; do test ! -f "$obj" || rm "$obj"; done; rmdir "$build"'\'' EXIT
  export LEAN_PATH="$build:$LEAN_PATH"
  for module in CMonDefs CMonMoments CMonLayers CMonGeometry CMonApprox FranklCMon CMonConventions Audit; do
    echo "Checking $module.lean"
    lean -DwarningAsError=true -o "$build/$module.olean" "$module.lean"
  done
  echo "All eight modules passed."
' sh "$work"
