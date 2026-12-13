# Numerical search tools

Use the project root as working directory. Run `./run.sh` for the proof. None of the programs in this directory is trusted by that replay. Files ending in `.log` here are research diagnostics.

## Reproduce the certificate from the saved fits

Obtain [the pinned weights.txt](https://raw.githubusercontent.com/long-mathematics/frankl-union-closed-sets/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/weights.txt) and save it in the parent folder as `base.txt` (SHA-256 `f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb`). This is the source table, used for the forecast meshes, signal parameters, initial scores and initial fit. The 24 low and 34 high LP outputs are saved as plain decimal integers in `build/`. These small snapshots fix choices among degenerate LP optima. The high files contain complete plane records. Low files include an extra diagnostic row of interpolated coarse values, removed when writing the common-function format.

```sh
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 TMPDIR="$PWD"
PY=python3
"$PY" search/generate.py finish
cmp candidate.txt cert.txt
```

The saved fit path was tested with Python 3.15.2, NumPy 2.5.5 and SciPy 1.18.1. `finish` applies small explicit low-plane safety adjustments in raw integer units to planes 9 and 16–19, installs the common coarse function and writes the new cell parameters from `opt.params`. This path does not require the norm library. The candidate file is separate from the verified one.

## Reproduce the diagnostics

With the same environment, the following use the local tables or analytical tests.

```sh
"$PY" search/audit.py
"$PY" search/frozen.py
"$PY" search/dual.py
"$PY" search/explore.py
"$PY" search/resolve.py
"$PY" search/ceiling.py
"$PY" search/low.py .022 0 .65
```

* `model.py` parses the supplied format and evaluates cell scores. `audit.py` computes old high endpoint margins and restricted Gram LPs. `frozen.py` scans all pairs of distinct interior mesh nodes together with zero, solving the two moment equations at each high entropy endpoint. Its last line compares the exact polynomial ratios. Numerical support evaluations can tie within floating-point error. The rational witness check lives in `../obstruction.py`.
* `dual.py` implements (C2) of CEILING with repeated multiplier updates. `explore.py` runs the price/pivot fit and the many-column LP. `resolve.py` locates the dual contact numerically, then the top-level `ceiling_verify.py` checks continuous upper and lower tests. `ceiling.py` is a separate early SLSQP experiment with a restricted signal model. Neither a stationary point nor a solver's success flag is treated as a proof.
* `low.py` is a standalone copy of the low-range exploratory LP including optional asymmetric score charges. All reported asymmetric comparisons are exploratory.

## Fresh proposals

The following is the heavier optimization path, for experimenting with new fits. It writes large temporary `N*.npy` matrices, uses a multithreaded native approximation and solves LPs in separate processes. On the search machine the compiler is Apple Clang. The commands use only local data. Allow several GiB of space and memory. These arrays are excluded from the deliverable.

```sh
clang++ -O3 -std=c++20 -pthread -ffast-math -dynamiclib search/norms.cpp -o norms.dylib
for b in 0 1 2 3
do
  mode=orig
  case "$b" in
    1) mode=mid ;;
    3) mode=high ;;
  esac
  "$PY" search/opt.py "$b" 0 "$mode"
  "$PY" search/opt.py "$b" 1 orig
done
"$PY" search/polish.py
"$PY" search/generate.py
"$PY" search/finalize_mid.py
./verify < refit/candidate.txt
```

`search_lp.py` collects the actual sparse LP construction, norm fee assignments, low priors and mesh refinements. `generate.py` without arguments writes proposals under `refit/`. `finalize_mid.py` adds the boundary floor, refits the second high block and assembles the fresh candidate. Only use the final checker after compiling it with `./run.sh`. This fresh search is heuristic. The delivered planes were selected during multiple passes with rounding repairs. A fresh LP run need not duplicate earlier choices or pass the exact target, especially because the published target uses an exact endpoint equality. Use the saved fit path for byte reproducibility.

`tune2.py` and `refine.py` vary the high-block coupling and fees. `opt.py 3 1 as60` also constructs the orientation experiment matrix for `sweep.py high 5 as60`, compared with `sweep.py high 5 orig`. Logs of the early trials precede some of the high-face refinements. In `norms.cpp` all calculations use doubles, selected starts and finite iteration caps. That library is never linked to `verify.cpp`.
