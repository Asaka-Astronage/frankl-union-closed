# Frankl research notes and checks, 29 November 2026

These are partial results on union-closed families. The [two-family
equivalence](../two-family-line/README.md) states the precise normalization
of the line inequality and credits the off-diagonal proposal of Tom Eccles
and Timothy Gowers in Polymath11.

## Lean-checked results

- [`TypeLayer.lean`](TypeLayer.lean) gives an exact membership test for the
  cross-union of two closures of fixed-type words. It uses a local cross-union
  condition and a permutation matching for each type. The [working note on
  weights and types](types-and-monotone-weights.md) develops further entropy
  consequences beyond the scope of this formalization.
- [`BoxLimit.lean`](BoxLimit.lean) proves the weighted dimension inequality
  used in the [working note on unions of boxes](box-union-special-case.md).
  The Lean theorem takes the dimension and frequency estimates as hypotheses.

Run `lake update`, `lake exe cache get`, then `lake env lean TypeLayer.lean`
and `lake env lean BoxLimit.lean` in this directory. The toolchain and Mathlib
commit are pinned.

## Finite checks and proof notes

- [`matching_obstruction.py`](matching_obstruction.py) checks a five-point,
  17-set union-closed family. Each point belongs to ten sets. For each point,
  four sets omitting it have only three possible distinct supersets containing
  it. This obstructs a proposed inclusion matching while satisfying Frankl's
  frequency condition. The example is presented without a priority claim.
- The [five-point computational report](five-point-check.md) gives the
  authors' exhaustive run counts for the two-family inequality and the
  separate small-range checks. The included C++20 and Python sources reproduce
  the computation. The three-point direct check was rerun for this release.
- [Four-point block inequality](four-point-blocks.md) and its [integer
  verifier](block_allocation_check.py) give a conditional lower bound for
  product covers of the core of an exact-half family.
- [Trace layers](trace-layers.md) gives a working argument for removing
  exceptional points using trace-fibre sizes. [A two-copy threshold](two-copies-threshold.md)
  records a related finite construction.
- [Three-colour entropy](three-colour-exponent.md) is a working proof note on
  a strict improvement in the exact-half normal form. Its
  [integer check](color_barrier_check.py) verifies the stated local obstruction
  at exponent $17/20$. The asymptotic improvement itself is a written argument.

The working notes are in Japanese. Related methods and the sources used are
cited in the notes.


## Counterexamples to persistence under removal of minimal members

A 44-point union-closed family has no point belonging to at least half of the members at every stage of repeatedly removing the inclusion-minimal members. The package includes an explicit generator, exact checks, and related examples. [Counterexamples and reproduction instructions](HEIGHT-PEELING.md)

## Counterexample to Kalai's size-threshold question

A family of 3,205 sets on 24 points has six candidates in the full family, each appearing 66 times among its 133 members of size at least 17. [Construction and computational checks](KALAI-SIZE-THRESHOLDS.md).

## Smaller counterexamples and lower bounds

The size-threshold variant has a 22-point, 1,431-member counterexample and a separate 35-point, 563-member counterexample. For height peeling the corresponding examples have 26 points and 17,317 members, and 37 points and 8,991 members. Enumeration and branch certificates exclude supports of size at most 7 and families of size at most 26. The one-step variant has a 1,344-point counterexample. [Bounds and witnesses](KALAI-MINIMAL.md) · [One-step construction](ONE-STEP-PEELING.md) · [Reproduction](KALAI-MINIMAL-REPRODUCTION.md)
