# Gaussian localization with a shared clock

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**The global clock is an obstruction.** For the raw entropy comparison specified below, both the shared Gaussian experiment and the noisy full-count experiment have arbitrary-law threshold
\[
                 g=(3-\sqrt5)/2=0.381966011250105\ldots .
\]
This includes optimization over the time *after seeing the law*, all finite integer numbers of arms, and randomized mixtures of the output laws. The homogeneous answers are respectively **0.5** and **\((5-\sqrt{17})/2=0.438447187191\ldots\)**. The obstruction uses an actual finite probability distribution on a union-closed support. Its proof uses repeated coordinates, an upper Hamming layer, and rare marker coordinates. Zero/live one-site forecasts on their own give none of these upper bounds.

## 1. Quantifiers and prior work

Throughout, entropies are Shannon entropies in nats, \(h\) is binary entropy, union is bitwise OR, and \(p_i=P(X_i=1)\). A law has positive mass on its stated support. The **raw minimax threshold** is the supremum of \(c\) such that every finite law \(P\) of positive entropy on a union-closed support with \(\max p_i<c\) admits an allowed output with \(H(W)>H(P)\). The homogeneous test restricts to iid Bernoulli coordinates. The clock is scalar and common to all physical coordinates, with unit independent noise on each. A randomized menu draws a time, arity and experiment independently of the samples. Its output is the union word without the menu label. The result also bounds the average of conditional entropies if the label is disclosed. Section 5 gives the proof.

Under the literal restriction to **uniform** inputs, every supported output satisfies \(H(W)-H(P)=-D(W\|P)\). The supremum of the gain is exactly zero for A on every such family by taking the identity limit. An implication that all uniform families below \(c\) have strictly positive gain therefore just says that there are no such families. Its threshold is the actual infimum of maximum uniform frequencies. Distinguishing these quantifiers matters. The nonuniform raw comparison is a sufficient route to a Frankl theorem. The signed Yang–Zhang argument additionally uses uniform fibres, deletion, receiving divergences and exterior terms.

**Prior-art check, 11 December 2026.** I searched for Frankl/Gilmer/union-closed together with “stochastic localization/localisation”, “Polchinski”, “Gaussian channel”, “I-MMSE”, “erasure channel”, “external fields”, “partition polynomial”, “Smoluchowski” and “entropy production”, including arXiv and Hexagon searches, and checked the primary records below. I found no direct application of the Gaussian posterior-replica time curve, a Polchinski flow, or a Smoluchowski entropy-production theorem establishing a Frankl frequency bound. This is a scoped negative search result. Direct predecessors exist for conditional replicas, hard pinning and vector activities.

