# Finite tests for mixed unions and entropy

On reduced balanced pairs with at most seven points and between two and eight rows per arm, the restricted rank improves the fixed-partner count in 14 of 3,660 cases. The smallest strict gain occurs on six points with seven rows per arm, where the count rises from 6 to 7. In the tested range both ranks are at least the arm size minus one. The smallest product exponent in the additional rank test is approximately 0.9604. These are finite observations. The exponent in Q1 and the general Frankl frequency bound remain open at the stated levels.

[Definitions, product lemma, examples and census](PROOF.md) · [Intersection obstruction when only two points are fair](mixed-intersections.md) · [Shearer bounds on union fibres](shearer/PROOF.md)

The census and product identities have integer checks. The variational entropy values are numerical unless an exact rational comparison is specified. No independent ChatGPT review or Lean proof of these supplementary results is recorded. The mathematical arguments state the connection to Möbius inversion, the entropy variational formula and Shearer’s inequality. In the six-point Shearer test, the pairwise history refinement improves the single-coordinate chain rule in 88 of 95 separating families with maximum frequency at most 0.52. Its largest gain is 0.016956 bits.

Use Python 3.10+ from this folder. The first five commands implement the probes, restricted ranks, and their checks. For sizes 9–11 the catalog retains only the shapes referenced by the checked representatives, with original shape IDs.

~~~sh
python3 -B check_f1.py
python3 -B check_probes.py
python3 -B check_q1.py
python3 -B check_small_shapes.py
python3 -B check_balanced_catalog.py
python3 -B frankl_q1_geo_rank.py
python3 -B shearer/shearer.py
~~~

[Rank barrier, Boolean semilattices and reduction to common partitions](../../balanced-union-pairs/README.md)
