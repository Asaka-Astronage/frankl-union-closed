# Adaptive cuts and partially disclosed records

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**Neither route passes the gate.** A five-member uniform union-closed family gives a simultaneous exterior counterexample for every ordinary arity, every unordered-count arity, every common cut density and every positive late probability for a disjoint-count return. With the Track 2 price equations the best possible one-site exterior for C1 or unordered counts on this family is **−0.141278371539…** at $p=.389105$. The disjoint sampler can reach zero by copying the identity. That endpoint has zero local margin.

Adaptation does change the local calculation. With shared prices, even announcing the zero/live rate and permitting a separate density for each rate leaves a directed exclusion on the inherited copied and unexposed rows. Permitting different prices by rate gives a positive algebraic score at .391. The exterior counterexample applies to that choice as well. All logarithms below are natural.

## 1. The one-site kill gate

Let $P$ be the uniform family's projected input law on $V$, $H_E=H(X_E\mid X_V)$, $C_Y=E\log|\mathcal F_{V,Y}|$, and $\phi(Y)=C_Y-H_E$. For any supported output,

$$
 \phi(Y)=E_Y\log P-E_P\log P,\qquad
 \phi(Y)+\operatorname{CE}(Y,P)-H(P)=0.
$$

Use the Track 2 normalization

$$
 X_E^*=B\phi(G)+L\phi(W)+\sum_j w_j[\phi(U_j)+K_j^{\rm or}],
 \quad \gamma=1-2p,\quad s=1-p,\quad
 L=\gamma T,\quad B=T-1+2s\bar a/\gamma ,
$$

