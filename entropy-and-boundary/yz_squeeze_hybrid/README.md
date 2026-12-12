# Recordwise tests for coupled returns

A [subsequent two-cut calculation](../coupled-record-audit/README.md) explains the scope of the 0.389105 pointwise exclusion and distinguishes it from the frequency-budget crossing.

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

All logarithms are natural. Write $p$ for the proposed maximum occurrence frequency, $s=1-p$, and $m$ for the tested site's omission mean. The strongest exclusion below applies to a proof that needs a uniformly positive net at **every public record with an eligible focal site**. It permits other sites to have large frequencies. The original contradiction hypothesis constrains every site in the same uniform family. That distinction is essential to both the receiving and exterior results. [Paper, v1](https://hexagonmath.org/2612.01098v1) · [Original identities and audit status](../../pair-and-boundary/yang-zhang/README.md) · [Prior ceiling probe](../yz_ceiling_probe/README.md)

| Question | Result | Scope |
|---|---|---|
| Can exact receiving save the original pointwise game at .391? | **No. Its upper bound drops from .41060 to .389105.** A simpler construction already gives .39115. | Limiting legal joint laws, directed exclusion for all cuts and integer arity mixtures. No claim of a matching lower bound. |
| Do the old parity blocks themselves have small receivers? | At the two old active rates the best long-block $P_4$ is **.08766865 and .28944782**. | A changed exterior receipt and auxiliary prefix bits give **infimum zero** for $R+P_4$ at the same adverse count split. |
| Is the .500 homogeneous gain robust? | **No for the proposed zero-budget witnesses.** Revealing an unordered pair can make the hybrid return one original member. The strict local gain then has infimum at most zero even at constant input forecast. | At positive cut density. At zero cut the experiment is the ordinary return. |
| Does cut-first ordering remove the signed loss? | Maximum at $j=3,\theta=.53$ is **.00607720** fixed, **.00215526** conditional on the cut-first permutation, **.00711095** when the mask is public too. | Complete finite probability sums. The copied-site loss is exactly zero with public mask. |
| Does some receipt budget guarantee the hybrid exterior? | **No finite universal $B$** under sitewise eligibility. A 256-member family has one actual survivor, negative exterior, zero orientation cost, and a **negative** coefficient of $B$. | Its exterior sites violate the proposed frequency bound. A separate example has an orientation deficit with empty exterior. |
| Can deletion pass .395 and .400? | **Yes for nonemptiness.** Sharp first-tier cutoff suprema are **.25494201724** and **.19992706066**. The feature tier $\psi \ge .158$ is safe throughout $m\ge .600$. | The product-entropy comparison is proved. Changed survivors and exterior payments still enter the main proof. |
| Is there an exact threshold for optimized hybrid + base + common + ordinary returns? | **Unresolved.** The zero-budget obstruction, the conditional-mask and hidden-mask games, and the exterior counterexamples answer different questions. | Numerical mixed games below have positive restricted margins at .400. No joint local-and-exterior certificate at .391, .395 or .400. |

## 1. The pointwise game with actual receivers

Let $a_j=2^{-j}, A_j=h(a_j)/\log 2,\gamma =2s-1,\nu_j=2sa_j/\gamma -1$, $B=T+\sum  w_j\nu_j$, $L=\gamma  T$. Require $B,T,w_j\ge 0,\sum  w_j=1$. The necessary local test is the net $C_0-\theta\epsilon-(1-\theta)d+(1-\theta)P_i^{\rm pair}>0$, with a strictly positive constant reserve. The two debit transfers cancel. Below a row has net $B b_0+L c_0+\sum  w_j f_j$. We keep the receiving and common divergence increments of (5.1) and (6.2) in calculating these rows.

### What a shared forecast actually costs

Write $D=K_{<i}$, $Y=U_{j,i}$, $V'=U_{j,<i}$. For a fixed joint experiment and receiving forecast $f$,
$$
 P_j=I(Y;D\mid  V')+I(K_i;V'\mid  D,Y)
       +E\,d_B\big(P(Y=0\mid  V')\Vert  f(V')\big).
$$
The analogous decomposition for the base has intrinsic cost $I(G_i;D\mid  G_{<i})$. Both follow by subtracting conditional entropies. More generally, index receiver channels by $c$, with weights $\lambda _c$, prefix law $p_c(v)$ and bit posterior $b_c(v)$. The optimal common forecast on a free prefix is $\bar b(v)=\sum _c\lambda _cp_c(v)b_c(v)/\sum _c\lambda _cp_c(v)$. Its excess over individually calibrated receivers is $\sum _{c,v}\lambda _cp_c(v)d_B(b_c(v)\Vert \bar b(v))$, at least $2\sum _{c,v}\lambda _cp_c(v)(b_c(v)-\bar b(v))^2$. On input-supported prefixes the input conditional probability fixes $f$. These formulas quantify the tradeoff for any specified finite joint law. Disjoint typical prefix sets can make the last penalty arbitrarily small even though the same function is used everywhere.

### The original syndrome, without the new receipt

Use $k$ long binary parity blocks. An input syndrome $S$ has mass $b=m/q$ at zero and uniform residual mass on the $2^k-1$ nonzero labels. The site's forecast is $q\,1_{S=0}$. Within each prescribed parity class the bits are uniform. Encode each bit and its complement in retained coordinates. The ternary counts disclose $D_s=S_1\oplus  S_2$. So does the base union of the two encodings. Except on unsplit blocks, at fixed counts the posterior of the first syndrome is proportional to $\pi _z\pi _{z\oplus  D_s}$. In the long-block, then large-$k$ limit, $D_s=0$ marks two live arms, of mass $v=b^2$. The two count cells have
$$
 (\hat  p,\hat  t)=(q^2,2q(1-q)),\qquad   (0,t),\quad  t=2mq/(m+q).
$$
Here $\hat  p,\hat  t$ are the conditional probabilities of zero and one target presence counts. The second cell genuinely merges mixed and two-dead pairs.

**What the return prefix reveals.** At a split raw coordinate, the $j$ resampled orientations under the uniform reference are $j$ independent fair bits. The two output rails reveal “all zero”, “all one”, or “mixed”. Conditional on “mixed”, every nonconstant vector is equally likely. For $j\ge 3$ these vectors affinely span $\mathbb{F}_2^j$, so every nontrivial parity character has conditional mean of magnitude strictly less than one. Conditional parity biases multiply across independent coordinates. A long block with linearly many mixed outputs therefore hides every sampled syndrome, even given the original count prefix. Without the original counts it hides the original xor as well: a singleton output can come from equal original bits or from a split with all selected orientations equal. Formally, augment the one-position character by the original xor bit. At equal original bits its value is fixed by the singleton, and at split bits all the same singleton choices have positive probability. A character constant on each observed fibre must have zero original-xor coefficient and, for $j\ge 3$, zero coefficients on the returned bits. For $j=2$ exactly the xor of the *two returned* bits survives, both with and without the counts. Its block vector is $E_s=S^{(1)}\oplus  S^{(2)}$.

One can first condition on the finite list of syndrome and target labels. Under an unbiased reference each positive-probability parity constraint reweights by a bounded factor at fixed $k,j$, on count prefixes with a split in each block. Fourier inversion on this finite group and the preceding product bound give convergence in total variation of the observed experiment to the one retaining just those surviving characters. Count prefixes with too few splits have probability tending to zero. This order of limits matters. It also explains why hiding the labels at $j=2$ by the $j=3$ argument gives a wrong answer.

With best output forecasts the base receiving cost tends to zero. For $j\ge 3$ the pooled KL is
$$
 h(m^2+2a_jm(1-m))-v h(q^2+2a_jq(1-q))-(1-v)h(a_j t),
