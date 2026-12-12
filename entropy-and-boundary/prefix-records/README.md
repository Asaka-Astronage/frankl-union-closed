# Identical omission forecasts with different receiving terms

Fix a coordinate order on a finite union-closed family of $N$ binary rows containing the all-ones row. For a uniform row $X$, record at each coordinate its probability of being zero conditional on the preceding bits of $X$. Let $T$ consist of $N$ and the joint law of this vector of forecasts. For two independent rows $X,Y$, form the coordinate sums $C=X+Y$ and the union $U=X\lor Y$. The receiving term of interest, in nats, is

$$
R=\log N-\sum_i H(U_i\mid C_1,\ldots,C_{i-1}).
$$

**A six-row counterexample.** Encode four-bit rows as integers, reading the most significant bit first. The families $A=\{2,7,10,11,13,15\}$ and $B=\{2,7,9,11,14,15\}$ have equal $T$, yet $R(A)-R(B)=\log(729/256)/36$. A permutation of the coordinates cannot identify them. Only in $A$ does the unique singleton lie in the unique two-element row. The proof tables compare rational products before taking logarithms. This restricts summaries of the Yang–Zhang receiving term. The original entropy calculation uses the paired histories. [Exact proof](cross-count/PROOF.ja.md) · [Second derivation](energy/PROOF.ja.md) · [Original receiving-term calculation](../../pair-and-boundary/yang-zhang/README.md)

A smaller distinction arises even when a permutation identifies the families and only the reading order changes. For the recorded six-row example, $\exp(36(R(A)-R(B)))=531441/1048576$. Exhaustion through three coordinates found no collision of this kind, and on four coordinates six rows suffice. [Example](coordinate-order.ja.md) · [Direct check](coordinate-order.py)

## How often the records coincide

Each entry counts unordered pairs of distinct labelled families. The numerator counts pairs with equal records but different $R$. The denominator counts all pairs with equal records. $D'$ adds the sum of $ab/(a+b)$ over nonempty prefix cells and coordinates, where $a,b$ count ordered pairs giving the next union bit zero and one.

| Scope | Families | $T$ alone | $T$ and $D'$ |
|---|---:|---:|---:|
| Four coordinates, all sizes | 4,542 | 37 / 173 | 0 / 136 |
| Five coordinates, at most nine rows | 191,754 | 3,223 / 10,230 | 36 / 7,039 |
| Six coordinates, at most seven rows | 762,928 | 4,319 / 25,340 | 0 / 21,021 |
| Five coordinates, exactly ten rows | 133,135 | 3,050 / 6,019 | 58 / 3,027 |

In particular, the normalized statistic also fails in five coordinates. The stored witnesses include their exact ratios. The separate ten- and eleven-row comparison tests a rounded alternative that performed better on ten rows and worse on eleven. [Exact witnesses](next.json) · [Census data](counts.jsonl) · [Eleven-row comparison](held.json)

**Verification.** Grade B scope for the counterexamples and grade C for the census. Two independent Codex derivations found the same six-row pair. A third Codex context reviewed both and reproduced their tables. The later exact census and stored witnesses were rerun for publication. There is no Lean proof, separate ChatGPT referee report or journal review on record. The finite counts carry no priority claim.

From this directory, run `python3 coordinate-order.py` and `python3 verify.py` for the exact witness checks. Run `python3 verify.py --full` to regenerate the larger tables. Python 3.10 or later and its standard library suffice.
