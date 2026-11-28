# Lean reductions for Frankl's conjecture

The theorem [frankl_failure_iff_all_exterior_irreducible_triple](MaximalTripleEquivalence.lean) characterizes failure of Frankl's conjecture by a family of increasingly sparse examples. If a strict counterexample exists, then for some fixed C and every positive N, there is a finite union-closed family without the empty set, containing all coatoms, in which every point belongs to exactly half the members. It has a distinguished three-element member, all other members have size at least N, and there are at most C times as many members as points. For N greater than three, the distinguished member is the only three-element member. A coatom obtained by omitting one point is join-irreducible in the family exactly when the omitted point lies outside the distinguished triple. [Source hashes and kernel replay record](VERIFICATION.txt)

Hu’s Theorem 2 relates a half-frequency theorem for separating families with at most c times as many members as points (c > 2) to a universal frequency fraction (c − 2)/(2(c − 1)). Hu adjoins p points and p members, the full enlarged ground set and p − 1 of its coatoms. Each old point gains p occurrences. In the construction formalized here, the intermediate family has prescribed frequencies inside and outside the distinguished triple. The final coatom extension balances all frequencies at exactly one half, retains the unique triple for N > 3, and admits one linear coefficient for every N. Every pair of points is separated by a coatom. Adding the empty set then gives a strict counterexample with M + 1 members on the same n points, to which Maßberg’s Theorem 2.1 applies. [Hu, Theorem 2](https://arxiv.org/pdf/1706.06167) · [Maßberg, Theorem 2.1](https://arxiv.org/pdf/1508.05718)

The original equivalence has an author-run Lean kernel check. For a seed with 2a + 1 members, a separate counting argument gives the integer coefficient 4a + 5 for this construction. This quantitative refinement is an author-checked draft. [Counting argument in Japanese](linear-constant.md)

The package also contains [a real-weighted equivalence](RealWeightedFrankl.lean) and [a pattern-preserving construction](PreservePatterns.lean). The ordinary real-weighted equivalence was independently published by Estereg. [Fixed source for the prior theorem](https://github.com/Estereg/math-results/commit/ef08bc8e8740f482a8df9fdd4f1d4550a629e636) · [Polymath background](https://gowers.wordpress.com/2016/02/22/func4-further-variants/)

Run with the pinned Lean toolchain and mathlib revision:

    lake update
    lake exe cache get
    python3 verify_lean.py

The verifier orders the modules by dependency, compiles them, and replays the generated objects in the Lean kernel.
