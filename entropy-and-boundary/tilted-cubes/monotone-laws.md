# One fixed point versus a distribution on points

Let $F$ be a finite union-closed family with nonempty union. A nonempty upper set $U$ inside $F$ contains every row of $F$ above any of its rows. Write $p_i(U)$ for the fraction of its rows containing $i$. Compare

$$
V_1=\max_i\min_U p_i(U),\qquad
V=\max_{w\in\Delta}\min_U\sum_i w_i p_i(U),
$$

where $\Delta$ is the probability simplex on the ground elements. The second quantity is the [existing cover-flow value](../unrestricted-cover-flow/REPORT.md). A law $P$ whose individual masses are nondecreasing along inclusion is a convex combination of uniform laws on upper sets, by decomposing its mass function into superlevel sets. Finite minimax gives $V=\min_P\max_i P(i\in X)$ over these laws.

## A 17-row separation

Take all unions of edges of a five-cycle, including the empty union. There are 17 rows. Each point occurs in 10 rows. For point zero the upper set of rows containing the edge $\{2,3\}$ has the following seven rows.

- Four omit zero, namely $\{2,3\}$, $\{1,2,3\}$, $\{2,3,4\}$ and $\{1,2,3,4\}$.
- Three contain zero, namely $\{0,1,2,3\}$, $\{0,2,3,4\}$ and the full set.

Rotation gives $V_1\le3/7$. In particular there is no point for which the rows omitting it can all be injected upwards into distinct rows containing it. Such a map would preserve membership in the upper set. Conversely, if a point has frequency at least half in every upper set, take the upward closure of any collection of rows omitting it. The rows containing the point in that closure are precisely the available targets, so Hall's condition holds.

The [integer enumeration](checks/witnesses.py) forms all unions of principal upper sets, obtaining 245 nonempty upper sets. For each point the minimum is exactly $3/7$. The minimum normalized mean size is $10/17$, so uniform weights give $V\ge10/17$. Taking the whole family gives equality. The mixed value also appears in the [earlier cycle calculation](../frankl_claim_s_flow/README.md). The failure concerns the requirement to choose one fixed point for every upper set. The family itself has five majority points.

## Couplings and the scope of a transfer

The entropy characterization is prior work. See Sawin's Question 9, Peng's §9 on the coupling equivalence and the increasing-weight formulation attributed there to Gowers. The earlier repository treatment includes the threshold transfer. [Sawin](https://arxiv.org/abs/2211.11504) · [Peng, §9](https://hexagonmath.org/pdf/2612.00255v1#page=14) · [Uniform realization, §1](../coupled-record-audit/TRANSFER.md)

For completeness, a law $P$ on the cube satisfies $\max H(X\cup Y)=H(P)$ over couplings of two copies if and only if its support is union-closed and its masses are nondecreasing on that support. In this case any supported output $Z\supseteq X$ obeys

$$
H(Z)\le\mathbb E[-\log_2 P(Z)]\le\mathbb E[-\log_2 P(X)]=H(P).
$$

The diagonal coupling attains equality. Conversely, if the union of two positive atoms is missing, move a small mass $\varepsilon$ from each of their two diagonal entries to the two off-diagonal entries, preserving both marginals. The new output atom adds $2\varepsilon\log_2(1/\varepsilon)+O(\varepsilon)$ in entropy. For an inversion $x\subsetneq y$ with $P(x)>P(y)$ the same swap moves output mass $\varepsilon$ from $x$ to $y$, giving derivative $\log_2(P(x)/P(y))>0$.

A uniform lower bound valid on every finite family gives the same weak bound for $V$ via the product-layer argument linked above. In particular, accepting the [Note 55 estimate](../../generator-restrictions/resampling-and-generators/afternoon/55.md) would give $V\ge0.40170652$. This use of a limiting transfer preserves a weak inequality. The numerical input retains the review status of that draft.

For any transitive permutation group on the coordinates preserving $F$, averaging a maximizing $w$ over the group shows $V=\min_U\mathbb E_U |X|/n$. The question whether the full family always minimizes this average in the transitive case remains open here. [Cycle and graph computations](experiments/test_strong_mmf_and_mmf_v2.py) · [Additional finite searches](experiments/test_28g_targeted_trio.py)
