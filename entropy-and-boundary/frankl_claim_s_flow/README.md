# Width exponents and cover-edge flows

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

For fixed one-sided width $D$, the nonempty member count eventually exceeds **$n^{1722/625}=n^{2.7552}$**. The gain comes from sampling the two same-phase unions with different probabilities in the two coordinate orders. A rational certificate covers the entire continuous parameter domain. A polynomial-size candidate under the same hypotheses also satisfies **Weighted P2** for sufficiently large $n$. The cubic bound and Claim S remain open.

A cover rule that splits each vertex’s outflow in proportion to upper-cone sizes reaches **$1/2$** on every nontrivial support in the 1–8 bit benchmark when its coordinate weights are optimized. Sorting coordinate weights by uniform frequency has a different outcome. Its worst-case threshold over finite **separating** supports is **zero**, even with arbitrary tie-breaking and unrestricted cover flows. One explicit separating example admits an unrestricted certificate of $379/579$ and forces every frequency-sorted certificate below $0.367$.

## 1. Hypotheses and the frequency bridge

Write $F=\mathcal F\setminus\{\varnothing\}$, $M=|F|$, $n=|\bigcup F|$, and $p_i=\Pr_{X\sim{\rm Unif}(F)}(i\in X)$. The exponent theorem assumes union closure, $|A|\ge n/2-D$ for every $A\in F$, and $p_i\le1/2$ for every point. The top has size $n$. There is no upper size restriction or requirement of separation, regularity or co-singletons. A strict counterexample qualifies after deleting its empty row since its integer degrees satisfy $2d_i\le|\mathcal F|-1$. Imposing weak fairness before deletion would allow the four rows $\varnothing,L,R,L\cup R$ for complementary half-blocks. The archive already records $2.750002$. Its independent audit covered $11/4$. Prior statement · Kernel proof · Round 15

The Round 2 bridge assumes an infinite sequence with $n+1\le M\le n^E$ under these width and fairness hypotheses. It concludes that the infimum $\rho$ of the maximum uniform frequency over nontrivial UC families satisfies $\rho\le E/(2E+1)$. The proof constructs two nearly half-sized upper sets whose mixed unions land in $M n^{-1+o(1)}$ rows. Permuted products with an empty symbol of density $\delta<1/(2E+1)$ have negligible mixed supports and maximum marginal at most $(1-\delta)/2+o(1)$. Passing to the limit gives the stated direction. Thus $\rho\ge c$ excludes $E<c/(1-2c)$, with no strict exclusion at equality from the infimum alone. On the board’s regular class the co-singletons and top supply $n+1$ rows. Bridge proof

