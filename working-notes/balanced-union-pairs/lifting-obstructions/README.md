# Obstructions to lifting two arms

Keeping both arm supports and their rows one to one can obstruct lifting even near the extremal compression rate. At the boundary $R=1/3$, on the constructed supports and with $h=o(\hat a)$, the maximum lift multiplicity is at least $a^{1/3-o(1)}$. For a uniform union-closed table with three fair distinguished points, all eight words present and asymmetric counts under inversion, minimizing support first gives 5 points and 14 rows. Minimizing rows first gives 6 points and 12 rows. The private coordinates can be biased.

[Manuscript](PAPER.md) · [Local](LOCAL.md) · [Proof](PROOF.md) · [Examples](examples.md)

**Verification.** The stated main results passed internal ChatGPT mathematical review. No individual A/B/C rating or Lean formalization is recorded for these new claims. We reran the supplied finite calculations. Priority for the specific conclusions is unconfirmed. The five-point exhaustive search counts 2,747,402 labeled union-closed families under its convention. The general Frankl conjecture and Q1 remain open.

[Opposite-chain reduction](../opposite-chains/PROOF.md) · [Three-port tables](../three-port-gluing/README.md)

## Reproduction

Run from this directory with Python 3.10 or later. Use a C++20 compiler for the C++ checker.

~~~sh
python3 -B check_embedding.py
python3 -B check_fibers.py
python3 -B check_grid.py
python3 -B check_levels.py
python3 -B check_lifts.py
python3 -B check_minimal.py
python3 -B check_probe.py
c++ -O3 -std=c++20 check_twelve.cpp -o check_twelve
./check_twelve
~~~
