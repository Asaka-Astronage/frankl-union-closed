# Globally capped exteriors and static diagonal clocks

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**The unchanged two-arm gate fails for both higher arities. A static clock can fail on a non-monotone full-cube law even when every frequency is below .399921. The sharp static threshold remains open between the golden-ratio bound and .39991105144. The globally capped uniform exterior at .40 is a separate open question.** These statements have different domains. In particular, an upper bound on a static Gaussian protocol gives no upper bound on the uniform Frankl constant.

All entropies use nats. A nontrivial family has at least two members and nonempty union. The cap is on occurrence. In uniform code 143, the three occurrence frequencies are **3/5, 3/5, 1/5**. The number 4/5 is the last site's omission probability. The 100-member lift really does have 96 frequencies of 99/100.

## 1. Global-cap exteriors

### An equivalence for arbitrary panels

Fix a comparison cap parameter and the nonnegative Track C prices, with a normalized ordinary or unordered-count return pool. For every strict physical cap \(c\le 1/2\), the following are equivalent.

1. Every nontrivial uniform UC family has a site of frequency at least \(c\).
2. On every nontrivial uniform UC family with all frequencies strictly below \(c\), all nonempty singleton panels admit a nonnegative Track C exterior for that pool.

Indeed, (1) makes the class in (2) empty. Conversely, take any family violating (1) and retain any supported bit. Its omission mass \(m\) lies strictly between one half and one. The two fibre sizes are \(Nm,N(1-m)\). For output omission \(z\), the fibre contrast is \((z-m)\log[m/(1-m)]\). With \(u=m(1-m)\), the base, common pair and ordinary return have respective deficits \(m-z=u,(1-t)u,(1-2^{1-j})u\). An unordered-count return has deficit \(t(1-2^{1-j})u+(1-t)(m-m^j)\). All singleton orientation terms vanish. Thus the normalized return alone costs at least \(u\log[m/(1-m)]/2>0\), regardless of prices, arities or the predictable root decision. A disjoint-count return has deficit \((1-t)(1-2^{1-j})u\). So does the full-receipt same-cut return on a singleton with a symmetric exterior OR receipt: on an uncopied split, exchangeability gives a fair posterior first arm. These last two tests allow the all-copy identity endpoint.

This proves the same implication for any protocol requiring a strictly positive late weight on that singleton. It does not make a singleton the output of a prescribed deletion algorithm. A theorem restricted to panels actually reached by that algorithm can exploit the restriction. For a weak physical cap \(c<1/2\), replace “at least” in (1) by “strictly above.” At the weak cap \(1/2\), a rare supported site still gives the strict singleton obstruction, whereas balanced sites give zero. An example with a rare site and maximum exactly half would also challenge Poonen's proposed equality characterization after identifying equal columns. [Track C singleton channels](../adaptive_cut_partial/README.md) · [Poonen, *Union-closed families*](https://www.sciencedirect.com/science/article/pii/0097316592900686)

