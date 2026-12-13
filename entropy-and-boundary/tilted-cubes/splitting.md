# Splitting the weighted entropy sum

[Note 56](../../generator-restrictions/resampling-and-generators/afternoon/56.md) asks whether, for a uniform random member of a finite union-closed family $F$, the quantity

$$
E(F;\pi)=\sum_i(2p_i(F)-1)y_i(F;\pi)
$$

is nonnegative when $\pi$ reads coordinates in decreasing order of their one-probabilities $p_i$. Here $y_i$ is the conditional entropy of bit $i$ given the earlier bits, in bits. We write $E(F)$ for the value in decreasing order. An adjacent interchange changes the sum by twice the marginal difference times the conditional mutual information, with the larger marginal first giving the larger value. This proves optimality and removes tie dependence for $E$. General positivity remains open.

## The limit of a tilt

For a nonempty upper set $U$ inside $A$, give each row in $U$ weight $t$ and every other row weight one. Define the marginal $p_i(t)$ and the two conditional costs as in [the cube draft](cube.md), using this new $A$. For any fixed order the weighted law converges to the uniform law on $U$. Entropy is continuous, and every prefix seen under the uniform law on $U$ has positive limiting probability. The cross-entropies therefore converge to the corresponding entropies on $U$. Consequently the left side of Theorem A converges to $E(U;\pi)$. With decreasing $p_i(t)$ order the limit is $E(U)$, since there are finitely many orders and each eventual order respects the limiting strict inequalities.

A general extension of A to union-closed ambient families in decreasing tilted order would imply Note 56. To see the issue of properness, embed any union-closed family $F$ as $U=F\times\{1\}$ and adjoin the all-zero row to obtain $A$. The new coordinate is constant in the limiting law.

## Correction on linear extensions

An arbitrary order can fail for the family of ideals of a poset. Use the three-element poset with elements 0 and 1 below 2, the upper set consisting of the top ideal alone, $t=1$, and order $(2,0,1)$. The first bit has marginal $1/5$ and determines the remaining bits on the upper set. The gap is $\log_2(5)/5-4/5<0$.

The reported five-element example used the fence $0<1>2<3>4$, all 13 ideals, and the eight ideals containing 0. At $t=50$ the gap for $(0,1,2,3,4)$ is about $-0.085607$. **That order violates $2<1$ and $4<3$.** The claim that this example refutes the linear-extension version is withdrawn. With all 39 nonempty proper upper sets, all 16 valid linear extensions and $t\in\{1,1.5,2,4,10,50\}$, the minimum is about $+0.018956$. The general question remains open. [Independent count](checks/witnesses.py) · [Corrected order search](experiments/test_28d_jp_linext.py)

## The quadratic identity

Read a nonconstant bit $b$ first. Delete it to form the lower and upper slices $A,B$ of sizes $N_0,N_1$. Write $N=N_0+N_1$, $p=N_1/N$. On the remaining coordinates define

$$
Q(A,B;\pi)=\sum_i[p_i(A)y_i(B;\pi)-(1-p_i(B))y_i(A;\pi)].
$$

For the **same** order $\pi$ on both slices the chain rule gives

$$
\begin{aligned}
N^2E(F;(b,\pi))={}&N_0^2E(A;\pi)+N_1^2E(B;\pi)+2N_0N_1Q(A,B;\pi)\\
&+N^2[-p^2\log_2 p+(1-p)^2\log_2(1-p)].
\end{aligned}
$$

Indeed both tail marginals and tail conditional entropies after $b$ are mixtures with weights $1-p,p$. Expanding their products gives cross terms $N_0N_1(2Q+\log_2 N_0-\log_2 N_1)$. The first coordinate contributes $N^2(2p-1)h_2(p)$, giving the displayed formula. This derivation works for every finite family. Optimizing each slice separately changes the right side.

