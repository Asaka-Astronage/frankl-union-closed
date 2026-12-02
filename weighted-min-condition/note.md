# Monotone weights and the half-frequency threshold in union-closed families

**Abstract.** For an inclusion-monotone law on a finite union-closed family with ground set $X$, we construct a uniform union-closed family on $k$ copies of $X$ whose coordinate frequencies approximate those of the law with total squared error at most $|X|/(4k)$. This identifies Eriksson's Regime II constant with the ordinary Frankl constant. For weights satisfying the minimum condition, we compute $\Theta(4)=8/15$ and $\Theta(5)=16/31$ and give an eight-point example with maximum frequency $84/169$. An integer certificate shows that every admissible weight on seven points has a point of frequency at least one half. Thus eight is the smallest possible ground-set size for a violation. An entropy bound and a construction with disjoint blocks give $\Phi(R)=\Theta(1/\log\log R)$.

## 1. Monotone weights and finite witnesses

Let $\mathcal F$ be a finite union-closed family with nonempty union $X$. For a probability law $P$ on $\mathcal F$, write $p_x=P\{A:x\in A\}$ and $\delta(P)=\max_{x\in X}p_x$. Write $\delta(\mathcal F)$ for the value under the uniform law. Let $c_{\rm UC}$ be the infimum of $\delta(\mathcal F)$ over such families and $c_{\rm mon}$ the infimum of $\delta(P)$ when $P(A)\le P(B)$ for $A\subseteq B$ in $\mathcal F$. We first use Eriksson's convention $\varnothing\notin\mathcal F$. A nonnegative monotone weight of positive total mass gives such a law by normalization. Its positive support is an up-set containing $X$, so we may restrict to it.

**Theorem 1 (Simultaneous approximation).** Let $P$ be monotone on $\mathcal F$. For every integer $k\ge1$, there is a nonempty up-set $L\subseteq\mathcal F^k$ invariant under permutations of the $k$ factors. It is a union-closed family on $X\times[k]$. Under its uniform law each copy $(x,i)$ of $x$ has the same frequency $q_x$, and
$$
\sum_{x\in X}(q_x-p_x)^2
\le \frac1k\sum_{x\in X}p_x(1-p_x)\le\frac{|X|}{4k}.
$$

**Proof.** Identify $(A_1,\ldots,A_k)$ with $\bigcup_i(A_i\times\{i\})$, so that unions are taken coordinatewise. Set $z(a)=\prod_iP(A_i)$ and let $t_1<\cdots<t_s$ be its distinct positive values, with $t_0=0$. Each $L_j=\{a:z(a)\ge t_j\}$ is a symmetric up-set in the product order. It contains the top tuple and is union-closed. With $\lambda_j=(t_j-t_{j-1})|L_j|$, telescoping at each tuple gives
$$
P^{\otimes k}=\sum_j\lambda_j\,\operatorname{Unif}(L_j),
\qquad \sum_j\lambda_j=1.
$$
Put $Y_x=k^{-1}\sum_i\mathbf1_{\{x\in A_i\}}$. Its mean $q_{j,x}$ on $L_j$ is the frequency of each copy of $x$ there, by permutation symmetry. Under $P^{\otimes k}$ its mean is $p_x$ and its variance is $p_x(1-p_x)/k$. Consequently
$$
\sum_j\lambda_j\sum_x(q_{j,x}-p_x)^2
\le \mathbb E_{P^{\otimes k}}\sum_x(Y_x-p_x)^2
=\frac1k\sum_x p_x(1-p_x).
$$
The inequality is Jensen's inequality within each layer. At least one layer realizes the bound for the sum over all $x$. $\square$

**Corollary (Problem 1).** For every real $c$, all finite union-closed families with nonempty union have a point of frequency at least $c$ if and only if all such families with monotone weights do. In particular $c_{\rm mon}=c_{\rm UC}$.

**Proof.** If $\Delta=c-\delta(P)>0$, choose an integer $k>|X|/(4\Delta^2)$. Theorem 1 gives a uniform family $L$ with $\delta(L)\le\delta(P)+\sqrt{|X|/(4k)}<c$. This finite witness has $k|X|$ points and at most $|\mathcal F|^k$ members. One can find it by listing the product levels and minimizing the displayed squared error, using rational arithmetic for rational input. Constant weights give the converse. Taking the supremum of valid thresholds gives equality of the infima. $\square$

