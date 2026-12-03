# Balanced pairs of union-closed families

Let $A,B$ each consist of $a$ sets on the same ground set. Exact balance means that each point occurs $a$ times across the two families together. Write $J=\{x\cup y:x\in A, y\in B\}$. The motivating question Q1 asks whether in every union-closed family of $2m$ sets with each point occurring $m$ times, every two distinct points occur together at least $c m^{2/3+\delta}$ times for absolute $c,\delta>0$. The following results leave Q1 open. [Relation to the balanced-pair formulation](../two-arm-bounds/PROOF_rate_transfer.md)

| Result | Scope and conclusion |
|---|---|
| [One-arm rank barrier](rank-barrier/PROOF.md) | An explicit sequence of exactly balanced pairs has identifying ranks of order $a^{2/3}$ on both sides and a mixed image of order $a^{4/3}$. It rules out a uniform power improvement for this rank on all such pairs. |
| [Boolean intervals in the two arms](boolean-intervals/PROOF.md) | Under logarithmic support and a mixed image of size at most $a^{1-K}$, deleting at most $a^{1-K/2}$ roots from each arm gives Boolean join-semilattices of logarithmic dimension above every remaining root pair. The semilattices depend on the pair. |
| [Partition reduction](partitions/PROOF.md) | For the exactly balanced, mutually absorbing class, restricting to $k$ common rows that partition the support gives $R_k=\min(R,1/k)$, using the earlier reduction. Three common parts give $(2a-j)^2\le j^3$, where $j$ is the common family size. A uniform gain beyond exponent $2/3$ is open. |

**Verification.** These intermediate paper results passed an internal ChatGPT review. The seven Python checks reproduced the saved counts. The review also checked the smallest full product in the rank construction separately. There is no Lean formalization of these three results or separate A/B/C rating in the review. The two-row reconstruction in the last proof is conditional on Q1 being false. Its finite examples do not establish an exactly balanced compressed counterexample.

The arguments use Möbius inversion, existing ranked-frequency arguments, and Shearer's projection inequality. Priority for the three results is unconfirmed. [Rota](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/rota1.pdf) · [Das and Wu](https://arxiv.org/html/2412.03862v3) · [Galvin](https://arxiv.org/abs/1406.7872)

From this directory, use Python 3.10 or later and the standard library.

~~~sh
python3 -B rank-barrier/check_small.py
python3 -B rank-barrier/check_channels.py --catalog
python3 -B rank-barrier/check_barrier.py
python3 -B boolean-intervals/check_intervals.py
python3 -B boolean-intervals/check_models.py
python3 -B partitions/check_sections.py
python3 -B partitions/check_lift.py
~~~

## Further reviewed results

- [Four mixed unions and intersecting rows](four-unions/README.md). In a union-closed family of $2m$ rows in which every point occurs $m$ times, let $h$ count rows containing two designated points and set $a=m-h$. If $h\le m^{2/3+o(1)}$, deleting at most $a^{8/9+o(1)}$ rows from one arm leaves rows intersecting pairwise outside the tags. Failure of recovery from any fixed number of union queries is a conditional construction assuming Q1 is false and using the earlier compression reduction.
- [Disjoint partners and repeated centres](disjoint-partners/README.md). If $j$ is the number of distinct mixed unions, the numbers of rows having disjoint partners in the two arms have product at most $j^3\le h^3$. If $a^{o(1)}$ centres cover all but $o(a)$ rows of one arm by disjointness, then $h\ge a^{(5-\sqrt5)/4-o(1)}$. The latter exponent does not apply to arbitrary centres.
- [Boolean semilattice covers and rectangles of leaves](semilattice-covers/README.md). In the critical range $h\le a^{2/3+o(1)}$, the sum of the two fractions covered by $a^{o(1)}$ Boolean join-semilattices per arm is at most $5/3+o(1)$. A separate result for leaves needs $O(\log a)$ data points and $a^{1-o(1)}$ leaves per arm. A typical independent pair then lies in a large monochromatic rectangle of leaves.
- [Erasing small rows of the 00 cell](erasing-small-rows/README.md). When $h\le a^{2/3+o(1)}$ and each arm has $a^{1-o(1)}$ leaves, the union of all singleton and doubleton 00 rows has size $o(\log a)$. The general power saving $\delta/2$ requires that erasing $W$ preserves both arms and that $W$ contains at least $a^\delta$ rows of the 00 cell.
- [Reversal of projection-fibre sizes](projection-fibres/README.md). If $a\ge72h$, projecting away the entire support of the 00 cell forces a lower fibre to exceed an upper fibre by a factor of at least $(a/h)^{4/95}$. A separate projection away from singleton and doubleton rows has monotone fibre sizes and yields the bound $(1/6+o(1))\log_2 m$ on their combined support in the critical regime. The finite checks contain no all-point-balanced example with $a\ge72h$.

