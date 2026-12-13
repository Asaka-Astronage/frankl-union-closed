# Tilted cubes and weighted entropy of union-closed families

These research drafts study whether a weighted sum of conditional entropies reaches half the entropy of a uniform row. The general question in [Note 56](../../generator-restrictions/resampling-and-generators/afternoon/56.md) and Frankl's conjecture remain open.

| Draft | Result and limits |
|---|---|
| [Upper sets of a Boolean cube](cube.md) | A proposed proof for all coordinate orders and real tilts $t\ge1$. The two-upset inequality implies a projection bound. The original equality statement for subcubes is corrected. |
| [Splitting a family](splitting.md) | A quadratic identity using the same order on both slices. Linear splitting fails on seven rows. The proposed five-point counterexample for linear extensions is withdrawn because the order was invalid. |
| [Mixtures and fibres](mixtures.md) | The [14-point pair](../../generator-restrictions/resampling-and-generators/afternoon/correction-62/README.md) rules out a proposed dual and a residual inequality. A separate fibre estimate survives. |
| [One fixed point and mixed weights](monotone-laws.md) | The five-cycle has value $3/7$ for a single point and $10/17$ for mixed weights. The coupling characterization and uniform transfer have prior proofs. |
| [Union entropy](unions.md) | Decomposition, products, gluing, and the limitation of a linear marginal test. The proposed quadratic bound on entropy deficit is conjectural. |
| [Posterior resampling](resampling.md) | A three-mode example disproves monotonicity under appending a bit. At 64 original bits both scores are positive. The numerical comparisons use different test classes. |

**Verification as of 13 December 2026.** The structural arguments and restricted implications are grade B drafts. The explicit finite examples and parameter searches are grade C calculations. The algebraic and finite checks below were written separately from the exploratory programs. The full mathematical arguments have no recorded dedicated ChatGPT referee verdict, external acceptance or Lean formalization. The fixed-certificate audit linked from [the previous release](../resampling-401706/README.md) concerns that earlier certificate. No new universal frequency constant is claimed here.

## Reproduction

Run `sh run.sh` here with Python 3.11 or later. The short run uses the standard library. It checks polynomial identities over the rationals, compares cube scores for six tilts, verifies the explicit families, and computes the tagged and untagged scores twice. [Recorded output](checks/verified.log) · [Cube checks](checks/cube.py) · [Finite witnesses](checks/witnesses.py) · [Three-mode calculation](checks/collision.py)

Run `sh run.sh --experiments` for the original numerical diagnostics and searches as well. They use NumPy, SciPy and a C++20 compiler. Set `PYTHON` and `CXX` to select executables. The replay used NumPy 2.5.5, SciPy 1.18.1 and clang++. The runner prints the source name before each experiment. Search minima can vary with solver, compiler and floating-point arithmetic. A successful exit means the calculations ran. Several searches deliberately report negative values.

## Reading the searches

- The [three-point pair census](experiments/stress_p23.cpp) tested 4,717 ordered pairs of nonempty union-closed families with $A\vee B\subseteq B$. It found no negative value of $Q$ in its three ordering rules. The [larger order search](experiments/attack_Q_bilinear_hostile.cpp) found failures for two other choices of ordering as described in the splitting draft. The [weighted sum](experiments/attack_note56_hostile.cpp), [glued examples](experiments/test_note56_asymptotic_gluing.py) and [quadratic splitting](experiments/attack_quadsplit_hostile.cpp) searches give sampled evidence.
- The [linear split search](experiments/test_28f_hostile_splitting.py) and [weighted comparison search](experiments/test_28e_attack_I1_I2.py) produced witnesses checked separately above. The [ideal lattice search](experiments/test_28f_attack_jp_splitting.py) explores the more restricted setting. The [additional upper-set tests](experiments/test_28g_targeted_trio.py) use numerical linear programming or sampling. Only the five-cycle calculation here uses exhaustive enumeration of upper sets to certify both game values.
- The [piecewise-linear calculation](experiments/verify_J_ind_counterexample.py), [two-term maximum](experiments/attack_max2_asymp.py) and [fixed-order test](experiments/attack_rule4_sniper.py) explore alternative induction steps with threshold and conjunction blocks. The filename of the first records a proposed counterexample. Its listed finite threshold tests yielded positive gaps on replay. The smooth argument in the cube draft uses its own one-step inequality.
- The union and resampling drafts link each of the remaining scans to its hypotheses. In particular, the multi-input and asymmetric grids give distinct numerical thresholds. The experiments do not establish optimality over all sampling rules.

## Background

The standard edge-isoperimetric estimate and Boolean Poincaré inequality are used in the cube discussion. Earlier notes give the conditional entropy motivation, Reimer's average-size theorem as a special case of the original two-family question, and the scope of the correction. The literature on increasing weights, couplings and the two-experiment argument is linked at the relevant claims. [Earlier entropy formulation](../../generator-restrictions/resampling-and-generators/afternoon/54.md) · [Original two-family proposal and correction](../../generator-restrictions/resampling-and-generators/afternoon/62.md) · [Reimer](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/an-average-set-size-theorem/88D85977CB6F33F1FED3827D995E09DD)
