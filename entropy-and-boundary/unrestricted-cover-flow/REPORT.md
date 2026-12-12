# Phase 15, Track 4 · Unrestricted cover flows

**Literature update, 13 December 2026.** Yang and Zhang report a strict bound of 0.38880. Later public drafts report strictly higher constants, including Correia’s 0.40111 and Long’s 0.4016611. The 0.38890 figure is a separate certificate for the deletion method. [Yang–Zhang](https://hexagonmath.org/2612.01098v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long, dated draft](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

## 1. Findings and scope

The most useful entropy gain I found is **finite-size**. For every active finite union-closed support of size \(M\), including supports without the empty row, the following hold using the scalar input identified in §3.

| Size | Certified fixed-support conclusion |
|---|---|
| \(M\le 2^{20}=1,048,576\) | \(V>0.39000\) |
| \(M\le 2^{23}=8,388,608\) | \(V>0.38911\) |
| Unbounded | Explicit two-protocol entropy prices at \(0.3828852549667978\) |
| Unbounded, using Yang–Zhang Theorem 1.1 | Rational filter/flow construction at \(0.38880\) |

The two finite bounds use the **cross entropy on two leading bits** and an entropy estimate on the remaining bits. Their constants do not survive \(M\to\infty\). The last two rows use pre-existing inequalities. I have no universal improvement over 0.38880 and no proof of Frankl. I make no priority claim for the results here.

There are direct half certificates for inclusion height at most four, at most seven active columns after merging copies, at most 22 rows counting the adjoined bottom, and generator incidence at most two. The graph certificate works even where no bounded number of coordinates can carry a half certificate. There is also a different sequence tending to half on which **every exact optimizer uses every coordinate**. Sections 5–8 give the proofs and stress tests.

### Conventions

Write \(F\) for the support, \(M=|F|\), \(n=|\bigcup F|>0\), and \(d_i=|\{A:i\in A\}|\). A row is encoded by the sum of its bit powers, beginning at bit 0. A family code is the sum of \(2^A\) over its row masks. All reported weight lists are normalized by their sum. All entropy units are nats.

An upper set here need only be upward closed. Its union closure is automatic. It need not be meet closed, principal, or a lattice. The nonempty upper sets of the Boolean square include the two singletons together with the top, without their meet. A UC support with bottom is a lattice with join given by union, and meet the largest row inside the intersection. Adjoining the empty row can only lower \(V\), by extending any monotone law by zero. Equivalently the old family is an upper set of the enlarged one. Thus a half certificate on the enlargement works on the original family. The height \(h\) below counts strict inclusions after adjoining the empty row, equivalently the maximum number of **nonempty** members in a chain. Inactive bits are ignored. Identical columns can be collapsed and weight split back arbitrarily since this preserves all comparisons and the row scores.

## 2. The exact game and its constructive form

For a distribution \(w\) on ground elements let \(g(A)=\sum_{i\in A}w_i\). Put \(V_w=\min_U \overline g_U\), the minimum over nonempty upper sets. A nondecreasing probability vector \(p\) on rows is a mixture of uniform upper-set laws. Indeed integrate the indicators of its positive superlevel sets over the level and weight each normalized layer by its size. Conversely each such mixture is monotone. Finite minimax therefore gives
\[
 \max_w V_w=V=\min_{p\ {\rm monotone}}\max_i m_i(p),
 \qquad m_i(p)=\sum_{A\ni i}p_A.
\]
For a proposed \(c,w\), connect the source to each row with capacity \((c-g)_+\), each row to the sink with capacity \((g-c)_+\), and use upward covers with capacity greater than the sum of all finite terminal capacities. Any competitive cut has a source-side upper set \(U\), and its capacity minus the total source demand is \(\sum_U(g-c)\). Max flow saturates exactly when \(V_w\ge c\). The internal flows then give \(g+\operatorname{out}-\operatorname{in}\ge c\). Conversely summing these inequalities on an upper set gives the cut tests. Comparable jumps may be replaced by any saturated paths.

A single cut decides a **fixed level**. To minimize the ratio exactly, `game.py` starts at the full mean, then replaces the trial by a violating cut's mean until there is no decrease. The top is forced to the source side. In cleared integer units maximize total deficit times \(M+1\) minus cardinality. This gives the smallest-cardinality maximum-deficit cut. At the final mean it gives the **unique inclusion-smallest minimizing filter**, since intersections and unions of minimizers are minimizers by modularity and contain the top. The same holds at a fixed deficit level. For trial levels \(c_1<c_2\), apply optimality to the intersection at \(c_1\) and union at \(c_2\). Adding gives \((c_2-c_1)|U_1\setminus U_2|\le0\). Thus changed cuts shrink as the trial decreases, giving at most \(M+1\) calls. Orbit quotients use physical cardinalities and scores with multiplicities. The unique smallest cut is invariant, so an invariant closure network loses nothing.

The solver keeps a list of filters, maximizes the minimum of their means, and adds the actual worst filter when necessary. At termination a convex mixture of tested filters has every marginal at most the returned value. Together with separation this proves equality. Each failure adds a new filter. HiGHS proposes supports and tight equations only. Fractional Gaussian elimination and exact inequalities check both simplex sums, signs, primal and dual payoffs. In the saved records `T` lists the minimal **row masks** of the smallest tight filter, `law` lists mixture masses and antichains, and `path` lists the restricted ceiling and separated floor at each iteration. For fixed rules `scores` lists the fraction, antichain and cardinality. The two columns of the path need not be monotone together. A single frequency-maximizing coordinate of the uniform law is not in general optimal.

**Product facts.** For disjoint ground sets the value of a product is the maximum factor value. Lift a factor certificate fibrewise for the lower bound and use independent optimal laws for the upper bound. For fixed weights the floor is the sum of the factor floors times the respective factor masses. Every nonempty section of a filter is a filter and the product of minimizers attains the sum. For positive factor masses any minimizing filter has minimizing nonempty sections in every direction, hence contains the product of the smallest minimizing filters by successively replacing coordinates.

**Global equivalence and an algorithm for a uniform theorem.** This is the [Phase 14 transfer](../coupled-record-audit/TRANSFER.md) with a finite implementation. For monotone \(p\), decompose \(p^{\otimes k}\) into its uniform superlevel laws. They are UC and block symmetric. By the conditional variance identity the sum over \(i\) of the expected squared errors of the one-block marginals on the sampled layer is at most \(n/(4k)\), using the empirical block means. Some layer achieves that bound. If \(t=\max_i m_i(p)<c\), take \(k>n/(4(c-t)^2)\) to contradict a universal uniform lower bound \(c\). The opposite inequality of infima follows from uniform laws being monotone. This gives the **weak** bound \(V\ge c\) even if the uniform result is strict.

For rational \(c\) one can construct rational weights without computing the optimum. Start with the full filter and choose any vertex of the simplex cut out by the accumulated inequalities at \(c\), e.g. the lexicographically first. Separate and append a violated filter until feasible, then route integral demands after scaling. If a restricted system were infeasible, its finite dual would give just the rational \(p,t<c\) used above. This terminates and specifies a weight and flows for every input. Taking [Yang and Zhang, Theorem 1.1](https://hexagonmath.org/pdf/2612.01098v1#page=2) as an external computer-assisted input gives \(c=243/625\). I did not replay their ancillary interval calculations. This conversion does not interpret their signed identity as a single self-coupling.

## 3. A coordinate-preserving entropy bridge

### Inputs and the exact deficit

Let \(X\sim p\), \(Z\supseteq X\) be supported, and \(q=\mathcal L(Z)\). If \(p\) is positive on the outputs,
\[
 H(p)-H(q)=D(q\Vert p)+\mathbb E\log(p_Z/p_X).
\]
This follows by expanding the divergence. For monotone \(p\), positivity holds automatically and the log is nonnegative pointwise. Entropy equality implies \(q=p\), hence \(Z=X\) almost surely by cardinality. For unions of two copies it then forces identical arms. The log term is zero on a uniform positive support, also on the diagonal for any law. With iid copies it is positive for a nonconstant mass function on the positive support, by pairing a smaller positive mass with the top. There is no uniform positive lower bound from this term. Even a strict KL loss on a nonconstant iid experiment must be quantified relative to entropy. No raw positive entropy growth is possible on these monotone inputs. A strict-growth implication below a cap excludes such inputs. It does not improve the underlying scalar inequality just by imposing monotonicity.

Here is the precise external scalar input. Use [Costa and Sadhu, §6, equations (34)–(36) and Proposition 6.3](https://arxiv.org/pdf/2610.02295#page=14), which treats Liu's conditionally iid protocol. Set
\[
 b=0.6171147450332022,\quad c_0=1-b,\quad
 \alpha=1/(2b)+1/800000000,\quad \beta=1-\alpha,\quad
 \ell=1409/2000,\quad \tau=\ell^2 .
\]
Let \(h_2\) be binary entropy. For a law \(P\) on omission forecasts, mean \(m\), and any mixture \(\nu\) of squares of laws with resulting marginals \(P\), the cited inequality is
\[
 \alpha E_{P^2} h_2(xy)+
 \beta E_\nu h_2(xy+\tau x(1-x)y(1-y))
 \ \ge\ (m/b) E_P h_2(x).
 \tag{1}
\]
I did not independently rerun the external lemma’s appendix. The two-site enclosures below are separate calculations.

### Coupling, paths and prices

Choose a reveal order. Protocol 0 draws iid arms. Protocol 1 uses a fresh shared fair sign at each coordinate. For each arm with conditional **presence** probability \(s\) given its own preceding bits, sample independently conditional on the signs using probability \(s\pm\ell s(1-s)\). These probabilities are valid and average to \(s\). Each arm has law \(p\), and the preceding histories are iid conditional on past signs. Thus the two omission forecasts have exactly the type of law in (1). Use probabilities \(\alpha,\beta\) to choose the protocol once for the whole word. Write \(q\) for the resulting union law. With \(e_i=H(X_i\mid X_{<i})\), conditioning each union bit on both arm histories and on the protocol, then applying (1), gives
\[
 H(q)\ge b^{-1}\sum_i(1-m_i(p))e_i.
 \tag{2}
\]
For the conditional bit, the shared sign integrates to the additional \(\tau\) product in (1). Only marginal forecasts of an arm under the **unconditioned** protocol are used.

For any positive \(p\) on \(M>1\) rows, choose a saturated path from the first arm to the union. Write \(\lambda_{AB}\) for the probability it traverses \(A\lessdot B\). Put
\[
 w_i=e_i/H(p),\qquad
 f_{AB}=\frac{b\lambda_{AB}}{H(p)}
       \frac{\log p_B-\log p_A}{p_B-p_A},
\]
using \(1/p_A\) at equality for the quotient. These are nonnegative. Traffic divergence is \(p-q\). Rearrange (2) and telescope the log increments along the paths to obtain
\[
 p\cdot(g_w+\operatorname{div} f)
 \ \ge\ c_0+bD(q\Vert p)/H(p).                    \tag{3}
\]
In particular this preserves conditional-entropy weights and explicitly upgrades the [Door 5 iid construction](../coupled-record-audit/FLOW-AND-PAIRS.md). For monotone input one can drop the flow and retain the lower bound on \(w\cdot m\), even for zeros by restricting to the positive upper set. For a point mass at the top use any active coordinate.

To obtain the **rowwise** result from the actual prices, let \(p=(1-\eta)y+\eta\,\mathrm{Unif}(F)\). Map the row simplex variable \(y\) to the face supported on the least balances computed at \(p\). For fixed \(0<\eta<1\) the histories on feasible prefixes and the log slopes are continuous, so this has closed graph and nonempty compact convex values. Kakutani gives a fixed point. At it (3) is at most \((1-\eta)\min_A(g+\operatorname{div}f)(A)+\eta\) on the left since the uniform divergence sums to zero. The resulting floors are at least \((c_0-\eta)/(1-\eta)\). Summing the row inequalities over the principal upper set of an edge's head bounds the price on the edge by \(M\) times one minus that floor. Compactness as \(\eta\downarrow0\) gives actual prices at \(c_0\).

There is also a finite algorithm. Maintain a restricted game of weight proposals against filter proposals. When its value is below the target, the minimizing mixture defines a monotone \(p\). At \(c_0\) use the \(e_i\) response above, rounding finely enough for the exact pairing to clear the target. The KL term is strictly positive if this input is nonconstant, since the iid component strictly increases expected size. For any target already proved by other means one may instead use a unit vector at the largest marginal whenever rounding or the entropy response fails the pairing test. This includes \(0.38880\) and the finite targets in §4. With the value at least the target, separate the mixed weights and stop on success. Between new filters only finitely many weight additions are possible with a fixed rounding grid and the pure fallback. Every addition strictly beats the restricted dual pairing, and every new filter is distinct. This is the version in `entropy.py`. Its final rational check is independent of log precision.

For explicit raw query tests the same file computes the joint law exactly. For one ordered pair of words the density relative to iid is \(\alpha+\beta\prod_i(1+\tau r_i r'_i)\), with residual \(r_i=X_i-s_i\) and the partner's analogous residual. It checks the first marginal, path divergence, (3) by enclosures, and the pairing after downward rounding prices in units of \(10^{-12}\) and normalizing integer weights. Range-reduce positive rationals to \([1,2]\) by powers of two. Sum 26 odd terms of \(2\operatorname{atanh}z\), \(z=(x-1)/(x+1)\), with tail at most \(2z^{53}/(53(1-z^2))\). The log boxes and all downstream comparisons here use fractions. On code 235 the uniform raw minimum is only about 0.271154. On the 24-row example it is negative. Equation (3) is a paired inequality. The separate exact filter checks of the rounded entropy responses at 0.39 succeed on all 12 named inputs in [entropy.log](entropy.log) on the first proposal. This does not assert that a single entropy query always suffices.

## 4. Keeping the two-bit cross entropy

**Theorem.** Subject only to the scalar lemma (1) among external numerical results, \(V>39/100\) for \(M\le2^{20}\) and \(V>38911/100000\) for \(M\le2^{23}\).

Here is the proof. Suppose a monotone law has \(t=\max m_i\le c\), for one of the two caps. It cannot be deterministic, so (2) and the monotone entropy ceiling give \(t\ge c_0\). Work on the positive support. Reveal a coordinate of marginal \(t\) first.

**Low conditional entropy lemma.** For independent arms, if a site's conditional entropy in a fixed read order is \(e\le0.30\) and its marginal is at most 0.39, its union bit entropy given the two preceding arm histories is at least \(e\).

To see this, let \(X\) denote the conditional omission probability at this read, \(m=EX\ge0.61\). Size-bias by \(X/m\) and write \(a=-\log X\) under the biased law. Put
\[
 G(a)=e^a h_2(e^{-a}),\quad G(0)=0,\qquad
 G'(a)=-e^a\log(1-e^{-a})=\sum_{j\ge0} e^{-ja}/(j+1).
\]
Then \(e=m E G(a)\), and the union expression is \(m^2 E G(a+a')\) for independent biased copies. Zero omissions contribute zero before biasing. The positive exponential series makes \(G'\) log-convex by Hölder. Thus \(G'(a+z)/G'(a)\) is increasing in \(a\) for \(z\ge0\), proving convexity of \(G(G^{-1}(u)+z)\) in \(u\), extended continuously to zero. Two applications of Jensen give the lower bound \(m^2G(2a_*)\), \(G(a_*)=e/m\). This is a version of the independent product fit used in [Yang–Zhang §3](https://hexagonmath.org/pdf/2612.01098v1#page=6).

The following enclosure details complete the scalar check independently. Let \(x=e^{-a}\), \(x_0=0.845\). At \(a_0=-\log x_0\), \(0.61G(a_0)>0.30\) and \(0.61G(2a_0)-G(a_0)>0\). For \(0<a\le a_0\) write
\[
 B(x)=(1-x)(-G''(a))=1+(1-x)\log(1-x)/x.
\]
The checker verifies \(2.44B(x^2)>(1+x)B(x)\) on \([0.845,0.999]\) by 15,400 closed intervals of width \(10^{-5}\). For \(x\ge0.999\) and \(x<1\), \(1-x^2\le0.002\) gives \(B(x^2)\ge1-0.002\log(500)/0.998\) by monotonicity of \(-u\log u\) there, and \(B(x)\le1\). The same strict sign follows using \(\log(500)<7\). Consequently \(0.61G(2a)-G(a)\) is concave on this range in \(a\), with nonnegative endpoints. Since \(a_*\le a_0\), \(mG(2a_*)\ge G(a_*)\), as required.

**A second bit must exist.** If every other bit has conditional entropy at most 0.30 given the first, reading them in any order only reduces their conditional entropies. Use the iid union. Its full cross entropy against \(p\) is at most \(H(p)\). At the first bit its cross entropy exceeds the input entropy by
\(t(1-t)\log((1-t)/t)>0\).
Each subsequent conditional cross entropy is at least the conditional entropy given the preceding union, hence at least that given both preceding arm histories, hence at least the corresponding input conditional entropy by the lemma. This contradicts the ceiling, including when there are no other bits.

**The two-bit computation.** Choose the second bit with \(H(X_2\mid X_1)>0.30\), and from now on use the mixed protocol of §3. Use local letters \(a,b',c',d\) for the four probabilities in order \(00,10,01,11\), where
\[
 0\le c'\le b'\le t,\qquad
 a=1-t-c',\qquad d=t-b'.
\]
The inequality \(c'\le b'\) follows from maximality of the first marginal. Let \(J_{ij}\) denote one ordered pair probability on the four words. With \(p_i\) the cell masses, let \(r_i\) be the first bit minus \(t\) and \(s_i\) the second bit minus its conditional presence probability (\(c'/(1-t)\) or \(d/t\)). Then
\[
 J_{ij}=p_i p_j\{\alpha+\beta(1+\tau r_i r_j)(1+\tau s_i s_j)\}.
\]
This follows by integrating the two independent signs in time. Denote the union probabilities by \(q_i\). Enumerating the changes in the second arm's contribution gives
\[
 q_d-d=J_{ad}+2J_{b'c'}+J_{b'd}+J_{c'd},\quad
 q_{b'}-b'=J_{ab'}-J_{b'c'}-J_{b'd},\quad
 q_{c'}-c'=J_{ac'}-J_{b'c'}-J_{c'd}.
\]
The prefix cross entropy minus the input prefix entropy is exactly
\[
 \Gamma=\sum_{i=b',c',d}(q_i-p_i)\log(a/p_i).
\]
Projection need not preserve monotonicity. No sign on a projected mass ratio was assumed. A zero cell has zero union probability on the given UC support. In the rectangle relaxation a positive output on a zero input can be assigned infinite cross entropy.

[The interval verifier](prefix_bound.py) proves the following lower bounds. It also verifies \(h_2(t)>0.66\) by monotonicity up to one half.

| Cap | Lower bound for \(\Gamma\) | Boxes certified by gain | Boxes discarded by entropy |
|---|---:|---:|---:|
| 0.39000 | 0.149 | 702 | 68 |
| 0.38911 | 0.1515 | 1,029 | 111 |

For reproducibility, start at \(t\in[\lfloor 10^{12}c_0\rfloor10^{-12},c]\), \(b',c'\in[0,c]\). Trim by \(c'\le b'\le t\) and bisect a longest side until certified. All interval endpoints are multiples of \(10^{-12}\) with outward products and quotients. Logs of positive grid points use correctly rounded 40-digit Decimal natural logs, truncated on the grid and extended by two units on each side. Arguments in these calls are exactly representable decimals and log magnitudes are below 30. Bound each \(-p_i\log p_i\) above at the relevant endpoint or by \(0.367879441172\) when the interval meets the enclosed maximizer \(1/e\). Subtract the lower first-bit entropy to exclude boxes where the conditional entropy cannot exceed 0.30. In the gain calculation, when an input interval touches zero and the coefficient might be negative, use \((q-p)\log(a/p)\ge p\log p\) for \(p\le a\), also valid as a lower bound for the zero limit. Indeed \(a\ge d\) and intervals touching zero for the other two cells in this calculation have upper endpoint at most \(a\) once small enough. For full generality the negative-coefficient fallback is used only at zero-touching boxes where \(p\le a\) is ensured or the box is subdivided further. For nonnegative coefficients one just uses \(\log(a_{\min}/p_{\max})\). The executable checks all leaves and fails if refinement does not resolve the comparisons. See [exact run counts](prefix_bound.log).

**Finishing the comparison.** Let \(H_*\) be input entropy on the two-bit prefix. The full cross-entropy ceiling is \(H(p)\). For each later bit the conditional cross entropy is bounded below by its union entropy given the protocol and both histories, then by (1). Consequently
\[
 H(p)\ \ge\ H_*+\Gamma+\frac{1-t}{b}(H(p)-H_*).
\]
Here \(b=1-c_0\) again. As \(H_*>0.96\), the positive gain forces a nonzero remainder and
\[
 t\ge c_0+\frac{b\Gamma}{H(p)-H_*}>
 c_0+\frac{b\Gamma}{\log M-0.96}.
\]
At the two size limits the rightmost lower bounds exceed \(0.39001154\) and \(0.38912544\), respectively. The script compares fractions using the upper enclosure of \(\log 2\). This contradicts the respective assumed caps. Compactness yields strict inequality for \(V\). This uses the full-law monotone ceiling also valid on uniform input. The gain comes from retaining prefix information that would be lost by estimating every coordinate by (1).

### What remains of the entropy route

The proof here uses a constant lower bound for the gain on the first two sites. Dividing it by an arbitrarily large tail entropy loses the improvement. A plausible next calculation is to retain several sites until every remaining conditional entropy is below the low-entropy cutoff. The open step is to force the total cross-entropy gain to grow with the entropy of that prefix while retaining adequate control of the remaining sites. The signed ratios after conditioning preclude simply summing replicas of the first-site inequality.

## 5. Structural half certificates

### Direct jumps, lattices, and exact special cases

**Pair lemma.** If the rows missing both \(x,y\) inject into rows containing both by going upwards, use weights \(1/2,1/2\) and send \(1/2\) on each matched jump. Rows containing exactly one are already balanced. The converse for these weights is Hall's theorem, since the upward closure of unmatched demand records all its eligible destinations. The same works for one coordinate with unit weight. In particular a singleton or a two-element **member** works by adjoining it to every avoiding row. A hitting pair for the nonempty rows works by sending the bottom alone to the top. This also explains why a local Poonen-type weight valid on all UC families stable under adding a specified member works simultaneously on our filters.

**Breadth and planar diagrams.** Let \(C_i\) be the union of rows avoiding \(i\), with bottom adjoined. Each avoiding class is \(\downarrow C_i\). The meet of all \(C_i\) is bottom. A minimal hitting set for nonempty rows of size \(r\) has \(r\) private witness rows, one meeting it at each individual point. Their join is irredundant. Hence join breadth at most two implies a hitting pair. This also follows for meet breadth by the \(C_i\) observation.

For clarity, three private rows would give a copy of the three-cube under joins. The three rows and their three pairwise joins form a six-crown. On deletion of a doubly irreducible element of a finite lattice a six-crown persists. If a lower vertex is deleted, replace it by its unique upper cover, still below both adjacent upper vertices and still incomparable to the opposite upper vertex. It is strictly below each adjacent upper vertex since these are incomparable. The other required incomparabilities follow by comparison with the opposite incidence edges. Dually replace a deleted upper vertex by its unique lower cover. The six-crown therefore excludes dismantling to a singleton. For planar lattices use the classical implication [planar lattices are dismantlable, Kelly–Rival](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/5D715B66130FCE7C018FE821DCE395D8/S0008414X00049749a.pdf/div-class-title-crowns-fences-and-dismantlable-lattices-div.pdf#page=1). Planarity here means an upward lattice diagram.

**Upper semimodularity in inclusion order.** Fix any atom \(a\) and choose \(C\) maximal **among rows not above \(a\)**, then \(i\in a\setminus C\). For any row avoiding \(i\), its join with \(C\) still avoids \(i\) and hence cannot be above \(a\), so it lies below \(C\). For \(X\le C\), \(X\wedge a=0\), so \(X\vee a\) covers \(X\) by upper semimodularity. Meeting this join with \(C\) recovers \(X\), since the join contains \(i\). Thus adding \(a\) gives an injective jump for \(i\). This proves half with unit weight. More generally any \(a,C,i\) with the same recovery property works, including if \(a\) is a modular atom. Another sufficient condition is relative complementation. Choose a coatom \(C\), take any \(i\) outside it, and for each \(X\le C\) choose a complement \(Y\) of \(C\) in \([X,1]\). Then \(Y\not\le C\) so contains \(i\), and \(Y\wedge C=X\). This last proof applies also to the dual of a geometric lattice. Beware order conventions in [Bruhn–Schaudt §3](https://www.uni-ulm.de/fileadmin/website_uni_ulm/mawi.inst.081/Henning/UCSurvey.pdf#page=7), where the lattice rare-element formulation reverses the UC inclusion order. I do not obtain the general **lower** semimodular case in inclusion order.

**Distributive lattices give the exact value.** On any abstract distributive inclusion lattice with nonempty union,
\[
 V=\max_i d_i/M.
\]
A maximum-degree point alone suffices. A nonempty bottom makes this immediate. Otherwise identify the lattice with the ideals of its join-irreducible poset. In brief, join-irreducibles are join-prime by distributivity, each element is the join of those below it by finite descent, and each ideal is recovered from its join by primeness. On the ideal lattice, conditioning uniform measure on any nonempty upper set stochastically increases the ideal. To prove it, run two single-site heat baths, on all ideals and on the filter. Start both at the full ideal. Pick the same site uniformly and the same fair bit, using the bit if both choices are allowed and otherwise the forced value. Inclusion is preserved. A forced one in the lower chain has a successor present and forces one above. An allowed addition below has all predecessors present above and an addition above stays in the filter. Each finite chain has uniform stationary distribution by symmetry and is irreducible by adding to the full ideal and reversing paths, with holding probability. Pass to stationarity. Every physical column is an increasing indicator regardless of the embedding. This proves the lower bound for every filter, and uniform proves equality. In particular a chain of \(n+1\) distinct rows beginning at bottom has \(V=n/(n+1)\), by using a point of its first nonempty row. A cube, including one whose coordinates are nonempty disjoint bundles, has value \(1/2\).

### A staircase proof for small height, small ground, and small size

The following proof adapts the use of avoidance rows in [Tian, sections 2–3](https://arxiv.org/pdf/2608.25147#page=4) to **upward matchings**. It requires no integrality of a law. Adjoin bottom and merge equal columns. The \(C_i\) are distinct since they determine their columns. Call a column maximal if its set of occurrences is inclusion maximal. Each nonempty row contains some maximal point. A maximal \(x\) belongs to every \(C_i\) with \(i\ne x\), since failure would imply that every occurrence of \(x\) is an occurrence of \(i\). With one or two maximal points the hitting argument finishes. Assume there are at least three and that no member has size one or two.

Pick a maximal \(x\). Among the columns other than \(x\) restricted to rows avoiding \(x\), choose an inclusion-maximal occurrence set, breaking ties by an inclusion-maximal full occurrence set. Its representative \(y\) is maximal globally. It has at least one occurrence in the slice. Write \(S=[n]\setminus\{x,y\}\), let \(D\) be the rows avoiding both, and put \(B=\bigcup D\). The rows
\[
 \top,\quad C_i\quad(i\in S)
 \tag{4}
\]
all contain both points. Any \(A\in D\) missing \(i\in S\) can be matched to \(C_i\). Above \(B\) there is the strict chain \(B<C_x<\top\). Hence for \(h\le4\), \(D\) has height at most two.

If \(D\) has height at most two, assign \(B\) to the top. For \(B=0\) we are done. Otherwise the other nonempty rows are incomparable and their pairwise joins equal \(B\). Their nonempty sets of missing points in \(B\) are disjoint, so assign each a different missing point and use its \(C_i\). Use any unused \(C_i\) for bottom. The only obstruction to this prescription has \(B=S\) and **all** the rows \(S\setminus\{i\}\), \(i\in S\), present. In that case \(C_i\) contains \(x,y\) and \(S\setminus\{i\}\), hence is the full co-singleton. So are \(C_x,C_y\) by \(B=S\).

Suppose every pair fails at height at most four. Now every point is maximal and every pair has the same full obstruction, since height at most two for double avoidance follows just from the two co-singletons. In particular all co-pairs exist. There are extra rows containing \(x,y\) outside (4), e.g. a co-pair missing two points of \(S\). This matches the bottom after the other assignments, a contradiction. The needed \(|S|\ge2\) follows already from the absence of nonempty rows of size at most two in the obstruction.

**Up to seven points.** If \(n\le7\) and \(D\) has height at least three, its longest chain has at least three nonempty rows of sizes at least \(3,4,5\). Thus \(n=7\) and \(B=S\). In the height-at-most-two case, failure also forces \(B=S\). If all pairs fail, for our fixed \(x\) this conclusion holds for **each** maximal slice incidence class with the indicated tie break. No other point \(z\ne x,y\) can have slice occurrences contained in those of that \(y\), because \(S\) itself contains \(z\). Every slice class is below some maximal one, so each point other than \(x\) can be chosen as \(y\), with no ties. We get all co-pairs involving \(x\) and all co-singletons (use \(C_x\supseteq S\cup\{y\}\), \(C_y\supseteq S\cup\{x\}\)). Repeat for each \(x\) to get all co-pairs. Now every nonempty \(A\in D\) omits at most two points of \(S\), so \(A\mapsto A\cup\{x,y\}\) works on those rows. If bottom lacks a spare target, every subset of \(S\) of size at least \(|S|-2\) must occur, by considering all the co-pairs, co-singletons and the top containing \(x,y\). This holds for each pair under the failure hypothesis. It gives all rows missing four points by choosing two of the missing points as \(x,y\). In particular for \(n=7\) it gives three-element rows containing \(x,y\), spare targets. For \(n<7\) the preceding height-four proof already applies because minimum nonempty size is at least three. This proves the claim.

**Up to 22 rows counting bottom.** We need only consider \(n\ge8\). Remove the top, all \(C_i\), and bottom from the list for counting purposes, leaving \(R\) rows. These removed rows are distinct since at least three maximal points exist. Choose \(x\) hitting most remaining rows and \(y\) hitting most among those still missed, with both globally maximal. This is possible by extending occurrence sets, and the slice tie convention is unnecessary here. Write \(a,b\) for the successive numbers hit, \(r=R-a-b\). Then \(na\ge3R\) and \((n-1)b\ge3(R-a)\) by the size assumption. The only \(C_i\) that might avoid both are \(C_x,C_y\), and neither does. If \(n+2+R\le22\), these integer inequalities imply
\[
 r<n-1,\qquad \min(a,b,r)<4.
\]
Indeed \(R\le12\). For \(r\ge n-1\) the second inequality on \(b\) gives \(b\ge3\), hence \(a\ge b\ge3\) and \(R\ge13\). If all three are at least four, equality requires \(R=12,n=8,a=4\), contradicting \(na\ge36\).

Try matching \(D\) just into (4). Any Hall obstruction \(T\subseteq D\) cannot contain bottom, since then all \(n-1\) targets are available and \(|D|=1+r\le n-1\). If its rows collectively omit \(k\) different points of \(S\) (the union of their missing sets), they have \(k+1\) targets and at most \(2^k\) distinct rows. A violation therefore has at least four rows and \(k+1<|T|\le r<n-1\). Some \(z\in S\) occurs in every one of them. This gives \(a,b,r\ge4\) by the greedy choices, impossible. Thus an upward matching exists. In all three bounds a deterministic algorithm is to test pairs lexicographically by bipartite matching and split weight equally on the first success, with the single-coordinate case allowed. The finite inequalities and matching replays are in [structural.py](structural.py).

### Each point in at most two generators

Here generators mean a list whose unions give the family, with the empty union included after adjoining bottom. Build a graph on generator labels. A coordinate present at labels \(u,v\) is edge \(uv\), and one present at \(v\) alone is a loop at \(v\). Merge copies of each pattern and discard empty generators. Count a loop once in the number \(d(v)\) of incident edges. A star of size at most two gives the small-member lemma. Otherwise every \(d(v)\ge3\) (the counting proof below only needs two). Let \(N\) be the number of vertices. Select a uniform vertex and a uniform incident edge there. Thus an ordinary edge has mass \((1/d(u)+1/d(v))/N\), a loop mass \(1/(Nd(v))\).

The complement of a row is an induced edge set of the graph, obtained on the unselected labels. Represent it canonically by its incident vertex set \(H\). Precisely the induced sets with no isolated vertex, including the empty set, occur this way. The two orders are reversed. A vertex in \(H\) is good if deleting it leaves no isolated vertex, and bad otherwise. Send \(1/(2N)\) on the upward jump corresponding to deleting each good vertex. For fixed \(v\) this is injective on its domain, since its target determines \(H\) by putting \(v\) back.

In units of \(2N\), the raw balance relative to half is a sum over vertices. Each outside vertex contributes \(+1\), and each inside vertex contributes
\[
 -1 + 2\,\frac{\#\{\text{incident edges absent from the induced graph}\}}{d(v)}.
\]
Incoming flows use at most the \(+1\) at each outside vertex. Outgoing flows cancel the \(-1\) at each good vertex. A bad \(v\) has a neighbor \(u\) whose only induced edge is \(uv\), or else its deletion could not isolate anyone. Select one such witness for each bad vertex. Witnesses are distinct since each has a unique neighbor. Each has residual contribution \(2(d(u)-1)/d(u)\ge1\) from the fraction term, covering the remaining units even on isolated two-vertex components. This proves all row inequalities. The argument also works when loops or redundant generators are present. It does not need any semimodularity assertion about the graph lattice. [Graph tests](structural.log) include the Petersen star family, 200 generated graphs, and private columns.

## 6. How many coordinates must carry weight?

**Near half, exact optimization can force full support.** For \(n\ge4\) put
\[
 F_n=\{\emptyset\}\cup\{A:|A|\ge2\}.
\]
Then \(V=(2^{n-1}-1)/(2^n-n)\to1/2\). Uniform gives the upper bound and uniform coordinate weights attain it. In fact a filter containing bottom is full. On the remaining ranks the proportion included is nondecreasing by double counting adjacent pairs in the cube, so the conditional mean rank is at least the mean on all ranks \(2,\ldots,n\) with binomial multiplicities. This is higher than the full mean. For any coordinate \(i\) the filter of rows containing \(i\) has mean
\[
 w_i+(1-w_i)\frac{2^{n-2}}{2^{n-1}-1}.
\]
The fraction is strictly below \(V\), since the cross-multiplied difference is \((n-4)2^{n-2}+1\). Thus each optimal \(w_i\) has a strictly positive lower bound \((V-s)/(1-s)\) with \(s\) this fraction. This example requires all \(n\) bits at optimum even though any pair certifies half. In contrast, at a partition cube every weight works at half, as shown by toggling each logical block with half its total weight. The full family is tight, and filters fixing only zero-weight blocks may also be tight.

**No bounded support even at half.** Here is a many-edge strengthening of the [Track E one-edge example](../frankl_claim_s_flow/README.md). Fix \(k\). Use the bipartite graph of points \((a,b)\) and nonvertical lines \(b=ma+d\) over a prime field of order \(p\). Every vertex has degree \(p\) and two vertices on one side share at most one neighbor. Take all unions of vertex stars. For any at most \(k\) edges let \(S\) be their endpoints, \(s=|S|\le2k\), and take \(p\ge s(s+2)+s\). Choose an integer \(r\ge s+2\) with \(sr+s\le p\). Build \(Y\) from \(S\) and exactly \(r\) private leaves per endpoint as follows. Each endpoint has at least \(p-s+1\) neighbors outside \(S\) adjacent to no other endpoint. Indeed it loses at most the number of opposite-side endpoints inside \(S\) and at most one common neighbor for each other same-side endpoint. Work through the endpoints, choosing \(r\) such neighbors at each step, forbidding any adjacent to an already chosen leaf. A previous leaf on the same side as the current endpoint excludes at most one candidate by the common-neighbor bound. A previous leaf on the other side excludes none, and private pools are disjoint. Thus at least \(p-s+1-(s-1)r\ge r\) candidates remain. Leaves of the same endpoint cannot be adjacent either. This selection is important because using entire neighborhoods of unrelated endpoints could create additional edges among the leaves. Consider the filter in the star-union family consisting of rows whose complementary induced graph is supported inside \(Y\). Equivalently it is the principal filter above the complement of the edges induced on \(Y\).

Put \(L=|Y\setminus S|=sr\). Among canonical vertex sets containing all of \(S\), at least \(2^L(1-s2^{-r})\) choices work. Choose an arbitrary subset outside \(S\) in \(Y\), requiring one private neighbor per endpoint. Every chosen exterior vertex already has an endpoint neighbor. For each proper subset of \(S\) as the exact endpoint trace, at least one missing endpoint forbids all its private neighbors by the no-isolate condition. There are at most \((2^s-1)2^{L-r}\) such canonical sets altogether. A designated edge can occur in the UC row only when its endpoints are not both retained. Thus all the designated marginals simultaneously are at most
\[
 (2^s-1)/(2^r-s).
\]
This tends to zero uniformly for \(s\le2k\) at fixed \(k\) as \(r\) increases, taking primes \(p\ge 2k(r+1)\). It is below half already with \(r=2k+2\). Section 5 still supplies a half certificate on the same instance. Accordingly even **optimizing** over all \(k\)-sparse distributions has worst-case infimum zero for every fixed \(k\). More quantitatively, take a common upper bound \(\epsilon<1/2\) on the displayed fractions for \(s\le 2k\). If the largest \(k\) coordinates have total weight \(W\), this filter has score at most \(1-(1-\epsilon)W\). Even an unrestricted half certificate on this graph must have \(W\le1/(2(1-\epsilon))\). The Poonen example in §7 separately refutes concentrating on the unique smallest nonempty member.

## 7. Exact census and adversarial rules

### Exhaustive results

[enumerate.cpp](enumerate.cpp) considers masks from largest to smallest. Exclude each mask or add it exactly when its unions with already chosen rows are present. All these unions except itself are larger, so there is no lost extension. At each nonempty leaf take its minimum code under all permutations and emit only the canonical representative with orbit size \(n!/\lvert\mathrm{Stab}\rvert\). Orbit sizes sum to the independent leaf count. Up to five bits a 32-bit unsigned code suffices. All 4,959 four-bit supports, including the empty-only control, are also compared label by label against the [Track E census](../frankl_claim_s_flow/flow_census.csv) by expanding orbits.

| Ambient bits | Labelled incl. control | Classes incl. control | Fully active | Half, ambient | Half, active | Next \(V\) | Uniform max strictly larger |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 121 | 37 | 90 | 14 | 5 | 4/7 | 12 |
| 4 | 4,959 | 367 | 4,542 | 51 | 15 | 8/15 | 2,292 |
| 5 | 2,771,103 | 29,327 | 2,747,402 | 202 | 52 | 16/31 | 2,320,275 |

The unrestricted nontrivial minimum is **exactly \(1/2\)**. The single excluded family \(\{\emptyset\}\) per ambient dimension has zero floor if inactive weights are allowed. All fully active equality cases through five are precisely the cubes on partitions of the ground. The checker merges equal columns conceptually and verifies that the number of rows is \(2^{\#\text{different columns}}\) on every active equality case. Distinct rows then give every pattern. The converse holds by the toggle argument. Among the 2,747,402 active five-bit supports, all but 24 have a *single* coordinate working at half. The exceptions are the twelve labelled pentagon edge-union families with and without bottom. On the version with bottom \(V=10/17\), without bottom \(V=5/8\). A pair member always works. The next value above half on five active bits has six realizations, the cube minus bottom or minus one singleton. In both cases the uniform law is optimal, and one can weight all surviving singleton bits equally. No equality classification beyond the enumerated range is inferred.

The separate matching theorem and cubes settle the **minimum**, though not the census, for all six- and seven-bit supports as well. For the 6–12 bit adversarial tests including cubes the minimum is \(1/2\) in each dimension. The tests for 8–12 do not establish a global minimum. The near-half controls for \(n=5,6,7\) (i.e. delete only the singletons, keep bottom) have values \(5/9,31/58,63/121\). The full filter is tight for uniform weights and §6 proves full optimal weight support. The cube missing one singleton has values \(16/31,32/63,64/127\) in these dimensions. For this last claim let \(i\) be the deleted singleton. Uniform on the other \(n-1\) bits has floor \(2^{n-1}/(2^n-1)\). In the two layers split by \(i\), the top layer is the nonempty cube, and the lower layer the full cube. If bottom is absent from a filter, each nonempty section has mean at least the nonempty cube mean by rank counting. If bottom is present, use the whole family. Uniform gives equality.

[All rational values and multiplicities](spectrum.csv) · Representative certificates in `census.jsonl`, generated by [the census script](census.py) · [Replay](verify.log)

### Rules, minima and exact failures

The following rules are completely specified. Each fixed weight is evaluated with **all** upward edges available.

* **Uniform** maximizes weight entropy without constraints on the active ground.
* **Atom** counts incidences in the inclusion-minimal nonempty rows and normalizes the counts.
* **Join** does the same over rows which are not unions of smaller rows, omitting bottom. In the absence of bottom this uses the convention of adjoining it.
* **Tilt** normalizes \(2^{\lfloor16d_i/M\rfloor}\) on active coordinates. This discretization permits exact rational diagnostics.
* **MWU8** starts with all active weights one. At each of eight steps choose the smallest minimum-mean filter and multiply \(w_i\) by \(1+p_i(U)\), normalizing as needed. Report the last iterate. The **optimizing** iterative method is instead the finite cut game of §2.

| Rule | 3-bit failures | 4-bit failures | 5-bit failures | 5-bit minimum |
|---|---:|---:|---:|---:|
| Uniform | 6 | 122 | 14,020 | 9/25 |
| Atom | 0 | 0 | 80 | 12/25 |
| Join | 0 | 14 | 380 | 3/7 |
| Tilt | 0 | 0 | 0 | 1/2 |
| MWU8 | 0 | 0 | 0 | 1/2 |

Here a failure means strictly below half. The next table gives compact falsifiers. On **each** of these examples the smallest minimizing filter also has the fewest rows of any strict violation, checked by enumerating all filters in `verify.py`. In the larger ledgers smallest always means inclusion-smallest among the exact mean minimizers. Global smallest counterexamples are not claimed.

| Rule | Row masks or construction | Smallest violating minimizer | Exact mean |
|---|---|---|---:|
| Uniform | 0,1,7 | full, 3 rows | 4/9 |
| Join | 0,1,15 | full, 3 rows | 7/15 |
| Atom | 0,15,16,17,31 | full, 5 rows | 12/25 |
| Tilt | 24-row prefix below | \(\uparrow 3\), 12 rows | 77/156 |
| MWU8 | 0,1,2,3,254,255 | full, 6 rows | 730466755/1462260102 |
| One uniform-input entropy query, rounded as in `entropy.py` | 0,2,3 | full, 3 rows | 13005920/27465307 |

The last two integer vectors are \((43046721,100000000,16777216^{\times6})\) and \((15912854,11552453)\). The latter is a diagnostic of rounding conditional entropies down in units of \(10^{-8}\). Even without rounding the last mean is \((1+(2\log2)/(3\log3))/3<1/2\) by \(2^4<3^3\). For a failure of a pure choice on a symmetric example, edge 0 of the Petersen star family has smallest minimizing filter \(\uparrow14328\) of size 23 and exact mean \(7/23\). Transitivity treats every edge.

**Global loss.** Uniform, Atom, Join, Tilt, and any fixed finite number of the stated multiplicative updates have worst-case infimum zero. In the high-degree transitive graphs of §6 clone one edge \(K\) times. The incidence weights on the logical seed are equal by automorphisms (translations and shears act transitively). The poset is unchanged, so each cloned point has the same pre-normalization Atom, Join and degree score as each other physical bit. From uniform, a fixed number \(j\) of updates alters pairwise ratios by at most \(2^j\). Thus total mass concentrates on the cloned edge as \(K\to\infty\). Its bad filter from §6 finishes the proof by first making \(p\) large. This failure also survives separation by the co-singleton construction of §8. In \(t\) factors take \(K\) copies of one point and two per other edge. Add all co-singletons and the matched ordinary co-doubletons as there. Atom scores stay equal. Each new co-doubleton and each special co-singleton is join-irreducible, since no old union can split a clone class and the paired holes are disjoint. Each ordinary co-singleton is reducible by combining its matched co-doubleton and an old row separating the two logical edges. Thus all physical columns miss exactly one added generator. Their Join scores are equal. Tilt ratios are bounded by \(2^{16}\). The product of local bad filters with all additions is upper, and the number of added rows grows linearly in \(t\) while the old product filter grows exponentially. Choose the degree, then clone multiplicity, then \(t\). This proves the separating assertion.

### Selected exact values

| Example | \(n,M\) | Uniform maximum | \(V\) |
|---|---|---:|---:|
| Code 235 | 3, 6 | 2/3 | 5/8 |
| \(M_3\) | 3, 5 | 3/5 | 3/5 |
| Three disjoint pairs | 6, 8 | 1/2 | 1/2 |
| 24-row prefix | 13, 24 | 2/3 | 2/3 |
| Wave 3 | 8, 35 | 26/35 | 26/35 |
| Five-point degree inversion | 5, 8 | 3/4 | 7/10 |
| Poonen pattern with bottom | 9, 28 | 23/28 | 53/68 |
| Generalized pattern with bottom | 12, 42 | 37/42 | 109/132 |
| Fano lines | 7, 37 | 25/37 | 25/37 |
| Complementary Fano lines | 7, 16 | 11/16 | 11/16 |
| STS(9), affine lines | 9, 197 | 127/197 | 127/197 |
| \(KG(5,2)\), edge unions | 10, 579 | 325/579 | 325/579 |
| Petersen stars or 120-fold clone | 15 or 134, 579 | 379/579 | 379/579 |
| Projective lines over \(\mathbb F_3,\mathbb F_4\) | 13, 704 and 21, 25,237 | 507/704 and 18941/25237 | same |
| 16-core cyclic gate | 17, 65,609 | 32832/65609 | 32832/65609 |
| \(D_{20000}^8\) | 160,000, \(20002^8\) | 10000/10001 | 10000/10001 |

**Code 235.** The selected integer weights are \((3,1,0)\). The full filter and \(\uparrow 6=\{6,7\}\) are tight. Mix them in proportions \(3/4,1/4\) for row masses \((1,1,1,1,2,2)/8\) on \(0,1,3,5,6,7\). Every marginal is \(5/8\). The four jumps \(0\to1,1\to3,1\to5,6\to7\) of sizes \((5,3,1,3)/8\) give that balance everywhere. The full-law maximum \(2/3\) by itself would be the wrong LP answer.

**Prefix.** Take two low bits \(L\), the next three bits \(D\), and eight cloned high bits \(X\). Use \(L\cup T\) for every \(T\subseteq D\), and \(X\cup J\cup T\) for \(J\subseteq L,\ |T|\ge2\). All degrees are 16. The upper set requiring \(L\) has 77 incidences in 12 rows. The optimal weights in the ledger use just \((2/3,1/3)\) on bit 0 and bit 5. Rows missing bit 0 have score \(1/3\) and inject into score-one rows by adding bit 0. Other rows already clear \(2/3\). On this example the Atom and Join floors are \(27/64\) and \(201/428\) on the same cut.

**Poonen and low-average controls.** The [survey construction](https://www.uni-ulm.de/fileadmin/website_uni_ulm/mawi.inst.081/Henning/UCSurvey.pdf#page=15) is implemented with disjoint pairs of outside labels assigned one pair per core point. Include bottom, the \(k\)-point core, all traces on the full \(2k\)-point exterior, and for each deleted exterior point the traces empty, its assigned core singleton, and the full core. For \(k=3\) every core point has frequency \(13/28\), so the unique smallest nonempty member cannot support a half certificate. For the optimum, mix the full law and \(\uparrow7\) in proportions \(7/17,10/17\). The ledger gives integer weights \((8,0,0,30,15,15,0,0,0)\). Low-average controls include cubes (Reimer equality), a free cube with a much larger top, and a staircase of nested supersets. For the five-bit free two-cube plus top the uniform-coordinate mean is \(9/25\), but \(V=3/5\). I found no specified row lists for “Čižek” or “Bošnjak–Marković” small-average families in the supplied benchmarks and do not attribute the generated controls to them.

**A minimum-total-size class.** For an explicit extremal construction see [Balla, Bollobás and Eccles, Theorem 3](https://www.igorballa.com/nov-30-UC.pdf#page=4). For \(N=2^{n-1}\) use a full base cube of size \(N\), then the last \(q\) core masks in binary order with an added tag. This is their complement of a mixed-order initial segment at \(M=N+q\). For \(1\le q\le N/2\) we get the exact result
\[
 V=\frac{N/2+q}{N+q}.
\]
Use the highest **core** bit, present on every tagged row. In any filter, let \(A\) be the traces on the lower \(n-2\) bits of the rows with high bit zero. There are at least \(|A|\) untagged rows with high bit one by toggling, and at least \(2q|A|/N\) tagged rows, since \(A\) and the eligible suffix are increasing on that lower cube. The latter bound is the ideal-lattice conditioning result in §5 with an antichain poset, applied to an increasing event. Thus the displayed floor follows, including when \(A\) is empty. Uniform gives the matching upper bound. [controls.py](controls.py) checks 21 cases at \(n=6,\ldots,12\) with \(q=1,N/4,\lfloor N/3\rfloor+1\) using exact weights and cuts. At \(n=12,q=512\), the uniform-coordinate floor is only \(59/120\) while \(V=3/5\). [Certificate ledger](colex.jsonl)

The full [named ledger](named.jsonl) includes all 21 named Track E records, dimension 5–12 controls, products, both Poonen patterns and graph/plane examples. [Random and hostile tests](stress.log) include 50 seeded proposals per dimension 5–12 and all 2,936 stored generator records of Door 5. There are 3,334 distinct row lists in these 3,336 tests. None fails unrestricted half. For example the sample-only minimum at seven bits is \(733/1185\), distinct from the true minimum \(1/2\). The stress weights, cuts and laws in `stress.jsonl`, generated by [the example script](examples.py), are exact. No sampling is used in the structural theorems.

## 8. Large cases and independent checks on compression

**Cyclic gate.** Rebuild the core cube and the tag upset generated by all sixteen rotations of 16255. There are 73 tagged rows. The upward graph adds one allowed bit at a time, which generates all comparisons because the gate is an upset. In [large.py](large.py) the cyclic quotient has 4,122 vertices and 32,685 distinct directed arcs. For per-bit weights on core and tag respectively, the following all have **the full family as the smallest minimizing filter**.

| Rule | Ratio core to tag | Exact floor |
|---|---|---:|
| Optimal or Atom | \(1:0\) | 32832/65609 |
| Uniform | \(1:1\) | 30905/65609 |
| Join | \(14:16\) | 459721/984135 |
| Tilt | \(256:1\) | 7910585/15811769 |
| MWU8 | \(98441^8:65682^8\) | 2132986313343102073608318670800/4272840117672192155765322068809 |

The Join generators are the core singletons and the tagged minimal gates. For MWU the full family remains optimal throughout by linearity between the first two rows of the table. Uniform row frequencies prove the unrestricted upper bound. In particular the previously reported toggle floor \(1/2\) left some room. The same file checks the order-four projective examples by the graph of generator additions, which suffices since adding generators of a larger row reaches it. Uniform weights and the full family match. Equal incidence for the atom and join lists follows by point transitivity, and each line list is an antichain generating the support, also for complementary lines.

**Products.** On \(D_k=\{0,\text{all co-singletons},\top\}\), \(k\ge3\), a filter omitting bottom has all scores at least \((k-1)/k>k/(k+2)\) with uniform bit weights. The full filter gives \(k/(k+2)\), also the uniform upper bound. Products of identical factors are transitive with full smallest minimizing filter, so all five rules attain \(V\), including on \(D_{20000}^8\). The alternative single-gate control with \(d\) prerequisite bits and \(b'\) free bits is a product of a \(d\)-cube with one extra top and a free cube. Its exact \(V\) is \((2^{d-1}+1)/(2^d+1)\) by distributivity. Positive symmetric weights on the old and tag bits have full minimizing filter by the same ideal argument. One may compute all fixed-rule floors there by dotting with the full frequencies. In particular for the Door 5 values \(d=11,b'=6\), per-bit frequencies are \(1025/2049,1/2049,1/2\) respectively. The smallest minimizing filter for Uniform, Join, Tilt and MWU8 is full since all their weights are strictly positive and the single-bit indicators separate the ideal rows. For Atom, tag weight zero still gives the full mean and a half certificate on this support.

**The joint obstruction** from [Door 5 §2](../coupled-record-audit/FLOW-AND-PAIRS.md) uses six root factors \(S_{1024}\) and an auxiliary factor with the same form as the prefix example, now with bottom, \(|L|=1031, |D|=5, K=28744\) special copies, and the tagged layer missing at most one \(D\)-point. Here \(S_d\) consists of bottom and the root plus arbitrary subsets of \(d\) leaves. Put \(R=2^{1024}\). Each root has uniform marginal \(R/(R+1)\) and is absent only at its factor's bottom, so this is a lower bound. For an upper law take uniform root factors and in the auxiliary factor mix uniform with the uniform filter above \(L\), giving the latter mass \(2/R\). The three auxiliary marginals under this mixture are at most \(R/(R+1)\) by the integer comparison in [joint.py](joint.py). Thus **\(V=R/(R+1)\)**.

For the stress checks in [joint.log](joint.log) the auxiliary orbits are bottom, untagged rows indexed by \(|T|\), and tagged rows indexed by \((|J|,|T|)\). Their multiplicities are the binomial choices of these subsets. Adjacent increases within each layer, edges from bottom to the minima, and tag additions at full \(L\) and \(|T|\ge4\) suffice. With \(r=5,\ l=1031\), the Atom and Join per-bit counts in order root, leaf, \(L,D,X\) are respectively
\[
 (1,0,1,r-1,r),\qquad (1025,1,1+2r,1+(r-1)(l+1),r(l+1)).
\]
Indeed in the tagged layer the extra irreducibles have \(r-1\) ordinary bits and either zero or one \(L\)-point. In the untagged layer the irreducibles are \(L\) and \(L\) plus one \(D\)-point. The smallest minimizing filter for Uniform, Atom, Join and Tilt is all root factors times \(\uparrow L\) in the auxiliary factor, of auxiliary size 38. The exact mean for any of these per-bit vectors \(u\) is
\[
 \frac{6R(u_1+512u_2)/(R+1)+1031u_3+
           (5\cdot21/38)u_4+(28744\cdot6/38)u_5}
      {6u_1+6144u_2+1031u_3+5u_4+28744u_5}.
\]
Here each \(D\)-point occurs \(16+5=21\) times. Tilt uses the full uniform degrees as in §7. The log prints the fractions in full. These four means are all below \(1/4\). At step 8 the smallest auxiliary filter becomes the entire tagged layer, and the MWU floor exceeds \(0.59\).

### Separating Petersen construction on 112,386,529,449 rows

I used the [Track E §7](../frankl_claim_s_flow/README.md) construction. Number the Petersen vertices by the lexicographic two-subsets of five points and edges by disjoint pairs in lexicographic order. Let \(B\) be the 579-row star-union family. Within each of four factors replace logical bit 0 by 300 copies, and each other bit by two. Append the 1,312 co-singletons and 56 co-doubletons matching first copies cyclically to the next class's second copy within each block. All added rows are new because original logical classes are unsplit. A union involving one is itself, a co-singleton or top.

Weighting the logical bits of one block equally, splitting over copies, gives \(V\ge379/579\). On old rows use the verified seed certificate in each fibre. Added rows have score at least \(13/15\), and a subdivided jump retains its divergence when carried by a saturated path. The full uniform law gives an upper bound \((379\cdot579^3+1367)/(579^4+1368)\). I did not determine exact \(V\) here.

For Uniform, Atom, Join and Tilt the physical weight is uniform, by the generator counts in §7 and the common rounded degree exponent 10. Their **exact** floor is
\[
 4102412/11524321.
\]
The smallest minimizer consists of \((\uparrow14328)^4\) on old logical rows and **only** the additional rows forced above it. There are \(23^4+4\cdot310=281081\) rows. Adding every new row as in a simpler upper witness need not minimize the ratio. MWU8 recovers a floor above 0.65. [product.log](product.log) records all fractions.

Here is why the small computations in [product.py](product.py) suffice. In each round the four physical block vectors agree by symmetry. Collapse to logical weights within one block and normalize, calling the seed score \(g\). Let \(z\) be its minimum mean, \(U\) the smallest optimizer. Form \(P=U^4\) with its forced new rows \(E\), and let \(v\) be the mean on \(P\cup E\), with \(P\) now denoting just the old part. Set \(\delta=4(v-z)>0\). Every extra row has score strictly above \(v\). The seed checker proves by integer closure cuts that

1. \(\sum_{A\in T}(g(A)-z)\ge\delta|T\setminus U|\) for every seed filter \(T\).
2. For every hole pattern of a forced new row, every nonempty seed filter all of whose rows hit that pattern has mean strictly above \(z+\delta\). In the closure cut simply forbid rows missing the pattern.

If a competing filter omits a forced row, its old part in the relevant block must hit the hole pattern. Average item 2 on that block's sections, using \(z\) on the other blocks. Its old mean is strictly above \(v\) whenever nonempty. Otherwise all forced rows are present. On the old part \(T'\), apply item 1 to the sections for all four blocks. Each row outside \(P\) contributes at least once to the four counts, so the sum of old scores minus \(v\) per old row is at least \(-(v-z)|T'\cap P|\). The forced extras supply exactly \((v-z)|P|\) by definition of \(v\), and optional extras have positive surplus. Equality thus requires all of \(P\) and \(E\). This proves both the mean and the smallest minimizing filter, permitting the exact MWU updates without expanding the product.

## 9. Reproduction, checks and limitations

Run `./run.sh` from this directory. It sets the three requested environment variables and uses the specified interpreter. It compiles the small enumerator, replays all certificates and the interval calculation, and runs an independent read-back of the saved rational games. Allow roughly three minutes on this machine. The scripts use local read-only fixtures in the neighboring research directories, including the named masks in `frankl_claim_s_flow/named_optima.json`, the 84-row keys in `p10_door5_flow_dual/named_routed.json`, and the generator column in `p10_door5_flow_dual/search.csv`. The outputs of those older solvers are not used as proof of the new optima. [Run summary](replay.log) · [Verifier](verify.py) · [Census](census.log) · [Named results](named.log) · [Large cases](large.log)

The checkers use exact integer or fraction comparisons on the reported game values. Decimal displays in logs are for readability. The second reader reuses the closure routine but expands the saved antichains and verifies the monotone-law side independently of the LP proposal, including tightness of positive layers. Compact counterexamples also have direct exhaustive filter checks. The cited scalar result and the cited Yang–Zhang uniform theorem remain external mathematical inputs. The finite-size theorem uses only the first of these. All structural half arguments are independent of both.

The unresolved target is a common distribution for **all** filters on arbitrary supports. Neither a uniform maximum on each separate filter nor an unconditioned entropy query supplies it. The many-edge counterexample rules out a bounded support reduction even in a class with a direct half flow. A useful structural next step is to extend the generator argument to incidence three. There a single vertex losing all incident hyperedges can witness several blocked deletions, and the one-unit accounting in §5 no longer follows. A second direction is to replace the two-site gain by an extensive estimate. Neither extension has been assumed.