$$
and the conditional mutual-information price vanishes. For $j=2$, conditional on nonzero $D_s$ and $K_i=1$, the first syndrome is equally likely to be 0 or $D_s$, and the omitted target belongs to the live arm. At $K_i=2$, each of these two labels has mass $c=b(1-b)(1-q)/(1-v-2b(1-b)q)$, with diffuse residual. The returned xor has limiting probabilities $2c^2,2c^2,1-4c^2$ at zero, $D_s$, and elsewhere. The following table evaluates the finite limiting entropy sums at $m=.61089196495$.

| $q$ | $j$ | Receiving KL | $I(K_i;U_{<i}\mid  K_{<i},U_i)$ | $P_j$ |
|---:|---:|---:|---:|---:|
| .68446366804 | 2 | .00770221 | .02236039 | .03006260 |
| | 3 | .07564379 | 0 | .07564379 |
| | 4 | .08766865 | 0 | .08766865 |
| | 6 | .10172364 | 0 | .10172364 |
| .85000000000 | 2 | .03193099 | .17151919 | .20345019 |
| | 3 | .25109681 | 0 | .25109681 |
| | 4 | .28944782 | 0 | .28944782 |
| | 6 | .33180112 | 0 | .33180112 |

The old script specified the count model only. In particular an input prefix with two ones on a complementary pair has zero input probability. A literal, unique $Q$ on such union words was never specified. The table gives the attainable infimum over common-forecast extensions of this construction, before changing its receipt. Arbitrary extensions can cost more. Direct finite calculations at $k=1,d=2,4,6$ and the closed long-block calculation at $k=1,4,12$ are included. [Finite and limiting evaluation](syndrome_cost.py) · Numerical checks · Infinite-label sums

### A receipt that removes the large costs

Add two kinds of exterior tags, all defined on individual input members.

1. A one-hot encoding of the input syndrome makes the union of two exterior encodings reveal the unordered pair of syndromes.
2. Add many independent groups of two fair retained prefix bits. For each group, a live input has a one-hot exterior encoding of its two-bit value. A dead input sets all four exterior bits. The group receipt thus reveals the unordered pair of two-bit values on two-live pairs. On all other pairs its exterior encoding is saturated. The extra bits are independent across groups and independent of the old prefix given the live labels.

In a $j$-return the probability that both group output bits are zero is $1/16+3a_j/8$ in the two-live case. It is $(1/4+a_j/2)^2$ otherwise. The difference is $a_j(1-2a_j)/8>0$ for each finite $j\ge 2$. The law of large numbers makes the two-live class readable **from the pooled word itself**. Given the original count prefix and the class, the group output carries no further information about the target. On the exceptional zero-xor, two-dead event its total mass is at most $(1-b)^2/(2^k-1)$. On nonzero xor all groups are saturated. These facts prevent the auxiliary prefix from contributing additional information about the target given the class.

Direct enumeration of a diagnostic group gives .08593750 versus .0791015625 at four draws. In the limiting parity model with 100,000 groups, decoding just the number of all-zero group outputs leaves excess bit entropy .00001693 and .00004191 at the two active rates. At three draws both excesses are below $5\,10^{-10}$. These finite-bank computations use binomial probabilities. [Diagnostic enumeration](diagnostic_bits.py) · Bank-size results

For every $j\ge 3$, the true bit posterior given the pooled word is now the coarse-cell posterior, and the conditional information price is zero in the limit. At $j=2$ the unordered syndromes are fixed by the receipt. On nonzero xor, $E_s=0$ or $D_s$ with equal probabilities even at $K_i=2$. The pooled receiver knows the two-live flag and whether $E_s=0$, which suffices for its bit posterior. The remaining price is
$$
 P_2=(1-v)\left [(1-t/4)h\!\left ({1/2-t/4\over 1-t/4}\right)
                  -{3t\over 4}h(1/3)-(1-t)\log 2\right].
$$
Indeed, given $K_i=1,U_i=1$ the equal-syndrome probability is $1/3$, and given $K_i=2$ it is $1/2$. Target omission fixes the returned xor to zero on this cell. At the two rates the price is **.00239889608** and **.00523928891**. Thus the exact infimum of $R+P_4$ over limiting completions of the old active rows is **zero**, by nonnegativity and construction. This also holds for mixtures supported on $j\ge 3$. With weight $w_2>0$ we obtain the upper bound $w_2P_2$; global optimality of that positive value is open. For the original .03 weight the respective upper bounds are .000071967 and .000157179.

Retaining complementary rails on only $l$ of the syndrome blocks interpolates between receivers. A plain binary OR on a split has no surviving orientation character even at $j=2$, since output 1 contains both unequal vectors and the all-one vector. If $M=2^l$, the base receiver sees a zero projected xor with probability $v+(1-v)/M$. Its excess entropy is $[v+(1-v)/M]h(vq^2/[v+(1-v)/M])-v h(q^2)$. For $q=.85$, $l=0,1,2,\infty $ give $(R,P_2)=(.355584,0),(.220447,.009396),(.127397,.009792),(0,.005239)$. A positive scalar tradeoff depending only on the adverse count split is impossible for the active four-return strategy. [Partial-rail calculation](pair_trade.py) · Witness values

### Simultaneous calibration, including the common trace

The following construction specifies one input law per adversarial row. It is important for the stronger of the two exclusions. Put $r=1-\theta$. At a public focal record give all the following sets of independent fair nuisance bits the indicated positions.

* A first group $F$ has already been exposed with all mask bits **copied**. A second group $H$ has already been exposed with all mask bits **late**. Neither order of the focal read contains $H$.
* Put the informative parity blocks, the diagnostic bit pairs, and a third nuisance group $N$ **after** the target in mask exposure order. The early read sees only $F$. The late read sees $F$ and all these later-exposed coordinates. The required record has positive probability at every finite size and every interior cut.
* Generate all these prefix bits first, with the old parity law. Put the chosen Bernoulli target forecast on top. Add a small full-support prefix component when a conditional law on an invalid dual-rail word is needed. Keep the nuisance bits independent of this smoothed prefix. Exterior tags are functions of the member, as above.

For independent nuisance omission density $\tau=1/2$, the input, base and ordinary $j$-output densities are $\tau,\tau^2,\tau^2+2a_j\tau(1-\tau)$. They are distinct for any finite list of distinct arities. On typical $H$, keep the original target law on typical input $F$. On each output-typical $F$ specify the appropriate Bayes forecast. At an early receiver the unobserved $N$ is integrated under its **input** law, so use the marginal bit posterior there. At a late receiver $N$ has its **output** density, so use the corresponding posterior given the observable count class and, for $j=2$, the returned xor. This realizes the base and pool KL values calculated above with a single input forecast. Every edit thus far costs exponentially small *input* probability.

For the common word, a random partial copy leaves the syndromes hidden. It suffices in each block that some raw position has neither rail copied. Given the copied bits, the two original completions then have independent syndromes with law $\pi $. The complete late joined prefix decodes their xor by its two rails. Consequently $v^C\to0$, $u^C\to u=v h(q^2)$, and $g^W\to0$, taking the long-block limit before the large-label limit. The late posterior tends to $q^2$ on two live arms and zero elsewhere. All these assertions concern the actual common experiment, which uses independent completions of the input given the cut.

There are two further, reference-law effects. In the stopped reference $P^\sigma $, conditioning on the earlier **late** mask events reweights each unobserved bit of $H$. In the unperturbed product nuisance the omission odds become the input odds multiplied by
$$
 {\tau^2/\mu_H\over  (1-\tau^2)/(1-\mu_H)},\qquad
 \mu_H=\theta\tau+r\tau^2.