In Regime II the weight of a union must be at least the power mean of the two input weights. For positive inputs $u,v$ this mean is $((u^r+v^r)/2)^{1/r}$ for $-\infty<r<0$ and $\sqrt{uv}$ for $r=0$. It vanishes if $uv=0$. Eriksson's Theorem 4.1(2) [3] identifies these weights with those monotone on a union-closed positive support. Thus for every $-\infty<r\le0$ the infimum of $\delta$ is exactly $c_{\rm UC}$. Whether a monotone weight can have $\delta<1/2$ is equivalent to whether the ordinary Frankl conjecture fails.

Estereg's Theorem A gives the equivalence at $c=1/2$, and Theorem B gives equality of the constants under attainment [4]. The argument above also works when the empty set is allowed as a member and when the infimum is unattained. To compare the conventions, take a family $H$ of size $b$ containing both the empty set and a nonempty member. Deleting the unique empty member of $H^m$ preserves union-closure and multiplies every coordinate frequency by $b^m/(b^m-1)\to1$. Hence both conventions give the same ordinary infimum.

Fritz's Polymath11 comment gives the upper-level-set decomposition for monotone weights. The proof here applies it to the product law and selects a single level by the mean-square estimate. [Fritz's comment](https://gowers.wordpress.com/2016/02/13/func3-further-strengthenings-and-variants/#comment-154704)

The qualitative equality also follows in a few lines from Csiszár's 1984 conditional limit theorem [2]. On the positive support let $U$ be uniform and $f=\log P$. Condition $U^{\otimes k}$ on $k^{-1}\sum_i f(A_i)\ge\mathbb E_P f$. This is the uniform law on a symmetric up-set. Among laws $Q$ with $\mathbb E_Q f\ge\mathbb E_P f$, the unique minimizer of relative entropy to $U$ is $P$, since
$$
D(Q\Vert U)-D(P\Vert U)=D(Q\Vert P)+\mathbb E_Q f-\mathbb E_P f .
$$
For nonconstant $f$ the half-space contains laws satisfying the inequality strictly, and the conditional limit theorem gives convergence of the first-coordinate law to $P$. For constant $f$ this law already equals $P$. Permutation symmetry now gives convergence of all copy frequencies. Theorem 1 supplies the explicit error at each finite $k$.

## 2. The half-frequency threshold on small ground sets

Here $w:2^{[n]}\to[0,\infty)$ has $w(\varnothing)=0$ and $W=\sum_A w(A)>0$. It is *admissible* if $w(A\cup B)\ge\min\{w(A),w(B)\}$ for all $A,B$. Equivalently, each positive superlevel family is union-closed. Write $\delta(w)=\delta(w/W)$, $\Theta(n)=\inf_w\delta(w)$ over admissible weights, and $n^*=\min\{n:\Theta(n)<1/2\}$. Wang proved that this condition permits arbitrarily small maximum frequency when ground-set size is unrestricted. Eriksson obtained $4\le n^*\le15$ [3, §7]. [Wang's construction](https://arxiv.org/abs/2609.25101)

**Theorem 2 (Small ground sets).** The smallest ground-set size with $\Theta(n)<1/2$ is $n^*=8$. More precisely, $\Theta(4)=8/15$, $\Theta(5)=16/31$, $\Theta(7)\ge1/2$, and an admissible integer weight on eight points gives $\Theta(8)\le84/169$.

**Proof.** Uniform weight on all nonempty subsets gives the upper bound $q_n=2^{n-1}/(2^n-1)$ in every dimension. For the reverse inequalities at $n=4,5$, let $d_i(F)$ count members of $F$ containing $i$ and put
$$
M_i(F)=(2^n-1)d_i(F)-2^{n-1}|F|.
$$
The positive superlevel families of $w$ form a chain $F_j$, and $w=\sum_j h_j\mathbf1_{F_j}$, where $h_j>0$ are successive weight increments. The integer covers in the appendix give, for each chain, a common $y\in\mathbb Z_{\ge0}^n\setminus\{0\}$ satisfying $y\cdot M(F_j)\ge0$ for every layer. Multiplying by $h_j$ and summing gives $\sum_i y_i(p_i(w)-q_n)\ge0$, where $p_i(w)=W^{-1}\sum_{A\ni i}w(A)$. Hence some $p_i(w)\ge q_n$.

For the example, write $24$ for $\{2,4\}$ and similarly for other strings. Let $F_j$ consist of all unions of nonempty selections from $D_j$, where
$$
\begin{aligned}
D_4&=\{123\},                 &D_3&=D_4\cup\{6,7,8\},\\
D_2&=D_3\cup\{4,5,24,15\},   &D_1&=D_2\cup\{3\}.
\end{aligned}
$$
The resulting families are nested. The table gives the count for each single point in the indicated group, and $h_j$ is the coefficient of $\mathbf1_{F_j}$.

| $j$ | $h_j$ | $\lvert F_j\rvert$ | $1,2$ | $3$ | $4,5$ | $6,7,8$ |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 167 | 72 | 96 | 104 | 84 |
| 2 | 1 | 103 | 56 | 32 | 64 | 52 |
| 3 | 4 | 15 | 8 | 8 | 0 | 8 |
| 4 | 8 | 1 | 1 | 1 | 0 | 0 |

Thus $w=\sum_j h_j\mathbf1_{F_j}$ is admissible. Its positive values are $1,2,6,14$, its total weight is $338$, and the weight through each point is $168$. Its maximum frequency is $168/338=84/169<1/2$. Adding unused points preserves all old frequencies, so $\Theta(n)$ is nonincreasing. The five-point bound and the eight-point example already give $n^*\in\{6,7,8\}$.

It remains to exclude seven points. Let $A$ have maximum weight, so every positive layer contains $A$. If $|A|\le2$, the map $S\mapsto S\cup A$ injects the members of any layer disjoint from $A$ into those containing $A$. For a singleton this gives frequency at least $1/2$. For a pair the two frequencies sum to at least one. These inequalities persist under mixing the layers.

If $[7]$ is the unique maximizer, reduce its weight to the largest weight of a proper set. When this is zero the original law has $\delta=1$. Otherwise the new weight remains admissible, since the union of two proper sets needs at most their smaller weight. Removing the same mass from every coordinate numerator and from the denominator can only decrease each frequency. Thus any strict violation gives one with a maximizing $A$ of size $3,4,5$ or $6$, the smaller sizes having been excluded. For each of these four cases the seven-point certificate in the appendix gives a common dual for all layers of every possible chain at threshold $1/2$. The layer sum used above yields $\Theta(7)\ge1/2$. Padding by unused points now proves $n^*=8$. $\square$

## 3. Bounds in terms of the dynamic range

Set $R(w)=\max_{w(A)>0}w(A)/\min_{w(A)>0}w(A)$ and $\Phi(R)=\inf_{R(w)\le R}\delta(w)$ over admissible weights on arbitrary finite ground sets. Unsubscripted logarithms are natural.

**Proposition 3 (Problem 2).** For some absolute constants $a_0,b_0>0$ and all sufficiently large $R$,
$$
\frac{a_0}{\log\log R}\le\Phi(R)\le
\frac{b_0}{\log\log R}.
$$

**Lower bound.** Write $c=c_{\rm UC}>0$, $P=w/W$, $\delta=\delta(w)$, $a=-\log\max P$ and $z(A)=\log(w_{\max}/w(A))$ on the positive support. Then $-\log P(A)=a+z(A)$. The event $z<35$ has mass $p_0>0$ and restricts $w$ to an admissible weight of range at most $e^{35}$. Its conditional frequencies are at most $\delta/p_0$. Eriksson's level bound $\delta(w)\ge c/(1+\log R(w))$ [3, Theorem 2.2(3)] gives $p_0\le36\delta/c$.

Consider a band $u\le z<6u/5$, $u\ge35$, of mass $p\ge8\delta$, and let $S,T$ be independent samples from its conditional law $Q$. Then $\delta(Q)\le1/8$ and $H(Q)\ge a+u+\log p$. Admissibility places $S\cup T$ in $z<6u/5$, a family of at most $e^{a+6u/5}$ members by the lower bound on their original masses. The entropy inequality of Chase and Lovett [1, Claim 4.1] gives
$$
\tfrac78\varphi(a+u+\log p)\le H(S\cup T)\le a+6u/5,
\qquad \varphi=(1+\sqrt5)/2,
$$
since $H(S\cup T)\ge\varphi(1-\delta(Q))H(Q)$. As $7\varphi/8>7/5$ and $a\ge0$, this yields $p\le e^{-u/7}$. Thus every band has mass at most $8\delta+e^{-u/7}$. Use $u_j=35(6/5)^j$ and let $J$ count the integers $j\ge0$ with $u_j\le\log R$. Since $u_j\ge35+7j$, summing the masses gives
$$
\delta\ge\frac{1-e^{-5}/(1-e^{-1})}{36/c+8J}.
$$
Here $J=O(\log\log R)$ as $R\to\infty$.

**Upper bound.** We construct $L$ weight levels of equal total mass. Use a point $t_i$ for each $1\le i\le L$ and disjoint blocks $B_{ik}$ for $i<k$. Set $D_1=0$, and recursively take
$$
|B_{ik}|=m_{ik}=D_i+k-i,\qquad D_k=\sum_{i<k}m_{ik}.
$$
For each nonempty $I\subseteq[L]$, include all sets with tag points precisely $\{t_i:i\in I\}$. In block $B_{ik}$ require the full block if $i\in I$, allow any subset if $i\notin I$ and $k\in I$, and require the empty set otherwise. Unions of sets with index sets $I,I'$ have index set $I\cup I'$ and obey its block rules. Thus the support is union-closed.

Let $C(I)$ count the choices with tags $I$ and $N_j$ count those with $\max I=j$. The free blocks give
$$
C(I)=2^{\sum_{k\in I}D_k-\sum_{i<k,\,i,k\in I}m_{ik}} .
$$
For $\max I=j$ and $i<j$ absent from $I$, adjoining $i$ changes this count by a factor at most $2^{D_i-m_{ij}}=2^{-(j-i)}$. In particular $2^{D_j}\le N_j\le 2^{D_j+j-1}$ by comparison with $I=\{j\}$. The recursion gives $D_{j+1}=2D_j+j$, hence $D_j=2^j-j-1$. It follows that $N_{j+1}>N_j$ and $N_1=1$. Give each set in class $j$ weight $1/(LN_j)$ and all other sets weight zero. The class index of a union is the larger input index, so the weight is admissible and $R(w)=N_L\le 2^{2^L}$.

Under the uniform law on class $j$, put $p_{ij}=\Pr(i\in I)$. Pairing tag patterns that differ at $i$ gives $p_{ij}\le2^{-(j-i)}$ for $i<j$. Also $p_{ii}=1$ and $p_{ij}=0$ for $i>j$, so $\sum_jp_{ij}\le2$. This bounds the total frequency of tag $t_i$ by $2/L$. A point in $B_{ik}$ occurs with probability at most $p_{ij}+p_{kj}/2$ in class $j$, since it lies in half the subsets of a free block. Thus $\delta(w)\le3/L$. Taking $L=\lfloor\log_2\log_2 R\rfloor$ gives $R(w)\le R$ and proves the upper bound. $\square$

## Appendix. Exact verification

**Coverage of the integer certificates.** For $n=4,5$, enumerate the nonempty union-closed families $F$ of nonempty subsets of $[n]$. A chain whose every layer satisfies $\sum_i M_i(F)\ge0$ has the all-ones dual vector. Every other chain has an exceptional layer. Move that layer and the entire chain by the same point permutation to make the exceptional layer an orbit representative $P$. At its root retain all families comparable with $P$ under inclusion. An internal node compares the weights of two subsets $a,b$. On the branch $w(a)\ge w(b)$ retain families satisfying $b\in F\Rightarrow a\in F$. Interchange $a,b$ for the other branch. Every chain survives on at least one branch, including at ties. At a leaf, check that its vector $y$ has nonnegative integer entries, has positive sum, and satisfies $y\cdot M(F)\ge0$ for every remaining family. These checks cover chains of every length.

| $n$ | Families | Exceptional | Orbits | Leaves checked |
|---:|---:|---:|---:|---:|
| 4 | 2,479 | 198 | 17 | 57 |
| 5 | 1,385,551 | 11,220 | 173 | 16,338 |

The search used floating-point linear programming to propose duals. The exact replay uses only integers. Independently of the original descending-subset enumeration, split each family at its last point into a lower section $D$ and an upper section $U$ with the point deleted. Both sections must be union-closed, and $d\cup u\in U$ for every $d\in D,u\in U$. These conditions are sufficient by considering the three types of pair. Allow either section to be empty and allow the empty member only in $U$. This enumerates every family exactly once. Omit the empty family from the final list. Check the exceptional orbits against this list, propagate both branches, and evaluate every leaf inequality.

Alternatively, enumerate chains of length at most $n$ and minimize the largest marginal over convex combinations of layer marginals by rational linear programming. Every such mixture is admissible. At an optimal vertex, $s$ positive mixing coefficients and the objective bound require $s+1$ independent equalities. One normalization and at most $n$ active coordinate constraints give $s\le n$.

From the [certificates directory](certificates/), run `python3 verify.py` with Python 3.10+ and NumPy 2+. This checks both covers and reconstructs each eight-point layer by testing whether the generators contained in a set cover it. It verifies the table, the eight coordinate sums, and all $32{,}896$ unordered pairs, including the diagonal and zero-weight sets.

**The seven-point cover.** For each $j=1,\ldots,6$, choose a maximum-weight $j$-set $R_j$, taking $R_{|A|}=A$ for the global maximizer in the proof of Theorem 2. Any layer containing a $j$-set contains $R_j$. A tuple $(R_1,\ldots,R_6)$ is determined up to permutation by the multiset of its seven columns of membership bits. Within each class of identical columns, label points in order of decreasing singleton weight. This gives additional valid membership implications without changing the tuple.

For a permutation $\pi$ with cycle lengths $\ell_1,\ldots,\ell_h$, let $f_j(\pi)$ be the coefficient of $z^j$ in $\prod_{b=1}^{h}(1+z^{\ell_b})$. This counts fixed $j$-sets. Burnside's lemma gives
$$
\frac{1}{7!}\sum_{\pi\in S_7}\prod_{j=1}^6 f_j(\pi)
=\frac{43{,}016{,}400}{5{,}040}=8{,}535
$$
tuple orbits. The root audit validates the sizes of the representatives, checks their membership columns for duplicate orbits at each maximum rank, and counts all $4\cdot8{,}535=34{,}140$ roots for $|A|=3,4,5,6$.

At a leaf use $c_y(S)=2\sum_{i\in S}y_i-\sum_i y_i$ for a nonnegative, nonzero integer vector $y$. The verifier tests $\sum_{S\in F}c_y(S)\ge0$ for all union-closed layers $F$ containing $A$ and obeying the root and comparison implications. It maintains a mandatory family $B$, closed under unions and implications, and a list of forbidden sets. For each possible optional set of negative cost, pay part of its deficit from positive-cost sets outside $B$ forced by its inclusion. Spend each positive set's cost at most once across all such payments. Then the cost of $B$ minus the total unpaid deficit is a lower bound for every completion. If needed, branch on including or excluding a set with unpaid deficit. The replay checks $161{,}949$ leaves in $289{,}758$ nodes, using integer arithmetic throughout.

From the [seven-point certificate directory](certificates/n7/), use a C++17 compiler supporting unsigned 128-bit integers.

```sh
clang++ -O3 -std=c++17 verify7.cpp -o verify7
python3 check_rank_certificate.py cover7.gz ./verify7
```

The driver audits the roots before replay. An independent implementation regenerated all tuple orbits, and a separate minimum-cut checker with branching on missing unions replayed all $161{,}949$ leaves. A separate six-point certificate at threshold $1/2$ has $71{,}599$ leaves, all checked by both methods.

**Formalization.** The Lean 4 development covers both empty-set conventions. In the `FranklMon` namespace, `single_layer` proves Theorem 1, `unweighted_iff_weighted` proves its corollary, and `infimum_eq` identifies the infima. The sources contain no `sorry`. For each audited theorem, `#print axioms` lists only `propext`, `Classical.choice`, and `Quot.sound`. The finite-ground-set results have no Lean formalization. The dynamic-range bounds are paper proofs. [Lean project](../monotone-weights/README.md) · [Exact replay commands](README.md)

## References

[1] Z. Chase and S. Lovett, *Approximate union closed conjecture*, arXiv:2211.11689 (2022), Claim 4.1.

[2] I. Csiszár, *Sanov property, generalized I-projection and a conditional limit theorem*, Ann. Probab. **12** (1984), 768–793.

[3] L. Eriksson, *Sharp thresholds for weighted union-closed set systems: The exact L-level scaling law, dynamic-range barriers, and power-mean phase transition*, version 1, 29 November 2026. AIRR paper ARR-2026-21G0J109ZB9CASZE.

[4] Estereg (direction) and AI systems, *Frankl's union-closed sets conjecture is equivalent to its monotone-weighted form*, preprint, revised 28 November 2026, Estereg/math-results, commit 59827708, Theorems A and B and Remark 5.1(3).
