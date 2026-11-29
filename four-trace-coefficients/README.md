# Four trace classes and bounds on the normal-form coefficient

Split a finite union-closed family by the membership of two points. When
the four trace sizes and the point counts meet the inequalities in the
proof note, a finite permutation construction produces a union-closed
family with frequency below the specified threshold. The abstract finite
construction is formalized as [`TightEquality.four_trace_gate`](FourTraceGate.lean).

The application in the [working proof note](PROOF.md) concerns exact-half
normal forms with $M$ sets and $n$ points. For a real coefficient
$10<C\le47$, it gives a conditional test for $M\le Cn$ using
$p_C=(C-2)/(2(C-1))$. The finite calculation reduces 41,495,975 allowed
integer trace-count tables to 198,956 boundary tables and checks their
strict log inequalities with rational intervals. The endpoint $p_{47}=45/92$
is the threshold in the test. The existence of the normal form and the
universal frequency bound at that threshold remain open in this work.

The abstract Lean proof and both Python certificates were reproduced for
this release. The interval certificate was also replayed on Windows and
gave the same table counts and minimum rational bound. The application of
the Lean criterion to the complete normal
form, including the analytic cases outside the finite range, is a written
argument. [Normal form and frequency](normal-form-coefficients.md) ·
[One-point estimates](one-point-bound.md) · [Reconstruction](two-layer-reconstruction.md)

Related constructions and inputs include [Hu's reduction for separating
families](https://arxiv.org/abs/1706.06167), [Koňařík and Teska's report of
the 14-point case](https://dml.cz/dmlcz/152929), and the [Polymath11
antecedents to the two-family line](../two-family-line/PRIOR-WORK.md).

The [coefficient-11 audit](COEFFICIENT-11-AUDIT.md) records the independent checks at the 45% threshold and adds a separate exact certificate and Lean arithmetic. The [absence-layer recursion](ABSENCE-LAYER-RECURSION.md) is a working extension through coefficient 63 with its own exact replay.

The [all-coefficients working proof](ALL-COEFFICIENTS.md) extends the reduction to every finite real coefficient. It joins the [64-point argument](64-POINT-REDUCTION.md) to two exact computations covering the remaining parameter interval. The computations have been replayed. The full reduction awaits independent review and end-to-end Lean formalization. In the pinned directory, use `python3 -B check_all_coefficients.py`, `python3 -B check_all_coefficients_alternate.py`, and `python3 -B check_or_constants.py`.

## Reproduction

With Elan and Python 3 installed, run from this directory:

```sh
lake update
lake exe cache get
sh check.sh
python3 check_coefficient_11.py
python3 check_coefficient_range.py
```

The dependencies are pinned. The final Lean theorem uses `propext`,
`Classical.choice`, and `Quot.sound`.