On the diagonal $Q(A,A;\pi)=E(A;\pi)$. For $A$ the full $m$-cube and $B$ an upset, $Q=\tfrac12\log_2|B|-\mathbb E_B[m-|X|]\ge0$. Each missing bit gives one internal upward edge. The standard edge bound is $s\log_2(s)/2$ for $s$ vertices, by induction on dimension, since at most the smaller slice size crosses between slices and $h_2(x)\ge2\min(x,1-x)$.

Suppose now $F$ is union-closed, $|B|=2$, and $\pi$ is decreasing in $p_i(B)$. The rows of $B$ form a chain $T_0\subsetneq T_1$. Since $A\vee B\subseteq B$, every row of $A$ is contained in $T_1$ and has either all or none of $T_1\setminus T_0$. Read $T_0$ first, then the first differing bit $k$. Only that bit contributes, giving $p_k(A)-H_A(X_k\mid X_{T_0})/2$. Each two-row fibre contributes $1/N_0$ to both terms. The singleton fibres contribute a nonnegative amount.

The general question for two union-closed families in decreasing $B$ order is open. The [14-point example](../../generator-restrictions/resampling-and-generators/afternoon/correction-62/README.md) allows a second family lacking union closure. Dropping closure of $A$ instead also fails. Take $A=\{0,1,2,4\}$ as three-bit masks and $B$ the full cube. Then $Q=3/4-\log_2(4)/2=-1/4$ in every order.

Ordering by the lower slice or by the unsplit family can fail even when both slices are union-closed. In seven-bit masks take

$$
A=\{2,7,16,18,23,26,31,72,74,79,88,90,95,104,106,109,111,120,122,125,127\},\quad B=\{122,127\}.
$$

Both orders with index tie-breaking are $(3,1,6,4,0,2,5)$ and give $Q\approx-0.03594702$. The decreasing upper-slice order gives zero. These counts use the [same witness checker](checks/witnesses.py). The larger [order search](experiments/attack_Q_bilinear_hostile.cpp) also tests sorting by the sum of the two marginal vectors.

## Failed linear and weighted variants

Use integer masks with coordinate zero at the least significant bit. Recompute decreasing order separately on each family. The proposed linear gap $E(F)-(1-p)E(A)-pE(B)$ can be negative even at a most frequent pivot.

| Rows of $F$ | Pivot | Gap in bits |
|---|---:|---:|
| 0, 1, 6, 7, 11, 14, 15 | 1 | −0.05357791 |
| 0, 1, 2, 3, 4, 5, 6, 7, 9, 11, 13, 14, 15 | 3 | −0.09383034 |

For a second test let $H$ be union-closed, $W=\{h\vee z:h\in H,z\in Z\}$, and take the decreasing order on $H$, breaking ties by smaller index. Put $S=\sum_i p_i(H)y_i(H)$ and $C=\sum_i(1-p_i(W))y_i(H)$. Both candidate upper bounds on $C$ fail.

| $H$ | Seeds $Z$ | $\tfrac12\log_2\lvert W\rvert-C$ | $S\log_2\lvert W\rvert/\log_2\lvert H\rvert-C$ |
|---|---|---:|---:|
| zero and 32 through 63 | 16, 17, 24, 18 | −0.06003599 | −0.04413752 |
| 0, 1, 3 and all 7-bit masks ending in 111 | 20, 18, 16 | −0.13087336 | −0.05764418 |

The [witness checker](checks/witnesses.py) constructs these families and checks closure. It bounds each integer logarithm to within $10^{-14}$ by rational arithmetic. Each entropy increment uses two prefix entropies, so its error is at most $4\cdot10^{-14}$. There are at most seven terms per sum. For the ratio, $\log_2|H|>4$, $S\le7$, and $\log_2|W|\le7$, giving total error below $10^{-11}$ for either gap. For the fence the error is at most $2\cdot 5\cdot10^{-14}$ since the costs are differences of two lower approximations and each of the two expectations has coefficient at most one per bit.