## Atom representatives and fibre complexity

- [Large fibres after observing atom representatives](atom-representatives/README.md). In the critical range $a\to\infty$, $h\le a^{2/3+o(1)}$, assume that the 00 cell is a Boolean lattice. Keep one arbitrary private point per atom and every data point outside the 00 support. In at least one arm, at least $a/100000$ of the $a$ rows belong to fibres of size at least $a^{1/100000}$. The normalisation selects a sequence approximating the extremal rate. The type-count conclusion requires a further bound on the drop in fibre sizes in both arms.
- [Information in the representative word](conditional-information/README.md). For a Boolean 00 cell of rank $k$, in the critical range the two-arm average of $k-H(I_C\mid X_{C,T})$ is at least $(2/267-o(1))\log_2 a$, with $I_C$ the representative word and $T$ all remaining data points. The same lower bound holds for mutual information if the whole word has entropy deficit $k-H(I_C)=o(\log a)$ in each arm. The pointwise overlap count fixes one reading order per arm for all coordinates.
- [VC dimension and Boolean covers of projection fibres](fibre-complexity/README.md). Write $L=\log_2 a$. Suppose a projection has mean trace entropy at most $\log_2 h+o(L)$. If either its row-weighted mean fibre VC dimension or its row-weighted mean logarithm of the minimum internal Boolean cover size is $o(L)$, then $\liminf \log_2 h/L\ge(5+\sqrt5)/10$. The two criteria are separate averages. The existence of such a projection for every critical candidate remains open.

## Opposite chains, gluing and lifting

- [Compression on opposite chains](opposite-chains/README.md). For any fixed $q\ge3$ and $s\ge1$, one may require opposite prefix/suffix chains of at least $q$ levels, with arbitrary levels on up to $s$ blocks and all remaining blocks full. The supremal compression rate, with zero included, still equals $1/\Gamma$ under the earlier reductions (20) and (23). This gives a test class for Q1. Constructing a fair family from a prescribed pair is a separate lifting problem.
- [Two shared coordinates and three private coordinates](two-port-gluing/README.md). Each union-closed piece has at most two shared and three private points. Taking all compatible tuples, even around cycles, excludes regular strict Frankl counterexamples. If every point is fair, the resulting family is the power set of twin blocks. In a strict counterexample of minimum row count among those containing the empty row, every nontwin pair has a third coordinate with $E[s_i s_j s_k]\ge-E[s_k]>0$. This second conclusion requires neither regularity nor a graph decomposition.
- [Three shared coordinates and four private coordinates](three-port-gluing/README.md). For pieces with the same three shared coordinates and at most four private coordinates per piece, the full compatible product with all points fair has a uniform positive lower bound on the frequency of every pair. The arithmetic bound using Matveev applies on the nonzero-asymmetry branch. The diagonal descent for a non-Boolean parent uses union closure. The sharp private-bit calculation assumes all eight shared words and product fibres of private subcubes.
- [Obstructions to lifting two arms](lifting-obstructions/README.md). Keeping both arm supports and their rows one to one can obstruct lifting even near the extremal compression rate. At the boundary $R=1/3$, on the constructed supports and with $h=o(\hat a)$, the maximum lift multiplicity is at least $a^{1/3-o(1)}$. For a uniform union-closed table with three fair distinguished points, all eight words present and asymmetric counts under inversion, minimizing support first gives 5 points and 14 rows. Minimizing rows first gives 6 points and 12 rows. The private coordinates can be biased.
- [The cost of exact balance after projection](balanced-projections/README.md). Assuming the earlier reduction and failure of Q1, first fix any $g(a)\ge1$ with $g(a)=a^{o(1)}$. There is a sequence, depending on $g$, with $h\le a^{2/3+o(1)}$. Every exactly balanced equal-support-size projection on that sequence with mean fibre size at most $g(a)$ has at least $h^{1/4-o(1)}$ distinct 00 traces. A separate projection of the same family can have mean $1+o(1)$ and polylogarithmically many 00 traces. Existence of an exactly balanced projection within the budget remains open.