At $c=0.38880$ the bridge gives $243/139=1.7482014388\ldots$. To exceed $11/4$ by this route requires $c>11/26$. To exceed three requires $c>3/7$. Yang–Zhang is an input to this comparison only. [Yang–Zhang paper](https://hexagonmath.org/pdf/2612.01098v1#page=1) · [Project audit](../yz_exterior_audit/README.md)

## 2. Proof of the exponent 2.7552

All entropies here use natural logs. Set $H=\log M$ and $h(q)=-q\log q-(1-q)\log(1-q)$.

**Marked output bound.** The deficits $\delta_i=1/2-p_i$ are nonnegative with $\sum_i\delta_i\le D$. At marker $i$, label a row containing it 1, and label an avoiding row 1 with probability $\delta_i/(1-p_i)$. The phases are equiprobable. Each conditional law $P_b$ has density at most 2 relative to uniform and entropy between $H-\log2$ and $H$. For opposite-phase independent samples, averaging over the marker and orientation gives density at most $(2d+8D)/n$ relative to two uniform independent rows, where $d=|X\triangle Y|$. Differing bits contribute at most 2, two present bits contribute zero, and two absent bits contribute at most $4\delta_i/(1-p_i)$. Multiplying by $[\log(n/(1+d))]_+$ and using $u\log(1/u)\le1/e$ gives $\mathbb E\log(1+d/2)\ge\log n-O_D(1)$. For $W(z)=1+|z|-n/2+D$ we have $W(X\cup Y)\ge1+d/2$ and $\mathbb E_{\rm unif}W\le1+D$. Relative entropy against $W/\sum W$ yields
$$
 H(X\cup Y)\le H+\log(1+D)-\mathbb E\log W(X\cup Y).
$$
The average conditional opposite-phase output entropy is therefore at most $H-\log n+O_D(1)$. Every same-phase output entropy is at most $H$ by closure. Marked-pair proof

**Kernel and fibre budget.** Reveal the coordinates in an order. Given both input histories, their absence probabilities $q,t$ give output entropy $h(qt)$. This is a lower bound on the output chain contribution after averaging. Define
$$
 B(q,t)=qh(t)+th(q)-h(qt)
 =qt\sum_{k\ge1}\frac{(1-q^k)(1-t^k)}{k(k+1)},\qquad N(q)=\sqrt{B(q,q)}.
$$
The series gives $B(q,t)\le N(q)N(t)$. The diagonal inequality $h(q^2)\ge\phi qh(q)$, with $\phi=(1+\sqrt5)/2$, gives $N(q)^2\le(2-\phi)qh(q)$. Write $e=\mathbb E h(q),m=\mathbb E q,S=\mathbb E N(q)$. Cauchy–Schwarz gives $S^2\le(2-\phi)me$. In a shared prefix fibre $b$, two independent continuations have output contribution at least $2m_be_b-S_b^2\ge(2+\sqrt5)S_b^2$. Averaging over prefixes and applying Jensen gives $K_{\rm fib}\ge(2+\sqrt5)S^2$. Scalar and diagonal proofs · Fibre proof

For coordinate $j$ dilute each phase history law with a zero absence atom, retaining fraction $c_j=1/[2(1-p_j)]$. The normalized phase means sum to one. Input contributions multiply by $c_j$, two-input contributions by $c_j^2$, including inside shared prefixes. Since $\sum_j(1-c_j)\le2D$ and bit entropy is at most $\log2$, the total errors are $O(D+1)$. Call the high-mean phase $A$, its mean $a\ge1/2$, and the other phase $B$.

Partition coordinates by which actual phase is high. Sort each group by increasing $a$ and use both group orders, with consistent tie choices. Write $e_C^e,e_C^l$ for early- and late-group entropies. Conditioning gives $e_C^e\ge e_C^l$. Before dilution both groups lose the same mutual information upon revealing the other group first, in each actual phase. Hence
$$
 \sum_j[(e_A^e-e_A^l)-(e_B^e-e_B^l)]=O(D+1).
$$
Within the late group the positions with $a\ge a_0$ form a suffix. The union of two rows sharing the preceding prefix belongs to its fibre. The mean of $\log|F_b|-H_P(X_{\rm suffix}\mid b)$ is $D(P\Vert U)-D(P_{\rm prefix}\Vert U_{\rm prefix})\le\log2$ for uniform $U$. Therefore the sum of $K_{\rm fib}-e_A^l$ over that suffix is at most $O(D+1)$. A nonnegative nondecreasing step function $\eta$ sums such tests with positive coefficients, giving
$$
 \sum_{\rm late}\eta(a)(k_0 S_A^2-e_A)\le O(D+1),\qquad k_0=4.236<2+\sqrt5.
$$
The number of cutoffs is fixed. Order identity and suffix budget

**Change in the sampling probabilities.** Let $v=1.863315$, $\Delta=-0.029779$, $w=1/v$. In either order put probability $w$ on opposite phases. The two same-phase probabilities are $w(v-1+\Delta)/2$ for the actual phase high in the **late** group and $w(v-1-\Delta)/2$ for the phase high in the **early** group. The probabilities are nonnegative and sum to one. The choice refers to the whole order, so each experiment has a single input law. Each actual phase has total input entropy $H+O_D(1)$.

Set $\sigma=-1$ in the early group and $+1$ in the late group, and $d=\sigma\Delta$. The local loss, sampled mean input entropy minus output lower bound, in units $2/w$, is at most
$$
 (2-v)(2a-1)(e_A-e_B)-d(2a-1)(e_A+e_B)
 +(v-1+d)S_A^2+(v-1-d)S_B^2+2S_AS_B. \tag{1}
$$
Indeed the same-$A$ loss is at most $(1-2a)e_A+S_A^2$, the same-$B$ loss is at most $(2a-1)e_B+S_B^2$, and twice the opposite-phase loss is at most $(2a-1)(e_A-e_B)+2S_AS_B$. Their respective coefficients are $v-1+d,v-1-d,1$. Setting $\Delta=0$ recovers the archived loss.

**Continuous inequality.** Put $u=\max(e_A,e_B)$, $j=e_A/u,\ k=e_B/u$ for $u>0$. One of $j,k$ is 1, the other is $r\in[0,1]$, and $u\le h(a)$. Let $S_A^2\le e_A A_1,\ S_B^2\le e_B B_1$. The archived bounds start from $S^2\le e\,\mathbb E[B(q,q)/h(q)]$, with endpoint values zero. They use affine majorants and inequalities $B(q,q)/h(q)\le C_\ell q+\ell h(q)$. Here 21 positive slopes $\ell$ are used. The rational $C_\ell$ are rounded upwards after checking the affine-envelope breakpoints on $[1/2,1]$ with rational entropy intervals. Between breakpoints the envelope is affine and the right side concave. On $[0,1/2]$, $h(q)/q\ge2h(1/2)$ and the global $0.381967q$ line suffices. The checker verifies the endpoint condition for every $\ell$.

Take $\nu=-0.017489$, $\eta=0$ in the early group, with late increments $0.197211$ at $a=.61$ and $0.014565$ at $a=.62$. The nonnegative $s_A,s_B$ are piecewise linear with exact knots and ordinates in the linked input file. The required strict inequality is positivity of
$$
\begin{aligned}
 G={}&(j+k)/\beta+\sigma\nu-(2-v)(2a-1)+d(2a-1)(j+k)\\
 &+\sigma(s_Aj+s_Bk)-\eta j
 -(v-1+d-\eta k_0+y)jA_1-(v-1-d+1/y)kB_1,\qquad \beta=1722/625.
\end{aligned} \tag{2}
$$
Choose $y>0$ so the two coefficients of the subtracted norm bounds are nonnegative. Apply $2S_AS_B\le yS_A^2+S_B^2/y$ *before* replacing the squared norms by their bounds. This order matters when $v-1+d-\eta k_0<0$.

On a rectangle between all knots and jumps, choose the majorants, a rational upper tangent to $h(a)$, and $y$ using the midpoint. The resulting lower expression is affine in $a$ for fixed $r$ and concave in $r$ for fixed $a$, since $\ell\ge0$ and the quadratic entropy coefficients are nonpositive. Its minimum is attained at a corner. Bisect unresolved rectangles. All 1,082 accepted rectangles have positive rational margins. [Exact multipliers](multipliers_dense.json) · [Verifier](verify_improved.py) · Passing run

| Group | Normalization | Rectangles | Max depth | Minimum margin × $10^{12}$, rounded down |
|---|---|---:|---:|---:|
| Early | $j=1$ | 413 | 14 | 278717 |
| Early | $k=1$ | 47 | 2 | 4134278361 |
| Late | $j=1$ | 581 | 17 | 547388 |
| Late | $k=1$ | 41 | 1 | 583326997 |

Multiply (2) by $wu/2$, sum over coordinates and average the orders. The $\nu$ term costs $O(D+1)$. Both $s_C$ terms sum to a nonpositive quantity by conditioning. The $\eta$ term is controlled by the suffix budget. Zero-entropy coordinates have zero norms. The common positive margin and $\sum u\ge\sum(e_A+e_B)/2\ge H-O_D(1)$ bound the loss by $\lambda H+O_D(1)$ for some absolute $\lambda<w/\beta$. The marked output bound gives loss at least $w\log n-O_D(1)$. Thus $\log M\ge(w/\lambda)\log n-O_D(1)$, proving the strict asymptotic assertion. The entropy reduction is a paper proof, with exact arithmetic covering its final finite inequalities.

The prior $11/4$ proof used the same output penalty, kernel, late suffixes and Young bound with $v=1.86085,\Delta=0,\nu=-.03502,s_B=0$, two cutoff increments and 596 rectangles. Its minimum normalized margin was at least $588780/10^{12}$, already sufficient for $2.750002$. The old constant was never a point of equality. Our first check at $2.7504$ with the old multipliers and a coarser new fit at $2.755$ left unresolved rectangles. Neither failure exhibits a UC counterexample. The finer fit proves $2.7552$. Old-multiplier test · Coarse fit · [Discovery code](search_exponent.py)

## 3. A two-type ceiling for the present relaxation

The norm-envelope relaxation in (1)–(2) cannot reach $2.785$, even with freely chosen $v,\Delta,\nu,s_A,s_B$ and suffix increments of the stated sign. This is a ceiling for those inequalities. Sharpness for realizable UC families is unknown.

Use identical moments in the early and late copies, making order transfers and the antisymmetric coefficients cancel on averaging. At mean $a$, take the high-phase history $q=a$. In the low phase take $q=t$ with probability $b=(1-a)/t$, else zero. Thus $e_A=h(a),e_B=bh(t)$. In the relaxation choose rational norms rounded down from
$$
 \sqrt{\min(B(a,a),e_A/4.236068)},\qquad b\sqrt{B(t,t)}.
$$
They obey all the upper envelopes. Both also satisfy $k_0S_C^2\le e_C$ on the two inputs below. The suffix term can only make the required bound harder. The critical freedom is to decrease norms beneath their envelopes and saturate the cross-term bound. No joint law realizing the chosen fibre entropies is assumed.

Write $T=e_A+e_B,\ z=(2a-1)(e_A-e_B)/T,\ s=(S_A^2+S_B^2)/T,\ h_*=2S_AS_B/T$. The reciprocal exponent must be at least $2z-s+h_*+v(s-z)$ for each type. Rational log intervals and integer square roots give these lower lines for $v\ge1$.

| $a,t$ | Intercept | Slope |
|---|---:|---:|
| $309/500,69/100$ | $757489/6250000$ | $1620967/12500000$ |
| $99/100,199/200$ | $170659821/100000000$ | $-1147243/1562500$ |

One line increases, the other decreases. Their intersection bounds the attainable exponent by $1079891100000000/387869004028763<2.784165$. In the second type the high-phase history is constant near one. The single fibre lower bound $k_0S_A^2$ loses the extra entropy its actual within-fibre union can generate. [Exact two-type check](width_checks.py) · Output

## 4. Weighted P2 on polynomial width sequences

**Theorem.** Fix $D,E$. Under §1’s hypotheses, if $M\le n^E$, some distinct $i,j$ satisfy
$$
 \Pr(i,j\notin X)+\tfrac12|p_i-p_j|
 \le \tfrac14-\exp[-O_{D,E}(\sqrt{\log n})]
$$
for sufficiently large $n$. In particular both Plain and Weighted P2 hold on every polynomial-size candidate for Claim S. Without a size cap, failure of Weighted P2 forces $\log_2 M\ge(\log_2 n)^2/8-O_D(\log n)$. This argument leaves P2 open for arbitrary larger constant-width families.

**Proof.** Let $C$ be the covariance matrix of the membership bits, $s_{ij}$ the weighted score on the left, and $\epsilon=(1/4-\min_{i\ne j}s_{ij})_+$. Since
$$
 s_{ij}=\tfrac14+C_{ij}+\max(\delta_i,\delta_j)+\delta_i\delta_j,
$$
the sum of the absolute negative entries over all ordered pairs is at most $n^2\epsilon+2nD+D^2$. The total of all covariance entries is $\operatorname{Var}|X|\le D(n/2+D)$, by applying $T^2\le(n/2+D)T$ to $T=|X|-n/2+D$. Consequently, for **every** $S\subseteq[n]$,
$$
 \operatorname{Var}|X\cap S|\le V:=n^2\epsilon+\tfrac52 nD+2D^2. \tag{3}
$$
Indeed deleting all entries outside $S\times S$ increases the total by at most the negative-entry budget.

Now intersect the complements of $r$ independent uniform rows to obtain $Y$. Its expected size is at least $n2^{-r}$, so with probability at least $2^{-r-1}$ it has size at least $s_0=n2^{-r-1}$. Closure gives at most $M$ possible intersections. Some fixed $S$ of size at least $s_0$ therefore has probability at least $2^{-r-1}/M$. If $\alpha=\Pr(X\cap S=\varnothing)$ then $\alpha^r\ge2^{-r-1}/M$. If $s_0\ge4D$, the mean of $|X\cap S|$ is at least $|S|/2-D\ge |S|/4$. The mass at zero and (3) give
$$
 \frac{V}{n^2}\ \ge\ 2^{-2r-6}\left(\frac{2^{-r-1}}M\right)^{1/r}. \tag{4}
$$
For $M\le n^E$ take $r=\lceil\sqrt{\log_2 n}\rceil$. The right side is $\exp[-O_E(\sqrt{\log n})]$, eventually much larger than the $O_D(1/n)$ error in (3). For P2 failure take $\epsilon=0$, so $V=O_D(n)$, and choose $r=\lfloor(\log_2 n)/4\rfloor$. Taking logs of (4) gives $\log_2 M\ge r(\log_2 n-2r-O_D(1))-r-1$. This proves both assertions. Restoring an optional empty row changes the score by at most $1/(M+1)$. The top alone forces $M\ge(n/2+D)/D$ from the surplus budget, so the polynomial-case margin survives. The repeated-union pigeonhole step comes from the earlier covariance argument. The negative-entry estimate is what connects it to Weighted P2. Prior covariance proof

**At the cubic scale a constant margin is available.** The archived $M\le n^3$ theorem puts more than 90% of the rows in two balls of radius $O_D(n^{.99})$ with nearly complementary centers $L,R$. Each of $I=L\setminus R,\ J=R\setminus L$ has size $n/2+o(n)$ and the uncovered coordinates number $o(n)$. Choose a uniform point from each. Inside the balls the probability of missing both is $o(1)$ since one center’s own block is almost full. For any remaining row the two missing fractions have sum at most $1+o(1)$ by the size bound, so their product is at most $1/4+o(1)$. Averaging gives a cross pair with weighted score at most $1/40+o(1)$, since the average imbalance penalty is $O(D/n)$. This uses two-ball concentration as an additional consequence. It was not required in §2. Two-ball theorem and proof

**What these upgrades buy.** For UC arms $A,B$, repeated union supports satisfy $A^{\vee i}\vee B^{\vee j}=A\vee B$ for every $i,j\ge1$ by closure and repetition of the same input. Counts alone gain nothing when a third row is added. On two disjoint $k$-blocks take each arm to contain its block and its $k$ one-hole rows, and close the two arms under union. The minimum size is $n/2-1$, the mixed and three-input images both have $(k+1)^2$ words, and the uniform marginals exceed $1/2$. These are controls for the counting step. The archived history model with $(s,t)=(.73944,.74340)$ also defeats the label-only entropy test for all arities already at exponent $2.659$. Shared-prefix constraints escape that model. Synthetic tests · All-arities obstruction

Uniformity matters for P2. On the UC support of all rows of size at least $n/2-1$, put mass $.01$ on the uniform law and distribute the remaining mass over the bottom rank and the top so every marginal is exactly $1/2$. At $n=8$, every pair has avoidance $7283/25550>1/4$ under this strictly positive law. All uniform marginals there are $40/73$. The archived width-one cyclic control on 12 points has 91 rows and strict weighted frequency $11/24$ versus uniform $62/91$. These examples locate the uniform-law hypothesis. [Constructions and exact checks](width_checks.py)

Conditioning on $k$ popular bits can spend $k\log2$ of entropy, and the other conditional marginals can move far above half. In the two-block control, conditioning on the full left block being present makes its coordinates certain; conditioning on a left hole biases the right arm. The pinned-symbol theorem gives $\rho\le E/(2E+1-\theta)$ if the exceptional above-half coordinates number at most $(\theta+o(1))\log_2 n$ with $\theta<1$, in the hypotheses of that theorem. The claim that at least $(1-o(1))\log_2 n$ above-half points are forced in the general width/polynomial class is itself equivalent to S in the project reduction. It cannot be used as an established input. Reimer supplies $\mathbb E|X|\ge\frac12\log_2 M$. Integer S1's proposed right side per row is at most $\lfloor\log_2 M\rfloor+2$. For polynomial $M$ both right sides are $O(\log n)$ while the size contribution alone is at least $n/2-D$. Karpas’s dense-family condition of order $2^n$ is outside this regime. Pinned-symbol theorem · [Reimer](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/an-average-set-size-theorem/88D85977CB6F33F1FED3827D995E09DD) · [Karpas](https://arxiv.org/abs/1708.01434)

**Structural gap at three.** In the board's regular strict class with co-singletons, $\Gamma$ is the infimum of polynomial exponents admitting a fixed-width sequence. The Round 4 reduction identifies $\Gamma>3$ with a uniform $h\ge c_0m^{2/3+\xi}$ bound for the co-occurrence of every distinct pair in every all-fair $2m$-row UC family, for some fixed $c_0,\xi>0$. At $\Gamma=3,\ h=m^{2/3+o(1)}$, the two exclusive arms have $a=m-h$ rows and mixed image at most $h$. Round 15 finds common projections on which the two arm densities concentrate about their respective means. With additional uniform separation, a positive fraction of within-arm pairs land in $o(a)$ rows. Neither $o(a)$ nor our upper bound on some pair’s avoidance supplies the required lower power bound for every pair, or an iteration preserving fairness. An infimum $\Gamma=3$ alone does not guarantee a sequence with $M\le n^3$. Quantifiers and remaining lemma · Common-projection result

## 5. Cover prices, upper sets and the constructive rules

For the rest of the report retain the empty row whenever it belongs to the support. For fixed $w$, write $g(A)=\sum_{i\in A}w_i$. Nonnegative flows on upward covers certify $c$ exactly when
$$
 \frac1{|U|}\sum_{A\in U}g(A)\ge c
 \quad\text{for every nonempty upper set }U. \tag{5}
$$
Necessity follows by summing the row inequalities over $U$. For sufficiency connect a source to each deficit $[c-g(A)]_+$, each surplus $[g(A)-c]_+$ to a sink, and put unbounded capacity on covers. A cut of finite capacity leaves an upper set on the source side. Condition (5) is exactly the condition that all source capacity can be routed. Equivalently monotone row laws are mixtures of the uniform laws on upper sets, obtained by integrating their probability superlevel sets. Maximizing (5) over $w$ dualizes the minimum largest marginal of a monotone law. Universally, tensor powers and permutation-invariant superlevel sets recover the uniform-family threshold. [Prior LP and product reduction](../coupling_dual_anatomy/README.md)

At exact optimality, $w_i>0$ only on coordinates with largest marginal under the optimizing **monotone law**; $f_{AB}>0$ only if $p_A=p_B$ on that cover; and $p_A>0$ implies a tight row. These follow by equality in the primal-dual pairing. On a full cube, every $w$ works at $1/2$ with $f_{A,A+i}=w_i/2$, since the missing-bit and present-bit contributions cancel to a constant. In general these relations permit multiple optimal flows.

We fixed the following precise versions of the proposed rules. The LP-based entries optimize only the stated free variables. The iterative rule is implemented independently with integer max flows.

| Name | Rule |
|---|---|
| Full | Optimize $w$ and every cover flow. |
| Unit | Full LP restricted to single-bit additions. |
| Element | On every existing single-bit addition set $f_{A,A+i}=w_i/2$, zero elsewhere. Optimize $w$. |
| Cone | Set $f_{AB}=\lambda u(B)$ with $u(B)=|\{X:X\supseteq B\}|$. Optimize $\lambda\ge0$ and $w$. |
| Routed | Set $f_{AB}=t_Au(B)$, with one nonnegative scale per source, and optimize $w$. Given $w,c$, process vertices by increasing size and split the positive remaining deficit in proportion to $u(B)$. |
| Prefix | For each positive degree level $d$, allow $w$ uniform on points with uniform degree at least $d$. Choose the best such level by the finite fixed-point iteration below. All covers are available. |

For Routed, a vertex’s required outflow is $[c-g(A)+{\rm inflow}(A)]_+$. Sending exactly this amount minimizes all subsequent required flows by induction along the DAG. Feasibility amounts to the top being able to absorb its inflow. This explains the relationship between $w$ and $f$ for this template. A general best choice of $w$ here still needs optimization. Its benchmark does not prove a universal frequency bound.

**Prefix fixed point.** Start with the whole support as one test upper set. Choose the degree level maximizing the minimum score on the accumulated tests. Try routing at that score by integral max flow after clearing denominators. Upon failure, the source-reachable residual vertices form an upper set with strictly smaller mean. Add this cut, lower the trial score to its mean and retry for the same $w$. On saturation, the last tight test proves the exact value for this $w$. Update the best certificate and reselect the maximizing level. Stop when its test ceiling equals the best achieved floor. All improvements use a previously unseen cut or certify a new level; both sets of possibilities are finite. Only integer max flow, incidence counts and rational comparisons are needed. The largest number of outer level selections was three in the benchmark. [Algorithm](fixed_point.py) · [Verified fixed points](prefix_certificates.jsonl.gz)

## 6. Finite benchmark and geometry

The 121 and 4,959 counts enumerate all **labelled, nonempty collections** that are union-closed on the ambient cube. They include inactive coordinates and the exceptional support $\{\varnothing\}$ (mask 1), on which all achievable floors are zero. We tested it and excluded it from the nontrivial minima. A numeric family ID is $\sum_{A\in F}2^{\mathrm{mask}(A)}$. Coordinates are indexed from bit 0, and $\tau$ hits nonempty rows. The archive contains 5,117 records counting the lower-dimensional controls and named replays. Each full optimum has a rational monotone law, coordinate weights, size/lex-sorted rows, a frequency permutation and individual nonzero cover prices. A separate reader checks every row, cover, upper witness and complementary slackness identity for the full optima. Restricted LP values were checked against rational witnesses on **both** sides during the solve. [Named certificates in plain JSON](named_optima.json) · [Full certificates](flow_optima.jsonl.gz) · [All template scores](flow_census.csv) · Independent verification

| Rule | 3-bit minimum | 4-bit minimum | Below .389105, 3 / 4 bits | Below $1/2$, 3 / 4 bits | Below full optimum, 3 / 4 bits |
|---|---:|---:|---:|---:|---:|
| Full | 1/2 | 1/2 | 0 / 0 | 0 / 0 | 0 / 0 |
| Unit | 0 | 0 | 11 / 416 | 11 / 416 | 14 / 1,115 |
| Element | 0 | 0 | 11 / 416 | 11 / 416 | 70 / 4,404 |
| Cone | 1/3 | 1/3 | 1 / 149 | 28 / 1,615 | 57 / 4,355 |
| Routed | 1/2 | 1/2 | 0 / 0 | 0 / 0 | 15 / 2,746 |
| Prefix | 1/2 | 1/2 | 0 / 0 | 0 / 0 | 12 / 2,326 |

All six minima stay the same when the named 5–8 bit fixtures are included. In the full LP, 14 nontrivial three-bit and 51 four-bit families attain $1/2$, respectively 5 and 15 when the ground must be fully active. Full-ground minimizers include $\{0,7\}$, $\{0,15\}$ and the complete cubes. The uniform-law maximum strictly exceeds the monotone floor in 12 and 2,292 cases. The seed-fixed supplementary search inspected 303, 331, 328 and 303 distinct supports in dimensions 5–8 for Prefix. Its lowest prefix values were $16/31,123/215,17/28,41/63$. The selected extremizers were then replayed on every template. This search was not exhaustive above four bits. Sampling log · [Selected supports](adversarial_selected.json)

| Support | $n,M,\tau$ | Uniform max | Full | Unit | Element | Cone | Routed | Prefix |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| $C_5$ edge unions | 5,17,3 | 10/17 | 10/17 | 0 | 0 | 11/25 | 10/17 | 10/17 |
| $C_6$ edge unions | 6,29,3 | 17/29 | 17/29 | 0 | 0 | 5/12 | 17/29 | 17/29 |
| $M_3$ | 3,5,2 | 3/5 | 3/5 | 0 | 0 | 4/7 | 3/5 | 3/5 |
| 235 | 3,6,2 | 2/3 | 5/8 | 5/8 | 1/2 | 6/13 | 3/5 | 5/9 |
| Five-point graph with edges 3,6,12,9,17,5 | 5,19,2 | 15/19 | 23/31 | 0 | 0 | 44/91 | 2629/3935 | 13/19 |
| Two disjoint triangles | 6,25,4 | 3/5 | 3/5 | 0 | 0 | 13/32 | 3/5 | 3/5 |
| Three disjoint edges | 6,8,3 | 1/2 | 1/2 | 0 | 0 | 1/3 | 1/2 | 1/2 |
| Two disjoint forks | 6,16,2 | 3/4 | 3/4 | 0 | 0 | 4/9 | 3/4 | 3/4 |
| Wave 3 hidden-hole family | 8,35,3 | 26/35 | 26/35 | 0 | 0 | 27/40 | 10184/13811 | 26/35 |
| Five-point order inversion | 5,8,2 | 3/4 | 7/10 | 0 | 0 | 1/2 | 472/713 | 2/3 |
| Six-point order inversion | 6,10,2 | 4/5 | 3/4 | 0 | 0 | 45/77 | 30/41 | 41/60 |

For Wave 3 the three singleton hole palettes have sizes 8, 8, 9. Their joins and the empty row give the specified 35-member family. The degree vector is $(14,14,16,26,26,26,26,25)$. One optimal $w$ is $(0,0,0,9,9,6,11,0)/35$ with 27 positive cover flows. Equal weights on the four degree-26 coordinates are also optimal, as the integer Prefix certificate verifies. Original family · [Generated families and exact checks](flow_study.py)

**Small obstructions.** On two points $\{\varnothing,11_2\}$ has one cover, adding both bits. Any positive floor forces positive flow on it. The unrestricted optimum is $1/2$, while every rule supported on single-bit additions gets zero. This is minimal in active ground size and row count. On the three-word chain $\{0,1,7\}$, Unit still achieves $1/2$ but attaining $2/3$ requires the jump $1\to7$. The empty row of each cycle and $M_3$ also has no singleton successor.

For Cone, on the three-cube symmetry allows $w_i=1/3$. At a rank-one row the two outgoing cones each have size 2 and the incoming cone has size 4. Net flow is zero for every $\lambda$, fixing its score at $1/3$. Taking $\lambda=1/36$ attains the bound. The two-cube gives $2/5$, and the complete three-cube is the only three-bit failure at $.389105$. The three-cube is minimum in ambient dimension for this failure. At the level of exact optimality, Routed first loses on the six-row mask 175, scoring $63/101$ against $2/3$; Prefix first loses on five-row mask 174, scoring $7/10$ against $3/4$ (ordering minima by dimension, then row count).

**Sorted geometry.** On $C_5,C_6,M_3$, average a certified optimum over dihedral automorphisms. The resulting $w$ is uniform. Below, each tuple gives a cover representative, its orbit size and its **per-edge** price. Prices from different orbits can differ even at related ranks. In $C_6$, $3\to27$ adds two bits, while $3\to7$ adds one. Orbit calculation

| Support | $(A,B;\ \#\mathcal O;\ f_{AB})$ |
|---|---|
| $C_5$ | $(0,3;5;2/17)$, $(3,7;10;13/85)$, $(7,15;10;5/34)$, $(15,31;5;7/85)$ |
| $C_6$ | $(0,3;6;17/174)$, $(3,7;12;13/1044)$, $(3,27;6;85/261)$, $(7,15;12;1/18)$, $(15,31;12;4/261)$, $(27,31;6;149/522)$, $(31,63;6;2/29)$ |
| $M_3$ | $(0,3;3;1/5)$, $(3,7;3;2/15)$ |

On 235 the masks are $0,1,3,5,6,7$. Take $w=(3/4,1/4,0)$ with flows $f_{0,1}=5/8,\ f_{1,3}=3/8,\ f_{1,5}=1/8,\ f_{6,7}=3/8$. The law $(1,1,1,1,2,2)/8$ has largest marginal $5/8$ and makes every positive-flow cover flat. A second optimum averages the two interchangeable low coordinates. These examples show why sorting rows for presentation should preserve endpoint identities.

Force $w_i\ge w_j$ whenever uniform degree $d_i>d_j$, allowing free ties. Every three- and four-bit support still admits a full optimum. Requiring equal weights at equal degrees also succeeds on three bits but loses the optimum on 604 four-bit supports. The three-row mask 33152, with rows $8,7,15$, already loses from $2/3$ to $5/8$ when tied degrees are forced equal. To test arbitrary ties, the sorted simplex is the convex hull of uniforms on prefixes that may include any subset of a tied boundary level. This follows by threshold-decomposing a nonnegative sorted vector. The reduced LPs checked the whole hull. [Both sorting variants](ordered.csv) · [Verification code](geometry.py)

Five points are the first possible ambient dimension for a **strict degree inversion** at optimum. The rows $0,3,7,19,28,23,27,31$ have degrees $(6,6,4,3,5)$. The unrestricted optimum $7/10$ uses $w=(3/5,0,0,0,2/5)$; the best sorted value is $9/13$. For a direct upper witness place masses $(2,2,2,2,7,2,2,7)/26$ on those rows. The marginals are $(17,17,18,16,20)/26$. Subtracting $9/13$ from their weighted sum gives $(-w_0-w_1-2w_3+2w_4)/26\le0$ for every sorted vector. A separating five-point example has rows $0,3,7,11,15,19,23,27,28,30,31$, full value $3/4$ and sorted value $19/26$. [Witnesses](order_witnesses.json) · [Exact optima](flow_optima.jsonl.gz)

## 7. Global obstruction to frequency-sorted transport

**Theorem.** For every $\varepsilon>0$ there is a finite separating UC support and one upper set on it such that every coordinate distribution respecting the strict uniform-degree order has mean weighted size at most $\varepsilon$ on that upper set. By (5) even unrestricted cover flows cannot repair the loss. The worst guaranteed threshold for this whole class of weight rules is exactly zero.

**Local graph construction.** Take an edge-transitive, simple $k$-regular graph of girth at least five, $k\ge3$, with edges as ground points. The rows are all unions of vertex stars, including the empty union. Edge transitivity makes the uniform degrees identical. Fix edge $x=uv$ and let $S$ consist of edges outside the two endpoint stars. This is a row: take the union of stars at vertices outside $u,v$ and their neighbors. Any edge in $S$ has an endpoint among these outside vertices, since an edge among the other neighbors would form a triangle or a four-cycle. No such outside star touches an edge of the two endpoint stars.

In the upper set above $S$, the $2(k-1)$ neighboring edges of $x$ are free when $x$ is absent. Each can be added alone to $S$ by the star of its other endpoint. With $x$ present at least one of the two disjoint blocks of $k-1$ neighbors must be full, and either full block suffices. Thus under the uniform law on this upper set the frequency of $x$ is
$$
 b_k=\frac{z_k}{1+z_k},\qquad z_k=1-(1-2^{-(k-1)})^2.
$$
It tends to zero. For arbitrarily large $k$ use a prime $k$ and the bipartite incidence graph between $(a,b)\in\mathbb F_k^2$ and nonvertical lines $b=ma+d$. Degrees are $k$ and a pair of distinct points is on at most one such line. Translations of the plane and shears $(a,b)\mapsto(a,b+va)$ act transitively on incident point-line pairs. This proves all graph hypotheses directly.

**Make high uniform degree force weight on the bad points.** If the graph has $m$ edges, replace $x$ by $K$ identical columns and each other edge by two. Take $t$ independent Cartesian factors of the resulting support, all on disjoint ground sets. There are $tK$ special and $L=2t(m-1)$ ordinary points. At this stage every point still has the same uniform degree. Adjoin all $N=tK+L$ co-singletons, then $L/2$ co-doubletons whose missing pairs perfectly match the ordinary points across different original-edge classes. Such a matching can pair first copies cyclically with second copies of the next class in each block. All added rows are new, since every original class had at least two copies and the paired holes belong to different classes. The union of an added row with any row is itself, a co-singleton or the top. The family is UC, and its co-singletons separate every pair of columns.

Each ordinary point now has degree **one less** than each special point. For any sorted $w$, even with arbitrary allocations within either class, the total special weight is at least $K/(K+2(m-1))$. Use the product of the $t$ local upper sets, together with all newly added rows. This is an upper set in the enlarged family. On its old part every special point has frequency exactly $b_k$, and the other frequencies are at most 1. If the local upper set has $H_0$ rows, the mean on the enlarged upper set is at most
$$
 \frac{H_0^t [K b_k+2(m-1)]/[K+2(m-1)]+N+L/2}
      {H_0^t+N+L/2}. \tag{6}
$$
First choose $k$ with $b_k$ small, next $K$ large relative to $m$, then $t$ large. The new rows grow only linearly in $t$. This proves the theorem. Merging identical columns leaves the final separating obstruction intact.

**Concrete finite values.** For the cubic Petersen graph, take the ten two-subsets of a five-set as vertices and join disjoint pairs. The 15 edges are transitive, the girth is five, and the star-union family has 579 rows of uniform degree 379. The local upper set has 23 rows and includes $x$ seven times. Just cloning $x$ to 120 copies gives a 134-point, 579-row support on which the Prefix rule has exact optimum $561/1541<.365$. On both the seed and this clone expansion the unrestricted, Cone and Routed optima are respectively $379/579$, $328/705$ and approximately $0.6510040363$. Cloning preserves the poset and permits any logical coordinate weight by splitting it across copies. At the transitive seed, averaging over automorphisms permits uniform logical weights. The Routed checker propagates the positive parts of affine deficits in $c$ up the DAG. A violated affine piece at the top gives an upper bound at its zero, and feasibility there proves equality. The exact fraction is in the log. The separating construction with $K=300,t=4$ has 1,312 points, $579^4+1368=112386529449$ rows, and equation (6) gives **$4229369/11529569<.366829$** for all sorted weights. The product is certified by counting; the 112 billion rows were not enumerated. [Seed and counts](sorting_obstruction.py) · Exact output

For this same separating example the unrestricted floor is **at least $379/579$**. The seed flow with uniform edge weights has that value, certified above by the uniform law. Copy this flow into every first-factor fibre with the other factors fixed. Share each first-factor edge’s $1/15$ weight equally among its copies and give all other factors zero. Each added row misses at most two first-factor columns, so has weighted size at least $1-2/15>379/579$. Old comparable-pair flows can be routed along saturated chains if a former cover subdivides. This leaves divergence at each intermediate row unchanged. Hence the obstruction isolates frequency order even on a support admitting a substantially larger certificate. [Seed flow](petersen_base_certificate.json) · Exact verification

## 8. Reproduction and scope

Run these commands from this directory. The exponent checker imports the archived rational log, tangent and kernel routines read-only. The search supplies multipliers only; certification uses the saved rational inputs. The scripts use the specified interpreter, NumPy, SciPy and the standard library.

~~~sh
PY=python3
"$PY" verify_improved.py
"$PY" width_checks.py
"$PY" adversarial.py
"$PY" order_search.py
"$PY" flow_study.py
"$PY" geometry.py
"$PY" fixed_point.py
"$PY" sorting_obstruction.py
"$PY" verify_certificates.py
~~~

The 1–8 bit benchmark provides exact minima across the exhaustive small supports and named hard supports. The larger graph product is a separate analytic stress test for sorted coordinates. Across unrestricted supports the Prefix infimum is zero by §7, and the Element infimum is zero already on two points. Cone fails the requested threshold on the three-cube. The source-dependent Routed rule cleared the finite benchmark; its unrestricted guarantee remains open here. No universal improvement on the Frankl frequency constant follows from these tests.

[Selected verification output](checked-output.txt)
