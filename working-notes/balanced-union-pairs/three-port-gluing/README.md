# Three shared coordinates and four private coordinates

For pieces with the same three shared coordinates and at most four private coordinates per piece, the full compatible product with all points fair has a uniform positive lower bound on the frequency of every pair. The arithmetic bound using Matveev applies on the nonzero-asymmetry branch. The diagonal descent for a non-Boolean parent uses union closure. The sharp private-bit calculation assumes all eight shared words and product fibres of private subcubes.

[Manuscript](PAPER.md) · [Assembly](ASSEMBLY.md) · [Cubes](CUBES.md) · [Proof](PROOF.md) · [Examples](examples.md)

**Verification.** The stated main results passed internal ChatGPT mathematical review. No individual A/B/C rating or Lean formalization is recorded for these new claims. We reran the supplied finite calculations. Priority for the specific conclusions is unconfirmed. The general Frankl conjecture and Q1 remain open.

[Matveev](https://www.mathnet.ru/eng/im314) · [Evertse, Schlickewei and Schmidt](https://arxiv.org/pdf/math/0409604) · [Preceding two-port theorem](../two-port-gluing/README.md)

## Reproduction

Run from this directory with Python 3.10 or later. Use a C++20 compiler for the C++ checker.

~~~sh
python3 -B check_arithmetic.py
python3 -B check_extremes.py
python3 -B check_opposite.py
python3 -B check_ports.py
python3 -B check_repetition.py
python3 -B check_top.py
python3 -B explore_parity.py
python3 -B parity_cone.py
c++ -O3 -std=c++20 check_factor.cpp -o check_factor
python3 -B critical_profiles.py | ./check_factor
~~~
