# Reproducing the size and height results

Run these commands from `research-notes-2026-11-29` after cloning the repository. The counts use Python 3.10 or newer and a C++17 compiler.

## Explicit witnesses

```sh
mkdir -p .build
c++ -O3 -std=c++17 verify_rows.cpp -o .build/verify_rows
python3 -B embedded.py > .build/size-22.rows
python3 -B generator_rows.py size563.hex > .build/size-563.rows
python3 -B stair.py 26 > .build/height-26.rows
python3 -B generator_rows.py height-small.hex > .build/height-8991.rows
for rows in .build/size-22.rows .build/size-563.rows .build/height-26.rows .build/height-8991.rows; do
  .build/verify_rows "$rows"
  python3 -B verify_bits.py "$rows"
done
```

The expected pairs of support size and member count are `(22, 1431)`, `(35, 563)`, `(26, 17317)` and `(37, 8991)`. The cumulative surviving point mask must reach zero for the corresponding size or height cuts. The C++ check directly compares all pairs of members. The Python check computes strict subsets with column bitsets and checks closure against the join generators.

For the 26-point height example, run `lake update`, `lake exe cache get` and `lake env lean Height.lean` using the pinned toolchain and Mathlib. `HeightCounterexample.verified` uses `native_decide`.

For the one-step examples, run `python3 -B one_embedded.py` and `python3 -B one_cells.py`. Both give the 1,344-point counts in the construction note. `python3 -B one_baseline.py` checks the 1,454-point version, and `python3 -B one.py` and `python3 -B one_orbits.py` check the 1,713-point version. These programs count by integer formulas without materializing all the members. [One-step construction](ONE-STEP-PEELING.md)

## Support lower bound

```sh
c++ -O3 -std=c++17 six.cpp -o .build/six
for n in 1 2 3 4 5 6; do .build/six "$n"; done
c++ -O3 -std=c++17 fibers.cpp -o .build/fibercert
for mode in one size height; do
  python3 -B certificates.py read "$mode" .build/fibercert
done
```

The exhaustive search reports 216,562,364 isomorphism classes on six points and zero failures for all three variants. The seven-point certificate replays cover 120 size-threshold profiles, 120 height profiles and eight one-step profiles. They visit 1,706,192, 4,462,140 and 19,543 nodes, respectively. The supplied TSV manifests give the profile, permuted layout and expected node count for each proof tree. The replay checks every child and every contradiction leaf. The six-point search and the larger proof replays take longer than the witness checks.

## Member-count lower bound

```sh
for engine in ordered order_memo order_separate order_final; do
  c++ -O3 -std=c++17 "$engine.cpp" -o ".build/$engine"
done
for n in $(seq 2 20); do .build/ordered "$n"; done
for n in 21 23 25; do .build/order_memo "$n"; done
.build/order_separate 25
.build/order_final 25
```

The required count of completed obstructions is zero. The last two 25-member runs check the separation reduction with different pruning. The argument for passing from odd to even counts is in the bounds note. These are exhaustive runs and can take substantial CPU time. [Bounds, reductions and certificate format](KALAI-MINIMAL.md)
