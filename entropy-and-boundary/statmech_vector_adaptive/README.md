# Diagonal clocks, external fields and adaptive sampling

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**A clock that can react to what it observes escapes the scalar obstruction. Its sharp frequency threshold is exactly the optimal uniform Frankl constant.** A clock that whitens the prior covariance once and then optimizes a single exposure has a different answer. Its two-replica threshold is exactly \(g=(3-\sqrt5)/2=0.381966011250105\ldots\), even on positive-definite examples. The proof uses OR-marker coordinates shared by many independent words. Vector Gibbs tilts give an exact entropy identity of the wrong sign for a raw improvement. No new uniform bound at 0.389105 or 0.40 follows.

## 1. What is being optimized

Use natural logarithms. A finite law \(P>0\) on its stated union-closed (UC) support has positive entropy, and \(p_{\max}=\max_i P(X_i=1)\). A raw threshold is the supremum of caps \(c\) for which **every** such law with \(p_{\max}<c\) admits an allowed union output \(Q\) with \(H(Q)>H(P)\). The two replicas are conditionally independent given their common observation. Their union is scored after forgetting that observation. The clocks may depend on the input law. The calculations below concern two replicas. For coagulation the score is the initial Shannon entropy derivative. Define
\[
 C_{\rm UC}=\inf_{\mathcal F}\max_{i\in\cup\mathcal F}|\{A\in\mathcal F:i\in A\}|/|\mathcal F|
\]
over finite UC families with nonempty union. Powersets give \(C_{\rm UC}\le 1/2\). Throughout, the linear or “tangent” score is
\[
 T_P(Q)=E_Q[-\log P]-H(P)=H(Q)-H(P)+D(Q\|P).                 \tag{1}
\]
It is linear in the output distribution up to a constant, so a nonpositive tangent kills all mixtures too. A positive tangent alone need not give a positive raw gain at a particular step size.

| Candidate | Old-witness gate and verdict |
|---|---|
| Freely chosen static diagonal | Freeze every other block and the target of one late chain. Gain **+.123799183** for an allowed choice of the old chain. The scalar assembly fails. General deterministic-diagonal minimax remains between \(g\) and \(C_{\rm UC}\). |
| Inverse multiplicity, one total exposure | Fixes exact twins. An arbitrarily small full-cube contamination restores the obstruction at every finite exposure. **Sharp \(g\)**. |
| Inverse marginal variance, one total exposure | Each exact copy still gets the same positive speed. The repeated-block proof persists. **Sharp \(g\)**. |
| Full prior whitening, one total exposure | Even beats the old assembled example at sufficiently late time for the parameters below. The shared-marker construction in §5 gives **sharp \(g\)**. |
| Equal conditional information rates | A four-word UC law with \(p_{\max}=7/31\) requires a negative diagonal speed at the initial state. Exact positive equalization fails. |
| Observation-dependent diagonal | Strict raw gain iff some inclusion cover has decreasing atom mass. Exact raw and one-KL tangent thresholds **\(C_{\rm UC}\)**. |
| Nonnegative Gibbs fields, including distinct input tilts | Raw gain relative to either Gibbs arm is at most **0**. Independent positive retilts of an arbitrary base law have sharp threshold **\(g\)** relative to that base. |
| Susceptibility-weighted coagulation | Symmetric prior-partner acceptance with the fixed Mahalanobis metric has sharp slope threshold **\(g\)**. Allowing a state gate selecting a cover gives **\(C_{\rm UC}\)**. |

The archive's .389105 is an upper bound for a particular signed receiver game. An old three-word law can have a positive whole-word gain at that frequency. A full uniform UC law never has positive whole-word gain. These facts concern different quantifiers. [Lane A](../frankl_statmech_sl/README.md) · [Receiver ceiling](../yz_squeeze_hybrid/README.md) · [Uniform lift](../hybrid_k_attack/witnesses.py)

## 2. Old adversaries first

For the static Gaussian columns the observation is \(Y=LX+Z\) at unit exposure. The three metrics are squared Hamming with one vote per distinct column, squared distance weighted by \(1/[p_i(1-p_i)]\), and the prior Mahalanobis metric. Constant columns have zero speed. The table uses the first of two scrambled Sobol runs, 8,192 observations each. The iid and selected-cover columns use finite sums or the closed formula in §3. A zero in the cover column is the identity supremum. Gains are nats per word.

| Input | max occurrence | iid OR | Inverse multiplicity | Inverse variance | Full whitening | Best single cover |
|---|---:|---:|---:|---:|---:|---:|
| Eight copies of one bit and one singleton, both .40 | .400000 | −.039187 | .006080 | .020659 | .040123 | .012081 |
| Late chain, eight live-marker copies, masses (.70,.075,.225) | .300000 | .180098 | .150648 | −.025437 | .071904 | .123799 |
| Old chain (0,1,3), masses (.64,.09,.27) | .360000 | .123385 | .111342 | .066904 | .062787 | .122281 |
| Old 3-by-2 rare-marker encoding, product illustration | .396210 | −.019121 | .084833 | .030809 | .066426 | .008099 |
| Zero/live \(q=.68446366804\) | .389108035 | .157997 | .148207 | .070326 | .071419 | .062198 |
| Zero/live \(q=.85\) | .389108035 | .099669 | .095530 | .062956 | .059495 | .120646 |
| Lift projected to its two retained sites | .380000 | .006419 | .040324 | .057156 | .058159 | .032842 |
| Full 100-word UC lift, 98 sites | .990000 | −3.193268 | −2.982344 | −.002093 | −.000023 | 0 |
| Uniform codes 129 / 143, three bits | .50 / .60 | −.130812 / −.236231 | −.081427 / −.136799 | −.001933 / −.033757 | −.025485 / −.033288 | 0 / 0 |
| Uniform codes 36352 / 57523, four bits | 1 / .75 | −.316377 / −.333618 | −.188791 / −.199385 | −.028216 / −.049430 | −.032320 / −.055421 | 0 / 0 |

