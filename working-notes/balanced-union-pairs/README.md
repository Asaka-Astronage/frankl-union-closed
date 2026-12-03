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