| Primary work | Bearing on this experiment |
|---|---|
| Justin Gilmer, *A constant lower bound for the union-closed sets conjecture* (2022). [arXiv:2211.09055](https://arxiv.org/abs/2211.09055) | Independent union and the arbitrary-law entropy strengthening. Gilmer's original lower bound was .01. |
| R. Alweiss, B. Huang, M. Sellke, *Improved Lower Bound for Frankl's Union-Closed Sets Conjecture* (2022 preprint, Electron. J. Combin. 31(3), 2024). Z. Chase, S. Lovett, *Approximate union closed conjecture* (2022). [AHS](https://arxiv.org/abs/2211.11731) · [Chase–Lovett](https://arxiv.org/abs/2211.11689) | Sharp independent constant. The rare upper layer used below is related to the Chase–Lovett two-layer obstruction. Their approximate-closure result does not by itself bound a localized coupling. |
| W. Sawin, *An improved lower bound for the union-closed set conjecture* (2022). J. Liu, *Improving the Lower Bound for the Union-closed Sets Conjecture via Conditionally IID Coupling* (2023). S. Costa, A. Sadhu, *Beyond Liu's 0.382709 threshold for the union-closed sets conjecture* (2026). [Sawin](https://arxiv.org/abs/2211.11504) · [Liu](https://arxiv.org/abs/2306.08824) · [Costa–Sadhu](https://arxiv.org/abs/2610.02295) | Dependent unions and a genuine prior conditionally iid auxiliary-variable method. Costa–Sadhu report .3828852549667978 with chosen protocols. Restricting the auxiliary to the isotropic observation of the original word is a substantive restriction. |
| A. Astronage, *A strict 38.50905% frequency bound for union-closed families* (4 Dec 2026). Y. Yang, Y. Zhang, *A frequency bound of 0.3888 for union-closed families* (10 Dec 2026). [Astronage](https://hexagonmath.org/2612.00374v1) · [Yang–Zhang](https://hexagonmath.org/2612.01098v1) | Public random prefixes, common restriction and count receipts are direct prior art. The former record reports a Lean proof of its family-wise theorem. The latter is a 103-page preprint reporting a directed numerical certificate and declaring no human understanding. Its full proof was not reverified here. |
| M. Zargar, *The union-closed sets conjecture for non-uniform distributions* (2023). G. Gendler, *Partial results for union-closed conjectures on the weighted cube* (2025). F. Alderliefste, contributor, *Frankl's frequency inequality at positive tilt, after Gilmer and Sawin* (3 Dec 2026). [Zargar](https://arxiv.org/abs/2305.19338) · [Gendler](https://arxiv.org/abs/2504.13347) · [Hexagon 2612.00261v1](https://hexagonmath.org/2612.00261v1) | Zargar treats Maxwell–Boltzmann measures. Gendler allows coordinate-dependent product weights. The Hexagon work explicitly treats **vector** activities and a multivariate partition polynomial. It reports frequency above .50002 when all log activities are at least .46322. The vector partition function itself has direct prior art. |
| D. Guo, S. Shamai, S. Verdú, *Mutual Information and Minimum Mean-Square Error in Gaussian Channels*, IEEE Trans. Inf. Theory 51 (2005), 1261–1282. Y. Chen, R. Eldan, *Localization Schemes: A Framework for Proving Mixing Bounds for Markov Chains* (2022). R. Bauerschmidt, T. Bodineau, B. Dagallier, *Stochastic dynamics and the Polchinski equation: an introduction*, Probab. Surv. 21 (2024), 200–290. [I-MMSE](https://arxiv.org/abs/cs/0412108) · [Localization schemes](https://arxiv.org/abs/2203.04163) · [Polchinski](https://arxiv.org/abs/2307.07619) | The channel, martingale and RG tools are established. None of these primary works supplies the Frankl comparison sought here. |

The supplied archive distinguishes its internal lower bound .3851086 from the adverse record at .385111787481. The subsequent audit's .38913 is an exclusion for a specified receiver-free game. The .395 deletion example has omitted-bit mean .605. I use those conventions below. Archive report · Archived upper model · [Ceiling probe](../yz_ceiling_probe/README.md) · Optimal coupling code

## 2. The two localization channels

Let \(Y_t=tX+B_t\). The likelihood of the observed path relative to Brownian motion is \(\exp(Y_t\cdot x-t\|x\|^2/2)\), so its endpoint is sufficient. The posterior is
\[
 \pi_t(x)=P(x)e^{(Y_t-t\mathbf1/2)\cdot x}/Z_t.
\]
Every supported atom has positive mass for every finite observation. With innovation \(dI_t=dY_t-\bar x_tdt\), a Brownian motion in the observation filtration, \(d\pi_t(x)=\pi_t(x)(x-\bar x_t)\cdot dI_t\). Consequently for any statistic \(f\),
\(d\pi_t f=\operatorname{Cov}_t(f,X)\cdot dI_t\). Applying Itô to posterior entropy gives
\[
 -\partial_t E H(\pi_t)=\tfrac12E\operatorname{tr}\chi_t,
 \qquad
 \partial_t E\chi_t=-E\chi_t^2 .
\]
The second identity follows also from total covariance and the quadratic variation of \(\bar x_t\). Thresholding \(Y_t/t\) recovers each bit with vanishing error. Integrating yields exactly \(H(P)=\tfrac12\int_0^\infty E\operatorname{tr}\chi_t\,dt\). The observation time equals the ordinary signal-to-noise ratio after dividing by \(\sqrt t\).

**Independent numerical check.** The table integrates the posterior variance with 42-point Gauss–Legendre on \([0,96]\) and two scrambled Sobol rules of size \(2^{15}\) per node. The last column includes a separate evaluation of posterior entropy at 96. For an analytic tail bound, symbolwise threshold decoding gives \(H(X\mid Y_T)\le n h(\Phi(-\sqrt T/2))\). Sobol discrepancies below are empirical, not rigorous integration errors.

| Uniform input | Exact entropy | Areas, two scrambles | Largest absolute area + tail error |
|---|---:|---:|---:|
| Three-cube | 2.079441542 | 2.079442230, 2.079442364 | .00000170 |
| Chain 0,1,3,7 | 1.386294361 | 1.386338395, 1.386221823 | .00007147 |
| \(C_5\), including empty | 2.833213344 | 2.832957655, 2.833827647 | .00061524 |

**Erasure.** Assign independent \(T_i\sim\operatorname{Exp}(1)\), let \(R_t=\{i:T_i\le t\}\), and reveal \((R_t,X_{R_t})\). Equivalently assign iid uniform priorities \(1-e^{-T_i}\) and cut at \(\theta=1-e^{-t}\). This gives a uniform random order with an independent binomial prefix length. The posterior is the original law restricted to the compatible fibre. Its expected entropy loss rate is
\[
 -\partial_t H(X\mid R_t,X_{R_t})
 =E_{R_t}\sum_{i\notin R_t} H(X_i\mid X_{R_t}).
\]
Each unrevealed clock has rate one. Copy the trace and resample two independent completions to obtain precisely the common-restriction sampling operation on the selected sites. Yang–Zhang additionally selects retained sites and accounts for the exterior. Gaussian localization softly updates every coordinate and never pins a nonconstant bit at finite time.

## 3. Exact replica, union and entropy calculus

For a support word or cube word \(S\) write \(D_S=\{x:x\subseteq S\}\). For A let \(M_S=P(X\in D_S\mid Y_t)\). For B start with an iid ordered pair \((X,Y)\), let \(K=X+Y\) coordinatewise, and set \(M_S=P(X\in D_S\mid tK+B_t)\). Denote the actual observed signal by \(V=X\) or \(K\), respectively, and the shared observation by \(O\). In B resample *whole pairs* given the observation, taking one first arm from each. For either experiment, any \(j\ge2\) gives
\[
 P(W_j\subseteq S)=E M_S^j,\qquad
 \partial_t P(W_j\subseteq S)
 =\binom j2 E[M_S^{j-2}\|\operatorname{Cov}(1_{X\in D_S},V\mid O)\|^2].
\]
The second formula follows from the posterior martingale and Itô. Möbius inversion of the first formula, on the support poset or cube, recovers **the whole output law** \(Q\). Inverting the right side recovers \(Q'\) and hence \(H'(W_j)=-\sum Q'_w\log Q_w\). The inversion has both signs. Every arm has marginal \(P\) by the tower property. Two arms have joint matrix \(E[\pi_O\pi_O^{\mathsf T}]\), symmetric, positive semidefinite and with row sums \(P\). In particular the finite-time Gaussian construction really is a self-coupling. Conditional independence only holds given the common observation.

Three equivalent entropy bookkeeping formulas, valid for correlated inputs, are
\[
\begin{aligned}
 H(W)-H(X)&=E[H(W\mid O=o)-H(X\mid O=o)]+I(W;O)-I(X;O),\\
 &=\sum_i[H(W_i\mid W_{<i})-H(X_i\mid X_{<i})],\\
 &= T_P(Q)-D(Q\|P),\qquad T_P(Q)=E_Q[-\log P]-H(P).
\end{aligned}
\]
A fourth is half the integral of \(\mathrm{mmse}_Q(s)-\mathrm{mmse}_P(s)\), using a **fresh** independent Gaussian channel on each output distribution at fixed coupling time. For a randomized menu \(J\), \(H(W)=E H(W\mid J)+I(W;J)\). In particular, a collection of individually negative entropy gains may mix to a positive gain. The upper bound in §5 controls the *linear* functional \(T_P\), which also rules out this possibility.

### A. Homogeneous products and calibrated erasure

For iid bits let \(a=P(X_i=1\mid Y_{t,i})\). The output is product Bernoulli with
\[
 u_j(t)=1-E(1-a)^j,\qquad u_2(t)=p+v_p(t),\quad v_p(t)=E[a(1-a)] .
\]
For two arms, \(v'_p=-E[a^2(1-a)^2]<0\). For all finite \(j\ge2\) the CDF identity gives strict decrease of \(u_j\) from \(1-(1-p)^j\) to \(p\). The exact supremum per coordinate is \(h(\operatorname{clamp}(1/2,p,1-(1-p)^j))-h(p)\). Here clamp projects onto the indicated interval. The supremum is positive for every \(0<p<1/2\), and is zero at \(p=1/2\). The time derivative at infinity tends to zero for two arms. The “.500 derivative” is a sign change of \(h'(p)=\log((1-p)/p)\) with respect to *added occurrence*, not a nonzero time derivative. A heterogeneous product with finitely many nonconstant \(p_i<1/2\) likewise has positive total gain for sufficiently large time.

For a specified Gaussian time the two-arm homogeneous threshold solves \(2p+v_p(t)=1\). At times 0, 1, 4 and 16 the roots are .381966011, .403659581, .444292422 and .491426800.

Erasure gives \(u_j=1-\theta(1-p)-(1-\theta)(1-p)^j\). Thus a calibrated erasure cut exactly reproduces the whole homogeneous output at each Gaussian time and arity. For two arms the calibration is \(1-\theta=v_p(t)/(p(1-p))\). There is no universal calibration across priors or correlations. A nontrivial erasure posterior has atoms at 0 and 1, while the finite Gaussian posterior on one nonconstant bit lies strictly inside. At equal posterior second moments a Blackwell garbling in either direction would force the coupled posteriors to coincide a.s. by equality in conditional Jensen. Thus the calibrated experiments are incomparable as information channels.

As a direct correlated check, duplicate the same bit twice. At Gaussian time 2 calibrate on a *single* bit, then apply the resulting cut on both physical coordinates. For the duplicated bit Gaussian uses effective time 4, erasure misses both copies with probability \((1-\theta)^2\). At \(p=.38\) the two occurrence rates are .487790033 and .482127749, with Gaussian entropy **higher** by .000340775. At \(p=.40\) they are .509209697 and .503200354, with Gaussian entropy **lower** by .000149162. These are matched-clock comparisons. Optimizing both curves on this particular duplicate example still gives the same supremum.

### B. The noisy count has a different endpoint

In one coordinate let \(s=1-p\), \(D\sim\operatorname{Bin}(2,p)\), \(O=\sqrt tD+N\). By exchangeability of the two original arms,
\[
 v_j(t)=P(W_{j,i}=0)=E\!\left[\big(E[1-D/2\mid O]\big)^j\right]
\]
where the outer expectation applies to the **power of the conditional mean**. Explicitly, for standard normal density \(\phi\), weights \(w=(s^2,2ps,p^2)\), and \(f_d(y)=w_d\phi(y-\sqrt t d)\), integrate \((\sum_d(1-d/2)f_d)^j/(\sum_d f_d)^{j-1}\,dy\). The martingale/Jensen argument gives the full interval of omission rates
\[
                 s^j\ \le v_j(t)\le s^2+2^{1-j}ps .
\]
Thus the product gain for fixed \((t,j)\) is \(h(v_j(t))-h(p)\); its threshold is the unique root \(v_j(t)=p\) on \((0,1/2)\). Monotonicity in \(p\) follows by coupling binomial signals monotonically and the monotone likelihood ratio of the Gaussian location kernel. At fixed observation the posterior count is also increasing with the binomial odds. The exact optimized gain clamps \(1/2\) onto the displayed omission interval and subtracts \(h(p)\). For \(d=1-2^{1-j}\), the optimized threshold is \(2/(2+d+\sqrt{4+d^2})\). It decreases with arity.

| Count SNR | \(j=2\) | \(j=3\) | \(j=4\) |
|---|---:|---:|---:|
| 0 | .381966011 | .317672196 | .275508041 |
| 1 | .399781946 | .346480758 | .311576966 |
| 4 | .419572834 | .378838703 | .353827187 |
| 16 | .435563641 | .404775879 | .389229333 |
| Exact count | .438447187 | .409332709 | .395410772 |

Finite-SNR entries are Gaussian quadrature roots. The exact-count upper endpoint persists even though the noise goes to zero, because a split count retains the fair orientation. A same-cut hybrid **adds a copy of the first-arm word on marked sites after learning the receipt**. In a product model its omission interval runs from the *exact-count* endpoint up to \(s\). The noisy receipt runs from below up to that endpoint. Convexity under garbling proves this distinction; count noise cannot recover the orientation. Retained-site selection, any signed prices and exterior payments require separate identities. [Earlier same-cut calculation](../yz_ceiling_probe/README.md)

| \(p\) | A gain at \(t=0,1,4,16\) per bit | Best A | Best B2 | Best B3 |
|---:|---|---:|---:|---:|
| .35 | .033639, .043441, .041672, .009470 | .045701 | .045701 | .044850 |
| .38913 | −.007740, .012014, .024778, .006928 | .024790 | .024662 | .015674 |
| .395 | −.014126, .007178, .022185, .006540 | .022215 | .021795 | .011154 |
| .400 | −.019593, .003040, .019966, .006208 | .020136 | .019335 | .007280 |
| .450 | −.075171, −.039033, −.002602, .002835 | .005008 | −.005910 | −.032245 |
| .495 | −.125309, −.077210, −.023197, −.000245 | .000050001 | −.029027 | −.068112 |
| .500 | −.130812, −.081427, −.025485, −.000588 | 0 | −.031584 | −.072061 |

## 4. Finite families and forecast adversaries

I enumerated all 255 nonempty subfamilies of the three-cube and retained all 121 union-closed ones, including eight singletons. The cycle families are generated by cycle edges with the empty union, as in the supplied coupling script. Fano is the union closure of the seven lines with empty union. The two other fixtures are the actual local 7-point weighted-pair and 8-point transversal counterexamples. 7-point construction · 8-point construction

All entries in the five gain columns are \(H(W)-H(P)\). Gaussian columns use a scrambled Sobol rule. Independent union, erasure, exact count and generator entries use finite sums.

| Uniform family | \(N\) | max \(p_i\) | iid | A2(2) | B2(2) | B2 exact receipt | erasure \(\theta=.5\) | min off-diagonal \(\chi\) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \(C_5\) |17|.588235|−.720170|−.252803|−.369598|−.170887|−.127894|−.051903|
| \(C_6\) |29|.586207|−.835976|−.299651|−.431921|−.198713|−.151668|−.033294|
| Fano |37|.675676|−1.326010|−.586774|−.758458|−.384962|−.319768|+.002922|
| 7-point fixture |27|.925926|−.648847|−.225199|−.337058|−.162897|−.107532|−.026063|
| 8-point fixture |35|.742857|−.892228|−.288645|−.460751|−.229106|−.124609|−.074286|
| 121 three-bit, column minima | | |−.697727|−.281559|−.390299|−.180178|−.135380|−.125000|

All five maxima in the census are zero. For three arms the census minima of A(2), B(2) and exact-count B are −.518926, −.711637 and −.392969, respectively, with zero maxima. All 113 nonsingletons have strictly negative Gaussian shared-pair gain at finite time, analytically: the output mean of each nonconstant bit increases by positive posterior variance, so the output differs from uniform. The same argument applies to every named uniform example. For the count pool the omission CDF increases continuously up to the exact receipt, but this alone orders neither its joint entropy nor individual receiver terms.

**Exact nonuniform correlated examples.** On either cycle take a desired independent-union distribution \(G\) with mass \(3/4\) on the empty set and mass \(1/[4(N-1)]\) on each other member. Define \(P\) by poset Möbius inversion of \(P(D_S)=\sqrt{G(D_S)}\). This is an explicit algebraic distribution with decreasing weights on some inclusions. The smallest atom is .0045740963 on \(C_5\) and .0017396055 on \(C_6\). Positivity can be checked exactly by recursively enclosing each radical between successive multiples of \(10^{-12}\) (code below). The independent union is precisely \(G\). For the two-arm shared posterior \(Q_t(0)=E\pi_t(0)^2\ge P(0)^2=G(0)\). Since \(-\log G\) takes just two values with its minimum at zero, the entropy tangent at \(G\) gives \(H(Q_t)\le H(G)\). Continuity at zero gives the **exact supremum** \(H(G)-H(P)\), respectively **.491332935169** and **.556588018317** nats. Their maximum frequencies are .08144135 and .07901450. For any nonnegative vector tilt of a uniform support, \(-\log P\) is decreasing under inclusion, so the exact A supremum is zero.

For the supplied \(C_5\) size tilt \(P\propto e^{-.8|x|}\), A2 gains at times .25, 1, 4 and 16 were .489779, .437726, .247970 and .026252. The **exact global supremum** is the independent endpoint \(H(P*_\cup P)-H(P)=\mathbf{.50489222403699168898\ldots}\). For the nonmonotone chain with probabilities \((.64,.09,.27)\) on words \((0,1,3)\) it is also the independent endpoint, **.12338516079076845721…**. For both laws every positive time gives strictly less. The certificate below covers the continuum of times.

**A mixed vector tilt with an interior maximum.** On the three-cube take two coordinates at \(p=.4\) and one at \(p=.6\). Reflection makes their two-arm MMSE increments the same number \(z\). Maximizing \(2h(.4+z)+h(.6+z)-3h(.4)\) on \([0,.24]\) is a strictly concave one-variable problem. The exact maximizer is the unique interior root of \((.6-z)^2(.4-z)=(.4+z)^2(.6+z)\). It gives \(z=.0325289097061\) and gain **.006590319156**. On the additional three-bit product with fields \((-.8,.4,-.2)\) the exact objective is \(\sum_i[h(p_i+v_{p_i}(t))-h(p_i)]\), \(p_i=\operatorname{logistic}(h_i)\). Two numerical searches give about **.01215** at \(t\simeq9.56\); this last fitted value has no continuum certificate. Mixed-field check

**Certificate for the tilted pentagon and chain.** Write \(G=P*_\cup P\), \(K_{ab}=-\log G(a\cup b)\), and \(S_t=\operatorname{Cov}(\pi_t)\), the covariance matrix of the *atom probabilities*. Concavity bounds \(H(W(t))-H(G)\) by \(\langle K,S_t\rangle\). The computation represents \(K\) on the zero-sum subspace as two Gram matrices \(F_+ F_+^T-F_- F_-^T\) plus a residual. Specifically it subtracts the last row and column as \(K_{ij}-K_{iN}-K_{Nj}+K_{NN}\) and uses feature vectors zero at the last word. Integer Gram factors approximate this matrix entrywise with maximum absolute error \(\epsilon\). The residual in the tangent has absolute value at most \(\epsilon E\|\pi_t-P\|_1^2\le4\epsilon\). Each Gram contribution is the sum of variances of conditional feature means, increasing when the observation is refined.

* On \(0<t\le T=.25\), center the word as \(z=x-E X\), set \(V=E\|z\|^2\), and center each feature \(f\) under the prior. Relative to Gaussian reference noise, the mixture density is at least \(e^{-tV/2}\) by Jensen. Squaring the numerator of the conditional feature mean and integrating under the reference gives the upper bound \(e^{TV/2} E[f(x)f(x') (e^{T z\cdot z'}-1)]/T\) on its posterior-mean variance **divided by** \(t\). The exponential power series after centering has nonnegative coefficients since each tensor power is a Gram kernel. For the negative features linear regression gives the lower bound \(\|E[fz]\|^2/(1+TV)\) on that quotient. The residual divided by \(t\) is at most \(\epsilon V\) by Pinsker and I-MMSE. The resulting upper bounds are −.02648616 for the cycle and −.00031342 for the chain.
* On each middle interval \([a,b]\), use a degraded scalar observation at \(a\) for the negative features and a refinement at \(b\) for the positive ones. Bin the one-bit posterior under equal prior odds in equal subintervals of \([0,1]\). Revealing only the bin gives the lower experiment. For the upper experiment refine each posterior into a lottery on its two bin endpoints preserving its mean, conditionally splitting the input bit accordingly. Once the endpoint is known, the original output gives no further information about the bit. These are Blackwell channel orderings, so they tensorize and apply to any input prior. Gaussian CDF differences give the two finite transition matrices; exact integer sums enclose the posterior-feature energies for their rational approximations. Taylor integration and outward decimal arithmetic enclose the scalar probabilities. For the pentagon, seven panels cover \([.25,4.1]\) and the largest tangent upper bound is −.00295519. For the chain 59 panels cover \([.25,13]\) with maximum below −.00064075.
* For the tail use the tangent at the input. Each occurrence increment is at most \(p_i(1-p_i)/(1+t p_i(1-p_i))\) by linear estimation from that coordinate alone. On the cycle the entropy gain is at most .459711 after 4.1. The chain is a vector tilt with first field \(\log(.09/.64)<0\) and second field \(\log(.27/.09)>0\); retaining only the negative field bounds its gain by .113128 after 13. Both bounds lie below the independent gains.

The floating eigensolver only proposes integer Gram factors. The verifier checks their residual, every interval sign, and both endpoint entropies. [Standalone certificate](c5_bound.py) · Enclosures and margins

**Zero/live records.** Let the conditional *omission* forecast be \(q\) with probability \(b=m/q\) and zero otherwise. An explicit UC law has a marker zero on the live branch and a target that is always present on the other branch. Its three probabilities are \((m,b-m,1-b)\) on (marker,target) words \((0,0),(0,1),(1,1)\). Replicating the marker changes the information geometry and leaves the forecast law untouched. The first two rows use \(m=.61087\) at the .38913 exclusion, with the two rounded live rates of the archived finite-game dual. The deletion row uses the exact .395 witness.

| \(m,q\) | fine independent \(b^2 h(q^2)-b h(q)\) | A2(4), 1 / 8 marker copies | B2(4), 1 / 8 copies | generator slope, 1 / 8 copies at \(\beta=1\) |
|---|---:|---:|---:|---:|
| .61087, .6845 |−.00590031|.100377 / .051009|.132893 / .116992|.108052 / .068633|
| .61087, .8500 |+.00123681|.062317 / .117732|.089609 / .105007|.062668 / .064589|
| .605, .854 |−.00143653|.058318 / .073098|.082732 / .099574|.058571 / .063221|
| .614888212519, .80298146622414 |+.00151169|.077723 / .072817|.112356 / .119802|.082743 / .071534|

The deletion row has \(e=.29450002458,\ u=.29306349727\). Its local fine score is negative while several supported whole-word gains are positive. The two-atom input alone cannot score the Gaussian observation, the noisy count or a generator. A four-atom marker completion of rates (.06,.41,.83,.92) gives A2(4) .026007 and B2(4) .011458; one marker occurs with frequency .710251. The archive's three-atom low law has the corresponding gains .012195 and .026240 in the completion used here. Such completions test the mechanism and must not be assumed to satisfy a target-wide frequency cap. Numerical curves and marker rows · Archive model

I also decoded all 18,550 archived high phases, including the 550 three-atom phases. For a common three-state prefix encoding with omission rates \((1,q,0)\), the estimated A2(2) gains range from .023323 to .136840, B2(2) from .018838 to .145174. Direct finite sums put the independent *fine* score between −.00339112 and −.00111455. The added prefix can have occurrence one. This audit evaluates a specified completion for each phase; the archive does not specify a common family or a Gaussian metric for all phases. [Input and algorithm](archive_check.py) · Run

## 5. Proof of the raw minimax ceiling

Here is a constructive upper bound. The dimensions are large but finite. The lower bound is the sharp independent entropy inequality: at time zero take two arms, and use continuity if only strictly positive times are allowed. Consequently it suffices to work at any prescribed cap \(g<c<1/2\). A counterexample for a lower cap works for a higher one. We construct a *single* law with \(\max p_i<c\) for which \(T_P(Q)<0\) for every finite time and arity of A and B. The identity has tangent zero. Independent randomization over any of these parameters preserves the nonpositive sign. The argument extends to common erasure with the same global cut. No choice of a state-dependent stopping rule or of a separate clock for each block is included.

### 5.1 A finite law with negative tangent at independence

Choose \(g<b<c\) and \(1-b<v<u=2b-b^2\). The interval exists precisely because \(b>g\). On \(n\) bits take the mixture
\[
 P_X=(1-e)\operatorname{Ber}(b)^{\otimes n}+e\,\operatorname{Unif}(T),\qquad
 T=\{x: |x|\ge nv\}.
\]
This has full cube support and each marginal is at most \(b+e\). Put \(C=-\log\min(b,1-b)+\log2\). For \(e<1/2\), the surprise \(l(x)=-\log P_X(x)\) is at most \(nC\) everywhere. On \(T\) it is at most \(nh(v)+\log(1/e)\), by the binomial tail count \(|T|\le e^{nh(v)}\). Meanwhile \(H_X\ge (1-e)nh(b)\). Choose \(e\) small and set \(d=((1-e)h(b)-h(v))/16>0\), \(\eta=d/C\). Enlarge \(n\) so \(\log(1/e)<nd\). Then for **any** test word \(U\) with \(P(U\notin T)\le a\),
\[
                E l(U)-H_X\le n(-15d+aC).                       \tag{1}
\]
Two independent words have union outside \(T\) with probability at most \(\exp[-2n(u-v)^2]\le\eta\), by Hoeffding conditional on drawing both words from the product component. If either comes from \(T\), the union is already in \(T\). Equation (1) handles all higher iid arities at once.

### 5.2 Make the unordered pair recoverable from counts at a small frequency cost

Add \(M\) iid Bernoulli(\(\tau\)) markers \(z_\ell\), independent of \(x\). Encode a word as
\[
 E(x,z)=(x,z,(x_i\lor z_\ell)_{i,\ell}).
\]
The encoding is injective and preserves unions. Its image is union-closed, each new marginal is at most \(b+e+\tau<c\), and its surprise is exactly \(l(x)-\log P_Z(z)\). Choose \(M\) so \(\rho=[\tau^2+(1-\tau)^2]^M\le\eta\). Then enlarge \(n\) further so the *entire* marker surprise is bounded by \(M\log(1/\tau)<nd\), taking \(\tau<1/2\). The numerous derived coordinates add zero entropy. Write \(E\) also for this finite encoded block and \(K_E\ge1\) for a bound on the absolute tangent of **any** supported output on it.

With probability \(1-\rho\) the two marker words differ. This event is visible in the exact receipt. A split marker \(\ell\) identifies the raw word carried by the zero-marker arm at every site:
\[
 x^{(z_\ell=0)}_i=K_{i\lor\ell}-1 .
\]
Subtract from the raw count to obtain its mate. Given the counts, the two raw words are thus determined up to exchange and exchangeability makes the first-arm orientation fair. Independent returns use independent orientation coins. On this event their raw union, conditionally on the unordered pair, is a random original arm with total weight \(2^{1-j}\) and the original pair union with remaining weight. This description also works when the raw words agree. The marker event is independent of the original raw pair. It follows from (1) that the expected raw tangent in the split case is at most \(-(1-2^{1-j})14nd\le-7nd\). The exceptional marker coincidence costs at most \(\rho nC\le nd\); the entire marker output costs at most another \(nd\). Hence the block has strictly negative exact-receipt tangent uniformly in \(j\) (e.g. \(-(1-\rho)7nd+2nd<0\)).

This survives **finite** SNR uniformly in unbounded arity. Choose a fixed \(L\ge2\) with \(2^{1-L}\le\eta\). With exact receipt the first \(L\) returns have raw union in \(T\) except with probability at most \(\rho+2^{1-L}+\eta\le3\eta\). At large SNR, the noisy observation decodes every coordinate of the finite count vector by rounding, with error tending to zero. For fixed \(L\), couple the true count and \(L\) posterior count draws, using the same conditional orientation whenever they agree. The probability of any discrepancy is at most \(2L\) times the count decoding error: for each draw compare it and the true count with the same estimator. Thus for all sufficiently large times the first \(L\) returns miss \(T\) with probability at most \(4\eta\); every \(j\ge L\) contains that union. Apply (1) again. The finitely many smaller arities converge to their strictly negative limits. At small SNR the first two returns converge to iid, miss \(T\) with probability at most \(2\eta\), and every higher return contains those two. We have proved that for constants \(a_B>0,A_B<\infty,\delta_B>0\), **all** B tangents on \(E\) are at most \(-\delta_B\) whenever \(t\le a_B\) or \(t\ge A_B\).

For B alone the rest is short. Repeat each physical coordinate of a block \(r\) times. The sum of the observations is a sufficient statistic at effective time \(rt\) on the original block; the input and output entropies are unchanged by the injective repetition. Take independent blocks with integer speeds \(r_1<\cdots<r_N\) of successive ratios greater than \(A_B/a_B\). For every \(t\) at most one block is in transition. Tangents add for a product input, so the total is at most \(K_E-(N-1)\delta_B<0\) for large finite \(N\). This includes the exact-count endpoint. In particular optimizing over noise or arity, or mixing identity into a raw pool, cannot pass \(g\) in the arbitrary-law game.

### 5.3 Shared Gaussian field with arbitrary numbers of replicas

High SNR for A converges to the identity, so the previous strictly negative high-SNR bound requires a replacement. We give the details because a finite time grid, and even a proof for each fixed arity separately, would not justify this minimax result.

**Bounds on one block.** Set \(s=rt\), \(u=t/(1+\log k)\) for \(k\ge2\). There exist \(a,\delta>0\) such that the tangent on \(E\) is at most \(-\delta\) whenever \(ru\le a\), uniformly in \(k\). For bounded \(k\) this follows from continuity at zero of the first two replicas and (1). To check uniformity, consider the top word of the finite encoded support. On the event that the Euclidean norm of the standard Gaussian noise is at most a fixed \(D\), its posterior probability is at least \(a_0 e^{-D_0(1+s)}\) for some positive constants: divide the finite Gaussian likelihoods at observation \(\sqrt{s}\,x+N\) and bound all distances by the support diameter. Take \(D\) so the excluded probability is at most \(\eta\). For \(s\le a(1+\log k)\) with \(aD_0<1/2\), the probability that **none** of \(k\) posterior samples is the top tends uniformly to zero as \(k\to\infty\). A top sample forces the raw union into \(T\). Fix the resulting finite cutoff in \(k\), then decrease \(a\) for the finitely many remaining arities. This proves the assertion.

At the opposite end, for a constant \(C_E\) depending only on the finite block,
\[
                     |T_E|\le C_E k e^{-rt/8}.                  \tag{2}
\]
Indeed, threshold decoding has error at most the dimension times \(e^{-rt/8}\). Each posterior draw has the same joint law with the observation as the original signal. Compare both with that decoder. If no draw differs from the signal, the output equals it. Bounded surprise gives (2). In particular for any \(N\) there is \(A<\infty\) such that \(ru\ge A\) implies \(|T_E|<1/N\).

**A three-word block with negative late tangent.** Let a marker be live with probability \(b_0\in(0,c)\). If dead the target is zero. If live its target is Bernoulli(\(r_0\)), where \(1/2<r_0<1\), say \(3/4\). Repeat just the live marker \(R\) times. Its support is a chain and both marginal frequencies are below \(c\). Write \(K_M\) for a bound on absolute tangent, independent of \(R\). If the live status were disclosed, the only contribution would be
\[
 -b_0\log\!\frac{r_0}{1-r_0}\,[P(W_k=1\mid\mathrm{live})-r_0].
\]
It is at most \(-g_0\min(1,k e^{-t/2})\) for some fixed \(g_0>0\). To see this condition the first posterior sample on being zero. Its Gaussian observation in the target coordinate is then pure noise. With probability \(1/2\) this standardized noise is nonnegative, so the posterior one-probability is at least \(r_0 e^{-t/2}\). The remaining \(k-1\) samples give increment at least \((1-r_0)[1-(1-r_0e^{-t/2})^{k-1}]/2\). This also proves a uniform negative bound \(-g_1<0\) when \(t\le1+\log k\), and a bound \(-g_2e^{-t}\) at all times. Positive constants can be decreased freely.

For the actual noisy live marker the tangent differs from the disclosed-marker tangent by at most \(C_M k e^{-Rt/8}\). Couple each posterior marker draw to the true marker as in the count argument and then use the same conditional target draws. Given the true marker the target only uses its own observation. In particular, for any fixed \(u_0>0\), \(R\) can be chosen so that throughout \(u\ge u_0\) the error is at most half of both applicable margins above. Indeed \(k\le e^{t/u_0}\) and \(t\ge u_0\). The bound \(K_M\) covers all earlier times.

**Assembly and order of choices.** Use \(m_0\) independent marker chains and \(N\) copies of the block \(E\). Choose \(m_0g_1/2>K_E+2\). Choose \(N\) so \(N\delta>m_0K_M+1\) and \((N-1)\delta_B>K_E+m_0K_M+1\). Pick a common lower endpoint \(a\) no larger than the two low-time endpoints, and a common upper endpoint \(A\) at least \(A_B\) and large enough for the \(1/N\) bound in (2). Choose increasing integer speeds with \(r_{i+1}/r_i>A/a\). Make even the smallest speed sufficiently large that for \(t\ge1+\log k\),
\[
               \sum_i C_E k e^{-r_i t/8} < (m_0 g_2/4)e^{-t}.
\]
This is possible since \(k\le e^t\) and \(t\ge1\). Finally set \(u_0=a/r_N\) and choose \(R\) as above.

* For \(u\le u_0\), all \(N\) Gaussian blocks have negative tangent at most \(-\delta\); they pay for every marker chain.
* For \(u_0\le u\le1\), at most one block has \(a<r_i u<A\). Its tangent is at most \(K_E\), and all high-time blocks together contribute at most 1. The live-marker chains pay for both.
* For \(u\ge1\), the preceding exponential bound is smaller than the magnitude of the negative chain contribution.
* For B use ordinary time \(t\). At most one block is in transition; the other \(N-1\) pay for it and for all marker chains at any time, including infinity.

All products and repetitions preserve union closure and the coordinate cap. Conditional posteriors factor across independent blocks at fixed public parameters. The tangent also adds simply by linearity and the product input surprise. This proves the claimed simultaneous obstruction for both methods and all mixtures.

**Common erasure.** The same assembly works with \(u=t\) for the hard cut, enlarging the constants if necessary. An \(r\)-fold repeated coordinate is unseen with probability \(e^{-rt}\). At low effective time the first pair is close to iid, uniformly sufficient for (1). At large effective time the probability of missing *any* logical coordinate is at most the block dimension times \(e^{-rt}\), independently of arity. With the marker disclosed the chain increment is exactly \(e^{-t}[1-(1-r_0)^k-r_0]\), bounded below by \(r_0(1-r_0)e^{-t}\). Failure to see the marker has probability \(e^{-Rt}\). These estimates give the same three ranges with no \(\log k\) shift. Thus erasure and Gaussian have the same *optimized raw minimax threshold*, although their calibrated finite-family output entropies can go in either order.

**Scale and checks.** For \(c=.38913\), one explicit sufficient choice from the code is \(b=.385548005625\), \(v=.618450370492\), \(M=10801\), \(n=802728372\), \(L=15\) before repeating coordinates. The proof establishes existence without enumerating this family. The script verifies all 1,024 ordered pairs of a small encoded cube, including all 768 split-marker decodings. A separate 30,000-bit upper-layer calculation at maximum marginal .39522505 gives input entropy per bit .67092543 and iid output cross-entropy per bit at most .66414786. Large dimension in the proof is permitted by the minimax quantifier. These constructions deliberately defeat a single clock on the given coordinates. Preprocessing that removes redundant coordinates, changing the metric, adaptive times depending on observations, and a scheme selecting coordinates for a separate signed budget are different experiments. [Parameter and decoding checks](witnesses.py) · Results

## 6. Vector fields, Polchinski flow and variance tests

For \(Z(h)=\sum_x w_x e^{h\cdot x}\), \(\Psi=\log Z\), differentiation gives \(\nabla\Psi=E_hX\), \(\nabla^2\Psi=\chi\succeq0\), \(\partial_k\chi_{ij}=\kappa_h(X_i,X_j,X_k)\), and \(\partial_{ii}\Psi=\partial_i\Psi(1-\partial_i\Psi)\). Put \(F(t,y)=\log\sum_x w_x e^{y\cdot x-t\|x\|^2/2}\). Then \((\partial_t+\Delta/2)e^F=0\) and
\[
                (\partial_t+\tfrac12\Delta)F=-\tfrac12|\nabla F|^2 .
\]
This is the backward heat/logarithmic heat equation in precision time. Along the observation path, \(d\bar x_t=\chi_t\,dI_t\) and the covariance has drift \(-\chi_t^2\) and noise coefficients given by third cumulants. These exact identities hold for every finite Boolean law.

The proposed two-field sum with exponent \(h\cdot A+g\cdot B\) factors identically as \(Z(h)Z(g)\). For the actual independent-union pressure, if \(A,B\) are independent with law \(P\), then
\[
 E e^{h\cdot (A\cup B)}
 =e^{\sum_i h_i}\sum_{S\subseteq[n]}
       \left(\prod_{i\in S}(e^{-h_i}-1)\right)P(A_S=0)^2 .
\]
This follows by expanding over omitted coordinates. Different input fields replace the square with the product of the two avoidance probabilities; a shared field replaces it with the expected posterior square. Taking a log and differentiating gives the tilted **union** means and covariances. Union closure supplies the support restriction. The pressure still depends on every avoidance probability.

**Sharp variance obstruction.** For iid Bernoulli(\(p\)) input, write \(q=2p-p^2\). At fresh SNR zero the union-minus-input variance per bit is \(p(1-p)(1-3p+p^2)\). At every finite SNR \(s\), the scalar MMSE is symmetric under \(p\leftrightarrow1-p\) and strictly concave as a function of the Bernoulli prior. Indeed it is the infimum of affine expected squared losses; equality in the concavity inequality would require the same Bayes posterior-mean estimator for the two priors almost everywhere. The positive Gaussian likelihoods exclude this for distinct interior priors. Thus \(\mathrm{mmse}_{q}(s)-\mathrm{mmse}_{p}(s)\) has the same sign as at zero, for **all** finite \(s\). The product ceiling for a pointwise, integrated or nonnegatively reweighted comparison is exactly \(g\). At \(p=g\) input and output are bit reflections and their *entire* scalar MMSE curves agree.

Over arbitrary laws the **integrated** independent-union test has exactly threshold \(g\), by I-MMSE and the sharp independent theorem. The “there exists a time with positive trace difference” test also has exactly threshold \(g\): the variance formula at zero is coordinatewise valid for any law and extends to small positive time by continuity, while the product excludes all improvements. Requiring domination at **every** SNR for arbitrary correlated input is a stronger assertion; the integral does not prove it. No such stronger assertion is used here. On the 121-family census at fresh SNR 2 all 113 nonsingletons had a numerically negative trace difference; on the named uniform families these were −.230626, −.275461, −.467332, −.221227 and −.299349 in the order of the preceding table. On the tilted \(C_5\) it was +.096616. The marker table's .38913 / .8500 target changes the magnitude and even the sampled sign of a near-zero MMSE difference when marker repetitions change. Near-zero Monte Carlo signs have no certificate. Raw variance results

**Why the functional inequalities need extra hypotheses.** At zero field 41 of the 121 families have a negative off-diagonal covariance. At the other extreme, the UC support \(\{0,\mathbf1\}\) under the uniform law has \(\lambda_{\max}(\chi)=n/4\). Single-site heat-bath resampling has no transition between these states for \(n>1\): its Dirichlet form is zero even for a nonconstant observable, precluding a positive spectral gap or log-Sobolev constant. For unscaled Hamming distance the distance-to-zero under this law has variance \(n^2/4\), ruling out a dimension-free Lipschitz concentration/transport bound with that metric. Spectral independence, curvature or a dimension-free functional inequality of these forms cannot be assumed from union closure. Even on a full cube, adding \(.015(-1)^{|x|}\) to each probability in the three-bit product at \(p=.38913\) preserves all one- and two-point moments and positivity; the entropies are 2.00507200 and 1.99661853. The *whole* field-dependent Hessian contains more information than its value at one field. These obstructions concern the displayed inequalities; a uniform-family theorem using additional structure along a vector flow is still open.

## 7. Upward union dynamics

Let the finite starting law be \(P>0\) on its UC support. With \(U=A\cup B\), conservation of total mass gives the exact Shannon production
\[
 \dot H(0)=\sum_{a,b}P(a)\lambda(a,b)\log\frac{P(a)}{P(a\cup b)} .
\]
The formula applies also to a differentiable nonlinear partner kernel evaluated at the current law. In particular iid mass-action partners have \(\dot P=P*_\cup P-P\), giving \(\dot H=T_P(P*_\cup P)\). At a **uniform law** the derivative is identically zero for every kernel, every dimension, every frequency. If \(v=\dot P(0)\), then \(\ddot H(0)=-\sum v_a^2/P(a)\) there, by a second differentiation and mass conservation. Any upward move with positive flow strictly increases expected cardinality and hence has \(v\ne0\). With positive rates to the top the chain ultimately absorbs there. There is no nontrivial reversible upward-only generator with a full-support stationary law: stationarity would already force zero expected cardinality drift. The Shannon entropy sign for such a generator differs from relative-entropy dissipation to an invariant equilibrium in a reversible heat bath.

For a true vector tilt \(P(a)\propto\exp(h\cdot a)\) on its support the slope is exactly \(-\sum_i h_i\sum_{a,b}P(a)\lambda(a,b)1_{i\in b\setminus a}\). All negative fields give strictly positive slope for any kernel allowing a move, irrespective of whether a coordinate is frequent. On a homogeneous Bernoulli cube every positive upward kernel thus has derivative threshold **1/2**. With unit row-normalized kernel proportional to \(P(b)e^{-\beta d_H(a,b)}\) the per-bit slope is
\[
 (1-p)\frac{p e^{-\beta}}{1-p+p e^{-\beta}}\log\frac{1-p}{p}.
\]
With counting measure in the proposal, the fraction is instead \(e^{-\beta}/(1+e^{-\beta})\). At uniformity both slopes vanish. The five named uniform families for the first kernel at \(\beta=1\) have second derivatives −.438438, −.554325, −1.481862, −.436510 and −.389789. Direct matrix exponential finite differences check the derivative and curvature independently. Generator checks

**Arbitrary-law threshold for distance-weighted self-partners.** For the row-normalized \(P(b)e^{-\beta d(a,b)}\) kernel, optimizing over \(\beta\ge0\) gives exactly **\(g\)** for a strictly positive derivative. The same holds for rates \(P(b)e^{-\beta d(a,b)}\) without row normalization. The latter can be made an **actual self-coupling** by proposing an independent partner and replacing it with the current state on rejection of the distance acceptance coin; the joint off-diagonal flows are symmetric. Row normalization by itself need not preserve the second marginal. For the posterior heat-bath partner \(E[\pi_t(a)\pi_t(b)]/P(a)\) the result follows directly from §5.

Here are details for the distance kernel. At \(\beta=0\) its slope is the iid tangent. Use the upper-layer block in §5.1. Its slope is bounded above by a strictly negative constant for small \(s=r\beta\), by continuity. It is globally bounded and is \(O(e^{-s})\) for large \(s\): all different logical words have physical distance at least \(r\), and the diagonal normalization is bounded below for the fixed finite block. For the unnormalized rates, divide the **total** derivative by the positive expected acceptance rate. Under that tilt the independent product of proposed blocks still factors. The quotient is the sum of block expectations of \(\log P(A)-\log P(A\cup B)\); all bounds just stated still hold.

Use the chain of §5.3 with a repeated marker. For the normalized kernel, transitions starting in the lower live word and ending at the upper live word have weight bounded below by a fixed constant times \(e^{-\beta}\). Their log ratio is strictly negative. The only positive contributions can start in the dead word and have weight \(O(e^{-R\beta})\). For the unnormalized kernel the same bounds hold after the block's positive acceptance normalization, bounded above by one and below by the sum of squared masses. Therefore the chain slope is at most \(-c_1e^{-\beta}+c_2e^{-R\beta}\) with positive constants independent of \(R\). Apply the three ranges of §5.3 with \(u=\beta\), the block bound \(O(e^{-r\beta})\), and sufficiently many chain and upper-layer blocks. This makes the slope negative for every finite \(\beta\) under any prescribed cap above \(g\). Below \(g\) the iid entropy gain is strictly positive, hence so is its tangent. This gives both directions of the claimed threshold, including mixtures of these rates.

**Counting-measure distance proposal.** A literal row-normalized \(e^{-\beta d(a,b)}\) uses a uniform partner at \(\beta=0\) and generally changes the second marginal at a tilted state. Its homogeneous slope ceiling is still \(1/2\). For this variant the arbitrary-law threshold has the exact static variational characterization
\[
 \inf\{p_{\max}(P):\ H(P)>(1-p_{\max}(P))\log|\mathrm{supp}(P)|,\quad
                  \mathrm{supp}(P)\text{ finite and union-closed}\}.
\]
I obtain **\([.21384862224,.22709219522]\)** for its numerical value. A matching closed-form endpoint is unresolved. This variant cannot reach any of the frequency bounds under investigation.

To see the reduction, write \(b=\max p_i\) and take \(Y\) uniform on the support, independent of \(X\). Given \(X\), the union reveals \(Y\) on the complement of \(X\). The chain rule in a fixed order yields \(H(X\cup Y\mid X)\ge\sum_i(1-p_i)H(Y_i\mid Y_{<i})\ge(1-b)\log N\). Also \(I(X;X\cup Y)>0\) for any nonconstant input, as is seen on a nonconstant bit. This proves positive slope whenever the strict inequality defining the infimum fails.

Conversely, start with any law satisfying the strict inequality and any cap \(c>b\). Use \(n\) independent low words with their original law and append \(M=\lceil n^2N^n\rceil\) copies of a bit of frequency \(b\). Add \(M\) high rows with raw word equal to the top and all appended bits present except one. The top row is already in the low support. This enlarged support is UC: union with a high row either preserves its single hole or fills it. Give the low law weight \(1-e\), the uniform high rows weight \(e/2\), and the top another \(e/2\), taking \(b+e<c\) and \((1-e)H(P)>(1-b)\log N\). A uniform partner is high with probability \(1-O(n^{-2})\). For a high partner the hole is filled with probability at least \(b\) for large \(n\). The union then has surprise at most \(\log(2/e)\); otherwise its surprise is at most \(\log(2M/e)\). Surprise everywhere is \(O(n)\) at fixed original law and \(e\). The uniform-partner output cross entropy per copy is consequently at most \((1-b)\log N+o(1)\), strictly below the input entropy per copy. This gives a negative early slope. A fixed such block freezes at large \(r\beta\) with off-diagonal mass \(O(e^{-r\beta})\); the three-word chain gives late slope at most \(-c_1e^{-\beta}+c_2e^{-R\beta}\) also with counting weights. The same finite assembly in §5.3 makes every finite inverse temperature fail. This proves the variational equality with the strict-cap convention. In a compressed finite test with 10,000 raw bits, cap .242, and counting-measure partner, the input entropy per copy is at least .54997776 and the union cross entropy at most .52888262. Finite check

For its upper endpoint bound take a single Bernoulli bit and solve \(h(b)=(1-b)\log2\), giving .227092195219. For the lower bound let \(s=1-g\). At any site of omission mean \(m>s\), thin the omission forecast to zero with independent probability \(1-s/m\). Apply the sharp iid scalar entropy inequality at mean \(s\) to this thinned law. Undoing the thinning gives \(E h(QQ')\ge(m/s)E h(Q)\). The independent-union chain rule yields \(\log N\ge H(X\cup X')\ge(1-b)H(P)/s\) on a UC support. Thus the strict inequality defining the infimum requires \((1-b)^2<s\), giving the lower bound \(1-\sqrt s=.213848622243\). [Sharp scalar inequality](https://arxiv.org/abs/2211.11731)

**Allowing every generator changes the question.** Some upward kernel has positive slope iff there is a comparable inversion \(a\subset b\) with \(P(a)>P(b)\). One positive transition suffices. A symmetric self-coupling can also realize the positive tangent: move a small equal amount from each of \((a,a),(b,b)\) to \((a,b),(b,a)\). If the masses are inclusion-nondecreasing, the displayed rate has nonpositive summands for every kernel. This explains the optimal-coupling contrast in the supplied experiment. An unrestricted choice of rates invokes the structure of the whole inclusion poset. It supplies no simple frequency test at uniformity.

More precisely, the unrestricted generator threshold equals the infimum of maximum **uniform** frequencies. Uniform laws give one direction. Conversely, for an inclusion-nondecreasing positive law \(P\), take in \(\mathcal F^m\) the superlevel set \(\sum_{j=1}^m\log P(x_j)\ge m[-H(P)-m^{-1/3}]\). It is union-closed. The ordinary typical set gives it at least \(\exp(mH(P)-o(m))\) words (bounded log masses and Chebyshev suffice). A type \(q\) in this superlevel has \(H(q)\le H(P)+m^{-1/3}-D(q\|P)\). Hence under the uniform superlevel law, types a fixed distance from \(P\) have exponentially small probability, since there are only polynomially many types. Block permutation symmetry gives convergence of each physical frequency to its corresponding \(P\)-frequency. A monotone adverse law with a strict frequency cap would therefore yield uniform UC families below that same cap. This makes the unrestricted optimization exactly as hard as the original abundance problem.

## 8. Verdict and reproducibility

The gaps between the raw arbitrary-law ceiling and the three proposed targets .38511, .38880 and .40000 are .00314398875, .00683398875 and .01803398875. The homogeneous gains above these values are real, including in a genuine simultaneous soft field. The finite constructions rule out promoting them by a raw whole-word entropy comparison for the specified clocks and receipts. The archival .38913 pair is an obstruction to a different relaxation; it neither proves nor is needed for these minimax results. No new uniform Frankl frequency bound follows here. The exact signed Yang–Zhang minimax, possible field metrics chosen from the support, and a general structural susceptibility inequality remain outside the proved ceiling. No claim of bibliographic priority or external proof verification is made.

Run from this directory:

~~~sh
# Run from the directory containing this note.
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
probe_python=python3
"$probe_python" -Bu probe.py > probe.log
"$probe_python" -Bu witnesses.py > witnesses.log
"$probe_python" -Bu c5_bound.py > c5_bound.log
"$probe_python" -Bu archive_check.py > archive_check.log
~~~

The local scripts use NumPy, SciPy and the standard library and set the thread environment before numerical imports. The archive audit reads the supplied compressed phase data and accepts an alternate path as its only argument. No reference directory is modified. Gaussian sums condition on the entire observed word or count vector. General finite-family integration uses scrambled Sobol samples of the signal index and Gaussian noise, with Rao–Blackwellized posterior arm probabilities; it never estimates entropy by histogramming sampled unions. Scalar curves use 320-point Gauss–Hermite. Erasure enumerates every mask, and the exact count check enumerates receipt fibres and inverts the subset CDF. Closed-form thresholds and the minimax proof do not depend on integration tolerances. [Main script](probe.py) · Main run · [Construction checks](witnesses.py) · Check run · Archived phase run