For the zero/live rows, the **omission** mean is \(m=.61089196495\), the live probability is \(b=m/q\), and the masses on words \((0,1,3)\) are \((m,b-m,1-b)\). The gains use the full three-word laws. The original projected lift has masses \((41,21,21,17)/100\). Its 96 private sites each occur 99 times. Its archived unit-price exterior score of −.000206536213 belongs to the original signed protocol. Scoring only the two retained bits here would hide its entropy loss. Archived rows · Lift ledger

The logs also score the complete supports and retained projections at the Kmask, Xmask, Kunit and Xunit minima in the archived families.csv and all4.csv ledgers. The exhaustive four-bit minima occur at codes 32769, 33023 and 34959. The code also exercises the old tilted worst cases 13, 65 and 57523, and the leakage witness 235. On weighted 57523 all three fixed metrics at unit exposure give negative raw gains, whereas gating one cover gives **+.029471815**. For the old rare-marker construction we reran the exact 768 split-pair decodings and the 30,000-bit bulk bound, which gives iid tangent per bulk bit at most **−.006777581**. The miniature tag row is a geometry check. The statements about the enormous adverse assembly below use its exact factorization and parameter bounds. Both seeds, kernel slopes and all fixture rows · Finite feedback checks

## 3. A two-stage diagonal clock realizes the improving cover

**Theorem.** A finite observation-dependent diagonal Gaussian clock gives strict raw gain on a positive law on finite UC support if and only if some cover \(a\lessdot b\) has decreasing masses \(u=P(a)>v=P(b)\). The same condition characterizes positive tangent. A cover means there is no third supported word in \([a,b]\).

If the masses increase weakly under inclusion, every union contains its first arm. Hence \(-\log P(W)\le-\log P(X_1)\) pointwise. Equation (1) rules out either gain, for every coupling. If inclusion monotonicity fails, a saturated chain between two inverted words contains an inverted cover.

For that cover reveal the coordinates outside \(D=b\setminus a\). When they match \(a\), the entire fibre is exactly \(\{a,b\}\). In every other fibre reveal the remaining coordinates. On the selected fibre observe just one coordinate of \(D\) at scalar SNR \(s\). Set \(r=v/(u+v)\) and let \(V_r(s)\) be the MMSE of a Bernoulli(\(r\)) bit. Two posterior draws move unconditional mass
\[
 d=(u+v)V_r(s)\quad\hbox{from }a\hbox{ to }b .
\]
This spans \((0,uv/(u+v)]\). It follows either by conditioning on the observation or by the identity \(P(W_i=1)=p_i+E\operatorname{Var}(X_i\mid Y)\). The gain on this single cover is maximal at
\[
 d_* = \min\{(u-v)/2,uv/(u+v)\},\qquad
 \Delta H=d_*\log(u/v)-D(P+d_*(e_b-e_a)\|P)>0.                 \tag{2}
\]
Indeed the derivative at transfer \(d\) is \(\log[(u-d)/(v+d)]\). This is also a one-term signed balance with an exactly paid KL cost. No ordering or chain-rule forecast estimate enters it. If the score credits the single KL in (1), the positivity threshold is the same. Other unspecified signed bonuses do not have a common minimax definition.

**Finite exposure.** In stage one give each outside coordinate exposure \(S\) and decode it at the midpoint. In stage two use the decoded branch, with exposure \(S\) on all remaining sites in a rejected branch, and the stated exposure \(s\) on one site of an accepted branch. This is a bounded predictable diagonal control at a deterministic terminal time. Let the ideal label say “selected fibre” or name the full off-fibre word. The actual data admit a decoder for that label with error at most \(n\Phi(-\sqrt S/2)\). Revealing the true label in addition changes the two-replica output distribution by at most twice this error in total variation because two independent posterior labels disagree with probability at most twice the decoder error, and their completions can be shared when they agree. On the selected fibre, outside observations are independent of which of the two words is true. A mistaken branch there costs at most another \(n\Phi(-\sqrt S/2)\). Thus the actual union is within \(3n\Phi(-\sqrt S/2)\) of (2). For \(N\) support words and \(e\) equal to this bound capped at \(1-1/N\), the entropy error is at most \(h(e)+e\log(N-1)\). Finite \(S\) suffices for every strict inversion. For the two zero/live fixtures, \(S=64\) bounds the absolute gain error by .001950 nats. At target occurrence .41 the same two completions still have a decreasing bottom cover, since its conditional upper mass is \(1-q<1/2\) in both cases. All finite-feedback simulations use the likelihood of the actual chosen observations. [Implementation and results](checks.py) · Checks

