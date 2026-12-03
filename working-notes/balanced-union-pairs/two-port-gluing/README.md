# Two shared coordinates and three private coordinates

Each union-closed piece has at most two shared and three private points. Taking all compatible tuples, even around cycles, excludes regular strict Frankl counterexamples. If every point is fair, the resulting family is the power set of twin blocks. In a strict counterexample of minimum row count among those containing the empty row, every nontwin pair has a third coordinate with $E[s_i s_j s_k]\ge-E[s_k]>0$. This second conclusion requires neither regularity nor a graph decomposition.

[Manuscript](PAPER.md) · [Graph](GRAPH.md) · [Proof](PROOF.md) · [Trees](TREES.md)

**Verification.** The stated main results passed internal ChatGPT mathematical review. No individual A/B/C rating or Lean formalization is recorded for these new claims. We reran the supplied finite calculations. Priority for the specific conclusions is unconfirmed. The reduced denominator in the proof divides the indicated least common multiple. The upper bound used in the argument is unchanged. Four orbit trees were replayed with integer arithmetic. The general Frankl conjecture and Q1 remain open.

[Norton and Sarvate](https://doi.org/10.1017/S1446788700034133) · [Integer certificates](core-certificates/README.md)

## Reproduction

Run from this directory with Python 3.10 or later. Use a C++20 compiler for the C++ checker.

~~~sh
python3 -B check_cone.py
python3 -B check_diagonal.py
python3 -B check_fields.py
python3 -B check_graphs.py
python3 -B check_regular.py
python3 -B check_tables.py
python3 -B check_trees.py
c++ -O3 -std=c++20 verify_local.cpp -o verify_local
./verify_local
~~~