**Increasing atom masses.** An inclusion-nondecreasing positive law on UC support with maximum frequency strictly below .40 would give a uniform UC family with maximum strictly below .40. For \(k\) independent blocks take the words with \(\sum\log P(x_j)\ge-kH(P)-k^{2/3}\). Monotonicity makes this family UC. Its size is at least \(\exp(kH(P)-o(k))\) by the two-sided typical set. Each admitted type \(r\) has \(H(r)\le H(P)+k^{-1/3}-D(r\Vert P)\). The polynomial number of types and block symmetry give convergence of all uniform block-site marginals to the original ones. Strict slack in a finite number of marginals survives. In the other direction any strict-cap uniform counterexample admits a sufficiently small strictly positive size tilt that preserves the cap and gives nonuniform increasing masses (the support has differing sizes). This establishes equivalence of *existence*. The uniform log-cardinality identity for the exterior needs a separate weighted formulation if the starting measure is nonuniform. An explicitly decreasing Bernoulli tilt does not meet the increasing-mass hypothesis. [Track B, §3](../statmech_vector_adaptive/README.md) · [Peng, §9](https://hexagonmath.org/pdf/2612.00255v1)

### What actually happens at one half

The census checks closure and all physical frequencies with integers. There are **14** eligible nontrivial labeled three-bit families and **51** four-bit families at the weak half cap. At .45 and .40 there are **zero** in both dimensions. Every one of the 65 half-cap families is a Boolean cube on independent fair bits, with physical copies and unused sites. The check counts distinct nonzero incidence columns and verifies that \(d\) distinct columns give exactly \(2^d\) rows. Every projection therefore has constant fibre sizes. Every supported output has zero fibre contrast, including observation-dependent cuts. This conclusion holds on Boolean block families in every dimension.

The table uses Track C's .390 comparison prices, separately from the .50 physical eligibility filter. The same-cut rows use Track 2's full-receipt public-mask three-return test at cut .53, with zero base and common prices. Constant fibres allow any base/common prices on these examples. Counts are labeled family/nonempty-panel pairs. Numerical negatives use \(-10^{-10}\).

| Exterior | Negative / 98, three bits | Negative / 765, four bits | Minimum on four bits |
|---|---:|---:|---:|
| Ordinary pool, count-prefix adaptive cut | 0 | 0 | 0 within roundoff |
| Ordinary pool, copied-prefix adaptive cut | 0 | 0 | 0 within roundoff |
| Disjoint counts and copied input | 0 | 0 | 0 within roundoff |
| Unordered early counts | 0 | 0 | 0 within roundoff |
| Same-cut full receipt, prices \((1,A_3)\) | 16 | 192 | −.26651802 |
| Same-cut full receipt, prices \((1,1)\) | 0 | 0 | 0 within roundoff |

There is an exact half-cap kill for the fifth row, even with a nonempty exterior. Use \(d\ge2\) retained copies of one fair bit and optionally one exterior copy. On a split count, the exterior union is fixed. A nonempty copied mask locks every returned bit to the first arm. In cut-first order the first coordinate costs zero orientation, each later one costs \(\log(2)/2\). For \(l\ge1\) copied bits the actual minus funded orientation, with the sign used in the exterior, is \(-(d-l)(1-A_j)\log(2)/2\), where \(A_j=h(2^{-j})/\log2\). At the empty cut the ordinary price exactly pays the cost. For any independent interior density the average is strictly negative. At \(d=j=3,t=.53\) it is **−.17377498169625**. An ordinary pool on the same twins has zero account. Thus a positive share of this underpriced hybrid also fails. Maximal-first deletion would remove redundant coordinates before producing this panel. [Exact twin calculation](static.py) · Census and ledger results · [Original price definitions](../hybrid_k_attack/README.md)

### A cheaper ordinary-return arity coefficient and its cost

Write \(L_E=\sum_i u_i\) for native independent-union entropy given the two histories. The S1 identity and held-orientation inequality immediately give
\[
 C_j+K_j\ \ge\ (1-a_j)L_E-(1-a_j)(j-1)\lambda
 +(1-a_j-A_j/j)\Gamma_j+(1-a_j)J_{\rm pre,j}.
\]
Indeed S1 also has \((J_{\rm or,j}+D_{\rm bit,j})/2\ge0\), and \(K_j\ge-A_j\Gamma_j/j\). Both retained coefficients are nonnegative for every \(j\ge2\). Substitute \(C_G=L_E+\lambda+\Xi_E+I_0\) in the whole exterior and drop the last two nonnegative resources. With the Track 2 price equations, \(s=1-p,\gamma=2s-1,L=\gamma T\), this gives
\[
 X_E^*\ge B(\Xi_E+I_0)+
 \left[B-\sum_jw_j(1-a_j)(j-1)\right]\lambda+
 (T+\bar a/\gamma)(L_E-2sH_E)+L C_W .
\]
This alternative pays **.75** at arity two and **1.75** at arity three. The B.2 endpoint-and-mark proof pays 1.5 and 2.5, respectively. Its \((j-1)(1+2a_j)\) follows by subtracting twice the endpoint information budget, at multiplier \(a_j\), in addition to the earlier arity debit. Neither computation uses high exterior frequencies to produce its coefficient. On the capped Boolean block families, \(\lambda=0\) on every panel and order: after conditioning on counts, a new independent exterior block contributes \(h(1/4)\) both to the union entropy and to \(L_E\), and repeat reads contribute zero. These families impose no price floor via that reserve.

Conversely, **if any strict-cap family exists**, a strict-cap family with a genuinely positive ordinary receipt reserve exists too. Start with a large tensor power of the putative family (size \(N\)). Add five rows above its top, each carrying a new enable bit, two new retained bits, and one exterior bit in the code-143 pattern. All old rows have all new bits zero. Joins stay in the enlarged family. Every old frequency rises by at most \(5/(N+5)\); all new frequencies are at most that number. Retain everything except the last bit. On the count event that both enable bits are present and the two new retained counts are both split, the paired high rows are diagonal \(00,11\) with probability \(2/3\) or antidiagonal \(01,10\) with probability \(1/3\). The conditional exterior union presence rates are respectively \(1/2,0\). The one-read reserve is the entropy gap from forgetting the individual histories, nonnegative on every count. Hence
\[
 \lambda\ge (5/(N+5))^2(6/25)[h(1/3)-(2/3)\log2]>0.
\]
The exterior occurrence is just \(1/(N+5)\). Thus high exterior frequency is unnecessary for a positive reserve whenever the strict-cap domain is nonempty. The calculation does not force the entire coefficient of that reserve to come out of \(B\). Exact cell sign

The cheaper comparison gives up the B.2 endpoint income. For example, in the no-copy scalar gate record take \(m=s=.6112\), \(Q=q=.86\) with probability \(b=m/q\), zero otherwise. Here \(e=bh(q)=.2878066\ldots\) and \(u=b^2h(q^2)\). The S12 optimized score equals \(u\): on the only positive atom its allowed diagonal is at least \(q^2>1/2\), and the independent gate attains the maximum. The coarse site expression \((T+\bar a/\gamma)(u-2se)+Lu\) is **below −.01438118** at the source prices. This tests the recordwise replacement of fibre capacity by gate credit. Extra actual fibre capacity, conditional information or other positive terms may help a family. Thus the .39739 intercept obstruction remains valid *with the B.2 floor*. Algebra permits a smaller charge, but this redesign does not establish a positive exterior or a better cap. [S1](https://hexagonmath.org/2612.01098v1) · [B.2 accounting](../yz_exterior_audit/README.md) · [Intercept comparison](../yz_ceiling_probe/README.md) · Directed signs

## 2. Free static Gaussian clocks — an all-diagonal counterexample strictly below .40

Set \(g=(3-\sqrt5)/2\). Write \(C_H,C_T\) for the universal strict-cap thresholds for raw entropy and for the one-KL tangent, respectively. The bounds are
\[
 \boxed{g\le C_H\le C_T\le\min(C_{\rm UC},\ .39991105144).}
\]
For the finite witness below, every deterministic \(t_i\ge0\) gives both scores strictly negative. We use \(Y_i=\sqrt{t_i}X_i+Z_i\) with independent standard Gaussian noise, sample two conditionally independent replicas, and score their union after forgetting \(Y\). The tangent is \(T_P(P_W)=E[-\log P(W)]-H(P)\). At zero precision the independent-union entropy inequality gives the lower bound. The tangent equals the raw gain plus the output KL divergence, and uniform input gives zero tangent on every supported output. These facts give the other inherited inequalities. [Independent entropy inequality](https://arxiv.org/abs/2211.11689) · [Track B definitions and prior interval](../statmech_vector_adaptive/README.md)

The example is full-support and invariant under permutations of groups and under permutations within groups. No equality at either end of this interval is proved.

### Input law and two sufficient inequalities

Choose \(g<b<1/2\), \(w=2b-b^2\), and small \(\epsilon,e>0\). Use \(n\) groups of \(D\ge2\) physical bits each. With probability \(1-e\) draw an \(n\)-bit word from \((1-\epsilon)\mathrm{Ber}(b)^n+\epsilon\mathrm{Ber}(w)^n\) and repeat each bit throughout its group. Call the set of group-constant words \(M\). With probability \(e\) draw all \(nD\) physical bits independently with presence probability \(q>\max(w,1-b)\). The second component gives full UC support. The first has bit mean \(p=b+\epsilon(w-b)\); the physical mean is \((1-e)p+eq\). At the all-zero word the first component contributes at least \((1-e)(1-\epsilon)(1-b)^n\). A single-bit word is off \(M\) and has mass \(eq(1-q)^{nD-1}\), proving a strict inversion for large \(n\).

Put \(\alpha=\log[(1-b)/b]\), \(\beta=\log[q/(1-q)]\), and define the three per-group cross-entropy bounds
\[
 A=h(w),\qquad B'=D[h(q)-\beta b(1-q)],\qquad U=D[h(q)-\beta q(1-q)] .
\]
We will use the following sufficient strict inequalities:
\[
\begin{aligned}
 2B'-U &> A,\\
 (1-e)^2 A+2e(1-e)B'+e^2 U
   &<(1-e)(1-\epsilon)h(b)+eD h(q),\qquad\text{(W)}\\
 eD\beta q(1-q)&>(1-e)\alpha p(1-p).\qquad\text{(S)}
\end{aligned}
\]
All of \(D,q,e,\epsilon,b\) are fixed **before** \(n\) grows.

### Proof for weak aggregate precision

Set \(v_g=\sum_{j=1}^D t_{gj}\) and \(S=\sum_g\min(v_g,1)\). Let \(z\) be the probability of two high-component labels given a common observation, averaged over that observation. Posterior independence and Jensen give \(z\ge e^2\). Low/low, mixed and high/high pairs therefore have probabilities \(1-2e+z,2(e-z),z\).

At zero precision a low/low pair, for any of its two pure low rates on either arm, has group union presence at least \(w\). Its expected log loss against a Bernoulli \(w\) reference is at most \(A\), as \(w>1/2\). This reference word law is present in the input with weight \((1-e)\epsilon\). A mixed pair increases presence relative to a high arm by at least \(b(1-q)\) on each site; a high/high pair increases it by \(q(1-q)\). Their expected log losses against the high reference are bounded by \(B'\) and \(U\), respectively. This reference has weight \(e\). In each case the corresponding log loss plus a fixed log-weight constant bounds the true surprise of the output from above.

Here is a uniform justification for using those same bounds with error \(\eta n+o(n)\) when \(S\le\delta n\), for arbitrary fixed \(\eta>0\) and sufficiently small \(\delta>0\). Label the **three pure** components by \(l\). For an ordered label pair \(l,l'\) its joint output subprobability integrates the two posterior kernels against \(P_Y\pi_l(Y)\pi_{l'}(Y)\), where \(\pi_l\) is the posterior label probability. Dropping the last factor gives an upper bound on every exceptional-event probability. The resulting measure, up to the prior weight of \(l\), draws observations under pure \(l\) and generates independent arms using the respective pure posterior kernels. Its group experiments are independent. Each per-group reference loss is bounded by a fixed constant, since \(D\) is finite. Its expectation is continuous at the all-zero group clock by dominated convergence in the finite Gaussian model. There are just nine label pairs. Choose \(0<\tau<1\) so that groups with \(v_g\le\tau\) have expectations within \(\eta/3\) of their zero-clock values. At most \(\delta n/\tau\) groups can exceed this precision. Taking \(\delta\) sufficiently small bounds their contribution to the mean error by \(\eta/3\). Hoeffding then makes exceedance of the appropriate \(n(A+\eta),n(B'+\eta),n(U+\eta)\) exponentially unlikely under the dominating product-of-groups measure. The weighted conditional label law need not be a product. Since the true surprise is uniformly \(O(n)\) at fixed parameters, the exceptional events cost \(o(n)\).

The resulting tangent per group is bounded above by
\[
 (1-2e+z)A+2(e-z)B'+zU-(1-e)(1-\epsilon)h(b)-eD h(q)+\eta+o(1).
\]
Here concavity bounded the input entropy below. The first inequality of (W) makes the maximum occur at \(z=e^2\). The strict second inequality pays the errors.

### Proof for strong aggregate precision

First give the binary component label to the posterior sampler as an extra observation. Score against the **original** input mass function. On \(M\), changing a group from zero to one multiplies each of the two low-component densities by at least \(\exp(-\alpha)\). The high density increases. Thus for two low draws the true surprise gain is bounded by \(\alpha\) times the number of newly present groups. Write \(V_r(s)\) for the expected posterior variance of a Bernoulli \(r\) bit at scalar Gaussian precision \(s\). Conditional on the low component the expected count is at most \(\sum_g V_p(v_g)\), by conditioning on just that group's observations; the total precision is sufficient for its one bit. For two high draws whose first word is off \(M\), the input reference agrees exactly with the weighted high density there, and dominates that density at the output. The surprise change is at most \(-\beta\) times the number of new physical ones. A high first word lands on \(M\) with probability \(\rho^n\), \(\rho=q^D+(1-q)^D<1\), so the correction to this bound is \(O(n\rho^n)\).

The following normalized MMSE comparison handles **all** relative group speeds. If \(g_0,g_1\) are the two Gaussian observation densities for a scalar clock of precision \(s\), then
\[
 \frac{V_r(s)}{r(1-r)}
 =\int \frac{g_0g_1}{(1-r)g_0+r g_1}.
\]
This is convex in \(r\) and symmetric about \(1/2\) by reflection. Our parameters have \(|q-1/2|\ge|p-1/2|\). By monotonicity in precision as well,
\[
 V_p(v_g)\le\frac{p(1-p)}{q(1-q)}V_q(t_{gj})
 \quad\text{for every }j.
\]
Average over \(j\). From (S), the label-revealed tangent is at most \(-c_2\sum_{g,j}V_q(t_{gj})+O(n\rho^n)\) for a fixed \(c_2>0\).

For \(S>\delta n\) the true binary label has a decoder with error \(O(e^{-c_3n})\), uniformly. In each group take a most observed bit and degrade its precision to \(s_g=\min(1,\max_j t_{gj})\). Then \(\sum s_g\ge S/D\). Conditional on each pure component, these chosen input bits are independent with common mean \(b,w\), or \(q\). For the statistic \(\sum\sqrt{s_g}Y'_g\), threshold halfway between \(w\sum s_g\) and \(q\sum s_g\). Weighted Hoeffding for the input mean and the Gaussian tail for its noise give an exponential error since \(q>w\). In the true posterior-pair experiment, keep the first label and word. Resample the second word from the first label's posterior only when the two labels differ. This produces exactly the label-revealed experiment and changes the output with probability at most twice the decoder error. The tangent error is therefore \(O(ne^{-c_3n})\).

Let \(m=\min_{g,j}t_{gj}\). The scalar Gaussian overlap gives \(V_q(m)\ge c_q f(m)\) for \(f(m)=e^{-m/8}/\sqrt{1+m}\), with \(c_q>0\) fixed even for a very skew prior. Choose \(0<\kappa<8\min(c_3,-\log\rho)\). For \(m\le\kappa n\), the exponential errors are \(o(f(m))\) and the true tangent is strictly negative.

For this scalar lower bound write the MMSE as the integral of \(uv/(u+v)\) for the two prior-weighted Gaussian densities. On the interval of radius \(1/\sqrt{1+m}\) about their midpoint, both densities exceed \(\min(q,1-q)e^{-m/8-1}/\sqrt{2\pi}\). Integration gives, in particular, \(c_q=(1-q)/20\).

For \(m>\kappa n\) use the actual posterior directly. On every first arm off \(M\) an increase saves at least \(\beta\) per added bit. On a first arm in \(M\) that changes at union, the total correction to this comparison is at most \(C n\) for a parameter-dependent \(C\). At a site of minimum precision the unconditional mean number of upward flips at that site is at least \(eV_q(m)\), by revealing the binary component and keeping the high-component variance. It remains to bound \(J_M=\Pr(X^{(1)}\in M, X^{(2)}\ne X^{(1)})\).

For distinct words \(x,y\), their ordered posterior-pair mass is at most \(5\sqrt{P_xP_y}f(d_{xy})\), with \(d_{xy}=\sum_{i:x_i\ne y_i}t_i\). In the exact overlap integral replace the observation-density denominator by the sum of the two prior-weighted densities alone. Their geometric mean integrates to \(\sqrt{P_xP_y}\exp(-d_{xy}/8)\). Under the normalized midpoint Gaussian the remaining factor is \([2\cosh((\log(P_x/P_y)+\sqrt{d_{xy}}Z)/2)]^{-1}\) with standard normal \(Z\). Its expectation is at most \(1/2\), and also at most \(\pi/\sqrt{2\pi d_{xy}}\) by the maximum density and the integral of the hyperbolic secant. These bounds imply the stated factor 5 uniformly in the log odds. A single-site flip from \(x\in M\) is off \(M\) since \(D\ge2\). For a fixed flip its sum of square-root mass factors is at most
\[
 \sqrt{e\,q/(1-q)}\sum_{x\in M}\sqrt{P_x R_q(x)}
 \le\sqrt{e\,q/(1-q)}\,\rho^{n/2},
\]
where \(R_q\) is the full physical product. There are \(nD\) such flips. For any specified multi-bit flip mask, the sum of square-root mass factors is at most one by Cauchy–Schwarz, even summing over the entire cube. For a mask of size \(j\ge2\), \(f(d_{xy})/f(m)\le e^{-(j-1)m/8}\). Summing the binomial expansion from its quadratic term gives
\[
 J_M/f(m)\le C'\big[nD\sqrt{e\,q/(1-q)}\,\rho^{n/2}
       +(nD)^2 e^{-m/8}\exp(nD e^{-m/8})\big]=o(1/n).
\]
Thus the positive correction cannot pay the strictly negative minimum-site contribution. This proves strict negativity for one sufficiently large finite \(n\) simultaneously over every finite clock, including the extreme imbalance between different site precisions.

### Rigorous parameter signs and the threshold bound

An explicit parameter tuple uses \(b=.39992,\epsilon=10^{-12}, K=65536, q=1-2^{-K}, D=2^{K+64}\), and
\[
 e=\frac{.097405}{K\cdot.693147\cdot 2^{64}}.
\]
The physical frequency is below **.399920000001**. The surplus in (S) is above **.00001989213**. To check (W), its second left side minus its right side is at most
\[
 h(w)-(1-e)(1-\epsilon)h(b)
 +eD[h(q)-2(1-e)\beta b(1-q)] < - .00000706890 .
\]
The first inequality has \(e(2B'-U-A)>.1169\). These are outward bounds. The verifier keeps \(d=2^{-K}\) symbolic, using \(h(q)/d\in[K\log2+1-d,K\log2+1]\) and \(\log(1-d)\in[-2d,0]\). Rounding this \(q\) to binary64 would give exactly one. The dimension is enormous; the proved uniform estimates establish existence for all sufficiently large finite \(n\), without a simulated clock grid. [Directed coefficient verifier](repeat_guard.py) · Certificates

More generally put
\[
 F(b)= h(b)-h(2b-b^2)-(1-2b)b(1-b)\log[(1-b)/b].
\]
Whenever \(g<b<1/2\) and \(F(b)>0\), choose \(u\) strictly between \(b(1-b)\alpha\) and \([h(b)-h(w)]/(1-2b)\). Let \(q\uparrow1\), \(e,\epsilon\downarrow0\), and choose integers \(D\) with \(eD\beta q(1-q)\to u\) (round to the nearest integer after fixing \(e,q\)). Then the (S) surplus tends to \(u-\alpha b(1-b)>0\); the coarse upper bound for the (W) difference tends to \(h(w)-h(b)+(1-2b)u<0\), since \(h(q)/[\beta(1-q)]\to1\). Also \(e(2B'-U-A)\to (2-2b)u>0\). The physical mean tends to \(b\), so any cap strictly above it is excluded. The verifier gives \(F(.39991105144)>1.92\times10^{-11}\) and \(F(.39991105142)<-1.02\times10^{-11}\). Only the positive sign is required for the new threshold bound. This root is not a matching lower bound on the static protocol.

### An explicit finite dimension below .40

For the rational tuple above take \(n=D^{100}=2^{6,560,000}\) groups, so the law lives on **\(2^{6,625,600}\) physical sites**. The following coarse bounds specify a dimension without an asymptotic choice. All reference losses per group are below \(D^2\), the fixed log-weight penalties are below \(D\), and the total true surprise is at most \(2D^2 n\).

* In the weak proof take \(\eta=10^{-6},\ \tau=D^{-8},\ \delta=D^{-12}\). For the dominating pure-pair experiment on a group, total variation to the independent zero-clock pair is at most \(2\sqrt{v_g}\). Indeed for a pure label the mutual information of the observation is at most \(v_g/2\), by comparison to centered Gaussian noise. Pinsker and Jensen bound the mean posterior-to-prior TV by \(\sqrt{v_g}/2\). For the second label, changing the averaging observation density costs at most another \(\sqrt{v_g}/2\): any two possible shifted normals are within that TV by Pinsker, as are their mixtures. Coupling the two arm kernels proves the bound. Thus the total mean error per group is at most \(2D^2\sqrt\tau+D^2\delta/\tau=3D^{-2}\). Hoeffding makes each of the nine exception probabilities smaller than \(n^{-10}\), since \(n/D^4=D^{96}\). Including the log weights and exceptions costs less than \(2\eta\) per group, inside the certified weak margin.
* In the strong proof \(q-w>.35\), so the decoder error is at most \(2\exp(-n/D^{14})\). For instance split the gap in half between the weighted Bernoulli fluctuation and the Gaussian noise, using exponent \((q-w)^2\sum s_g/32\). Also \(\rho<1/2\) since \(D(1-q)=2^{64}\). Use \(\kappa=D^{-15}\). The coefficient \(c_2\) can be taken as the (S) surplus divided by \(Dq(1-q)\), which is larger than \(D^{-1}\). Both \(c_q\) and \(e\beta\) exceed \(D^{-1}\).
* For \(m\le\kappa n\), the two error terms divided by \(f(m)\) are bounded by \(20D^2n(e^{-n/D^{14}}+2^{-n})\sqrt{1+\kappa n}\exp(\kappa n/8)<D^{-4}\). For \(m>\kappa n\), multiply the displayed estimate for \(J_M/f(m)\) by \(4D^2n\), taking \(C'=5\). The result is again below \(D^{-4}\), using \(\sqrt{eq/(1-q)}<\sqrt D\), \(\rho<1/2\) and \(m>D^{85}\). In both comparisons \(D^{85}/16>1000\log D\) absorbs all polynomial prefactors. The remaining negative coefficient in either case exceeds \(D^{-2}\).

### Small symmetric laws

For each fixed pin mask the exact posterior union probabilities are sums of \(P_xP_y/P(\text{fibre})\) over matching pairs. A strict limiting hard-mask gain is attained with the same sign by finite Gaussian exposures, by convergence of the finite posterior as pinned precisions tend to infinity. The cycle family consists of unions of edges of the five-cycle, including the empty union. The size tilt has masses proportional to \(b^{|x|}\).

| Input | Maximum frequency | IID raw gain | Largest raw gain on hard masks |
|---|---:|---:|---:|
| \(C_5,\ b=2/3\) | 656/1415 | −.07400529 | +.02733542, mask 24 |
| \(C_5,\ b=1/2\) | 37/103 | +.37432742 | +.37432742 |
| \(M_3=\{0,3,5,6,7\},\ b=2/3\) | 32/71 | +.00443611 | +.00443611 |
| \(M_3,\ b=1/2\) | 1/3 | +.25605997 | +.25605997 |
| Five-bit cyclic interaction tilt | 237/584 | −.12846205 | 0 |
| Three independent .39 bits | .39 | −.02605261 | 0 |

The interaction tilt multiplies \((3/5)^{|x|}\) by \(1+\#\{\text{cycle edges contained in }x\}/5\). It strictly decreases on every upward edge, by a factor at most \((3/5)(1+2/5)<1\). Its tangent is therefore at least a positive constant times the probability of a strict union increase. As equal finite precisions grow, the output law tends to the positive input law and its KL cost is quadratic in that probability (total variation is at most the probability). For example, take all precisions 128. Midpoint decoding bounds the strict-increase probability \(r\le 10 e^{-16}<1/500000\), and the KL is at most \(4r^2/\min_xP(x)\), below \(r\log(25/21)\). The .39 product has output occurrence \(.39+V_{.39}(t)\) per bit; at precision 16 the Gaussian affinity bound gives \(0<V_{.39}(16)\le \tfrac12 e^{-2}<.11\). These two cases show why failure at all hard masks would be insufficient evidence for an all-clock obstruction. Exact masses and mask results

## 3. The common-fibre step in (8.4)

The source uses the inequality \(C_{W_2}\ge\sum_{i\in E}P_i^+\) *inside* (8.4), then proves nonnegativity of the assembled right side. Here \(C_{W_k}=E\log|\mathcal F_{V,W_k}|\). We test the literal substitution changing the high word to \(W_k\) and retaining the S12 two-arm payment, recomputed at the actual cut. A newly defined \(k\)-arm payment is a different inequality. The source's (8.4) has specified prices, deletion tiers and a global .38880 hypothesis; none of the following off-hypothesis substitutions contradicts the published result. [Proposition 8.9](https://hexagonmath.org/2612.01098v1) · [Gate formula, S12](https://hexagonmath.org/2612.01098v1)

### Exact counterexamples

Let the retained high bit vanish with probability \(m\). When it vanishes the exterior is a full \(d\)-cube, and when it is present the exterior word is all ones. The family is UC, with \(m=2^d/(2^d+1)\). Use \(d=1\) or 2. On every exterior read the native omission forecast is \(1/2\) on the live high branch and zero otherwise, independently of earlier exterior bits on the live branch.

For a trace cell with live probability \(b\), S12's optimized score on each read is **exactly** \(b^2\log2\). The gate at parameter \(1/2\) attains diagonal omission \(1/2\) on the live atom, and all gates have zero entropy on the zero atom. No threshold improves this square: a threshold placing the positive atom below it has zero rate mass above it. Thus at any high copy probability \(t\),
\[
 C_{W_k}=d\log2\,[tm+(1-t)m^k],\qquad
 \sum_E P_i^+=d\log2\,[tm+(1-t)m^2].
\]
The first equality counts the actual fibre; no choice of exterior continuation can give more conditional entropy than this capacity. The gap is strictly negative for **every** \(k>2,t<1\). On the five-member family at the source cut it is **−.08551912894** and **−.15393443210** for \(k=3,4\). This also fails at the different interior densities of Track 2's local fits.

There is even a full unrestricted plug-in failure at the source prices. Use \(d=1\), the three rows \((\mathrm{high},\mathrm{exterior})=(0,0),(0,1),(1,1)\), and extend the ordinary non-first-tier endpoint formula to this off-tier read. Put \(m=2/3\), \(\bar a=.12875\). Given the high count, the exterior union is deterministic unless both highs are zero; then it is a fair-pair union. Hence \(\lambda=\nu=0\), \(L_E=m^2h(1/4)\), \(D=m^2[\log2-h(1/4)]\), and all high orientation costs vanish. The \(j\)-return has \(C_j=[m^2+2a_jm(1-m)]\log2\). The S13 four-atom dual gives \(J\ge m^2 J_{\rm pair}(1/2,1/2)\), with the latter single-cell value exceeding .33919159. Subtract the RHS of (8.4) from the modified LHS using the exact fibre identity in its proof. The common part is \(L(C_{W_k}-P^+)\). The remaining difference is at most \(\sum w_j[C_j-(1-a_j)L_E-a_j D]-\bar a J\), since dispersion, refunds and any mark stock are nonnegative. The shared base terms cancel. Thus the full difference is bounded above by
\[
 L(C_{W_k}-P^+)+m^2[\log2-h(1/4)]+2\bar a m(1-m)\log2
 +\bar a m^2[2h(1/4)-\log2-J_{\rm pair}(1/2,1/2)] .
\]
Directed upper bounds are **−.00202778430** and **−.07210331993**. This extra calculation tests the unchanged algebra with \(J\) retained. The gate failure itself has no off-tier endpoint convention. [Interval verifier](certificates.py) · Directed results

### The strict global cap cannot by itself repair the inherited gate on arbitrary panels

Suppose any nontrivial uniform UC family \(\mathcal B\) satisfies a strict cap \(c<1/2\). Take \(\mathcal B^r\) with \(N=|\mathcal B|^r\) rows. On these rows set all new bits to zero. Append **three new rows**, each with every old site present, an enable bit (and its identical copies) present, and a high/exterior pair taking the three values of the preceding example. The result is UC: the union of a base row with an appended row is the appended row. Every old frequency increases by at most \(3/(N+3)\), and every new frequency is at most \(3/(N+3)\). Choose finite \(r\) to preserve the strict cap. Retain all sites except the one exterior bit.

Use independent copy probability \(0<t<1\). When at least one enable copy is read, the branch is known. In the base branch the exterior is deterministic. In the appended branch the copied old sites carry no information and the gate deficit is exactly \((1-t)(m^k-m^2)\log2\) with \(m=2/3\). If all \(D\) copies are missed, the entire slack is at most \(\log2\) because the fibre has at most two members and the gate score is nonnegative. The unconditional upper bound, divided by \(\log2\), is
\[
 [1-(1-t)^D]\frac{3}{N+3}(1-t)(m^k-m^2)+(1-t)^D .
\]
Choose \(D\) finite and large to make it negative. Even the exterior conditional entropy is only \(2\log2/(N+3)\). Thus a universal cap-only theorem for the unchanged gate on arbitrary panels **already implies absence of strict-cap counterexample families**. This argument does not produce a Frankl counterexample or force the retained enable copies through maximal-first deletion. A rational check with a 64-member illustrative base and twelve copies is in the certificate log.

### Direct gate census

We used the source cut \(t=6011117/11603250\) throughout the census. Every nonempty retained projection and every order of its complement is represented. Permutations of retained labels preserve the answer. Each cell uses the actual conditional high law, its iterative OR convolution, exact integer native forecast counts, and the S12 threshold square and perspective. A feasible independent or calibrated gate gives a lower bound on the optimum. Optimizing each diagonal separately gives an upper bound. “Failure” below means even the feasible payment exceeded capacity by more than \(10^{-10}\) in binary64. “Positive” means capacity exceeded the upper bound by that tolerance. Unresolved brackets are retained. The rational examples above independently certify failure in both dimensions (append an unused bit for dimension four).

| Dimension and arity | Panels/orders | Failure | Positive | Zero at precision | Unresolved bracket |
|---|---:|---:|---:|---:|---:|
| 3, \(W_2\) control | 1,210 | 0 | 582 | 610 | 18 |
| 3, \(W_3\) | 1,210 | 108 | 558 | 508 | 36 |
| 3, \(W_4\) | 1,210 | 120 | 546 | 508 | 36 |
| 4, \(W_2\) control | 203,319 | 0 | 181,488 | 20,451 | 1,380 |
| 4, \(W_3\) | 203,319 | 7,548 | 176,208 | 14,931 | 4,632 |
| 4, \(W_4\) | 203,319 | 11,472 | 170,964 | 14,883 | 6,000 |

For all 140 and 2,091 nontrivial half-capped panel/orders the gap is exactly zero. In a Boolean block family, the first fresh exterior block has constant native rate \(1/2\), pays \(\log2\), and accounts for one free fibre bit. Every other exterior read is deterministic. This proves equality for every arity, including full projections with empty exteriors.

The 100-member lift was checked with its physical tags present, on each designated singleton and the joint two-high-bit projection, in increasing exterior order. For a singleton the computed \(W_3,W_4\) slacks lie in \([2.3309,3.0091]\) and \([2.3096,2.9877]\). On both high bits they lie in \([1.9288,2.8922]\) and \([1.8922,2.8557]\). The large positive capacity on this lift coexists with its negative *signed fibre contrast* in the earlier experiments. The exhaustive figures test the common-fibre clause of (8.4); the full off-tier RHS was bounded separately on the explicit three-word witness. [Census implementation](exterior.py) · Complete aggregates, named panels and lift

### A valid replacement gate and its limitation

For any \(k\) there is a simple constructive exterior payment. At each exterior site give every arm the same fresh uniform variate and omit on arm \(b\) when it lies below its native conditional rate \(x_b\). This preserves each arm's law. Conditional on the trace and all earlier shared uniforms, the high histories and the resulting exterior histories are iid across arms. The next union-bit entropy given those histories and earlier uniforms is \(h(\min_b x_b)\ge\min_b h(x_b)\). Integrate the tail of this minimum, then use Jensen on the conditional probability raised to the \(k\)th power, removing the earlier shared uniforms. Conditioning the union entropy on complete histories only reduces it. This proves
\[
 C_{W_k}\ \ge\ \sum_{i\in E} E_{C,X_C}\int_0^{\log 2}
   \Pr\{h(Q_i)\ge z\mid C,X_C\}^{k}\,dz .
\]
The right side is sharp on the rich/forced examples above. In particular the power changes from two to \(k\) on their no-copy cells. Substituting this or a stronger new payment in the source site-price and deletion proofs requires new estimates. The direct tests eliminate an unchanged-payment route to the proposed .390+ constants. They establish neither feasibility nor impossibility for all redesigned \(W_k\) proofs.

## Reproduction

First generate the large census tables with `python3 finite_audit.py` in `../adaptive_cut_partial` and both `python3 finite.py` and `python3 finite.py --all4` in `../hybrid_k_attack`. From this directory, the following use the specified interpreter and read the neighboring reference code and ledgers. The exhaustive ledger filters use saved Track C and Track 2 rows. The common-word and gate census recomputes the quantities from the families. The static proof is analytic and uniform in the clock; small hard-mask tests enumerate rational posterior probabilities. Sensitive signs use the earlier audit's outward Decimal arithmetic.

~~~sh
py=python3
"$py" -Bu exterior.py > exterior.log
"$py" -Bu static.py > static.log
"$py" -Bu certificates.py > certificates.log
"$py" -Bu repeat_guard.py > repeat_guard.log
~~~
