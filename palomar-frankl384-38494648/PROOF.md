# The 96-stage certificate

For a family of size larger than one, suppose that every element belongs to at most a $38494648/100000000$ fraction of its members. Put $s_0=61505352/100000000$. For the uniform law on the family, every coordinate has mean absence at least $s_0$. Write $x$ for a conditional absence probability. Under a coupling, a coordinate is absent from the union exactly when both input bits are absent. Union closure bounds the entropy of the resulting member by the logarithm of the family size. Singleton families have a separate direct proof. An embedding of the union of the members transfers the result on `Fin n` to the original type, preserving the family size and each occurrence count. [Main theorem](Lean/Main.lean) · [Embedding and singleton case](Lean/Family.lean)

## Couplings and the order of coordinates

High coordinates independently draw labels in `Fin 96`. Read them in increasing order of label, breaking ties by coordinate index. The middle class has index 96 and the low coordinates follow. Fixing one high coordinate's label leaves the other labels uniform. This finite construction gives each high stage mass $h=|H|/96$ and permits comparing two positions of the same coordinate with the other labels held fixed. The last mesh sum covers all 97 stages. [Ordering](Lean/Priorities.lean) · [Physical schedules](Lean/SceneSchedule.lean) · [Mesh budgets](Lean/SceneBudgets.lean)

The `spectralBlend` row uses `Coupling.Control (53/100)`, a covariance bound with both lower and upper inequalities. Conditional variance decomposition proves that extending a pair of histories by one bit preserves this control under the stated norm bound on the feature vector. The input rounding uses independent draws conditional on the two histories. Its conditional mean is the original absence rate, and rounding preserves control. The registered spectral banks are checked at the nodes and used to choose a step in the sequential coupling. Bank indices for stages 0–31, 32–63, 64–95 and 96 are respectively 0, 1, 2 and 3. The same schedule reaches the low class with the same correlation bound. For any two functions $f,g$ of variance one, the centered Cauchy–Schwarz inequality gives $|\operatorname{cov}_J(f,g)|^2≤\operatorname{cov}_J(f,f)\operatorname{cov}_J(g,g)≤(53/100)^2$. This applies to the same successor coupling that realizes the entropy gain. [Centered Cauchy–Schwarz](Lean/Law.lean) · [Extension](Lean/Transition.lean) · [Conditional rounding](Lean/Rounding.lean) · [Step for a spectral bank](Lean/KernelStrategy.lean) · [Physical spectral row](Lean/AffineTail.lean)

For each low coordinate the frequency hypothesis applies to its whole marginal law. The input entropy is at most $9/100$. These two hypotheses enter the low-coordinate lemma. The protocol choice is made by comparing two expectations. The proof certifies the scalar inequalities on an interval cover of 2,828 leaves and includes the endpoints of the unit interval. The logarithm bounds use rational partial sums and a proved remainder, including separate entropy values at zero and one. [Low-coordinate argument](Lean/LowBlend.lean) · [Application with the mean assumption](Lean/SceneSchedule.lean) · [Interval assembly](Lean/ScalarFull.lean) · [Logarithm enclosure](Lean/LogBounds.lean)

## Shared prefixes and affine tail rows

For a boundary $j$, expose a common prefix, then run the remainder of the coupling inside each fibre. Summing the conditional entropy budgets gives one budget for the later high stages, the middle stage and the low class. Consider one proposed tail row with base function $d$ and correction $c$. For each earlier rounding cell, Lean requires a line $a x+b$ above both endpoint values of $c$, and a certified inequality for every later node law $Q$,

```
E_Q d + a E_Q x + b ≤ bestTail Q.
```

At the earlier cell the rounding has the correct mean. The tower property equates that mean to the conditional average of the later means. Integrating proves the correction for the actual joint histories. At boundary zero there is no preceding cell and the base is used alone. The correctness argument requires a valid supporting line on every cell. A Python convex-hull computation supplies proposals for those lines. Lean verifies their slopes, coverage, endpoint inequalities and domination by the chosen affine candidate. [Shared-prefix budget](Lean/SceneTail.lean) · [Tower argument](Lean/AffineTail.lean) · [Candidate inequalities](Lean/Candidate.lean) · [Line checks](Lean/SupportCheck.lean)