**Sharp minimax.** Uniform laws give the upper bound \(C_{\rm UC}\). For the converse, take any increasing mass law \(P\) on a nontrivial UC support. In \(\mathcal F^k\) take the superlevel set
\[
 \sum_{j=1}^k\log P(x_j)\ge -kH(P)-k^{2/3}.
\]
It is UC. The ordinary two-sided log-likelihood typical set lies inside and contains at least \(\exp(kH(P)-o(k))\) words by Chebyshev's inequality and the typical per-word mass bound. A type \(q\) in the superlevel set has \(H(q)\le H(P)+k^{-1/3}-D(q\|P)\). There are polynomially many types. Under uniform counting on the superlevel set, empirical laws therefore concentrate at \(P\). Permutation symmetry makes each block-coordinate frequency converge to its corresponding \(p_i\). Consequently \(p_{\max}\ge C_{\rm UC}\) for every increasing mass law. Together with (2) this proves the claimed equality for both scores. **This transfers every established uniform bound above \(g\), but proving the feedback threshold exceeds .389105 would itself prove that uniform bound.** Peng's Theorem 9.1 gives the threshold equivalence for unrestricted couplings. The additional step here is realizing the improvement with finite diagonal Gaussian feedback. [Peng, §9](https://hexagonmath.org/pdf/2612.00255v1) · [Lane A, §7](../frankl_statmech_sl/README.md)

**Checks beyond the original fixtures.** For every nonsingleton support on three or four bits we enumerated all upper sets inside the support. In each of the 113 and 4,943 cases, respectively, there is a single physical coordinate occurring in at least half of *each* nonempty upper set of that support, verified by integer counts. Layering any increasing mass function into upper-set indicators gives the same half bound for it. Two-word twins attain one half. This proves the exact three- and four-bit feedback thresholds are **.5**. The dimensional restriction matters. [Integer check](checks.py) · Counts

## 4. Which clock normalizations work

For the controlled observation \(dY_s=\Lambda X\,ds+\sqrt\Lambda\,dB_s\) on a finite interval, write \(m=E[X\mid\mathcal F_s]\), \(\chi=\operatorname{Cov}(X\mid\mathcal F_s)\). The likelihood on the observed path is proportional to
\(P(x)\exp(\int x^T dY-\tfrac12\int x^T\Lambda x\,ds)\). Predictability permits state-dependent rates. Zero rates simply omit coordinates. In the innovation representation \(d\pi_x=\pi_x(x-m)^T\sqrt\Lambda\,dI\) and \(dm=\chi\sqrt\Lambda\,dI\). Itô's formula gives
\[
 H(P)-E H(\pi_T)=\tfrac12\int_0^T E\operatorname{Tr}(\Lambda\chi)\,ds,\qquad
 \frac{d}{ds}E\chi=-E[\chi\Lambda\chi].
\]
The infinite-time integral equals \(H(P)\) if the eventual observations identify the word. A controller that stops revealing a fibre leaves its residual entropy on the left. It may resume revealing after the union has been scored. The compensated log likelihood normalizer has innovation drift \(m^T\Lambda m/2\). In particular the occurrence of a two-replica union decreases at rate \(E[(\chi\Lambda\chi)_{ii}]\) at site \(i\). The entropy of the whole word also depends on its joint correlations.

For an iid union of a bit of occurrence \(p\), set \(w=2p-p^2\). At \(p=g\), \(w=1-p\) and reflection identifies the entire fresh Gaussian MMSE curves. Above \(g\) and below one half the output bit is farther from one half. Scalar MMSE is concave in the prior (infimum over estimators of affine risks) and symmetric under reflection, hence no larger at any SNR. At \(p=.40\) the zero-SNR output-minus-input variance is **−.0096** and its square difference is **−.00451584**. This kills a uniform pointwise positive trace or trace-of-squared-covariance comparison for the independent endpoint. Even exact knowledge of prior \(\chi\) does not determine joint entropy. Lane A's parity perturbation has identical means and covariance and entropies 2.005072002 and 1.996618527. Checks · Parity witness

**Equalization.** Twice the instantaneous information gain about bit \(i\), in expectation, is \(E[(\chi\Lambda\chi)_{ii}/\chi_{ii}]\), with a zero contribution at a deterministic bit. This follows by Itô on \(h(m_i)\). At the initial law, equal positive rates require \((\chi\circ\chi)\lambda=\operatorname{diag}\chi\) after rescaling. All the original fixtures passed the initial linear feasibility test. A subsequent rational counterexample has words \((0,5,6,7)\) with masses \((24,2,1,4)/31\). The unique rates are \((1013855/211496,1127253/211496,-41323/79311)\). Its largest frequency is only \(7/31\). Even randomized nonnegative initial speeds cannot solve this linear equation. Exact pathwise equality of conditional variances from time zero already fails for the unequal variances of the old three-word chains. Approximate equalization specifies a different policy. [Rational elimination](geometry.py) · Result

**Actual repeated blocks.** A Bernoulli bit repeated \(k\) times has effective SNR \(\sum_{i=1}^k t_i\). Giving each copy \(t/k\) exactly repairs the distortion. For homogeneous independent logical bits the best per-bit gain is \(h(\operatorname{clamp}(1/2,p,2p-p^2))-h(p)\). Its threshold is **.5**. At .389105 and .40 the exact half-output gains are .024801122 and .020135514, at total SNRs 3.873699 and 4.507939. On the whole Lane A assembly, a free deterministic diagonal clock can pin all other blocks, and pin only the target of one late chain. With the target zero there are precisely the bottom two words. With the target one the word is identified. For live mass .30 and live target rate .75 this yields (2) with \(u=.70,v=.075\). All pins can be approximated at finite SNR. Alternatively, in a rare-marker block pin the raw word and every other marker, ignore OR probes involving one rare marker, and leave that marker unobserved. This gains \(h(2\tau-\tau^2)-h(\tau)>0\), independently of the bulk dimension. Products preserve these statements. The scalar trap cannot be carried over to all deterministic diagonal clocks.

**Variance normalization.** A fixed rule \(t_i=t/[p_i(1-p_i)]\) still multiplies the effective speed by \(k\) for \(k\) copies. Lane A's separated-speed proof applies verbatim at the level of finite blocks. Every fixed nonconstant site has a fixed positive rate, iid is still the zero-time limit, and a block repeated \(k\) times has decoding error \(O(e^{-kt\min_i\lambda_i/8})\). The late chain's target instead sees \(t\lambda_{\rm target}\). Increasing the marker multiplicity makes its decoding error decay faster. The low/middle/high time assembly in Lane A §5.3 now uses these rescaled constants. The same substitution in its §7 proves the slope result for the corresponding weighted Hamming acceptance. Time zero supplies the sharp lower bound \(g\). [Lane A proof](../frankl_statmech_sl/README.md)

**Exact deduplication also has sharp threshold \(g\).** Start with the finite adverse physical law from Lane A for any cap \(c>g\), with slack in the cap, all bulk repetitions at least two and all live-marker repetitions at least two. Mix in weight \(\epsilon\) of the uniform law on the *entire physical cube*. Now every physical coordinate is distinct and inverse multiplicity is one everywhere. For small \(\epsilon\) the strict cap persists. Here is why optimizing the exposure, even after seeing \(\epsilon\), cannot rescue the two-replica tangent.

* On each compact time interval the new tangent converges uniformly to the old one. The old support is UC. A union outside it requires at least one new arm, an event of probability at most \(2\epsilon\), costing \(O(\epsilon|\log\epsilon|)\). On old words the surprises converge uniformly. Revealing the mixture component changes the replica law by \(O(\epsilon)\) uniformly in the channel, by the same posterior-label coupling as in §3. The old tangent is strictly negative, including at zero.
* At late times write \(M_{ab}=E[\pi_a\pi_b]\). Each unordered pair contributes \(M_{ab}\log(P_aP_b/P_{a\vee b}^2)\) to the tangent. At squared distance \(D>0\) its overlap is at most \(C\sqrt{P_aP_b}\,e^{-tD/8}/\sqrt{tD}\). To see this, bound the mixture denominator below by the two weighted Gaussian densities. In the separating direction the resulting integrand is their geometric mean divided by \(2\cosh((\log(P_a/P_b)+\sqrt{tD}\,z)/2)\) under midpoint noise \(z\). The integral of the shifted hyperbolic secant gives the bound.
* The only old distance-one pairs differ in a live target and have strictly negative coefficient. One such pair contributes at most \(-k e^{-t/8}/\sqrt t\) uniformly for small \(\epsilon\). Integrate its overlap in a midpoint slab of width \(1/\sqrt t\) along the difference and unit width in every transverse direction. The two old masses stay bounded below. Every other cube vertex has strictly larger midpoint distance, so its likelihood ratio there tends uniformly to zero. Positive old-old terms have distance at least two and bounded coefficient. Terms incident with new words have total positive contribution \(O(\sqrt\epsilon|\log\epsilon|e^{-t/8}/\sqrt t)\) for this fixed, finite cube. Choose the late cutoff first and then \(\epsilon\) small. This covers all times.
* For symmetric prior-partner Hamming acceptance replace the overlap by \(P_aP_b e^{-tD}\). The same argument is immediate with a leading \(e^{-t}\) term. In both experiments time zero again gives the converse. On the miniature chain with a doubled marker the old physical distance-one Gaussian coefficient is −.142714. At contamination \(10^{-6}\) it is −.136332 and all columns are distinct. Tail check

## 5. Why full covariance whitening still stops at the golden ratio

**Fixed-whitening obstruction.** Let \(U(x)=\Sigma^{+1/2}(x-E X)\), where the exponent denotes the square root of the Moore–Penrose inverse. Optimize a single \(t\ge0\) in \(Y=\sqrt t\,U(X)+Z\). The sharp two-replica threshold for both raw gain and (1) is \(g\). The symmetric coagulation kernel accepting an iid partner with probability \(e^{-t\|U(a)-U(b)\|^2}\) has the same sharp positive-slope threshold. In fact a single finite positive-definite law under any prescribed cap above \(g\) defeats both at every finite exposure. This also excludes random mixtures of their union outputs. Rejection in the kernel returns the first arm.

**Why the old example needs changing.** Whitened distances are invariant under injective linear recodings on the affine support, including exact repetitions. On an affinely independent three-word support the squared distance between atoms of masses \(u,v\) is \(1/u+1/v\) (the centered atom indicators span the centered functions). On the old (.70,.075,.225) chain the closest pair is bottom/top at squared distance **5.873016**. Its union transfers mass in the entropy-increasing direction. On the independently tagged bulk the whitened feature calculation below gives the lower distance bound
\[
 \min\{4(1+M\tau/(1-\tau)),\,1/[\tau(1-\tau)]\}.
\]
Here a flipped binary coordinate has untagged squared Mahalanobis distance at least \(1/\operatorname{Var}X_i\ge4\), by Cauchy–Schwarz. For the actual Lane A parameters at caps .389105 and .40 this bound is **23.36065** and **21.54882**. The old complete product therefore has positive gain at sufficiently late whitened times at those caps, taking the allowed late chain above. Indeed overlaps for farther pairs decay faster (§4). A closest pair has a positive midpoint lower bound, and every closest pair flips bottom to top in one chain. The KL cost is quadratic in the output perturbation on a fixed full support. The same closest-pair comparison gives positive late coagulation slope. Distances and input parameters · [Old construction](../frankl_statmech_sl/README.md)

### 5.1 A speed multiplier that survives whitening

Take any full-dimensional finite binary bulk word with law \(P\). Write its whitened centered word as \(u\), so \(Eu=0\) and \(Euu^T=I\). Make \(L\) independent raw copies share one vector \(z\) of \(M\) independent Bernoulli(\(\tau\)) markers. Encode the markers, every raw copy, and every OR of one of its bits with one marker. This injective map commutes with union. If the largest raw occurrence is \(b'\), every encoded frequency is at most \(b'+\tau\). The markers cost entropy only once. Let \(s=(z-\tau)/\sqrt{\tau(1-\tau)}\).

Up to an isometry and translation the exactly whitened observation signals are
\[
    s,\qquad (u_j,\ u_j\otimes s)_{j=1}^L.                       \tag{3}
\]
Indeed \(x_i\lor z_\ell=x_i+z_\ell-x_i z_\ell\). The displayed centered functions span the physical coordinates modulo constants. Their covariance is the identity, including across copies, by independence and centering. Thus the physical covariance is nonsingular here. Conditional on revealing the shared label \(z\), the Gaussian channel factorizes into \(L\) copies of the bulk channel at effective time \(t k(z)\), where
\[
 k(z)=1+\|s\|^2,\qquad k_- =1+M\tau/(1-\tau)\le k(z)\le
 k_+=1+M(1-\tau)/\tau .
\]
This follows by projecting the independent noises in (3) onto the signal subspace. In the exponential kernel two equal labels give exactly the same multiplier of squared raw distance. At fixed \(0<\tau<1/2\), both bounds grow linearly in \(M\). This recovers arbitrarily separated effective speeds without adding any identical physical columns.

### 5.2 Input blocks and estimates

Fix \(g<c<1/2\), taking a slightly smaller cap if needed. Choose \(g<b<c\) and \(1-b<v<2b-b^2\). Use the old bulk law on the whole \(d\)-cube,
\[
 P=(1-\epsilon)\operatorname{Ber}(b)^{\otimes d}+
            \epsilon\operatorname{Unif}\{x:|x|\ge dv\}.
\]
For small \(\epsilon\) and large finite \(d\), \(p_{\max}\le b+\epsilon<c\) and its iid OR tangent is strictly negative. In detail, \(H(P)\ge(1-\epsilon)d h(b)\), the surprise in the layer is at most \(dh(v)+\log(1/\epsilon)\), and the probability that an independent union misses it is at most \(e^{-2d(2b-b^2-v)^2}\). Outside, surprise is \(O(d)\). Since \(h(v)<h(b)\), these choices give strict slack. Reserve room under \(c\) for the markers.

The second block is the old live chain \(B\sim\operatorname{Ber}(.30), T=B S_0\), with independent \(S_0\sim\operatorname{Ber}(.75)\). Tag only \(B\) in each of its \(L\) copies. Write \(b_0=.30, r=.75, a_0=b_0r(1-r)\). Its whitened features per copy are
\[
 u=(B-b_0)/\sqrt{b_0(1-b_0)},\quad v_0=(T-rB)/\sqrt{a_0},\quad u\otimes s,
\]
in addition to the single shared \(s\). Orthogonality follows from \(E[v_0\mid B]=0\). At a known label the marker sees time \(t k(z)\) and the residual has unit time scale. The squared distance for a live target flip is \(D_g=1/a_0=17.777\ldots\). A marker change costs at least \(k_-/[b_0(1-b_0)]\). Choose \(\tau\) small enough to respect both occurrence caps and ensure \(D_z=1/[\tau(1-\tau)]>D_g\).

The following bounds are per raw copy. For the kernel divide its slope by the strictly positive mean acceptance. Its score is then the expected log mass ratio under the accepted pair law. That law factors across independent blocks. For Gaussians use (1), which adds across product blocks. Within a block input surprise is the sum of the \(L\) raw surprises and the shared marker surprise.

1. **Low bulk time.** There are fixed \(a,\delta>0\) such that the raw bulk score is \(\le-\delta\) if \(t k_+\le a\), even with the label hidden. For the Gaussian, each copy has mutual information with the entire observation bounded by that with the label also disclosed. The latter is at most \(t k_+\dim(u)/2\). Pinsker bounds the mean total variation of its posterior from its prior. Two conditionally independent posterior draws then approach an iid pair uniformly. The raw surprise is bounded. In the kernel, conditional on either pair of labels, a raw pair has product weights reweighted by its own Gaussian distance factor. The squared feature difference is at most \(4\max\|u\|^2 k_+\), so its normalized pair law approaches iid uniformly under the same small-time condition. The stricter negative iid tangent absorbs both errors.
2. **High bulk time with the label disclosed/equal.** For some positive constants \(C,d_B\) depending only on the fixed bulk, the absolute Gaussian tangent is at most \(C e^{-d_B k_-t/8}\). Here \(d_B\) is the minimum squared distance in the untagged whitened signal. Nearest-word decoding and a union bound over the finite support give this estimate. Two posterior draws differ only if at least one differs from that decoder. For an equal-label accepted pair the bound is \(C e^{-d_B k_-t}\), since diagonal acceptance is at least \(\sum_xP(x)^2\). At all times absolute scores are bounded by a fixed raw surprise range \(K_B\).
3. **A strictly negative late chain.** With both \(z,B\) disclosed, the Gaussian raw score is \(-b_0\log(r/(1-r))V_r(t/a_0)\). In absolute value it is at least \(c_g f_G(t)\), with \(f_G(t)=(1+t)^{-1/2}e^{-D_gt/8}\). The binary midpoint slab of §4 proves this for large \(t\), and continuity gives it on compact intervals. Keeping \(z\) known and hiding \(B\) changes the score by at most \(C_g e^{-k_-t/[8b_0(1-b_0)]}\), by decoding \(B\) from its known-label marker channel. For an accepted pair with equal labels the desired negative term before normalization is exactly \(-b_0^2r(1-r)\log(r/(1-r))e^{-D_gt}\) from the upward live flip. All positive transitions change \(B\). Their total is \(O(e^{-k_-t/[b_0(1-b_0)]})\), and the normalization lies between \(\sum P_{BT}^2\) and one. Use \(f_K(t)=e^{-D_gt}\). Thus for any prescribed \(t_0>0\), increasing the chain's tag count makes the raw score \(\le-c'_g f(t)\) on all \(t\ge t_0\) in each experiment, with constants independent of \(t_0\). At all times its absolute value is bounded by a fixed \(K_G\).