where $B,T,L,w_j\ge0$, $\sum w_j=1$, $a_j=2^{-j}$, $\bar a=\sum w_ja_j$, and $j\ge2$. The pool can include multiple channels at an arity. $G$ is the independent pair's union and $W$ is the two-arm common word. For the original channels this is the paper's (5.1) exterior after using $C_G=L_E+\lambda+\Xi_E+I_0$, $A_E=(1+\gamma)H_E-L_E$ and the price equations. The receipt-specific orientation terms below give the exact balances for the changed channels. [Original definitions, §§5–6](https://hexagonmath.org/2612.01098v1) · [Track 2 ledgers](../hybrid_k_attack/README.md)

**Take $\mathcal F=\{0,1,2,3,7\}$ and retain bit 2 alone.** This is family code 143, projection mask 4. Its fibre sizes are 4 and 1, the target omission probability is $m=4/5$, and its occurrence frequency is $1/5$. Write $u=m(1-m)$. On any one-bit projection with $1/2<m<1$, an output with omission probability $z$ contributes exactly $(z-m)\log[m/(1-m)]$. Every orientation, between-site correlation and future-count term vanishes. A prefix-adaptive rule acts at the empty history here. It can know the input law and use independent coins.

| Channel | $(m-z)/u$ |
|---|---:|
| Base $G$ | $1$ |
| Common $W_2$ with copy probability $t$ | $1-t$ |
| Ordinary $j$-return | $1-2a_j$ |
| Disjoint counts and ordered copy, $K_{V\setminus C},X_C$ | $(1-t)(1-2a_j)$ |
| Unordered coordinate counts $K_C$ | $t(1-2a_j)+(1-t)(m-m^j)/u$ |

For an ordinary return, zero count forces omission, double count forces presence, and a split has omission probability $2^{-j}$. A symmetric exterior OR receipt preserves the fair orientation on a one-bit split. The disjoint sampler copies the input on a cut and sees its count otherwise. The unordered sampler sees the count on a cut and draws independent inputs otherwise. These calculations are simultaneous on the same base family. More generally, a common union contains its first posterior draw, whose unconditional law is $P$. Even publishing additional history to the completer can only give a nonpositive common fibre here. Directed signs

**C1 and unordered counts.** Since $1-2a_j\ge1/2$ and $m^j\le m^2$, either normalized pool contributes at most $-u\log[m/(1-m)]/2$, even with free nonnegative $B,L$. This is $-.11090354888959\ldots$ at $m=4/5$. The other channels cannot compensate it. This settles arbitrary predictable cut densities, remaining-entropy rules and coordinate ordering in C1 with its ordinary pool. It permits root choices of $T,w$ based on the law. There is only one retained index to order.

There is a sharp priced version. Drop the nonpositive common term and minimize $B+1-2\bar a$ subject to $B\ge\max(0,2s\bar a/\gamma-1)$. The minimum is $p/s$, attained at $\bar a=\gamma/(2s)$ throughout $.389105\le p<.5$. The two linear pieces have opposite slopes, and any mean in $(0,1/4]$ is attainable with at most two dyadic arities. Thus the exact supremum on this witness, over either ordinary or unordered pools and their mixtures, is

$$
 \boxed{-m(1-m)\frac{p}{1-p}\log\frac m{1-m}} .
$$

Attain it with $B=T=L=0$ and, for unordered counts, full cut. At .389105 the weights can be $w_2=55253/122179,\ w_3=66926/122179$. On either individual high bit of the 100-member lift, $m=31/50$ gives a supremum of $-.0734633971751\ldots$. [Exact arithmetic](witnesses.py)

**Disjoint counts.** For any fixed mixed configuration, equality on the singleton requires $B=0$, every positive pool weight on a fully copied disjoint channel, and either $L=0$ or full copy for the common word. Every positive late weight gives a strict deficit, however small. With these full-copy endpoints the returned words are original inputs, the common score is zero, and the disjoint copied-site price is one. Its local score on the locked arm is $(1-1)O_i=0$. Thus the only fixed configurations surviving this exterior test also fail strict pointwise positivity. If the configuration itself switches by instance, equality forces identity and zero site score on this particular one-site input. The fixed-configuration conclusion uses a common choice across instances.

**A genuinely late unordered fibre.** Take the ten-member four-bit product $\{0,1,2,3,7\}\times\{0,1\}$. Retain bit 2 and the new independent bit. Put only the new bit in $C$. Its count is nonconstant and its early orientation is exactly zero. The late target has omission $m^j$ conditional on any early count, with the same 4-to-1 fibre ratio in both early words. At $j=3$ the exterior for this return alone is $-36\log(4)/125=-.3992527760025\ldots$. Witness calculation

The gate asks for signs on unrestricted uniform families and projections. Even if the singleton must arise from the prior deletion rule, the 256-member witness with fibres 160 and 96 has one genuine survivor, target conditional entropy .5198603854 and maximum exterior marginal entropy .0804848371. The same table applies at $m=5/8$. These families have high-frequency exterior sites. An exterior theorem restricted to a frequency cap on **every** site has different hypotheses. Rechecked survivor · [Construction](../yz_squeeze_hybrid/exterior_witness.py)

## 2. Exact balance for a history-dependent cut

Draw the original pair $X,Y$ independently, $K=X_V+Y_V$, and use independent coins for the policy. Let $S$ record the final mask and any published history or order used for posterior resampling. Given $S,X_C$, draw two independent retained completions from the **actual conditional law of $X_V$** and take their union $W$. All returned words have support in the projection. In the finite count-prefix experiment the scheduler sees past $K$ and passes only the mask and copied input to the completer. Publishing the count history to the completer gives a different channel covered by the same identity with that history in $S$.

The common balance, before any estimate, is

$$
 H_E-C_W =
 D(P_W\Vert P)+I(W;S)-I(X_V;S)
 +H(W_{V\setminus C}\mid W_C,S)-H(X_{V\setminus C}\mid X_C,S).
$$

Indeed $\operatorname{CE}(W,P)=D(P_W\Vert P)+H(W)$. Expand $H(W)-H(X_V)$ conditional on $S$ and cancel the identical laws of the copied bits there. The late conditional entropies expand in any order fixed by the transcript. **Omitting the selection term $-I(X_V;S)$ introduces an error of exactly $I(X_V;S)$** even with correct posterior resampling. The identity also covers a data-dependent permutation recorded in $S$.

For mask-only $S=M$ and fixed exposure order, the paired split itself survives. Form the normalized reference

$$
 R(w,b)=P(w)\prod_i P(M_i=b_i\mid W_i=w_i,M_{<i}=b_{<i}).
$$

Reverse summation gives normalization, using any normalized binary kernel on null histories. Changing reference from $P\otimes P_M$ to $R$ gives

$$
 D(P_W\Vert P)+I(W;M)
 =D(P_{W,M}\Vert R)+\sum_i I(M_i;W_i\mid M_{<i}).
$$

Read the right-hand divergence by first revealing masks and copied bits, then the remaining bits in reverse exposure order. Its nonnegative conditional increments are the stopped and late divergence terms. The rank information uses the conditional probabilities in this experiment. Both the input selection term and the late input entropies above remain in the balance.

For a count-based allocation of any returned word $U$, let $D=K_{<i},J=U_{<i}$ in the recorded read order. Against the input prefix forecast $P_i$, set

$$
 R_i=E[-\log P_i(U_i\mid J)]-H(U_i\mid D,J,S),\qquad
 e_i^{\rm ref}=E[-\log P_i(X_i\mid X_{<i})].
$$

Here $P_i$ is evaluated on the actual predecessor set without conditioning the input law on the selected mask. The product of input forecasts along every realized permutation equals $P(X_V)$, so $\sum_i e_i^{\rm ref}=H(P)$. Using $H(X_i\mid X_{<i},S)$ instead leaves a missing total debit of $I(X_V;S)$. For any matched orientation prices $d_i$ (expectations implicit), put

$$
\begin{aligned}
 \ell&=\sum_i I(U_i;K_{>i}\mid K_{\le i},S),\\
 K^{\rm or}&=\sum_i d_i-\operatorname{TC}(U\mid K,S)-\ell,\\
 S_i&=H(U_i\mid D,S)+R_i+I(K_i;J\mid D,U_i,S)-e_i^{\rm ref}-d_i .
\end{aligned}
$$

Interleaving $U_i,K_i$ gives $0=\phi(U)+K^{\rm or}+\sum_i S_i$. The excess of the pre-debit site sum over $\operatorname{CE}(U,P)$ is $\sum_i H(U_i\mid K_{\le i},S)-H(U\mid K,S)=\operatorname{TC}+\ell$. For the ordinary sampler in our audit, all $j$ draws are fresh given the original $(K,Z_E)$. Even conditional on the mask, the individual output bit still omits with probability $a_j$ on a split, so its future-count leakage is zero. The whole returned word can still depend on $S$ given $K$. The calculation uses its actual conditional total correlation and aggregate debit $A_j[2\operatorname{TC}(X_V)-\operatorname{TC}(K)]$.

**Future counts can leak for the adaptive common word on this count ledger.** In each exact cell below, two complete counts agree through the focal read and have positive posterior mass. Bits use zero-based indices and $K$ is encoded as $\sum_i3^iK_i$. Section 4 specifies the policies.

| Policy | Family | Mask, focal site | Complete $K$ | Two focal omission probabilities | Using count prefix only |
|---|---|---|---|---|---|
| Count prefix | $\{0,3,5,7,15\}$ | $C=6,\ i=3$ | 13, 14 | $5/8,\ 1$ | $443/632$ |
| Copied-prefix forecast | $\{0,3,5,7\}$ | $C=3,\ i=0$ | 10, 4 | $1/2,\ 99/100$ | $297/398$ |

Strict concavity of binary entropy gives positive conditional mutual information in each cell. The common balance above integrates out the unused counts. A count-conditioned allocation must pay the corresponding leakage. [Fraction enumeration](leakage.py) · Exact posteriors

## 3. Pointwise minimax and what the policy observes

### Different densities for the two rates, shared prices

Fix $m=.610895,\ q_0=.6845,\ q_1=.85545$. Both rates meet the focal entropy and feature tests in the inherited interval harness. At each rate include its **copied and unexposed** parity records. Give the strategy the rate label, separate $t_0,t_1\in[0,1]$, shared $B,L,w$, and all ordinary arities $j\ge2$. In this game the two records of the **same rate** use its density. The formulas include the ordinary returned-xor price at $j=2$. These are the calibrated limiting rows from Track 2. [Row construction and endpoint comparisons](../yz_squeeze_hybrid/README.md) · [Interval column definitions](../yz_squeeze_hybrid/certify_records.py)

Write $b=m/q,\ e=bh(q),\ v=b^2,\ b_q=vh(q^2)-e,\ d=h(m^2)-h(m),\ c_q=m(1-q)\log[q/(1-q)]$. Denote the homogeneous and informative ordinary columns by $H_j,F_{qj}$, where

$$
 H_j=h(m^2+2a_ju)-h(m),\quad
 F_{qj}=v h(q^2+2a_jq(1-q))+(1-v)h(a_jz)-e-A_j O+\mathbf1_{j=2}P_2 .
$$

Here $u=m(1-m),\ z=2mq/(m+q),\ A_j=h(a_j)/\log2,\ O=2[h(m)-e]-I_K$,
$I_K=2h(m)-2u\log2-vh(q^2)-v(1-q^2)h(2q/(1+q))-(1-v)h(z)$, and
$P_2=(1-v)[(1-z/4)h((1/2-z/4)/(1-z/4))-(3z/4)h(1/3)-(1-z)\log2]$.
Set $J(t)=h(tm+(1-t)m^2)-th(m)-(1-t)h(m^2)$. The required scores are

$$
\begin{aligned}
 U_q(t)&=tE+(1-t)F(q)+LJ(t),\\
 E&=Bd+\sum_jw_jH_j,\qquad F(q)=(B+L)b_q+\sum_jw_jF_{qj},\\
 D_q(t)&=Bb_q+\sum_jw_j F_{qj}+L(1-t)c_q .
\end{aligned}
$$

$U_q$ is the unexposed score and $D_q$ the copied score. The homogeneous score is $Bd+\sum w_jH_j+L[J(t)+(1-t)d]$.

**The worst unexposed rate is independent of $t$ at fixed prices.** Let $q_*$ minimize $F(q)$ and take $t=t_{q_*}$. If all original scores were positive, both $U_{q_0}(t),U_{q_1}(t)$ and $D_{q_*}(t)$ would be positive. For the other rate even the optimistic $D_q(0)$ would be positive, since $Lc_q\ge0$. This converts an arbitrary two-density strategy into one of two one-dimensional necessary tests.

For every $.389105\le p<.5$, hold the focal $m$ fixed. The price equation implies $L=\gamma(B+1)-2s\bar a$. Consequently the linear slack

$$
 (2m-1)(B+1)-2m\bar a-L\ge0
$$

is valid throughout, since the difference is $2(m-s)(B+1-\bar a)$. On each cut interval the checker uses endpoint bounds for affine columns and a supporting tangent for the concave $J(t)+(1-t)b_q$. It includes $j=2,\ldots,40$ and the inherited binary-entropy continuity bound covering every $j\ge41$. A nonnegative combination of the four necessary rows and the slack has **every** coefficient of $(w_j,B,L)$ strictly negative. The four row multipliers are normalized to sum to one.

| Worst late intercept | Closed intervals covering $[0,1]$ | Largest normalized upper bound, rounded toward zero |
|---|---:|---:|
| $F(q_0)$ | 69 | $-1.20133\times10^{-7}$ |
| $F(q_1)$ | 67 | $-1.20133\times10^{-7}$ |

This excludes strict positivity with separate $t(q)$ and shared prices in this pointwise game. The replay checks interval coverage, nonnegative integer multipliers and all outward Decimal signs without solving an LP. [Checker](certify_game.py) · [136 explicit duals](dual_boxes.csv) · Replay results

The rounded rate **.8500** changes the numerical question. At .389105, $t=.5411,\ T=4.5483,\ w_4=1$ gives all five homogeneous/copied/unexposed scores for $q=.6845,.8500$ at least **+.00001556637**. Also, deleting the copied records permits a positive homogeneous early endpoint on the two unexposed rows. An active pair at one optimizer does not by itself certify the global maximization over cuts and prices. Directed rounded-rate check · Unexposed-only numerical experiment

### What extra information or prices buy locally

| Change to the pointwise table | Explicit strategy | Certified minimum score exceeds |
|---|---|---:|
| Distinguish copied from unexposed records, keep shared prices | $p=.390,\ q=.6845,.8551,\ t_{\rm copied}=.01,\ t_{\rm unexposed}=t_{\rm hom}=.99,\ T=1.9774,\ w_3=1$ | $+.00032474050$ |
| Choose $T$ by rate, use one density and arity | $p=.391,\ q=.6845,.85489,\ T_{\rm low}=T_{\rm hom}=.89,\ T_{\rm high}=50,\ t=.5,\ w_3=1$ | $+.00372158164$ |

These are evaluations of the inherited formulas with the indicated labels supplied to the decision maker. Actual prefix selection can change the conditional law, common rank and input entropy. At a zero/live record $q$ is the *nonzero atom* of the random input forecast. The realized forecast can also be zero, and the unexposed marginal can be $m$ at both rates. The positive table values have the strict negative singleton exterior of §1. All signs and parameters

A price chosen once for the whole experiment gives a weighted sum of whole-word balances. Changing the price of individual site increments incurs another term. For a path with cumulative prefix log loss $A_i$, $A_0=0$, the exact weighted sum is $c_nA_n+\sum_{i<n}(c_i-c_{i+1})A_i$. Apply this to output and input paths separately. The extra prefix terms or an equivalent whole-word sampling law must be included to use $T(q)$ or $w_j(q)$ in a balance. At a singleton the root already gives the exact obstruction even when its prices are freely optimized.

### Mixing the rates at one coordinate

There are two distinct realizations, both on rational, union-closed high support.

* **One target, two public read depths.** Take nested live indicators $B_1\le B_0$ with $P(B_k=1)=m/q_k$. The target omits with probability $q_1$ on $B_1=1$ and zero otherwise. Given coarse marker $B_0$, the live omission is exactly $q_0$. Given $(B_0,B_1)$ it is exactly $q_1$. In bit order coarse, fine, target, the support is $\{4,5,3,7\}$. A shared public draw of read depth mixes the two forecast laws at **one coordinate** with the same depth for both iid arms. A policy observing that depth can distinguish the cases. A product of two separate focal constructions instead places the rates at different coordinates and permits a law-aware policy to distinguish their indices.
* **One target, privately sampled type.** Give each input a fair selector $b$. Given $b$, let it be live with probability $m/q_b$ and omit with probability $q_b$ on live. Each type has target marginal $m$. Independent arms have different selectors with probability $1/2$. The mean fine conditional union entropy is $\frac14\sum_{a,b}m^2h(q_aq_b)/(q_aq_b)=.42795500024488\ldots$. Sharing one selector for the pair gives $\frac12\sum_a m^2 h(q_a^2)/q_a^2=.42352207603703\ldots$. The gap is **+.00443292420784**. Mixing the input laws before taking iid arms changes the row.

Any such rational masses on union-closed support lift to uniform input by keeping one full private-tag word per high fibre and giving each extra member its own missing tag. The union of distinct omissions has all tags. These examples realize the forecast laws. The receiver calibration in a full parity row needs the additional structure in Track 2. The two-rate upper certificate uses separately required records and makes no hidden shared-selector assumption. Exact supports, masses and entropies

## 4. Finite-family checks

The audit uses $p=.390,\ T=1.9774,\ j=3,\ w_3=1$ for all four configurations. It checks two adaptive common samplers with an ordinary full-receipt pool, and the two C2 pools with a static .53 common cut. Coordinates are put into the least family-code labeling under permutations within $V$ and within its complement. This fixes an exposure order from the law and permits exact reuse of isomorphic cases. All labeled family/projection pairs are counted.

* **Count prefix.** At exposure index $i$, copy with probability $1/4+P(X_i=0\mid K_{<i})/2$. The published mask is computed on the original pair.
* **Copied-prefix forecast.** Copy with probability .99 when the current input omission forecast given the previously copied bits equals its marginal, and .01 otherwise. Integer counts decide equality. The public mask can convey information about $X$.
* **Disjoint counts.** At independent public cut density .53, the receipt is $(K_{V\setminus C},X_C)$. The price is 1 early and $j$ late. The fair-split divergence bound for a fixed cut gives $K^{\rm or}\ge(j-1)I(X_C;K_{V\setminus C}\mid K_C)+jI(X_{V\setminus C};K_C\mid X_C,K_{V\setminus C})$. This includes the late leakage. The proof compares the joint conditional arm entropy $H(X_C\mid K)+jH(X_{V\setminus C}\mid X_C,K_{V\setminus C})$ with independent fair split orientations and applies data processing through union.
* **Unordered counts.** Use the coordinatewise vector $K_C$ at the same density. The early term is $A_j[2\operatorname{TC}(X_C)-\operatorname{TC}(K_C)]-\operatorname{TC}(U_C\mid K_C)$ at fixed $C$. Independent posterior trials give the ordinary early orientation inequality on this projection. On late sites the score is input-reference cross entropy at the joined prefix minus the input conditional entropy. Adding these late scores to the early balance leaves $\phi(U)+K_C^{\rm or}$ in the exterior.

Adaptive common reads use exposure order for copied sites and reverse order for late sites. C2 checks use increasing order separately within each part. All eligible posteriors are summed. The adaptive common and ordinary chains use the actual selected laws. The partial-receipt protocols reuse Track 2's finite return tables. [Audit code](finite_audit.py) · [Prior orientation proofs and conventions](../hybrid_k_attack/README.md)

| Protocol | Min $X_E^*$, 3-bit | Negative / 847 | Min $X_E^*$, 4-bit | Negative / 74,385 | $X_E^*$, both high bits of lift |
|---|---:|---:|---:|---:|---:|
| Count prefix | −.570675 | 114 | −.878666 | 12,990 | −.553830 |
| Copied-prefix forecast | −.537867 | 126 | −.892898 | 14,466 | −.560836 |
| Disjoint counts | −.494085 | 111 | −.686631 | 8,938 | −.463952 |
| Unordered counts | −.691715 | 126 | −1.020506 | 14,370 | −.634071 |

Exterior enumeration covers all 121 and 4,959 uniform UC families and every nonempty retained projection. The empty projection has zero exterior and no site terms. Negatives use the threshold $-10^{-12}$. All 3-bit minima occur at code 143, mask 4. All 4-bit minima occur at code 34959, mask 12. The uniform lift check constructs 100 members, checks all pair unions, and tests its two designated high bits jointly and separately.

The common stopped/late chains and mixed site balances were checked on every 3-bit family and 32 seeded four-bit families with all projections. The partial-receipt residuals were checked exhaustively in both dimensions. The largest checked residual was **$8.003\times10^{-15}$** rounded up, and the largest on the lift was below $1.52\times10^{-15}$. The selection information reached .0792964 nats for the count-prefix rule and .6244664 for the copied-prefix rule on four bits. Maximum disjoint future-count leakage was .01361346. Both conservative C2 orientation minima agree with zero to within $1.4\times10^{-15}$. The negative mixed exteriors include the actual fibre costs. Aggregates and lift · [Three-bit cases](cube3.csv.gz) · Four-bit cases

## Reproduction and scope

Run in this directory. The interval checker proposes duals with HiGHS and verifies the integer witnesses in Decimal arithmetic. The standalone replay uses the saved witnesses. The cube runs enumerate finite probabilities with floating-point entropy. The singleton signs, nested laws and leakage counterexamples have separate analytic or rational proofs.

~~~sh
py=python3
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
"$py" -B certify_game.py --replay
"$py" -B witnesses.py
"$py" -B leakage.py
"$py" -B finite_audit.py
~~~

The combined gate closes C1 with a normalized ordinary pool and C2 with the specified receipts and nonnegative Track 2 prices. There is no surviving frequency ceiling to measure. The pointwise certificate concerns the stated rate-labeled matrix. The singleton theorem supplies the obstruction for genuine prefix policies. Transferring a signed fibre to a different exterior, or imposing the global frequency hypothesis on all exterior sites, changes the mathematical problem.