$$
This density differs strictly from $\tau$. Previously copied $F$ has fixed observed values and its mask factors cancel. On the reference-typical, input-atypical $H$ set we can therefore choose the target prior a second way. For input-typical $N$ set it to $\mu =\theta m+r m^2$. At the stopped step the omitted/present copy likelihoods are $\theta m/\mu ,\theta(1-m)/(1-\mu )$ in the limit. Multiplication gives exactly $\theta m,\theta(1-m)$, leaving $r$. Thus $d^{\rm tr}\to0$.

On a real late common prefix the $N$-density instead tends to $\mu_H$. At that prefix let $y$ be the desired joined-bit posterior. Set the prior odds on reference-typical $H$ to
$$
 {y\over 1-y}\,{(1-m^2)/(1-\mu )\over  m^2/\mu }.
$$
The focal late-mask likelihood ratio cancels the second factor. All other already fixed, observed word/mask factors cancel from this conditional probability. The unobserved bits are precisely the earlier late $H$, whose likelihood factors do not depend on the focal bit. Hence $D^\sigma \to0$. One may use finite-cell posteriors or clip the displayed target to $[\delta ,1-\delta ]$ and then take $\delta \downarrow 0$. This step is why simply omitting the two common divergences in a marginal calculation would have been insufficient.

For rigor of the approximation, at fixed core size and clipping, disjoint typical density intervals have exponentially small input error in the auxiliary group size. A perturbation of input mass $\varepsilon$ changes a conditionally resampled, fixed-mask experiment by $O_j(\varepsilon)$ in total variation: couple the conditioning record first, then use the mean conditional total-variation bound for each of the finitely many draws. This bound is uniform in the specified mask. The reference mask posterior factors for individual fair $H$-bits consequently differ by $O(\varepsilon)$, uniformly in earlier masks, since the marginal bit probabilities stay bounded away from zero. Their product has relative error $\exp (O(|H|\varepsilon))-1=o(1)$. For this comparison use the baseline clipped core with independent nuisance, so clipping on the true core creates no nuisance error. Unobserved **future** mask factors integrate to one at the stopped step. Other observed word factors cancel at the late step. Take the nuisance bank sizes to infinity first, then the core limits, and finally remove clipping. For a fixed countable mixture, fix clipping first and approximate its weight by a finite list; conditional bit cross entropies and the three-valued count information price have uniform bounds. The upper certificate includes a whole interval for the arity tail.

There is also a simpler record with all informative predecessors previously exposed and copied, so both reads see the full parity prefix. Ordinary receivers are calibrated with nuisance bits alone. The common conditional target has omission $x^2$ on a copied prefix of input forecast $x$. In the stopped and late divergence sum the posterior mask likelihoods cancel the mask-information allocation, leaving $rE[(x-x^2)\log (x/(1-x))]=r m(1-q)\log (q/(1-q))$. Equivalently this is the late bit cross entropy against $x$, minus the input entropy, times $r$. This record gives the independent .39115 bound without the hidden $H$-bank argument. At $\theta=0$ use a full late read and $W=G$; its common score $u-e$ is bounded above by this copied-row allowance. At $\theta=1$ use the full or the empty informative prefix in the ordinary exposure order; the common gain is zero. Neither endpoint requires a zero-probability mask record.

At the simpler record the two common divergences can also be read separately. Write $y=mq$, $\mu=\theta m+ry$, $c_0=\theta m/\mu$, $c_1=\theta(1-m)/(1-\mu)$, and $D(x)=1-xc_0-(1-x)c_1$. Then
\[
 d^{tr}=E\,D_{\rm KL}\big((\theta x,\theta(1-x),r)\Vert(xc_0,(1-x)c_1,D(x))\big),
 \qquad D^\sigma=E\,d_B(x^2\Vert x(1-c_0)/D(x)).
\]
At $\theta=.54111625$, $m=.61089196495$ these pairs are $(.01040677,.02564865)$ and $(.00327980,.02189072)$ at the two active $q$ values. Here $g^W=0$. These nonzero terms are included in the copied-row common coefficient.

**Legality and scope.** Rational versions lift to actual uniform union-closed families. First close the support of all high words and exterior-tag words under union, adding arbitrarily small positive rational masses. Scale to multiplicities; at each word supply one all-present private tag word and the required number of distinct globally private single-missing-tag words. Unions of distinct private omissions carry all private tags. At any split retained count the two input members are distinct, so these extra tags reveal no extra orientations. At an entirely even count the retained arm is already fixed. This preserves the experiments in the limit, including the old, informative exterior tags. Small upward perturbations of $m$ handle an equality mean constraint. Duplicated or frequent diagnostic sites and the exterior tags need not pass survivor selection or the global frequency cap. No realization of a counterexample to Frankl's conjecture is asserted.

### Minimax certificate and finite identity checks

Let $e=bh(q)$, $u=vh(q^2)$, $z_j(x)=x^2+2a_jx(1-x)$, and
\[
 I_K=2h(m)-2m(1-m)\log2-u-v(1-q^2)h(2q/(1+q))-(1-v)h(t).
\]
Put $O=2[h(m)-e]-I_K$, $d_0(m)=h(m^2)-h(m)$ and $f_j^0=h(z_j(m))-h(m)$. In these rows the complete ordinary-return column at the informative read is
\[
 f_j=v h(z_j(q))+(1-v)h(a_jt)-e-A_j O+1_{\{j=2\}}P_2 .
\]
The independent count Jensen gap vanishes in the limit. The price $A_jO$ includes the count-orientation terms of (5.1), including the information in a split count conditional on the union bit. The exact stopped, late-reference and joined-history terms were evaluated above. After the hinge cancels, the following are the inputs to the certificate, with $J=h(\theta m+r m^2)-\theta h(m)-r h(m^2)$.

| Record | $b_0$ | $c_0$ | Pool column |
|---|---|---|---|
| Homogeneous necessary row at $m$ | $d_0(m)$ | $J+r d_0(m)$ | $f_j^0$ |
| All informative predecessors copied | $u-e$ | $r m(1-q)\log(q/(1-q))$ | $f_j$ |
| Informative predecessors unexposed | $\theta d_0(m)+r(u-e)$ | $J+r(u-e)$ | $\theta f_j^0+r f_j$ |

For example, on the unexposed row the early divergence and the entire early pooled price vanish. The late independent divergence vanishes, as do the late pool KLs. Only the displayed $j=2$ conditional information survives. Both common divergences and $g^W$ tend to zero. The count convexity cost vanishes separately from the orientation debit. In the paper's notation the independent $O_i,\alpha_i,g_i$, the pool $D_{j,i}$, and the variance/rank terms are accounted for by $I_K$, the two conditional pool entropies, and $J$. None is assigned a free sign in the row table.

For each frequency/cut box use $m=1-p_{\min}\ge s$, verify the strict target entropy/feature tests, and substitute $T=B-\sum w_j\nu_j$. The columns become $f_j+(\gamma-2s a_j)c_0$ and $b_0+\gamma c_0$ on $B$. A nonnegative multiplier on $T\ge0$ and a convex combination of the adversarial rows bound every column strictly below zero, including the $B$ coefficient. HiGHS proposes the coefficients. The checker rounds to integers and rechecks the inequalities using outward Decimal intervals. A single tail column covers $a\le2^{-41}$ by binary entropy continuity, in addition to all arities 2 through 40. The two simpler endpoint experiments described above give scores at most the upper rows there. Beyond .413052 the prior homogeneous intercept certificate applies to the original normalization. [Directed checker](certify_records.py) · [Interval arithmetic](interval_arithmetic.py) · Prior homogeneous certificate

| Closed $p$ range | Accepted boxes | Largest accepted upper bound, rounded toward zero |
|---|---:|---:|
| .389105–.38913 | 83 | −5.99e−8 |
| .38913–.3893 | 34 | −9.20e−7 |
| .3893–.390 | 13 | −2.60e−5 |
| .390–.392 | 7 | −1.20e−4 |
| .392–.400 | 2 | −1.52e−4 |
| .400–.413052 | 1 | −3.33e−3 |