### 5.3 Removing the auxiliary disclosure

A pair can use different labels. The output also includes their union, whose surprise contributes to the score.

* For the Gaussian the effect on a bounded raw score of disclosing the label is bounded by a constant times the label decoding error, by posterior coupling. At fixed \(t_0>0\) the label can be decoded with error tending to zero as \(L\to\infty\). In (3) multiply the noisy first component of \(u_j\) by its corresponding noisy interaction with marker \(\ell\). The conditional expectation is \(t_0s_\ell\). The \(L\) products are conditionally iid with finite variance. The same decoder argument uses the standardized \(B\) in the chain block. Gaussian degradation makes the optimal error no larger at any \(t\ge t_0\). Independently, rounding the direct marker observations gives error \(\le M e^{-D_zt/8}\) for every \(L\). The absolute marker tangent per raw copy is at most its surprise range divided by \(L\). In the tail multiply this bound by twice the decoder error, since the marker score vanishes when the replica labels agree.
* For the kernel let \(J_{zw}(t)=E e^{-t\|U_z(X)-U_w(X')\|^2}\), using the per-copy features of (3) or of the chain. The label-pair weights are proportional to \(P_zP_w e^{-t\|s_z-s_w\|^2}J_{zw}(t)^L\). For \(z\ne w,t>0\),
  \[
       J_{zw}<\sqrt{J_{zz}J_{ww}} .
  \]
  Indeed the Gaussian kernel is strictly positive definite on finitely many distinct points, as follows by integrating the squared trigonometric polynomial against its everywhere-positive Gaussian Fourier transform. Its kernel means for two distinct finite probability laws cannot be proportional because linear independence of the point kernels and total mass one would make the laws identical. Here the laws differ because the cross moment of a standardized feature with its interaction is \(s_\ell\). Cauchy–Schwarz proves the claim. The finite maximum of these ratios over any compact \([t_0,T]\) is strictly below one. Comparing each off-diagonal weight with the geometric mean of its diagonal weights bounds mismatch by a constant times that maximum to power \(L\). The same comparison without strictness bounds mismatch by \(C_M e^{-D_z t}\) in the tail. Given equal labels the per-copy law factors with the stated distance multiplier. A mismatched label costs at most the bounded raw score range, plus its marker surprise range divided by \(L\).

These arguments do not assume the labels are supplied to the actual controller. The computational check reconstructs the physical covariance of two interacting copies and checks its entire distance matrix against (3), then independently sums the accepted pairs. [Finite tensor and kernel checks](geometry.py) · Results

### 5.4 Order of choices and all-time sign

Take a product of \(N\) tagged bulk blocks and \(J\) tagged chain blocks, each containing \(L\) raw copies with its own shared label. Divide total scores by \(L\). For the accepted kernel the positive product normalization has already been divided out. The order below avoids a time cutoff that depends circularly on the number of copies.

* Select \(J\) so the chains' negative known-label contribution on \([t_0,1]\) pays \(K_B+3\), using \(c'_g\min_{[0,1]}f\) from estimate 3 for each experiment. Select \(N\) so \(N\delta>J K_G+3\). Choose a high effective-time endpoint \(A\) giving absolute known-label bulk score below \(1/N\).
* Choose increasing bulk tag counts. Make the first sufficiently large that for **every** \(t\ge1\) the sum of the high bulk bounds in estimate 2 is less than \(J c'_g f(t)/4\) for each experiment. This is possible by increasing the exponential rates. Separate successive counts so \(A/k_{-,j+1}<a/k_{+,j}\). At any time at most one bulk block can then be between its low and high bounds. Put \(t_0=a/k_{+,N}<1\). Now increase the chain tag counts to enforce estimate 3 for \(t\ge t_0\).
* For \(0\le t\le t_0\) every bulk has negative score even without disclosure. All chain scores are bounded by \(K_G\). The total marker surprise ranges are fixed after the counts are chosen. Divide by \(L\) to absorb them.
* For \(t_0\le t\le1\), at most one bulk costs \(K_B\), all high bulks together cost at most one, and the chains pay both with strict slack for the known/equal-label estimates. For \(t\ge1\) the same estimates leave slack at least \(3J c'_g f(t)/4\). First choose \(T\ge1\) large enough that the direct-marker and unequal-label tail errors in §5.3, summed over these fixed blocks, are less than half this slack for all \(t\ge T\), even using \(L\ge1\) in their prefactors. This works because \(D_z>D_g\). Finally increase \(L\) to absorb the marker ranges on \([0,T]\) and the compact decoding/mismatch errors on \([t_0,T]\). The minimum slack there is strictly positive.

Every choice is finite. The product support stays UC, all coordinate frequencies stay below \(c\), and its tangent or slope is strictly negative at every finite \(t\). For the Gaussian, (1) gives the required raw upper bound. At time zero the sharp independent-union entropy inequality gives a positive gain below \(g\). It gives positive tangent and coagulation slope there as well. This proves sharpness. The large-dimensional part is an existence proof with explicit parameter ordering. The scripts verify the component identities and finite examples rather than enumerating its product space.

## 6. Vector activities, susceptibility and the Legendre sign

Let \(Z(h)=\sum_{a\in\mathcal F}e^{h\cdot a}\), \(\Psi=\log Z\), and \(P_h(a)=e^{h\cdot a}/Z(h)\). For \(h\ge0\) every inclusion increases or preserves atom mass. If \(W\) is supported on \(\mathcal F\) and contains an arm \(X\sim P_h\), the exact balance is
\[
 H(W)-H(P_h)=-D(P_W\|P_h)-h\cdot(EW-E X)\le0.                \tag{4}
\]
This applies to **both** arms of any coupling of \(P_{h_1},P_{h_2}\), separately, even when the fields are distinct. It also bounds the entropy of the maximum-entropy law with the union mean: that law has the same field-work term and its own nonnegative KL. At \(h=0\) the whole entropy loss is exactly the KL to uniform. The supremum zero is sharp, for example in the identical-arm coupling, or as both independent tilts concentrate on the top. At positive tilt the work term can be used in a *weighted* frequency contradiction if one has an independent upper bound on the loss. Alderliefste uses precisely such a comparison.

**Paths.** Along any differentiable path, \(d\Psi=m\cdot dh\) and \(dm=\chi\,dh\). Although \(\chi\succeq0\), its entries need not be positive. On old code 36352, words \(9,10,11,15\), \(\chi_{12}=-1/16\) for the two low bits at zero. On old code 129, \(\{0,7\}\), the same entry is \(+1/4\). Thus increasing one field can decrease another coordinate's frequency. On \(\{0,1^k\}\) the nonzero susceptibility eigenvalue at zero is \(k/4\), and a common per-site tilt \(t\) gives frequency \(\operatorname{logistic}(kt)\). This prevents a dimension-free continuation bound proportional to the maximum per-site field. Along a ray with every active field tending to infinity the finite Gibbs law concentrates on the top. This endpoint alone gives no lower bound on the starting frequencies. For general UC supports, inserting \(h_i=\log[p_i/(1-p_i)]\) neither inverts the coupled gradient map nor respects the nonnegative cone at a rare coordinate.

There is an exact answer when the *total* positive field is constrained. At \(\|h\|_1\le T\) the likelihood multiplier belongs to \([1,e^T]\), hence the tilted odds of any bit are at most \(e^T\) times its original odds. Tilting a most frequent bit alone attains equality. Thus the optimized maximum frequency is exactly \(\operatorname{logistic}(\operatorname{logit}p_{\max}+T)\), with deterministic bits handled by continuity. For initial .389105 and .40, the least total field needed to reach half is **.451075865** and **.405465108**. Optimizing this path recovers the starting marginal and supplies no improved uniform bound. Numerical quadrature of a curved path and the sharp budget identity were also checked on every gate fixture. Field checks

**Partition convolution.** The diagonal terms of the product give \(Z(h_1+h_2)\le Z(h_1)Z(h_2)\) on *any* finite support. After centering by \(Z(0)\), the sign of
\(\Psi(h_1+h_2)+\Psi(0)-\Psi(h_1)-\Psi(h_2)\) can be either sign, even for nonnegative fields on disjoint coordinates. For single-coordinate tilts \(s,t\) the sign is the sign of \((e^s-1)(e^t-1)\chi_{ij}(0)\), so the two archive examples above suffice. For independent Gibbs arms there is an exact formula on the UC support:
\[
 R(c)=\sum_{a\vee b=c}e^{-h_1\cdot(c-a)-h_2\cdot(c-b)},\quad
 Q(c)=\frac{e^{(h_1+h_2)\cdot c}R(c)}{Z(h_1)Z(h_2)},\quad
 E e^{k\cdot W}=\frac{\sum_c e^{(h_1+h_2+k)\cdot c}R(c)}{Z(h_1)Z(h_2)} .
\]
The receiving factor depends on the word, already through its number of ordered decompositions at zero field. Treating the union as Gibbs at the sum field discards this factor. The code reconstructs the union law from the factor on the full lift as well as the small fixtures. [Convolution checks](fields.py)

**Arbitrary base-law version.** If the inputs are independent nonnegative retilts of the same arbitrary \(P\) and gain is measured against \(H(P)\), the sharp threshold is \(g\). At zero field use the independent theorem. Arbitrarily small unequal fields work whenever the zero-field gain is strict. For the reversed direction take a single Bernoulli bit with \(g<p<1/2\), or any number of its exact twins. Both input occurrences are at least \(p\). Their independent OR occurs with probability at least \(2p-p^2>1-p\). Its entropy is strictly below \(h(p)\), for every pair of nonnegative fields, even after mixing. On this one-dimensional support the mean determines the full law, so replacing its entropy by the Legendre maximum cannot fix the example. On nonuniform fixtures in the logs, “distinct tilt vs base” refers to this experiment. Formula (4) uses counting-measure Gibbs inputs.

**Legendre dual.** For the unrestricted conjugate on the mean polytope,
\[
 \Psi^*(m)=-\max_{R:E_R X=m}H(R),\qquad
 \boxed{\Psi^*(E_Q X)\le-H(Q)}.                              \tag{5}
\]
The direction proposed in the question is reversed. Gibbs variational duality gives (5) on the relative interior. Limits on faces or the entropy maximization give the boundary formula. In particular \(\Psi^*(E_{P_0}X)=-\log|\mathcal F|\). Limiting the supremum to nonnegative fields can only decrease the conjugate. In this case the primal maximizes entropy over means coordinatewise at least the requested mean. For positive \(Q\) write \(R\) for its mean-matching Gibbs law. The strict gap in (5) is \(H(R)-H(Q)=D(Q\|R)\). Old code **235** gives an exact strict counterexample. Its iid union counts on \((0,1,3,5,6,7)\) are \((1,3,5,5,3,19)\) out of 36. A Gibbs law requires \(Q(0)Q(7)=Q(1)Q(6)\) since the two incidence sums agree. Here \(19\ne9\). The gap is **.020476679** nats.

**Exhaustive census.** We enumerated the nonempty UC subfamilies of both labeled cubes, including singleton families and unused coordinates. For the distinct-field test we took .4 on even-index sites in the first arm and .7 on odd-index sites in the second (indexing from zero). At each iid and distinct-tilt union mean we fitted the unrestricted Gibbs law in the identifiable affine span. Counts of numerically strict gaps use \(10^{-9}\). Maximal moment error was \(6.86\times10^{-12}\). Maximal residual of the two instances of (4) was \(2.89\times10^{-15}\).

| Uniform-support census | 3 bits | 4 bits |
|---|---:|---:|
| All / nonsingleton | 121 / 113 | 4,959 / 4,943 |
| Smallest maximum occurrence on nonsingletons | .5 | .5 |
| Negative off-diagonal covariance somewhere | 41 | 3,703 |
| Most negative off-diagonal entry | −.125 | −.16 |
| Most negative iid raw gain | −.697727 | −.947961 |
| Most negative distinct-tilt gain vs original uniform | −.779815 | −1.053617 |
| Strict iid dual gaps / maximum gap | 26 / .034037304 | 3,723 / .093597399 |
| Strict distinct-tilt dual gaps / maximum gap | 26 / .017728807 | 3,775 / .050989107 |

The full lift has iid dual gap .003436320. Its projection gives .003675584. The two zero/live completions have gap zero because their three incidence words are affinely independent. Finite-family gaps, even exact ones, do not imply that any uniform fixture meets the .40 cap. Census and extremizer codes

## 7. Coagulation and equilibrium

For an upward generator with rate \(\lambda(a,b)\) from \(a\) to \(a\vee b\), conservation of mass gives
\[
 \dot H=\sum_{a,b}P_a\lambda(a,b)\log(P_a/P_{a\vee b}).
\]
This uses only the instantaneous rates and allows dependence on the current law. In our susceptibility kernel \(\lambda(a,b)=P_b e^{-t\|U_a-U_b\|^2}\). Rejection is a self-loop. Symmetry preserves the other arm marginal before the union. At unit inverse temperature its slopes on the two zero/live completions are **+.00074601** and **+.00074320**. On old weighted code 57523 it gives **−.00008776**. Its optimized homogeneous threshold is .5 because the sign on a single product bit is the sign of \(\log((1-p)/p)\). The optimized arbitrary-law threshold is \(g\) by §5. The inverse-variance and inverse-multiplicity distance kernels have the same threshold by §4. Entrywise off-diagonal covariances can be negative, so using \(\chi_{ij}\) itself as a transition rate would fail even on the uniform archive.

If the kernel may select a state pair, accept only the two orientations of an inverted cover. The slope is \(P_aP_b\log(P_a/P_b)>0\). Multiplying by any strictly positive susceptibility-dependent acceptance on that pair preserves its sign. Increasing laws block every upward kernel. Thus free state selection has the same sharp threshold \(C_{\rm UC}\) as B1 feedback. This last construction uses the atom masses and the support. The fixed susceptibility metric uses second moments alone.

For **every** differentiable conservative upward dynamics a uniform initial state has \(H'(0)=0\). For a twice differentiable law \(H''(0)=-\sum_a\dot P_a^2/P_a\) there. Expected cardinality increases strictly whenever a proper upward jump has positive flow. Hence an upward-only full-support equilibrium has no such flow. In particular equilibrium entropy dissipation supplies no positive uniform-frequency certificate. Other row normalizations and controllers that change the metric throughout a trajectory define different processes. The full-Mahalanobis obstruction above is for the explicitly symmetric acceptance kernel.

## 8. Prior work and scope

Primary sources checked 11 December 2026. The frequency bounds mentioned here are attributed to the cited authors. Their full certificates were outside this experiment.

| Primary source | Relation to the result |
|---|---|
| Gilmer and Chase–Lovett | Independent-union entropy supplies the lower bound at \(g\). Chase–Lovett give sharpness for approximate closure. Their approximate-family theorem alone does not control a posterior coupling. [Gilmer](https://arxiv.org/abs/2211.09055) · [Chase–Lovett](https://arxiv.org/abs/2211.11689) |
| Sawin, Yu and Liu | Coupling can improve on \(g\). Liu explicitly uses conditional iid replicas with an auxiliary variable. Here the auxiliary must arise from a specified diagonal Gaussian observation. Yu's coupling bound already exceeds \(g\). [Sawin](https://arxiv.org/abs/2211.11504) · [Yu](https://www.mdpi.com/1099-4300/25/5/767) · [Liu](https://arxiv.org/abs/2306.08824) |
| Peng and Yang–Zhang | Peng §9 gives the unrestricted coupling equivalence at every threshold up to half, including the monotone-weight reduction. Yang–Zhang report a uniform bound strictly above .38880 using a signed identity for three experiments. Through §3 their family theorem gives a feedback lower bound at .38880 if taken as proved. The archive's .389105 ceiling concerns their pointwise game. [Peng](https://hexagonmath.org/pdf/2612.00255v1) · [Yang–Zhang](https://hexagonmath.org/2612.01098v1) |
| Zargar and Gendler | Zargar's complemented weighted result includes activities \(k_i/m_i\) with integers \(k_i\ge5\), \(1\le m_i\le\sqrt{k_i}\). Gendler proves a weighted analogue of the density-at-least-half result and weighted logarithmic frequency bounds. Neither states a transfer of a positive-tilt half bound to zero for all families. [Zargar, Thm. 1.3](https://arxiv.org/pdf/2305.19338) · [Gendler, §§2–3](https://arxiv.org/pdf/2504.13347) |
| Alderliefste, Hexagon 2612.00261v1 | The paper explicitly treats multivariate activities and the partition polynomial. It reports a coordinate above .50002 when every log activity is at least .46322, and above .50014 at .46370. It also studies polynomial zeros. Those are coordinatewise lower bounds on the field, unlike the total-field budget in §6. The record labels the work AI-generated and human-unchecked. [Primary PDF, Thm. 1.1](https://hexagonmath.org/pdf/2612.00261v1) |
| Gaussian and localization literature | Guo–Shamai–Verdú give Gaussian I-MMSE. El Alaoui and Montanari give an information-theoretic view of stochastic localization. Chen–Eldan develop localization schemes. Bauerschmidt–Bodineau–Dagallier relate stochastic dynamics to the Polchinski equation. These works supply the inference identities used in §4. [I-MMSE](https://arxiv.org/abs/cs/0412108) · [El Alaoui–Montanari](https://arxiv.org/abs/2109.00709) · [Chen–Eldan](https://arxiv.org/abs/2203.04163) · [Polchinski survey](https://arxiv.org/abs/2307.07619) |

The specific contributions here are the finite Gaussian implementation of an inverted cover, the small-cube monotone checks, and the exact-twin contamination and shared-marker obstructions for the stated fixed metrics. The mathematical arguments are given above. No claim of bibliographic priority or formal verification is made. The numerical value of \(C_{\rm UC}\), the intermediate unrestricted *static diagonal* game, and a stronger uniform signed frequency certificate remain unresolved here. In particular there is no numerical minimax claim for every possible covariance differential inequality or every choice of signed term.

## Reproduction

Run in this directory with Python 3. The scripts read Lane A and the hybrid archive without modifying them. No local model service is involved.

~~~sh
py=python3
"$py" -Bu probe.py gate > gate.log
"$py" -Bu probe.py census > census.log
"$py" -Bu checks.py > checks.log
"$py" -Bu geometry.py > geometry.log
"$py" -Bu fields.py > fields.log
~~~

[Gate and census code](probe.py) · [Finite feedback and integer certificates](checks.py) · [Whitening and rational speed checks](geometry.py) · [Vector field checks](fields.py)
