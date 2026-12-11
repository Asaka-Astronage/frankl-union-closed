# Frequency bounds conditional on pair avoidance

Research note. A separate Claude review checked the scope of these results. No formal A/B/C grade, Lean formalization or separate ChatGPT web review is recorded for these claims. The reviewed implication at u = 0.3852 requires the stated size or fibre assumption. It gives no unconditional improvement in the frequency constant for all sizes.

**Plain P2 gives a frequency bound from either family size or joint-fibre size.** A union-closed family with a pair avoided by at most one quarter of its rows has $p_{\max}>0.3852$ if $N\le 2^{179}$, or if at most 60 rows contain both points. If exactly one row contains both, then $p_{\max}\ge1/2$, for every $N$. The entropy proof uses independent samples from the whole family and retains their two-point trace. The selected cross-union containment by itself admits arbitrarily large entropy loss at a global frequency arbitrarily close to $3/8$.

| Bridge | Verdict at the stated target |
|---|---|
| 1. P2 and entropy | A finite-size bound, a small-joint-fibre bound, and a bound for sufficiently many independent witness pairs. The argument for a single unrestricted witness runs out of information as $N$ grows. |
| 2. Integer S1 and edges | A valid four-fibre edge bound works at every density. With P2 and Integer S1 it gives $p_{\max}>0.3852$, for example at $n=500,N=2^{385}$. Removing twins alone still leaves counterexamples to L4. |
| 3. All visible partitions | All rowwise charges can hold simultaneously in a uniform, capped realization of arbitrary rational visible data. A second realization has union-closed support and unequal row weights. These statements identify what the charges alone can distinguish. |
| 4. Unrestricted implication | No all-size improvement from these seeds alone was established. No counterexample to Frankl or to the unrestricted conditional implication was found. |

Throughout, the ground set is the union of the members, at least one member is nonempty, and rows carry uniform mass unless weights are expressly specified. The empty set counts exactly when present. Logs and entropies are in bits. P2 is used as a hypothesis on a **witness**. Its universal existence in the study 1 range of hypotheses remains a separate question. The registry's $0.3850905$ is a certified lower bound. Its value differs from the upper-model parameter $0.385111787481$. study 1 report · Registry · Certified result

## 1. What a small joint fibre forces
Write $q,b,c,z$ for the probabilities of $00,10,01,11$ on $x,y$, respectively. Thus $p_x=b+z, p_y=c+z$. Under plain P2 and $p_{\max}\le u$,
$$
  1-2u\le q\le1/4,\qquad b,c\ge3/4-u,\qquad
  1/N\le z=q+p_x+p_y-1\le2u-3/4.
$$
The ground set itself is a row. In particular $p_{\max}\ge3/8+1/(2N)$. For $p_x\ge p_y$, weighted P2 gives
$$
 z\le \tfrac12 p_x+\tfrac32p_y-\tfrac34.
$$
The larger coefficient goes on the **less frequent** point. At $u=0.3851$, $z\le0.0202$ and both exclusive fibres have mass at least $0.3649$. The smaller visible marginal need not reach $3/8$ by the weighted algebra alone. Its lower bound is $(3/4+z-u/2)/(3/2)$.

### The selected cross-union experiment