The copied-only certificate excludes $p\ge.39115$ with 56 boxes up to .413052. The larger record search, including partly complemented and ordinary marker variants, crosses numerically at **.38910084**; its copied-only version crosses at **.39110711**. These last digits belong to the specified finite grids, which also include the formal limiting arity column. The .389105 exclusion does not require that the finite grids achieve a continuum saddle. Box log · Copied-only log · Numerical rows and active laws

For an independent check of finite joint costs, the following cells have one binary marker, smoothed target forecasts, an exterior one-hot label and no auxiliary calibration. All numbers are nats. At the before/after record, the indices below name the exposure status of the marker when the target is reached. $R$, KL and MI are averaged over the focal mask. $D^\sigma,g^W$ are conditional on a late read.

| Rates | Marker | $R$ | Pool KL, $j=3$ | Pool MI | $D^\sigma$ | $g^W$ | $d^{tr}$ |
|---|---|---:|---:|---:|---:|---:|---:|
| .02,.6845 | copied | .289897 | .169255 | .000739 | .026567 | 0 | .010543 |
| .02,.6845 | unexposed | .195420 | .112809 | .000340 | .047850 | .043285 | .010883 |
| .02,.8500 | copied | .759304 | .469477 | .001832 | .025176 | 0 | .003585 |
| .02,.8500 | unexposed | .411347 | .250878 | .000843 | .164715 | .131099 | .006077 |
| .05,.47,.81,.90 | both copied | .642575 | .414075 | .005735 | .033891 | 0 | .006443 |
| .05,.47,.81,.90 | both unexposed | .357656 | .225426 | .002638 | .172605 | .068256 | .008099 |

The enumeration log includes the paired net on each record. All three signed residuals on these nonuniform examples are below $2.1\,10^{-15}$ using the generalized fibre cross entropy. The 363 uniform checks use literal log fibre sizes. [Independent per-record evaluator](joint_checks.py) · Full residuals and costs · [Family-by-family original identities](audit_families.csv)

## 2. The same-cut hybrid

For a retained mask $C$ and receipt $(K,Z_E)$, disintegrate the original first-arm law by its cut word, sample that word with its conditional probability, then take $j$ independent completions of it. Use the union of their first arms. Full completions belong to the original family, so the union is supported. Copied bits equal the selected first arm. On uncopied sites independence holds conditional on the *entire receipt and copied word*; conditioning only on the current count can change the omission channel.

### Three chain rules with different information public

Let $S$ be a public variable independent of the base pair, sufficient to specify the chosen reading order. We used (i) a deterministic order with hidden mask, (ii) the cut-first permutation alone, or (iii) the permutation and actual mask. In (ii), conditional on the permutation, the number of copied positions is still $\mathrm{Binomial}(n,\theta)$; they form its initial segment. In (iii), the order within each part is uniform. In particular, revealing the permutation does not publish every mask bit.