## Active rows

| JSON tag | Number | Result used in the proof |
|---|---:|---|
| `row` | 27,228 | Four conditional mean and entropy bounds per node, with nonnegative local multipliers |
| `affineTail` | 6,112 | Shared-prefix lower bounds, including 120 rows at boundary zero |
| `same` | 190 | Equal high-stage mass and first moment |
| `square` | 99 | Nonnegative squares of feature means for independently drawn nodes |
| `same2` | 95 | Equal second product moment on the high stages |
| `affineBudget` | 79 | One shared-prefix entropy budget for each priced boundary |
| `finiteG` | 3 | Middle-stage finite-bank lower bounds |
| `blend` | 1 | Low-coordinate budget at correlation bound 1 |
| `meshUcurve` | 1 | Mesh-corrected independent-coupling budget |
| `mesh` with `spectralBlend` | 1 | Mesh profile 9, plan 17, correlation bound 53/100 |
| `entropy` | 1 | Equality defining the normalizer |

The JSON contains 33,524 inequality multipliers and 286 signed equality multipliers. Each tag and index tuple is unique. The three middle-stage bank entries 11, 12 and 13 use the same data as banks 3, 7 and 10. The 6,112 tail rows use 4,196 active candidate functions and 4,084 distinct nonzero correction tables. Their 169,186 supporting-line pieces cover all 571,760 table–cell pairs. Boundary 79 has bids and price zero. Summing all positive overspends over boundaries and stages gives 234 in raw units, multiplied by $h$. [Weighted budgets](Lean/TailLedger.lean) · [Boundary data](Lean/CompactData/AllCuts.lean)

The shared table library retains the older four-stage row decoder from the precursor proof. The 96-stage proof defines its active local forms in `SceneFacts.localForm` and applies the new whole-coordinate absence bound 61505352/100000000 in `weighted_local`. Its table lookups for finite, spectral, and mesh values select those cases of the shared evaluator. [Active local forms](Lean/SceneFacts.lean) · [Local inequalities](Lean/PhysicalColumns.lean)

## Integer checks and strictness

The rectangular column check covers every pair of nodes in each of the 97 stages. This gives 1,928,457 ordered comparisons, equivalent by symmetry to 971,067 unordered columns. There are 13,677 comparisons of packed rows, each representing 141 integers in radix $2^{128}$. The proof of the sign test bounds every absolute value strictly below $2^{127}$, adds a sign offset in each lane, and proves that the mask implies nonnegativity for every decoded entry. The common contribution is also checked against its rational expression for all four bank blocks and all node pairs. Integer lower bounds round towards minus infinity. [Packed arithmetic](Lean/Packed.lean) · [Rational common terms](Lean/CommonKernel.lean) · [Column bound](Lean/StageBound.lean) · [Certificate acceptance](Lean/Acceptance96.lean)

Let $m$ be the number of middle coordinates, $e$ the low input entropy and $N$ the strictly positive normalizer. The sum of the high-stage integer lower bounds is $-15091042$, and the middle lower bound is $7106267$. Write $T=-15091042h+7106267m$. The weighted certificate gives

```
T ≤ −414369 N + 333944 e + 234 h.
```

The independent normalization bound $96(379633/10^6)h+(89633/10^6)m+e≤N$ implies

```
282 N ≤ T + 414369 N − 333944 e − 234 h.
```

Together the right-hand side is at most zero and the left-hand side is positive. After dividing by the scale $10^{11}N$, the certified slack is at least $282/10^{11}$. This is a margin for rejecting the counterexample at the stated target. The strict frequency conclusion follows for the original family. [Normalization and positivity](Lean/Normalization96.lean) · [Weighted sum, residual and contradiction](Lean/Combined.lean)
