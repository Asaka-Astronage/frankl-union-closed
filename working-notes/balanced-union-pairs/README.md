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