Write $H_E=H(X_E\mid X_V)$ and $C_Y=E\log|\mathcal F_{V,Y}|$. The input reference bit $Q_i$ is always evaluated on the prefix in the public order. For a returned word let
\[
\begin{split}
 \ell_S &= E_S\sum_i I(U_i;K_{>i}\mid K_{\le i},S=s'),\\
 K_U^S &= A_j(2\,\mathrm{TC}(X_V)-\mathrm{TC}(K))
                    -\mathrm{TC}(U\mid K,S)-\ell_S,\\
 S_{U,i} &= H(U_i\mid K_{<i},S)+P^S_i-e_i
                  -A_j[2I(X_i;X_{<i}\mid S)-I(K_i;K_{<i}\mid S)].
\end{split}
\]
In the first line $s'$ denotes the realized public value and indices follow its order. In the other lines the entropies are averaged over that public value. $P_i^S$ is the receiver defined in section 1 with $S$ added to the conditioning information. Interleave $(U_i,K_i)$ and compare with the chain revealing all $K$ first. The difference between $H(U_i\mid K_{\le i},S)$ and $H(U_i\mid K,S)$ is exactly its future-count information. The other differences give $\mathrm{TC}(U\mid K,S)$ and $I(K_i;U_{<i}\mid K_{<i},U_i,S)$. Inserting the bit cross entropy and using $\mathrm{CE}(U,P_{X_V})=\log|\mathcal F|-C_U$ yields
\[
 0=C_U-H_E+K_U^S+\sum_i S_{U,i}.
\]
The base site contribution is $H(G_i\mid K_{<i},S)+R_i^S-e_i$. For the common part one can use the audited paired split, or the total $\mathrm{CE}(W,P_{X_V})-H(X_V)$. For the latter, expanding as $D(W\Vert X_V)+I(W;C)+H(W\mid C)-H(X_V)$ displays the mask contribution explicitly. With prices $B,L,w$ the exterior is
\[
 X_{\rm ext}=B(C_G-H_E)+L(C_W-H_E)+\sum_Uw_U(C_U-H_E+K_U^S).
\]
Adding the priced site sums gives zero. Publishing the cut changes both the local and the orientation accounting. In a homogeneous product the public-mask entropy is $\theta h(m)+r h(z_j(m))$; the hidden-mask entropy is $h(\theta m+r z_j(m))$. The difference equals the single-bit mask information. Moving that difference into a public-mask local score requires the corresponding compensating term.

### Exhaustive residuals and a rational leakage witness

Complete probabilities were enumerated, including all masks, both internal orders and the exterior union. At $j=3,\theta=.53$ these are maxima over the 121 families *at each retained dimension*. The exterior minima use $B=L=0$. Roundoff-size negative values are counted as zero. The detailed CSV also gives $K_U$ separately, and repeats every test at the three high homogeneous cuts. [Complete 4,356-row data](hybrid_families.csv) · [Implementation](finite_hybrid.py) · Results by arity and dimension

| Retained | Public information | Max absolute hybrid residual | Max leakage | Min exterior | Negative / positive exterior cases |
|---:|---|---:|---:|---:|---:|
| 1 | fixed | 5.56e−16 | 0 | −.07818700 | 20 / 47 |
| 1 | permutation | 5.56e−16 | 0 | −.07818700 | 20 / 47 |
| 1 | permutation + mask | 5.56e−16 | 0 | −.07818700 | 20 / 47 |
| 2 | fixed | 3.34e−16 | .00234317 | −.16000356 | 53 / 34 |
| 2 | permutation | 3.34e−16 | <3e−16 | −.16000356 | 59 / 34 |
| 2 | permutation + mask | 1.67e−16 | <3e−16 | −.13507018 | 58 / 29 |
| 3 | fixed | 3.34e−16 | .00607720 | −.31334229 | 83 / 11 |
| 3 | permutation | 2.97e−16 | .00215526 | −.31334229 | 90 / 11 |
| 3 | permutation + mask | 1.69e−16 | .00711095 | −.28352981 | 94 / 0 |

Max fixed-order discrepancy from the supplied finite harness was $8.89\,10^{-16}$ in the leakage. The three mixed identities at $B=2.37,L=1.14$ had maximum residual below $2.13\,10^{-15}$. The original (5.1), (6.1), (6.2) maxima were $5.89\,10^{-15},1.02\,10^{-15},5.33\,10^{-15}$, rounded up. At $(j,\theta)=(3,11/18),(4,83/98),(6,.96722164\ldots)$ the public-mask three-site leakage maxima were .00561342, .00182012, .00013345, respectively.

Why copied sites have zero loss: given the full counts, exchange of original arms makes a copied omission deterministic at counts zero/two and fair at count one. Its law already depends only on $K_i$. A late site can still depend on an unread late count. For a rational witness take the uniform family of integers $\{0,1,3,5,6,7\}$ with bits read least significant first, $C=\{0\}$ and $j=3$. Given $K_0=K_1=1$, the three possible $K_2$ have conditional probabilities $(1/4,1/2,1/4)$. The probabilities of $U_1=0$ are $(1/2,1/8,1/2)$. The exact contribution from this single prefix for this public mask/order is
\[
 \tfrac29[h(5/16)-\tfrac12h(1/2)-\tfrac12h(1/8)]>0 .
\]
Every summand of the leakage is nonnegative. Averaging orders cannot cancel this event. Adding the base or common channel by nonnegative weights supplies no opposite future-count term in these identities. A separate positive reserve would need a proof. The earlier reference harness's matching fixed-order figure is .00607720 at its stated settings. [Rational enumeration](witnesses.py)

### The receipt can determine the arm even when the target forecast is constant

Start with an input product target of omission $m$ and $n$ independent fair prefix bits. Exterior one-hot tags identify the unordered pair of complete input high words. At positive cut density, as soon as the copied prefix contains any coordinate on which the two original words differ, its value identifies the selected word. Every conditional completion is then that same word. The failure probability is at most $(1-\theta/2)^n$. The construction is compatible with the uniform lift in section 1. With bounded/initially clipped bit forecasts the limiting site law is exactly that of one original arm. The entropy differences in the site formula are continuous uniformly in the size of the prefix alphabet since the variables being predicted have two or three outcomes. For the homogeneous target the orientation debit is zero, the KL and information prices vanish, and $S_U=0$. This holds simultaneously at every finite arity. Equivalently the protected product has no strictly positive standalone minimax margin when $B=T=0$ and $\theta>0$, including at the three proposed homogeneous witnesses. At $\theta=0$ the original ordinary-return exclusion applies. This obstruction already works at a nonrandom constant $Q$.

**A strict zero/live killing row at the $j=3$ homogeneous witness.** Set $m=4/7,\ q=4/5,\ \theta=11/18$, and keep the hidden-mask fixed-order ledger with the full informative prefix before the focal bit. Use the disclosed parity and diagnostic groups from section 1. Add independent fair prefix coordinates and one more exterior tag. On a live member this tag encodes the vector of those bits together with the target bit as a one-hot word. A dead member saturates the tag. Thus on a two-live pair a distinguishing copied coordinate locks the target orientation; on the other count cell it leaves the previous receipt unchanged. With $\alpha=\theta/2+r2^{-j}$ the limiting target posteriors are $q$ and $\alpha t$, respectively. A copied focal bit is one original bit, even on the second cell. When it is uncopied the remaining, unshared split positions hide the sampled syndromes. At $j\ge3$ the parity character proof also works when the focal bit is copied: conditioning on that bit changes the distribution of the sampled syndromes, which the unshared mixed positions still hide. In the two-live cell the selected auxiliary orientation is independent of the ordered target bits given the counts. The price beyond the calibrated bit entropy therefore vanishes. The population of diagnostic groups distinguishes the cells. For an interior cut, copying one of the two group coordinates can additionally lock the other on a two-live pair; off that cell the pair coordinates are independent. In particular even the one-coordinate output density differs strictly between the cells for $0<\theta<1$.

The net at $B=T=0$ is
\[
 v h(q)+(1-v)h(\alpha t)-e-A_3O
     =\mathbf{-0.0158911553256307\ldots}
\]
with $e=.357430302527277\ldots>.350$. This directly reverses the **+.01023908** homogeneous margin at precisely the same prover parameters. The sign was checked with directed entropy arithmetic. The homogeneous lock already suffices at $j=4,6$ where this particular strict row is unnecessary. [Rational witness and checker](witnesses.py)

For a nonconstant target in the same construction, $U=X^1$ gives $S_U=(1-A_j)O$ with $O=2I(X_i;X_{<i})-I(K_i;K_{<i})$. Given $K_{<i}$, the first-arm prefix determines the second; given $K_i$, its bit determines the second bit. Swapping the two arms gives $I(K_i,X_i;X_{<i}\mid K_{<i})=O$. At a wholly copied cut this holds exactly and $K_U=-(1-A_j)[2\mathrm{TC}(X)-\mathrm{TC}(K)]$. A high local value from this identity channel has a corresponding exterior debit.

### Nonhomogeneous and mixed numerical games

I used two specified local allocations. Their finite optima are **upper tests** of the corresponding full local games. Positive margins are insufficient to certify any $p$.

* **Fixed order, mask hidden.** Put the focal site last. Use its cross-entropy increment for the common word. In addition to the unlocked homogeneous row, use the whole-pair disclosure above on a grid of zero/live, two nonzero atoms, three atoms, and three nested live indicators with early, middle and terminal rates $a'\le c\le q$. The nested input probabilities of first failure at successive levels and final survival are $1-m/a',m/a'-m/c,m/c-m/q,m/q$. Sample all masks on the core, including copying the target itself; the common target posterior is obtained by enumeration. The ordinary return chooses one original word with probability $2a_j$ and their union otherwise. The two possibilities are distinguished by nuisance density, independent of the target count. Writing $b_G=H(G_i\mid G_{<i})-e$, its exact column is
\[
 (1-2a_j)b_G+(2a_j-A_j)O+2m(1-m)[h(a_j)-2a_j\log2].
\]
The hybrid column is $(1-A_j)O$. Conditional on a split the mode costs $h(a_j)-2a_j\log2$ in information. Independent nuisance bits separate the input, union and common densities, so the row uses consistent Bayes receivers. The rate grid extends to $10^{-7}$ below the fitted entropy floor, with additional .6845 and .85 nodes when eligible. This is a numerical sampling of the continuum.
* **Additional hidden-mask zero/live rows.** In the unprotected parity experiment the bit entropy is $v h(z_\alpha(q))+(1-v)h(\alpha t)$, where $z_\alpha(q)=q^2+2\alpha q(1-q)$. Subtract $e+A_jO$. At $j=2$ the returned xor is still visible, with $P(E_s=0\mid K_i=1,U_i=1,D_s\ne0)=\alpha/(1-\alpha)$ and probability $1/2$ at $K_i=2$. The gate in the preceding strict witness replaces $h(z_\alpha(q))$ by $h(q)$ on the two-live cell. For ordinary returns there it instead reveals the single-arm/union mode, priced by the whole-pair formula on that cell. For $W$ the probability of two live histories is $\ell=\theta[m+v(1-q)^2/(1-m)]+rv$ because copying a zero target forces both histories live. Omission implies this cell. The common cross-entropy column obtained by forecasting from that class is $\ell h((\theta m+r m^2)/\ell)-e$. To separate receivers even at an accidental equality of nuisance densities, include both single bits and groups of two identical nuisance bits. The effective probability of copying a repeated group of size $g$ is $1-r^g$; the two component densities separate the ordinary, common and finite-hybrid outputs at an interior cut. These rows were included in the mixed grid.
* **Cut and order public.** Keep the ordinary and common paired rows above. For the unexposed parity record the early hybrid bit is copied and its early contribution is zero. On the late read the copied positions hide the syndrome even given the counts: each long block retains many split positions with neither rail copied. Conditional returns have the ordinary split law there. The $j=2$ parity comparison still reveals the returned xor; the auxiliary class signal is measurable using groups with neither position copied. Its column is therefore $r f_j$. For a fully copied informative prefix the early term is $(1-A_j)O$. On the late read the selected original syndrome is known to the sampler. Only on two-live pairs does the bit change relative to the selected arm. The averaged column is $(1-A_j)O+r b^2(1-2a_j)q(1-q)\log(q/(1-q))$. The diagnostic and receiver bits have separate densities for an unexposed late hybrid, a late common word and the ordinary channels. In particular the previously copied nuisance bits in a hybrid have input density. A homogeneous locking row uses a long **single-rail** copied parity key independent of the target. The exterior discloses the unordered pair of (key, target bit) labels. More key blocks make collisions vanish; long blocks hide all sampled key parities at an ordinary OR receiver given its counts, including $j=2$. The hybrid sees the actual copied key and locks the target. The ordinary homogeneous column stays $f_j^0$ and the hybrid column is zero.

For both tests $B=T+\sum w_j\nu_j\ge0$, $T\ge0$, $L=\gamma T$. “Hybrid pools” allows the inherited base and common prices; “mixed pools” also permits ordinary-return weights. These are different from standalone $B=T=0$. The hidden-mask grid uses $2\le j\le12$, the public-mask grid $2\le j\le14$. No infinite-arity proof is inferred from these tables.

| $p$ | Hidden, hybrid pools | Hidden, mixed pools | Public, hybrid pools | Public, mixed pools |
|---:|---:|---:|---:|---:|
| .391 | +.00521482 | +.02733946 | +.00218269 | +.01734938 |
| .395 | +.00465859 | +.02523110 | +.00089440 | +.01521284 |
| .400 | +.00402120 | +.02270142 | +.00006466 | +.01288854 |
| .450 | +.00049949 | +.00473950 | −4.28e−8 | −5.00e−8 |
| .490 | +.00000395 | +.00013234 | −1.10e−7 | −1.10e−7 |

The last two public optima shown are at the imposed numerical endpoint $\theta=.999999$; a zero margin can be approached as $\theta\uparrow1$. Their signs do not give a strict continuum exclusion. The hidden-mask and public-mask columns cannot be combined into a single saddle. The receipt-lock row kills the claimed homogeneous standalone certificates. The tests leave the **exact optimized mixed surviving-site threshold** undetermined. [Hidden-mask game](hybrid_game.py) · Active hidden rows · [Public-mask game](public_game.py) · Public optima

### Exterior feasibility and arity

A full product cube with $E$ empty has $X_{\rm ext}=0$ at $B=T=0$ in the fixed-order hidden-mask ledger. With the mask public, the conditional channels factor by coordinate on a product cube and also have $K_U^S=0$. Positive exterior values occur in the enumeration. The issue for a proof is a **uniform lower bound**.

**Orientation with no exterior bits.** Take $\mathcal F=\{0^n,1^n\}$, $n\ge2$, and retain every bit. All fibre terms vanish. Conditional on the split base count (probability $1/2$), the hybrid is a single repeated bit with omission
\[
 a_{\rm eff}=a_j(1-\theta)^n+\tfrac12[1-(1-\theta)^n].
\]
One has $2\mathrm{TC}(X)-\mathrm{TC}(K)=(n-1)\log2/2$, zero leakage, and $K_U=(n-1)[h(a_j)-h(a_{\rm eff})]/2<0$ in fixed order. With the mask public replace $h(a_{\rm eff})$ by $(1-\theta)^n h(a_j)+(1-(1-\theta)^n)\log2$, still giving a strict deficit. Ordinary returns have exactly zero $K_j$ here. Thus adding any weights on $G,W$ or ordinary returns cannot pay even a small positive hybrid weight on this example. The repeated sites would be removed by dominance in the original procedure.

A three-site example without duplicate or dominated columns is $\{0,3,4,5,6,7\}$. Every site's entropy conditional on the other two is $2\log2/3>.350$. All three actually survive deletion. At $j=3,\theta=.53$ the fixed-order exterior is $-.08361346$, again independent of $B,L$ since $E$ is empty. This family has high-frequency sites.

**Negative fibre differences with one genuine survivor.** Use 95 exterior coordinates. Record each exterior word by its *missing* coordinates. At retained bit 1 take the 96 words missing nothing or one coordinate. At bit 0 take those same words and 64 additional missing pairs $\{k,k+1\}$, $0\le k<64$. Intersecting missing sets proves closure under union. There are 256 members, with fibre sizes 160 and 96 and $m=5/8$. Universal incidence comparisons show all 96 columns are initially incomparable. Every exterior coordinate has marginal entropy at most .080485. The target's entropy conditional on *all* exterior coordinates is $.75\log2=.51986039$ and can only increase during deletion. Thus the actual first pass deletes the entire exterior in any order and retains the target, even with most of the lower cutoffs in this study.

At one site $K_U^S=0$ under every convention. For any output with omission probability $z$, its fibre difference is $(z-m)\log(5/3)$. Here
\[
 z_G=m^2,\quad z_W=\theta m+r m^2,\quad
 z_{\rm ordinary}=m^2+2a_jm(1-m),\quad
 z_{\rm hybrid}=\theta m+r z_{\rm ordinary}.
\]
At $0\le\theta<1$ all these differences are strictly negative. The $B$ coefficient is **−.11972475557**, and the $L$ coefficient is $-.11972475557r$. No size of $B$ restores the sign. At the $B=T=0$ homogeneous parameter choices the exterior values are **−.03491972, −.01603457, −.00380174** for $j=3,4,6$. In those witnesses $s_j=1/[2(1-2^{-j})]$ and $\theta$ was chosen to make the homogeneous omission $1/2$. Hence neither an arity-only budget floor nor a universal “pay enough $B$” rule follows from the exact identity. The 95 exterior sites in the counterexample have occurrence near one; a sign proof using the global bound on *their* frequencies is still logically possible. [Exact support and deletion check](exterior_witness.py) · Exterior values

## 3. Deletion with a lower cutoff or a feature gate

Put $A_0(x)=h(x)/x$. At fixed $m,e>0$, fit $mA_0(q)=e$. The product inequality gives $u\ge m^2 A_0(q^2)$ with equality for the zero/live law. The prior audit gives the size-biased Jensen proof and monotonicity of $A_0(q^2)/A_0(q)$ for $q\ge.8$. The least ratio in this cutoff range at the threshold occurs at $m=s,e=e_*$. Thus the *continuous sharp boundary*, not just its tabulated samples, is parameterized by
\[
 e_*=\frac{h(q)^2}{h(q^2)},\qquad
 p_*=1-\frac{q h(q)}{h(q^2)}.
\]
The cutoff equality gives zero strict margin. Along the boundary the cutoff decreases as $q$ increases since it is $A_0(q)/[A_0(q^2)/A_0(q)]$. [Directed cutoff calculations](deletion_front.py) · Enclosures and witnesses

| Cutoff $e_*$ | Critical $q$ | Sharp occurrence supremum |
|---:|---:|---:|
| .050 | .98312601 | .42581228 |
| .100 | .96123494 | .41387898 |
| .150 | .93651194 | .40591505 |
| .200 | .90970070 | **.39999244** |
| .250 | .88126440 | .39539734 |
| .295 | .85456930 | .39209651 |
| .300 | .85154855 | .39177066 |
| .350 | .82083570 | .38890047 |

For .395, .400 and .420 choose a cutoff *strictly below*, respectively, .254942017237, .199927060663 and .071259064584 (threshold values rounded). In particular .200 misses .400. The first-tier rational counterexample at $(m,q)=(.605,.854)$ has $e=.29450002458$, $\psi=.10154876332$ and $u/e=.99512214875$.

### A certified feature-aware repair through .400

For **every** law with $m\ge.600$, $e>0$ and $\psi\ge.158$, one has **$u>e$**. There is no entropy upper bound in this comparison. This enables two concrete deletion rules. Keep the old feature-gated second tier and reduce the blind first tier as above, or require this same feature gate on the portion of the old first tier above the new cutoff. The low-feature rational counterexample then survives for the local game.

Here is the proof. Let $\nu(dx)=x\,d\mu(x)/m$, $f(x)=[h(.91x)/.91-h(x)]/x+\log(.91)$. Then $\psi=E_\nu f$, $e=m E_\nu A_0(X)$, $u=m^2 E_{\nu\otimes\nu} A_0(XY)$. The function $f$ increases, as seen from its series $\sum_{k\ge2}(1-.91^{k-1})x^{k-1}/[k(k-1)]$. It suffices to use $m=.6$ in
\[
 J_m(\nu)=m E A_0(XY)-E A_0(X).
\]
With $t_k=E_\nu X^{k-1}$, entropy expansion gives
\[
 J_m(\nu)=(2m-1)E A_0(X)-m\sum_{k\ge2}(1-t_k)^2/[k(k-1)].
\]
This functional is concave on probability laws. Equivalently, in the original law $u-e=(2m-1)e-\sum_{k\ge2}(m-E_\mu Q^k)^2/[k(k-1)]$. A distribution with $E f\ge.158$ is a mixture of individually qualifying atoms and two-atom laws straddling the threshold at equality. To see this, match the low atoms' measure weighted by $.158-f(x)$ to equal total mass of the high atoms' measure weighted by $f(y)-.158$, then normalize each pair. Unused high mass remains in singletons. The argument works by integration for arbitrary measures; $E_\nu A_0=e/m$ is finite.

For an individually qualifying $y$, monotonicity gives $y>.95$ and $.6 A_0(y^2)>A_0(y)$ for $y<1$. At $y=1$ both are zero. For $x\le.005$, $.6A_0(x^2)-A_0(x)\ge.2\log(1/x)-1>0$. For $x\ge.92$ the same positive sign below 1 follows from the product-ratio monotonicity and the checked value at .92. Concavity handles pairs having both singleton signs nonnegative. On the remaining rectangle $.005\le x\le.92,\ .95\le y\le1$, set $w=(f(y)-.158)/(f(y)-f(x))$ and enclose
\[
 .6[w^2 A_0(x^2)+2w(1-w)A_0(xy)+(1-w)^2A_0(y^2)]
       -w A_0(x)-(1-w)A_0(y).
\]
The directed checker bounds $w$ by monotonicity in both endpoint features, uses the decreasing $A_0$ and covers every admissible pair. **28,214 boxes** were accepted; the least reported positive lower endpoint was **$1.7494\,10^{-7}$**. Every component with positive entropy gives a strict gain. This closes the feature comparison independently of fitting a three-atom search. At .420, $m=.58,q=.953$ gives $e=.11538247$, $\psi=.15832817$ and $u/e=.98444264$. It defeats the unchanged second tier even if the blind cutoff is lowered to .05. [Feature proof checker](feature_certificate.py) · Directed result

**Dominance and nonemptiness.** Lowering the first tier past $p\log2$ loses the original automatic entropy classification of dominated sites. Their direct *nonemptiness* comparison still holds. Keep a maximal dominator $j$ until the dominated site $i$ is deleted. Outside $X_j=1$, $Q_i=1$. Thus $\Pr(Q_i=1)\ge1-p>1/2$. The contributions with exactly one trial at $Q=1$ already give $u\ge2\Pr(Q=1)e>e$ for $e>0$. Deterministic sites have $u=e=0$. If all sites were removed, read them in reverse deletion order; at least one has $e>0$ whenever $H(X)>0$. Conditioning the independent union on both pasts gives $H(Z)\ge\sum_i u_i>\sum_i e_i=\log|\mathcal F|$, a contradiction. Exterior estimates relying on a specific entropy tier or a particular list of maximal sites need their own adjustment.

**Three trials.** For three independent original histories the sharp product fit is $E h(Q_1Q_2Q_3)\ge m^3 A_0(q^3)$, by applying the original size-biased convexity in each argument in turn. The zero/live witness attains it. At $(.605,.854)$ its ratio to $e$ is **.80001313**, and four independent trials give .59108791. There is also an actual full-receipt obstruction to using bit entropy of the returned word in place of $u$. Supply an exterior one-hot tag of the complete original core word, so the base union identifies the unordered pair. Include independent prefix nuisance bits in that core, in addition to a single live marker with omission $q$ when absent. The $j$-return is one selected original word with probability $2a_j$ and their union otherwise. Its observed prefix distinguishes the modes in the limit, and the union marker identifies the two-live cell. Consequently its bit entropy conditional on its own prefix is $2a_j e+(1-2a_j)u$. At the rational witness the $U_2,U_3$ ratios are **.99756107, .99634161**; at $(.600,.854)$ they are **.99344900, .99017350**. If the retained set is empty the paper's projected return is itself empty; the comparison here is for the natural extension taking the union of the full first arms. These are local conditional-entropy obstructions, without any assertion that every site of a family is deletable.

### Cost to the surviving game

The new survivors must be priced. With the original $\psi\le.158$ retention condition below .350, the largest allowed zero/live $q$ is the smaller of the entropy boundary and the effective second-tier boundary. At low cutoffs it saturates at **.95264376535**, the solution of $f(q)=.158$. The following signed margins are for the *receiver-free*, nested $a'\le c\le q$ game, freely optimized $B,T,\theta$ and arities 2–8, on the stated finite grids. All intermediate copied rates are enumerated. Enlarging the continuous adversarial set can only reduce its maximin. The pointwise exact exclusion already uses rows eligible under the original cutoff and persists under the lowering.

| $e_*$ | Max $q$, .395 | Grid margin, .395 | Max $q$, .400 | Grid margin, .400 |
|---:|---:|---:|---:|---:|
| .295 | .853687 | −.00646839 | .852145 | −.01154385 |
| .250 | .881363 | −.00657149 | .880107 | −.01167811 |
| .200 | .910646 | −.00672704 | .909699 | −.01187881 |
| .150 | .937957 | −.00695044 | .937303 | −.01213641 |
| .100 | .952644 | −.00716395 | .952644 | −.01237920 |
| .050 | .952644 | −.00716395 | .952644 | −.01237920 |

## Strategic verdict

* **Above .391**, the original pointwise two-arm proof with the stated prices fails even when it retains the exact receiving and common costs. A proof that transfers slack between public records, or enforces simultaneous constraints on the other survivors, is outside the exclusion.
* **Above .395**, the revised deletion comparison is available. The zero-budget hybrid loses its strictly positive homogeneous margin under an admissible receipt. The optimized mixed numerical rows still leave room locally, but none has a paid exterior.
* **At .400**, the same feature comparison still works, with a blind cutoff below .19992706. Increasing $B$ is insufficient on the explicit one-survivor family without a bound on exterior frequencies. Proving a global exterior inequality that uses those frequencies remains a distinct mathematical problem.
* The pointwise receiving gap is closed from the adversarial side at the precision asked. The exact positive minimum for arbitrary mixtures with $w_2>0$ and the true mixed-hybrid minimax with all family-wide hypotheses remain open. There is no verified new Frankl frequency bound in these computations.

## Reproduction

Run in this directory. The interval checks, limiting games, finite hybrid enumeration and exterior witness use project-local code. The independent cross-check intentionally imports the two supplied read-only harnesses. The CSVs use integer family masks: bit $w$ indicates membership of word $w$, and the low $n$ word bits are retained. All entropies use natural logarithms. The finite-family calculations sum probabilities, with floating-point residuals; the frequency and feature exclusions use directed arithmetic. The numerical LP figures use floating optimization of the cut.

~~~sh
# Run from the directory containing this note.
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
py=python3
set -e
"$py" -B finite_hybrid.py > finite.log
"$py" -B joint_checks.py > audit.log
"$py" -B syndrome_cost.py > syndrome.log
"$py" -B witnesses.py > witnesses.log
"$py" -B diagnostic_bits.py > diagnostic.log
"$py" -B record_game.py > records.log
"$py" -B certify_records.py > certificate.log
"$py" -B certify_records.py --copied-only > copied_certificate.log
"$py" -B hybrid_game.py > hybrid_game.log
"$py" -B public_game.py > public_game.log
"$py" -B exterior_witness.py > exterior.log
"$py" -B deletion_front.py > deletion.log
"$py" -B feature_certificate.py > feature_certificate.log
~~~

## Appendix. Residuals by family

Each entry is the largest absolute hybrid balance residual in units of $10^{-15}$, over the three order conventions and all four $(j,\theta)$ settings, rounded **up** to two decimal places. The three columns for each family are the three retained sizes. Exact signed floating-point residuals and the two exterior components for every configuration are in the [complete table](hybrid_families.csv).

| Family | 1 | 2 | 3 | Family | 1 | 2 | 3 | Family | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.00 | 0.00 | 0.00 | 140 | 0.23 | 0.23 | 0.23 | 205 | 0.23 | 0.23 | 0.38 |
| 2 | 0.00 | 0.00 | 0.00 | 141 | 0.23 | 0.20 | 0.12 | 206 | 0.23 | 0.14 | 0.27 |
| 3 | 0.12 | 0.12 | 0.12 | 142 | 0.23 | 0.23 | 0.13 | 207 | 0.12 | 0.23 | 0.23 |
| 4 | 0.00 | 0.00 | 0.00 | 143 | 0.23 | 0.17 | 0.34 | 208 | 0.17 | 0.23 | 0.23 |
| 5 | 0.00 | 0.12 | 0.12 | 144 | 0.12 | 0.12 | 0.12 | 209 | 0.12 | 0.17 | 0.12 |
| 8 | 0.00 | 0.00 | 0.00 | 145 | 0.17 | 0.17 | 0.21 | 212 | 0.23 | 0.20 | 0.23 |
| 9 | 0.12 | 0.12 | 0.12 | 152 | 0.23 | 0.23 | 0.21 | 213 | 0.45 | 0.23 | 0.34 |
| 10 | 0.00 | 0.12 | 0.12 | 153 | 0.23 | 0.23 | 0.15 | 216 | 0.23 | 0.17 | 0.12 |
| 11 | 0.23 | 0.23 | 0.23 | 160 | 0.00 | 0.12 | 0.12 | 217 | 0.23 | 0.23 | 0.30 |
| 12 | 0.12 | 0.12 | 0.12 | 161 | 0.23 | 0.23 | 0.21 | 220 | 0.12 | 0.12 | 0.27 |
| 13 | 0.17 | 0.23 | 0.23 | 162 | 0.23 | 0.17 | 0.23 | 221 | 0.22 | 0.12 | 0.21 |
| 14 | 0.23 | 0.23 | 0.23 | 163 | 0.23 | 0.20 | 0.23 | 224 | 0.23 | 0.23 | 0.23 |
| 15 | 0.23 | 0.02 | 0.23 | 164 | 0.23 | 0.23 | 0.21 | 225 | 0.23 | 0.02 | 0.23 |
| 16 | 0.00 | 0.00 | 0.00 | 165 | 0.23 | 0.02 | 0.15 | 226 | 0.23 | 0.23 | 0.23 |
| 17 | 0.00 | 0.00 | 0.12 | 168 | 0.23 | 0.23 | 0.23 | 227 | 0.23 | 0.22 | 0.31 |
| 32 | 0.00 | 0.00 | 0.00 | 169 | 0.23 | 0.17 | 0.23 | 228 | 0.23 | 0.23 | 0.12 |
| 33 | 0.12 | 0.12 | 0.12 | 170 | 0.00 | 0.23 | 0.23 | 229 | 0.23 | 0.23 | 0.28 |
| 34 | 0.00 | 0.00 | 0.12 | 171 | 0.45 | 0.23 | 0.38 | 232 | 0.23 | 0.23 | 0.23 |
| 35 | 0.23 | 0.23 | 0.23 | 172 | 0.23 | 0.23 | 0.17 | 233 | 0.23 | 0.17 | 0.45 |
| 48 | 0.12 | 0.12 | 0.12 | 173 | 0.23 | 0.17 | 0.34 | 234 | 0.45 | 0.23 | 0.36 |
| 49 | 0.17 | 0.17 | 0.23 | 174 | 0.45 | 0.17 | 0.29 | 235 | 0.23 | 0.25 | 0.23 |
| 50 | 0.23 | 0.23 | 0.23 | 175 | 0.23 | 0.23 | 0.23 | 236 | 0.23 | 0.17 | 0.32 |
| 51 | 0.23 | 0.23 | 0.23 | 176 | 0.23 | 0.23 | 0.23 | 237 | 0.12 | 0.25 | 0.21 |
| 64 | 0.00 | 0.00 | 0.00 | 177 | 0.23 | 0.17 | 0.12 | 238 | 0.23 | 0.23 | 0.23 |
| 65 | 0.00 | 0.12 | 0.12 | 178 | 0.23 | 0.20 | 0.23 | 239 | 0.23 | 0.34 | 0.23 |
| 68 | 0.00 | 0.00 | 0.12 | 179 | 0.23 | 0.23 | 0.31 | 240 | 0.23 | 0.02 | 0.23 |
| 69 | 0.23 | 0.23 | 0.23 | 184 | 0.23 | 0.17 | 0.12 | 241 | 0.23 | 0.28 | 0.38 |
| 80 | 0.00 | 0.12 | 0.12 | 185 | 0.23 | 0.23 | 0.34 | 242 | 0.23 | 0.17 | 0.27 |
| 81 | 0.23 | 0.17 | 0.23 | 186 | 0.45 | 0.23 | 0.27 | 243 | 0.12 | 0.23 | 0.23 |
| 84 | 0.23 | 0.23 | 0.23 | 187 | 0.23 | 0.12 | 0.23 | 244 | 0.12 | 0.23 | 0.27 |
| 85 | 0.00 | 0.23 | 0.23 | 192 | 0.12 | 0.12 | 0.12 | 245 | 0.22 | 0.21 | 0.21 |
| 128 | 0.00 | 0.00 | 0.00 | 193 | 0.17 | 0.23 | 0.23 | 248 | 0.23 | 0.34 | 0.31 |
| 129 | 0.12 | 0.12 | 0.12 | 194 | 0.23 | 0.23 | 0.23 | 249 | 0.12 | 0.35 | 0.21 |
| 130 | 0.00 | 0.12 | 0.12 | 195 | 0.23 | 0.02 | 0.15 | 250 | 0.23 | 0.34 | 0.23 |
| 131 | 0.23 | 0.23 | 0.23 | 196 | 0.17 | 0.17 | 0.23 | 251 | 0.23 | 0.17 | 0.23 |
| 132 | 0.12 | 0.12 | 0.12 | 197 | 0.12 | 0.20 | 0.25 | 252 | 0.67 | 0.34 | 0.21 |
| 133 | 0.17 | 0.23 | 0.21 | 200 | 0.23 | 0.23 | 0.23 | 253 | 0.23 | 0.17 | 0.23 |
| 136 | 0.00 | 0.00 | 0.12 | 201 | 0.23 | 0.17 | 0.15 | 254 | 0.23 | 0.23 | 0.12 |
| 137 | 0.23 | 0.23 | 0.21 | 202 | 0.23 | 0.23 | 0.17 | 255 | 0.23 | 0.12 | 0.34 |
| 138 | 0.23 | 0.23 | 0.23 | 203 | 0.23 | 0.17 | 0.31 |  |  |  |  |
| 139 | 0.23 | 0.20 | 0.12 | 204 | 0.23 | 0.23 | 0.23 |  |  |  |  |

[Selected verification output](checked-output.txt)
