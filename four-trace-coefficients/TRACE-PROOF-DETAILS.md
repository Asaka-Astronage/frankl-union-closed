# Trace proof details

## Correlation

For a bit vector $V$, its total correlation can be written as $\sum_i I(V_i;V_{<i})$. Take $h$ independent copies of $V$ and let $Y$ be their coordinatewise OR. Write $q_i=\Pr(V_i=0)$. By data processing, $I(Y_i;Y_{<i})$ is at most the mutual information of $Y_i$ with the past coordinates of all $h$ copies. Expand that mutual information by revealing the pasts of the copies one at a time.

For the term that reveals the past of copy $j$, additionally reveal the present bits of all other copies. These additional bits are conditionally independent of the past of copy $j$ given the earlier pasts. If any revealed present bit is $1$, the OR bit is constant. If all are $0$, the OR bit equals the present bit of copy $j$. After averaging over the already revealed pasts and present bits, this term is at most $q_i^{h-1}I(V_i;V_{<i})$. This gives

$$
\operatorname{TC}(Y)\le h(\max_i q_i)^{h-1}\operatorname{TC}(V).
$$

The sharper two-copy bound is developed in the [OR-channel note](OR-CHANNEL-BOUND.md).

## Size gap

For a normal form on $n$ points with $M$ rows, exact half-frequency gives total row size $nM/2$. The top row, all $n$ coatoms, and the distinguished three-set give $n^2+3$ incidences. The remaining $M-n-2$ rows each have size at least $N$.

$$
nM/2\ge n^2+3+(M-n-2)N.
$$

If $N\ge n/2$, the right side exceeds $nM/2$ by at least $n^2/2-n+3>0$. Thus $2N<n$. This elementary count is used in the [64-point reduction](64-POINT-REDUCTION.md).