For independent $A\sim U_{\mathcal F_x}, B\sim U_{\mathcal F_y}$, closure gives $H(A\cup B)\le\log(zN)$. At the symmetric boundary $p_x=p_y=0.3851, z=0.0202$, the resulting loss relative to either input is at least $\log(3851/202)=4.252805925\ldots$ bits. For a third point $h$, the two input rates are $p_{hx}/p_x$ and $p_{hy}/p_y$. Their joint budget is $p_{hx}+p_{hy}\le p_h+z$. Even after removing the marked coordinates, either conditional rate can reach one. The i.i.d. entropy theorem requires a common input law and a bound on its coordinate rates. [Gilmer](https://arxiv.org/abs/2211.09055) · [Sawin, Theorem 2 and Lemma 3](https://arxiv.org/pdf/2211.11504)

**An actual union-closed example.** Take disjoint hidden $k$-sets $D,E$. The $10$ rows are $x\cup D\cup S$ for all $S\subseteq E$, using $x$ as shorthand for its singleton. The $01$ rows are $y\cup E\cup S$ for all $S\subseteq D$. Use the entire universe as the only $11$ row. The $00$ rows form a binary-order final segment of $2^D$ of size $\lfloor(2^{k+1}+1)/3\rfloor$. This segment is an upset. Each within-slice and between-slice union belongs to the specified family. Every selected cross union is the top, even when an input was itself the top.

At $k=5$ the trace counts are $(21,32,32,1)$. The witness satisfies weighted P2, both visible frequencies are $33/86<0.3851$, and the cross union has entropy zero while each input has entropy $\log33$. Within the $x$-law the hidden rates on $D,E$ are $1,17/33$, respectively, and the $y$-law interchanges them. The global maximum is $65/86$. At $k=6$ the counts are $(43,64,64,1)$, with exact quarter avoidance. Increasing $k$ makes the loss unbounded. Section 4 gives a separate uniform example that also meets the global cap and preserves the selected cross containment. [Computed marginals, support sizes and entropies](search.json)

### A positive entropy theorem from the whole-family union

Let $P=(q,b,c,z)$. For two independent uniform **whole-family** rows let $R$ be their union trace law. Then
$$
 R=(q^2,\ b^2+2qb,\ c^2+2qc,\ 2z-z^2+2bc).
$$
At the symmetric boundary the $11$ trace jumps from $0.0202$ to **$0.30629598$**. This costs entropy because every output must fit in its actual trace fibre. The exact cost from comparing trace cross entropy with trace input entropy is $1.092176926\ldots$ bits at that boundary.

Under $p_{\max}\le u$ with $u\ge(3-\sqrt5)/2$, put $g=\frac{1+\sqrt5}{2}(1-u)$. For **any** visible block with input and union trace laws $P,R$, Sawin's scalar lemma and closure give
$$
 (1-g)(\log N-H(P))\ \ge\ \Delta(P,R),
 \qquad \Delta(P,R)=\sum_t(R_t-P_t)\log(1/P_t).                 \tag{1}
$$
Only realized traces enter the sum. To prove it, order the visible coordinates first. Keep the exact entropy $H(R)$ of the union on that block. For each later coordinate, conditioning on both full input prefixes can only decrease its union-bit entropy compared with conditioning on the union prefix. The two conditional presence rates are i.i.d. over those prefixes and their mean is at most $u$. Sawin's Lemma 3 bounds the expected union-bit entropy below by $g$ times the expected input-bit entropy. Summing gives $H(A\cup B)\ge H(R)+g(\log N-H(P))$. On trace $t$ there are only $NP_t$ possible outputs, giving $H(A\cup B)\le H(R)+\sum_tR_t\log(NP_t)$. Cancellation proves (1). The argument allows arbitrary dependence between the visible block and all remaining coordinates. [Sawin, scalar lemma and chain rule](https://arxiv.org/pdf/2211.11504)

For $u\in\{0.3851,0.3852,0.39\}$, the first three trace cells all lose mass under union. Indeed $q<1$ and $b+2q,c+2q\le u+1/2<1$. Each has input mass at least $1-2u$, and the total transferred to $11$ is $z(1-z)+2bc\ge2(3/4-u)^2$. Also $\max_t P_t\le u$. Thus any family under that cap with a P2 witness must satisfy
$$
 \log N\ \ge\ \log(1/u)+
 \frac{2(3/4-u)^2\log((1-2u)/(2u-3/4))}{1-g}.                \tag{2}
$$

| Assumed cap $u$ | RHS of (2), approximate | Proved consequence of plain P2 |
|---|---:|---|
| 0.3851 | 185.600709 | $N\le2^{185}\implies p_{\max}>0.3851$ |
| 0.3852 | 179.019130 | $N\le2^{179}\implies p_{\max}>0.3852$ |
| 0.3900 | 58.674178 | $N\le2^{58}\implies p_{\max}>0.39$ |

The integer cutoffs use rational inequalities checked by exponentiating the logarithm comparisons. For example, at $u=0.3852$, $\log(1/u)\ge1.3763$ and $\log((1-2u)/(2u-3/4))\ge3.4924$. A rational lower bound on the golden ratio gives an upper bound on $1-g$. [Exact comparisons](verify.py) · [Values](checks.json)

**Multiple witnesses.** If $k$ disjoint P2 pairs have mutually independent traces in the input, their block entropies and the quantities $\Delta$ add. The union traces are also independent across blocks. Applying (1) to the combined block multiplies the entire RHS of (2) by $k$. In particular $\log N\le179k$ suffices for $p_{\max}>0.3852$. Arbitrary distinct witness pairs need not have independent traces. For a single pair the left side of (1) has a positive coefficient on $\log N$. A constant-bit transfer alone therefore stops giving a contradiction for large $N$.

### Two structural ways to exceed the target

**Bounded collision multiplicity.** Suppose some $01$ row $B$ gives fibres of size at most $d$ for the map $A\mapsto A\cup B$ on the $10$ rows, or the reversed statement holds. Then $b\le dz$, hence $z\ge p_x/(d+1)$. Since $3/4\le p_x+p_y-z$,
$$
 p_{\max}\ge \frac{3(d+1)}{4(2d+1)}.
$$
If at most four bits of $B$ vary across the opposite exclusive slice, its preimages have at most $2^4$ possibilities. This gives $p_{\max}\ge17/44=0.38636\ldots$. At cap $0.3851$, every fixing row in either exclusive slice must allow a collision of multiplicity at least $\lceil0.3649/0.0202\rceil=19$.

**Few joint rows.** Write $J=|\mathcal F_{xy}|$, $K=\bigcap_{C\in\mathcal F_{xy}} C$, and $L=bN$. Under cap $u=0.3852$, any coordinate varying on the $10$ slice that belongs to $K$ occurs in every $01$ and $11$ row. Otherwise a $10$ row and a $01$ row both missing it would union to a joint row missing it. Its conditional rate on $10$ is therefore at most
$$
 (u-p_y)/b\le (2u-3/4)/(3/4-u)<1/16 .
$$
Delete constant bits when taking the $K$-projection. The number of distinct traces **outside** $K$ of $10$ rows is at most $2^{J-1}$. For a $10$ row $A$, record which $11$ rows contain it. The top is always recorded. For each $11$ row $C$, the least recorded row above $C$ is exactly $A\cup C$. These unions recover $A$ on every coordinate omitted by some $C$, hence on $K^c$.

For uniform $A$ on $10$, this gives $H(A\cap K)\ge\log L-(J-1)$. Two independent such rows still union inside $10$. Their union on $K$ thus has entropy at most $\log L$. Sawin's small-marginal coefficient at $1/16$ is $h(31/256)/h(1/16)>3/2$, where $h$ is binary entropy. Writing $g_{\rm small}=h(31/256)/h(1/16)$ gives $J-1\ge(1-1/g_{\rm small})\log L$. By (2), $N>2^{179}$ and $L>N/4$, so $J-1>59$. **Plain P2 and $J\le60$ imply $p_{\max}>0.3852$ at every family size.** This uses closure inside $10$, in addition to mixed unions and unions with joint rows. [Integer check of the entropy coefficient and small profile tests](verify.py)

**A unique joint row gives Frankl.** If $J=1$, that row is the top. If either exclusive slice has at most one row, the other marked point has frequency at least $3/4-1/N\ge1/2$ for $N\ge4$. For $N\le3$, an active point in a nonempty nontop row occurs also in the top, and the case with only one nonempty row is immediate. Otherwise each exclusive slice has at least two rows. Delete its constant coordinates. The remaining uniform family is union-closed, retains its cardinality, and has a varying point of frequency at least $1/3$ by the known golden-ratio bound. A point so chosen in the $10$ slice lies in every $01$ row and in the top. Its global frequency is at least $c+z+b/3$. Interchanging the slices gives a point of frequency at least $b+z+c/3$. The larger is at least $2(b+c)/3+z\ge1/2+z/3$. This proves the half bound, including the small-slice cases. [One-point bound used on the exclusive slice](https://arxiv.org/abs/2211.11504)


## 2. A sparse edge bound that can be combined with Integer S1
Let $E$ count internal edges once, $m=\sum_i p_i$, $\bar u=E/N$, and $B(N)=(\lfloor\log N\rfloor+2)N-2^{\lfloor\log N\rfloor+1}$. Integer S1 is the hypothesis $Nm+E\ge B(N)$. Karpas's Theorem 1.2 proves Frankl at density at least $1/2$. Theorem 1.3 bounds the outside upper shadow by $2^{n-1}$, and Theorem 1.4 extends the half-frequency conclusion to density $1/2-c$ for an absolute $c>0$. [Karpas](https://arxiv.org/pdf/1708.01434)

**A twin-free counterexample to sparse L4.** The full chain on four points has masks $0,1,3,7,15$. Its distinct columns have degrees $4,3,2,1$. Here $N=5,E=4,Nm=10$ and $Nm+E=14\ge B(5)=12$. With $\tau_i=1-2p_i$, L4 requires $2\log N\ge n+2E/N-\sum_i\tau_i^2$. It would give $2\log5\ge24/5$, contradicted by $5^5=3125<4096=2^{12}$. This supplements the two-row twin example $\{\varnothing,U\}$, where the same inequality fails for $n\ge3$. Original L4 and identity · Registry audit

**Four-fibre edge inequality.** Put $n_t=NP_t$ and $I(s)=\sum_{a=0}^{s-1}\operatorname{popcount}(a)$. Then at every density, for every pair in every cube subset,
$$
 E\le \sum_{t\in\{0,1\}^2} I(n_t)
       + \sum_{\{t,t'\}\in E(Q_2)}\min(n_t,n_{t'}).                \tag{3}
$$
The cube edge-isoperimetric theorem bounds horizontal edges inside each trace by $I(n_t)$, the number in a binary initial segment. Edges between neighboring trace slices form a matching. In fact taking the same binary initial segments in all four slices simultaneously attains (3) for every admissible list of slice sizes among arbitrary families. Twins are allowed. One can also pass to the twin quotient of a union-closed family and apply the theorem with the quotient's own $n,E$ and S1 hypothesis. [Full cube edge-isoperimetry](https://www.sciencedirect.com/science/article/pii/S0097316518301651)

Even without pair data, Integer S1 and $E\le I(N)$ give $p_{\max}\ge(B(N)-I(N))/(nN)$. With pair data, use the smaller of $I(N)$ and (3) in this expression. For a transparent sufficient condition under P2 and cap $u$, use $2I(s)\le s\log s$. The sum of the four matching bounds per row is at most $2q+2z$, giving
$$
 \frac{2E}{N}\le \log N-H(P)+4(q+z)
 \le \log N-D(u),\qquad
 D(u)=\log(1/u)-4(1/4+2u-3/4).                                  \tag{4}
$$
Consequently
$$
 2nu\ \ge\ 2m\ \ge\ 2B(N)/N-\log N+D(u).                        \tag{5}
$$
At $u=0.3852$, $D(u)\ge0.2947$. For $n=500,N=2^{385}$ the right side is at least $385.2947$, against $385.2$ on the left. This proves a strict improvement in a class of density $2^{-115}$, beyond the size range of (2).

**The integer correction can matter.** Take $n=405,N=3\cdot2^{310}$. Integer S1 with unsplit exact Harper gives $2m\ge312$, just short of $2nu=312.012$. In fact $I(N)/N=310/2+2/3$ by splitting the binary initial segment into three $310$-cubes. Here $B(N)/N=310+5/3$. Plain S1 in (5) would give only $\log N+D(u)\simeq311.87968$. The integer version gives more than $312.0430$. For an exact comparison use $\log3<1.5850$, certified by $3^{200}<2^{317}$. Hence this pair of hypotheses forces $p_{\max}>0.3852$ at these parameters. The band described by (5) still leaves arbitrarily sparse families uncovered. Section 4 gives a concrete obstruction to any density-free deduction from family-independent cube edge inequalities and the tested scalar seeds.


## 3. Optimizing the projection charge over every visible set
For $V$, let $m_T$ count rows of trace $T$, $M_0$ be the union of the empty-trace rows, and $b_T$ be the least nonnegative integer with $m_\varnothing\le 2^{b_T}m_T$ for a realized trace. Write $R_V=\sum_T(m_T/N)b_T$. study 1 proves the rowwise bound $|A\cap M_0|\ge b_T$ and hence $\sum_{h\in M_0}p_h\ge R_V$. For a singleton $i$ under cap $0.3851$, the smallest positive charge is one, and the singleton test gives at least $p_i$ on its right side. study 1 proof

**What averaging buys under a uniform cap.** The best bound from nonnegative weights $w_V$ and the substitutions $p_h\le u$ is already achieved by one $V$:
$$
 \frac{\sum_V w_V R_V}{\sum_V w_V|M_0(V)|}
 \le \max_{V:\,|M_0(V)|>0} \frac{R_V}{|M_0(V)|}.
$$
This follows by taking a weighted average of the individual ratios. A zero denominator in an individual valid charge entails $R_V=0$. The argument includes singleton, pair, antichain, random and adaptive choices after the family is fixed. Additional constraints on the shared marginals or a visible-block entropy gain can still matter, as (1) shows.

**All-partitions obstruction, uniform version.** Start with *any* finite rational law on visible bits. Realize it by a list of $L$ equally likely labels with the prescribed multiplicities, enlarging the denominator as desired. Add a coordinate for every triple of labels, present in row $i$ exactly when the triple contains $i$. All rows are now distinct and uniform. Every new coordinate has frequency $3/L$. Any two distinct rows intersect on $L-2$ new coordinates. Choose $L$ large enough that $3/L$ meets the cap and $L-2\ge\lceil\log L\rceil$. For any $V$ with an empty-trace row $S$, every $A$ meets $S\subseteq M_0(V)$ on at least $\lceil\log L\rceil$ points. Every realized $b_T$ is at most that number. If the empty trace is absent, all charges vanish. **Every rowwise charge on every $V$ holds simultaneously**, including choices that inspect the added coordinates. All conditional laws involving only the original bits are preserved. The full set system can fail union closure.

**All-partitions obstruction, union-closed support version.** Suppose instead that the prescribed visible law has union-closed support and minimum positive mass $\eta$. Use an independent auxiliary block whose coordinates are the four-subsets of $[k]$. A star consists of the four-subsets through one index. Take $15/16$ of the law uniformly on the $k$ stars and $1/16$ uniformly on all distinct nonempty unions of stars. This support is union-closed. Each new marginal is at most $(15/16)(4/k)+1/16$. Any two support rows meet on at least $\binom{k-2}2$ auxiliary points. Each atom in the product law has mass at least $\eta/(16\cdot2^k)$. If
$$
 \binom{k-2}2\ge\log(16\cdot2^k/\eta),
$$
the preceding empty-trace-row argument proves all rowwise mass-ratio charges at once. These auxiliary columns are distinct. The full law has unequal weights on distinct rows. The multiplicity ratios in the relaxed charges are well-defined by clearing the rational denominators.

**Exact application to the archived atoms.** Let $p=0.385111787481,\ s=1-p,\ r=0.80298146622414,\ a=10^{-14}$. For the middle law use one flag and one sampled bit. Put probabilities $s,\ s(1-r)/r,\ 1-s/r$ on $(0,0),(0,1),(1,1)$. The flag determines a posterior absence rate $r$ or $0$ with the archived weights. For the low law use two flags followed by the bit. Put masses $s-a/2,a/2,a/2,f/2,f/2$ on $000,100,101,011,111$, where $f=p-a/2$. Grouping by flags gives rates $1,1/2,0$ with masses $s-a/2,a,f$. Both supports are union-closed and every flag and sampled bit meets the cap $p$. Independently add a P2 pair with probabilities $(1/4,3/4-p,3/4-p,2p-3/4)$. It satisfies weighted P2 at equality. With $k=32$ the auxiliary cap is $23/128$, the common intersection is at least 435, and the minimum atom comparison above passes in rational arithmetic. Any fixed finite number of visible replicas is handled by enlarging $k$. [Archive model](../yang-zhang/cap-equal-s005.json.gz) · [Exact posterior and support checks](verify.py)

Thus all-$V$ charges alone cannot exclude the specified two-atom posterior, even alongside the low law and a P2 pair. The uniform construction and the union-closed-support construction satisfy different sets of hypotheses. A common *uniform union-closed* lift with capped hidden coordinates would require both properties. Nor does either construction verify the archive's other global entropy budgets, or rates conditioned on new auxiliary histories. The archive specifies products of sampled histories of one site and leaves several cross-site choices open. Treating its upper certificate as an existing uniform extremal family would change its quantifiers. Archive scope


## 4. A simultaneous test of the proposed direct inference
Here is a **uniform, twin-free set system** with top and bottom, weighted P2, the exact selected cross-union containment, Integer S1 and every rowwise projection charge. It has $p_{\max}=307/801<0.3851$. Its failure of union closure inside individual slices is explicit.

Take two disjoint blocks $D,E$, each indexed by the triples of $[t]$, and add $x,y$. In either block let $S_i$ denote the star of index $i$. For $t=300$ use the following rows.

| Trace | Hidden coordinates | Number |
|---|---|---:|
| $10$ | All of $D$ and star $S_i$ in $E$, one row per $i$ | 300 |
| $01$ | Star $S_i$ in $D$ and all of $E$, one row per $i$ | 300 |
| $11$ | All of $D,E$ | 1 |
| $00$ | The empty row, and matching stars $S_i$ in both blocks for $i=1,\ldots,199$ | 200 |

Every $x$-row union every $y$-row is the top. Both inputs have entropy $\log301=8.23362\ldots$ and the union entropy is zero. Avoidance is $200/801<1/4$, the visible marginals are $301/801$, and $z=1/801$. A triple in $D$ occurs in 300 full-block rows, the top, three opposite star rows and at most three $00$ rows. Triples inside $[199]$ attain $307/801$, and the same count works in $E$. Distinct triples have distinct lists of incident star indices, so there are no twins. In the $x$-law each $D$ bit has rate one and each $E$ bit has rate $4/301$. The $y$-law reverses them.

Each nonempty row has at least $2\binom{299}2$ points, so total size alone exceeds $B(801)$. Distinct nonempty rows share at least $2(t-2)=596$ points, since two stars in a block share $t-2$ triples and a full block contains every star. If $m_\varnothing>1$, there is a nonempty empty-trace row. Its intersection with each nonempty row pays every rowwise charge since $\lceil\log801\rceil=10$. The empty row has zero charge, and $m_\varnothing\le1$ also entails zero charges. This proves the claim for **all** partitions of the 8,910,202-point ground set. The union of two different $00$ star rows is missing. More generally, taking $t$ divisible by three, with $2t/3$ rows of type $00$ counting the empty row, gives $p_{\max}=(t+7)/(8t/3+1)\to3/8$ and unbounded loss. [Counts and smaller materialized all-partitions test](checks.json)

This example rules out deriving a dimension-free improvement from the named numeric seeds, family-independent cube edge bounds and selected cross containment alone. It also explains why closure inside each exclusive slice is productive in the 60-row and singleton proofs. At arbitrary $N$ under the proposed cap, an overlap of $0.0202N$ can still consist of very many rows. The unrestricted implication from weighted P2 **in a genuinely union-closed family** remains unresolved by this investigation.

**Benchmark provenance.** The repository's certified $0.3850905$ lower bound and its upper models concern different statements. Another archived report claims $0.3851086$ with a separate computational argument. A December 10, 2026 preprint claims an unconditional bound above $0.38880$ using three sampling experiments and a numerical certificate. These claims were not audited in this calculation. If the latter holds, the literal $0.3851$ implication follows without P2. It would not establish a deduction from the Level-2 seeds. The registry's Claim S concerns a minimum-row-size condition and the growth of the number of rows with dimension. No Claim S exponent is changed here. Archived report · [Yang and Zhang, preprint v1](https://hexagonmath.org/2612.01098v1) · Claim S statement

## Reproduction

Run in this directory with Python 3. NumPy and SciPy are used by the numerical programs.

```sh
python3 verify.py
```

## Refined four-cell calculation

Run `python3 bridge.py` to reproduce the interval for the optimized threshold 209.649267 (base-two logarithm of the family size), the joint-row exponent interval (0.973215, 0.973216) and the finite closure example. These are numerical checks of a proposed refinement conditional on plain P2. The later general proof has no recorded independent review. [Calculator](bridge.py) · [Intervals](bridge.json)
