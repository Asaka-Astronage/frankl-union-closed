# Multiple cuts and the price of revealing a record

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**No tested strategy establishes a new frequency bound.** Raising only the copied-site price leaves a positive local score at .400 and a negative orientation term. Raising both prices to one rules out a positive score throughout the requested range in the full-receipt public pointwise test. Even these prices can be too low for the orientation inequality itself. For common words with three or more arms the obstruction is different. They need no orientation price, and the remaining gap near .391 is a genuine open question about local records and exterior fibres.

All logs are natural. The comparison is with the **pointwise** .389105 exclusion. A row construction may qualify at its focal read while other sites exceed the frequency cap. A family-wide theorem could use relations between those sites or transfer a surplus across records. The finite checks below include unrestricted uniform families precisely because their signed terms can be measured. At the proposed global cap the small-family test has no nontrivial inputs. [Receiving-cost report](../yz_squeeze_hybrid/README.md) · [Ceiling report](../yz_ceiling_probe/README.md)

## 1. Exact orientation accounting

Write \(P=\mathcal L(X_V)\), \(H_E=H(X_E\mid X_V)\) and \(C_Y=E\log|\mathcal F_{V,Y}|\). For uniform input,
\[
 C_Y-H_E=E_Y\log P-E_P\log P .
\]
The right side defines the fibre contrast in the nonuniform checks. The output must be supported. All union protocols below draw actual family members. \(K=X_V+Y_V\) is the base count vector. For a public value \(s'\) of \(S\), order all indices accordingly, and suppress \(S=s'\) on conditional entropies. Set
\[
 O_i=2I(X_i;X_{<i})-I(K_i;K_{<i}),\quad e_i=H(X_i\mid X_{<i}),\quad
 d_i=\big[\eta_L+(\eta_C-\eta_L)\Pr(i\in C\mid S=s')\big]O_i .
\]
Here \(O_i\ge0\) by data processing from the ordered pair at the site and its ordered past. The joint base law is independent of the public randomization. Weighting its orientation debit this way is valid even when the returned-word law depends on the unobserved mask.

Let \(Q\) denote the input omission forecast at a word prefix, \(D=K_{<i}\), \(J=U_{<i}\). Define
\[
\begin{aligned}
P_i&=E d_B\big(\Pr(U_i=0\mid D,J)\Vert Q(J)\big)+I(K_i;J\mid D,U_i),\\
S_i&=H(U_i\mid D)+P_i-e_i-d_i,\\
\ell_S&=E_S\sum_i I(U_i;K_{>i}\mid K_{\le i},S),\\
K_{\rm mod}&=E_S\sum_i d_i-\mathrm{TC}(U\mid K,S)-\ell_S .
\end{aligned}
\]
Then \(0=C_U-H_E+K_{\rm mod}+E_S\sum_i S_i\). To verify, subtract the conditional word cross entropy from the local sum before the \(e_i,d_i\) debits. The difference at a site is
\(H(U_i\mid K_{\le i})-H(K_{\le i},U_{\le i})+H(K_{<i},U_{<i})+H(K_i\mid K_{<i})\).
After summation this is \(\sum H(U_i\mid K_{\le i})-H(U\mid K)\), exactly \(\mathrm{TC}+\ell_S\). In particular the leakage has a minus sign in the exterior. For weights \(B,L_r,w_u\), the exact exterior in this normalization is
\[
 X=B(C_G-H_E)+\sum_r L_r(C_{W_r}-H_E)+\sum_u w_u(C_u-H_E+K_u).
\]
The base site sum is its word cross entropy minus \(H(P)\). Its paired allocation at a site is \(H(G_i\mid K_{<i})+R_i-e_i\), with \(R_i=\mathrm{CE}_i(G)-H(G_i\mid K_{<i})\). Ordinary pools retain their original \(A_j=h(2^{-j})/\log2\).

| Published information | Copy probability used in \(d_i\) | Law used to compute \(P_i,\mathrm{TC},\ell\) |
|---|---|---|
| Fixed order, hidden mask | \(\theta\) | Mix the word/count tables over masks first |
| Cut-first permutation alone | \(\Pr(\mathrm{Bin}(n,\theta)\ge k)\) at rank \(k\), starting at 1 | Mix the prefix cuts given this permutation |
| Permutation and mask | 0 or 1 | Compute within the actual mask and order, then average |

The binomial statement uses random uniform orders within the two parts. With arbitrary independent, unequal inclusion probabilities use the actual posterior. Averaging entropies of public-mask tables in the first convention changes the identity.

### What the finite sums show

The following public-mask results use \(j=3,\theta=.53\). \(K_m\) uses \((1,A_3)\), \(K_1\) uses \((1,1)\), and \(X_m,X_1\) include the corresponding fibre at \(B=L=0\). Counts include every labeled nonempty \(V\). The empty projection has a single high word, zero fibre contrast and an empty site sum.

| Cube | Retained sites | Cases | Min \(K_m\) | Negatives | Min \(K_1\) | Negatives | Min \(X_m\) | Min \(X_1\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 363 | 0 | 0 | 0 | 0 | −.078187 | −.078187 |
| 3 | 2 | 363 | −.078810 | 207 | −.001878 | 24 | −.095572 | −.064441 |
| 3 | 3 | 121 | −.173775 | 94 | 0 | 0 | −.173775 | 0 |
| 4 | 1 | 19,836 | 0 | 0 | 0 | 0 | −.078795 | −.078795 |
| 4 | 2 | 29,754 | −.078810 | 24,684 | −.002830 | 6,252 | −.129481 | −.116570 |
| 4 | 3 | 19,836 | −.173775 | 19,040 | −.007598 | 732 | −.173775 | −.064441 |
| 4 | 4 | 4,959 | −.266518 | 4,878 | 0 | 0 | −.266518 | 0 |

At \(|V|=3\) in the three-bit cube the fixed, permutation-only and public-mask minima of \(K_m\) are −.145662, −.203587 and −.173775. The respective maximum leakages are .00607720, .00215526 and .00711095. Raising a price transfers a debit and leaves the leakage unchanged. The exhaustive four-bit public maximum leakage is .01185054. For fixed and permutation-only chains, even \((1,1)\) gives negative \(K\) with empty exterior in four and seven three-bit families respectively. The CSVs contain the individual residuals, orientation debits and both price choices. Four-bit exhaustive public sums reuse isomorphic labeled cases only after averaging the internal orders. Three-bit and sampled four-bit tables · Exhaustive four-bit tables · Aggregates · Four-bit aggregates

### Why no pair of fixed prices can guarantee \(K\ge0\)

Take the uniform family \(\{0,1,3,5,6,7\}\) with the two low bits retained. Their fibre sizes at \(00,01,10,11\) in integer order are \(1,2,1,2\), so both input bits and both count coordinates are independent. Every \(O_i\) vanishes. At empty cut and double split, the two possible exterior receipts leave lists of first-arm high words \([0,3]\) and \([0,1,1,2,2,3]\) with masses \(1/4,3/4\). At \(j=3\), the probability both output bits omit is \(5/144\). Each marginal omission probability is \(1/8\). The resulting positive conditional total correlation contributes at every \(\theta<1\). All other contributions to \(\mathrm{TC}+\ell\) are nonnegative. Thus **even arbitrarily large finite prices cannot ensure the sign of \(K\) alone**. On this example the fibre helps, giving \(X_1=+.048663\) at the tested cut.

To isolate a loss without any receipt dependence beyond the copied word, put masses \((41,21,21,17)/100\) on the two-bit cube. Both occurrence rates are .38. Make this an exact uniform UC projection by putting one all-present private-tag word in every fibre and supplying its remaining multiplicity with distinct single-missing-private-tag words. There are 96 private tags and 100 members. At any split the base members differ, so their exterior union has all tags. At an even count the high word is determined. This example works also with the high-count-only sampler.

Write \(D=569/2500\) for the double-split probability and \(x=697/1138\) for the conditional diagonal-pair probability there. Set \(o=\log2-h(x)\), \(a=2^{-j}\). The whole input orientation budget is \(Do\). In a singleton public cut the copied coordinate is fair on a split. Conditional on its value, the late omission probabilities at double split are \(x^j,(1-x)^j\), in either order. The total-correlation cost divided by \(D\) is
\[
 g_j=h((x^j+(1-x)^j)/2)-[h(x^j)+h((1-x)^j)]/2.
\]
At full cut the cost divided by \(D\) is \(o\). At empty cut it is \(I_0\), the mutual information of two bits of omission \(a\) and joint omission \((x/2)^j\). Leakage is zero in these three cut-first cases. In particular for unit prices the averaged deficit is
\[
 D\{2\theta(1-\theta)(o-g_j)+(1-\theta)^2(o-I_0)\}.
\]
At \(j=3,\theta=.9\) this is **−.0002065362127536**. With \(\eta_C=1\) the late price must be **at least 1.1871465367** just for this averaged experiment. On the singleton mask the necessary price is 1.2397479973. As \(x\to1/2\), Taylor expansion gives \(g_j/o\to j^2/(2^j-1)\). Bias in the late orientation can be amplified by the union of the conditional completions. The private tags violate the global frequency cap. [Directed signs and exact UC lift](witnesses.py) · Results

For the locked arm \(U=X^1\), the local column is exactly \((1-\eta_i)O_i\). In the two-word family \(\{0^n,1^n\}\), any nonempty copy locks every coordinate of a split pair. Public leakage and all fibre differences vanish. On such a mask, the first site has zero debit and each subsequent site has \(O_i=(\log2)/2\). The actual orientation cost is \((n-1)(\log2)/2\). With \(\eta_C=1\), each subsequent late site therefore contributes \(- (1-\eta_L)(\log2)/2\) to \(K\). The exceptional empty cut has probability \((1-\theta)^n\), so any fixed \(\eta_L<1\) fails for large \(n\) at **every fixed interior cut density**. Every ordinary return has \(K_j=0\) here. This kills the mask-priced mixture at any positive hybrid weight as a universal exterior inequality on unrestricted uniform families. The repeated columns fail the paper's dominance selection.

### How much dependence is available?

For public cut-first order let \(O_C=\sum_{i\in C}O_i,\ O_L=\sum_{i\notin C}O_i\). Let \(\Gamma'\) be the conditional total correlation **between the \(j\) late arm vectors**, given \(K,X_C,C\). Under full-receipt resampling these vectors are iid given the additional \(Z_E\). Thus
\[
 0\le\Gamma'\le (j-1)I(X^1_L;Z_E\mid K,X_C,C).
\]
This follows by expanding the total correlation as \(j-1\) successive mutual informations and applying conditional data processing. The high-count-only version has \(\Gamma'=0\). The total dependence calculated *before* giving the cut word includes an extra \((j-1)H(X_C\mid K,C)\). The ordinary B.1 fibre derivation uses separate swaps of each return. A separate swap generally breaks the common-copy condition, so the coefficient of this extra entropy cannot be imported from B.1.

A sufficient orientation bound, including the entire future-count loss, is
\[
 \mathrm{TC}(U\mid K,C)+\ell_{\rm public}\ \le\ E[O_C+j O_L]+\Gamma'.
\]
Here and below conditional quantities include the independent within-cut order where relevant. Given \(K,C\), take a reference of independent fair orientations on split sites, once on each copied site and independently for all \(j\) late arms. The output reference factors across sites and depends locally on \(K_i,C\). Its cross entropy per bit dominates \(H(U_i\mid K_{\le i},C)\). Output divergence against this reference therefore dominates \(\mathrm{TC}+\ell\), and is bounded by divergence before applying the union map. With \(b_C=\sum_{i\in C}H(X_i\mid K_i)\) and \(O=O_C+O_L\), the latter divergence averaged over counts is
\[
 jO-(j-1)[b_C-H(X_C\mid K,C)]+\Gamma'.
\]
Since \(b_C-H(X_C\mid K_C,C)=O_C\), the assertion follows. This gives a clean orientation price \((1,j)\) for high-count-only copying. Full-receipt copying also needs the indicated dependence payment. **Neither conclusion pays the fibre.**

Granting the entire \(\Gamma'\) as a diagnostic credit, the empirical minimum late price at \(\eta_C=1,\ j=3,\theta=.53\) over the three-bit uniform tests is .927440 (maximum of the familywise required lower bounds). Even that small-sample floor is far above \(A_3=.543564\). It is below the necessary price on the exact 100-member example. A universal optimal price with a proved fibre transfer is unknown. Conditional dependence enumeration

## 2. Public local games with exact ordinary receivers

Use \(s=1-p,\ \gamma=2s-1,\ a_j=2^{-j},\ \nu_j=2sa_j/\gamma-1,\ B=T+\sum w_j\nu_j,\ L=\gamma T\). Require \(B,T,w_j\ge0,\sum w_j=1\). In hybrid experiments these are the inherited comparison prices, with no assumed exterior theorem. Write \(t=\theta,r=1-t,\ b=m/q,\ e=bh(q),\ u=b^2h(q^2),\ d_0=h(m^2)-h(m),\ c=m(1-q)\log(q/(1-q))\). Write \(F_j\) for the informative parity column, \(H_j=h(m^2+2a_jm(1-m))-h(m)\), \(O=2(h(m)-e)-I_K\). With \(v=b^2,\ z=2mq/(m+q)\),
\[
 F_j=v h(q^2+2a_jq(1-q))+(1-v)h(a_j z)-e-A_j O+\mathbf1_{j=2}P_2 .
\]
\(I_K\) is the count entropy difference from the two cells \((q^2,2q(1-q)),(0,z)\) of masses \(v,1-v\), listing zero and split probabilities. \(P_2\) is the exact returned-xor information price
\((1-v)[(1-z/4)h((1/2-z/4)/(1-z/4))-(3z/4)h(1/3)-(1-z)\log2]\).
The parity pilots and common forecasts are the calibrated limiting experiments of the supplied report.

Let \(J=h(tm+rm^2)-th(m)-rh(m^2)\), \(\bar\eta=t\eta_C+r\eta_L\). The inherited public rows after repricing are

| Row | Base | Common | Ordinary \(j\) | Hybrid \(j\) |
|---|---|---|---|---|
| Product with copied key lock | \(d_0\) | \(J+r d_0\) | \(H_j\) | 0 |
| Informative prefix copied | \(u-e\) | \(r c\) | \(F_j\) | \((1-\bar\eta)O+r b c(1-2a_j)\) |
| Informative prefix unexposed | \(td_0+r(u-e)\) | \(J+r(u-e)\) | \(tH_j+rF_j\) | \(r[F_j-(\eta_L-A_j)O]\) |

The copied correction applies to the **focal** site's price, even if its entire informative history is copied in both reads. The late \(O\) survives as long as \(\eta_L<1\).

| \(p\) | Original public rows, \((1,A_j)\) | Extra lock and disclosed rows, \((1,A_j)\) | Original rows with additional arity floor |
|---:|---:|---:|---:|
| .389105 | +.00522422 | +.00474879 | +.00124309 |
| .391 | +.00484085 | +.00439100 | −.00798612 |
| .395 | +.00407042 | +.00367408 | −.01794731 |
| .400 | **+.00318494** | **+.00285413** | −.02583755 |

At .400 the enlarged fit has \(t=.921078992,\ w_{\rm ord,2}=.2107810715,\ w_{\rm hyb,14}=.7892189285,\ T=.6835393722,\ B=0\) up to roundoff. Its active rows are the unexposed and copied-lock rows at \(q=.8521444374\). The arity floor in the last column is a sensitivity test charging \(\sum w_j(j-1)(1+2a_j)\) also to hybrid weights. Its derivation belongs to the ordinary protocol. The first column directly answers the question about the old +.01289 figure. The remaining positive margin still uses an underpriced late orientation. Public optimizations · Additional records and weights

For the extra copied-lock row, attach an independent single-rail parity key and exterior tags for the unordered pair of (key, target) labels. All key coordinates are previously copied. More independent key parities make a discriminating copied label overwhelmingly likely. Given raw counts and the old target pair, exchanging key arms preserves the new receipt likelihood. Long single-rail OR blocks hide the returned key parities even for two draws. Thus the ordinary columns persist, while the copied hybrid prefix is the selected prefix and its late target is locked. The late increment \(rbc(1-2a_j)\) disappears. Additional full-pair-disclosure rows use two atoms, three atoms and successively revealed live indicators. In the full-disclosure ordinary experiment the word is an original with probability \(2a_j\), otherwise its union. The input/union mode is readable from independent nuisance frequencies. This gives the column \((1-2a_j)b_G+(2a_j-A_j)O+2m(1-m)[h(a_j)-2a_j\log2]\), where \(b_G=H(G_i\mid G_{<i})-e_i\). For an unexposed common marker core we pool its actual late word/count-free forecast over the unseen masks. A reference forecast calibrated to this pooled posterior includes the cost of missing the mask. These supplementary numerical rows are unnecessary for the exclusion below.

Using separate copied single-rail parity keys per core coordinate also tests the partial-rail ordinary receivers. Keep 0, 1, 2 or 4 complemented syndrome blocks, or the fully complemented limit. Their base cost increases by the measured partial-rail receiver, and the two-return xor price changes with the revealed projection. Each new key bank binds only its own core bit to its parity labels. With the banks previously copied, the hybrid locks all core bits and the observed key prefix. Long single-rail OR blocks hide the key parities from the ordinary receiver. The unexposed common word retains its partial-rail joined-prefix allowance. Adding these columns gives margins +.00473429, +.00436914, +.00363794 and **+.00280290** at the four frequencies in the table. At .400 the fit has ordinary two-return weight .20962815, hybrid 14-return weight .79037185, cut .92172690, T=.68846446 and B=.00319613. The third active row is the copied record with zero complemented blocks. This fit also fails the empty-exterior repeated-word test. Partial-rail rows and duals

### Directed unit-price exclusion

For \(\eta_C=\eta_L=1\), the informative hybrid columns divided by \(r\) are \(b c(1-2a_j)\) and \(F_j-(1-A_j)O\). The locked-product column is zero. Eliminate \(T\) using the price equation. If a row is \((b_0,c_0,f_j)\), its ordinary column becomes \(f_j+(\gamma-2sa_j)c_0\), and its \(B\) column is \(b_0+\gamma c_0\). For a hybrid column divide the result by \(r>0\). A nonnegative multiple of \(r\gamma T\) may be added before this division. This scaling matters close to full copy, where the optimal unscaled value can approach zero.

The checker bounds \(J/r\) by a secant of \(h\) including its limiting derivative. For each frequency/cut box it tests rounded, nonnegative adversarial weights against every column by outward Decimal arithmetic. A continuity enclosure covers all \(j>40\). All of the following closed boxes passed, with counts in order: 237 on .389105–.38913, 112 on .38913–.3893, 36 on .3893–.390, 14 on .390–.392, 7 on .392–.400, 2 on .400–.420, and 1 on .420–.500. The least separation across these accepted scaled column bounds exceeds \(1.66\,10^{-7}\). At zero cut the hybrid is ordinary with an extra nonnegative debit. At full copy it is exactly the identity with zero site contribution. The ordinary full/empty prefix endpoint tests still apply. One can attain the zero endpoint by mixing identity arities with \(T=B=0\) in this range. The price formula itself requires \(p<.5\).

Thus **no strictly positive uniform pointwise margin for \(p\ge.389105\)** in this public mixed game, also for any componentwise larger orientation prices. This proof needs no arity floor. It does not identify the first \(p\) where positivity fails. [Checker](certify_unit.py) · Accepted boxes

### Fixed order with the focal mask hidden

On the initial complete-disclosure grid alone, the .400 unit-price mixed value is still +.0179580. This has a different explanation from the public grid. There is a stronger fixed-order obstruction which needs only one late forecast law.

Take \(m=.610895,q=.70\), using the calibrated long, complemented parity blocks, live-syndrome tags and diagnostic pairs of the earlier receiving experiment. Place the target after the informative and receiver-calibration prefix. For **each** core bit, including the target, add a separate long bank of independent fair bits **after** the target, and use a disjoint exterior one-hot encoding of (that bank's complete value, that core bit). Given the bank's counts and its unordered labels, its likelihood is unchanged by exchanging just the two bank vectors and the assignments of that core bit. The banks are independent. Given the original counts and receipt, the new receipt therefore leaves the ordinary first-arm *core* posterior unchanged. No bank is read by the ordinary target receiver. On a positive-density cut, one copied split in each distinguishing bank identifies the selected core bit. At fixed core size \(d\), length \(N\) suffices with error at most \(d(1-\theta/2)^N\). The hybrid on the entire read becomes \(X^1\). Its unit-price site score tends to zero. This argument does not require the target to be predictable from the bank bits under the input law. The informative data are in the exterior tag jointly with the counts.

The common protocol ignores the tags and its copied bank bits are independent noise. On a late target, the two live indicators have probability \(b^2\) of both being live. Long blocks with some completely uncopied rail pairs retain hidden syndromes in the copied prefix. If the target itself is copied and absent, both syndromes are live. If it is copied and present, their conditional live probability per draw is \((b-m)/(1-m)\). The joined prefix reveals the xor of the two syndromes, so in the diffuse-label limit its zero xor distinguishes two live completions, up to vanishing collisions. Zero output at the target requires both live. Consequently a receiver using just this flag has entropy
\[
 v_\theta h(z_\theta/v_\theta),\qquad
 v_\theta=(1-\theta)b^2+\theta[m+(b-m)^2/(1-m)],\quad
 z_\theta=\theta m+(1-\theta)m^2 .
\]
It suffices to calibrate the common forecast to this flag to obtain an **upper** on the adversarial common column. Input, base and finite ordinary arities can use their existing receiver forecasts. If the common and an ordinary one-bit nuisance density coincide, add independent diagnostic pairs with an always-active unordered pair tag for each group. The common word uses independent nuisance coordinates, whereas the ordinary joint double-omission probability in such a group is \(1/16+3a_j/8\). At \(\theta=2a_j\) their difference is \(a_j(1-2a_j)/8>0\). This separates typical prefixes without informing the target. As in the source construction, make the input edits on atypical prefixes, clip the forecasts first, and take the bank limit at fixed core size. For a countable strategy approximate its mass by finite support at fixed clipping. Close the rational support and take the uniform private-tag lift for the limiting local test.

At this single eligible rate \(e=.53310564\). The base is below −.00534477 and every ordinary column is below −.00534477, including the arity tail. The common upper \(v_\theta h(z_\theta/v_\theta)-e\) is below **−.00399067** on 1,024 directed cut intervals. This construction works at each fixed interior \(\theta\), with the size of the law chosen after \(\theta\). Exactly at \(\theta=1\) the true common word and hybrid are the input. At \(\theta=0\) use the ordinary parity experiment directly. Since \(m\ge1-p\) throughout \(p\ge.389105\), nonnegative \(B,L\) cannot give strict positivity there with unit-price hybrids. This is a fixed-order sitewise obstruction, not a substitution of hidden-mask terms into the public certificate. The numerical replay also includes the two hidden parity and gated-pilot columns of the reference implementation. Original-core sensitivity · Enlarged hidden grids · One-row interval proof

## 3. Common words, several cuts, and exterior charges

For a \(k\)-arm common word sample \(X_C\) from the input, draw \(k\) conditionally iid retained completions, and form their union. There is no count orientation and no future-count loss. In a product law the omitted marginal is \(\theta m+(1-\theta)m^k\). On a general law its late omission probability is \(E[(m^C)^k\mid\text{public record},M_i=0]\), with \(m^C=\Pr(X_i=0\mid X_C,C)\).

Here is a paired form that keeps the exact common receiving charges. At fixed exposure priorities let \(\mathcal H_i\) be the exposed earlier mask bits. Put \(p_\sigma(w,M)=P(w)\prod_i p(M_i\mid w_i,\mathcal H_i)\), using the **actual \(k\)-arm channel** for each mask likelihood. Sum future masks backwards to normalize. Read first the masks and copied bits in exposure order, then the remaining bits in reverse exposure order. Use \(d_i^{tr},D_i^\sigma\) for the stopped and late conditional divergences against this law. Then
\[
 H_E-C_{W_k}
 =\sum_i E\left[d_i^{tr}+I(M_i;W_i\mid\mathcal H_i)
  +r_i E\{D_i^\sigma+H(W_i\mid W_{<i},C)-e_i^L\mid\mathcal H_i,M_i=0\}\right].
\]
Here a conditional information inside the expectation denotes the information at the specified mask record, \(r_i=1-\theta_i\), and the public priorities enter all the conditionings. At a late read the entropy in braces can be further split as \(E h(\prod_{b=1}^k Q_{b,i})+g^W_{k,i}\), with \(Q_{b,i}\) the input forecast given the full individual predecessor history (which contains \(C\)). The nonnegative gap is the information in those histories beyond their joined prefix. The copied-bit conditional entropies cancel the identical input prefix entropies. The remaining proof is the KL chain rule: \(D(W\Vert P)+I(W;M)=D((W,M)\Vert p_\sigma)+\sum I(M_i;W_i\mid\mathcal H_i)\) at fixed exposure order. On a record the last information is \(h(\theta_i m+r_i y)-\theta_i h(m)-r_i h(y)\) for the actual late omission \(y\).

The paired checker generates and normalizes the reference, projects both laws onto each node of the stopped and late tree, and calculates the late joined entropies. It covers \(k=2,3,4,6,12\), every \(V\) in all 121 three-bit families, 12 sampled four-bit families and tilted nonuniform laws. It checks constant and coordinate-specific probabilities. All balances and reference-chain residuals are below \(10^{-14}\). A separate branching check draws two middle branches given a common prefix and two independent tails per middle branch. The effective arities are \(1,2,4\); its actual word uses the two conditional union convolutions successively. Its largest residual is \(1.06\,10^{-15}\) on the stated sample. Paired results · Branching results

### Which exterior budget does the source actually provide?

The exact additive change when replacing a common word at coefficient \(L\) is **\(L(C_{W_k}-C_{W_2})\)**. At multiple coefficients the common part is \(\sum_r L_r(C_{W_{k_r}}-H_E)\). There is no \((k-1)\lambda\) count-resampling charge on a common word. The explicit source charge \((j-1)(1+2a_j)\lambda\) belongs to an **ordinary return of arity \(j\)** in the endpoint comparison. The published weighted charge is \(2.47\lambda\). Further mark prices and gate comparisons are required even after paying that amount.

Proposition 8.6, equation (8.3) and Lemma 8.7 deal with the independent pair's cross entropy on the dominated sites. **Remark 8.8 expressly excludes \(C_W\) from this transfer.** Proposition 8.9 uses an exterior continuation of the common arms to lower-bound \(C_W\) by its gate scores. Appendix B.2 gives a comparison at \(p=.38880,\ T\in[9.55,9.66]\), its specified \(\theta\), and \((w_2,w_3)=(.03,.97)\). Its estimates use additional numerical hypotheses. Nonnegative combinations of valid complete exterior inequalities remain valid. A bound at a particular cut and set of prices does not supply all those inequalities at other cuts, arities and prices. [Primary text, §§4, 8 and Appendix B.2](https://hexagonmath.org/2612.01098v1)

There is a general gate for \(k\) arms. At a tuple of exterior predecessor histories with input omission marginals \(x_1,\ldots,x_k\), a joint continuation may choose its all-omission probability anywhere in
\[
 [\,\max(0,\sum_b x_b-k+1),\ \min_b x_b\,].
\]
The upper endpoint uses nested omission events. The lower endpoint follows by arranging the complements consecutively around the unit circle, and mixtures fill the interval. Choose any coupling with the prescribed marginals and update all histories. The expected sum of the resulting binary union entropies conditioned on *all* preceding histories is at most \(H(W_E\mid W_V)\le C_{W_k}\). A computable sufficient lower bound can optimize this sum recursively, adding \(h(\Pr(\text{all omit}))\) to the expected value at the child histories. The child-history distribution matters. Simply substituting \(k\) into the two-arm gate scores would omit it. I do not have a lower bound from this gate sufficient for the positive local fits.

The one-survivor family in the supplied report makes this distinction quantitative. Its two fibre sizes are 160 and 96 and \(m=5/8\). At its only retained site \(C_Y-H_E=(\Pr(Y=0)-m)\log(5/3)\). Hence the exact common cost is \(r(m^k-m)\log(5/3)\), strictly negative for every \(k\ge2,\theta<1\). At \(\theta=.53\) its values for \(k=2,3,4,12\) are −.056271, −.091440, −.113420, −.149202. The base coefficient is also negative. The original survivor selection really does leave one site here, but its exterior frequencies are high. A common-arm proof using the cap on the exterior is a substantive missing step.

**Keeping the source return weights and \(T\)-range gives an especially simple answer.** Every proposed common arity and mixture has homogeneous gain at most \(D=\log2-h(m)\) per unit of \(L\). \(W_2\) alone attains this in the crossing region. At \(m=s\) the envelope is \(Bd_0+\gamma T D+\sum w_j H_j\). The \(T\) slope is negative at the crossing, hence \(T=9.55\) is optimal there. Outward signs bracket the homogeneous endpoint between **.38886678438 and .38886678439**. For every greater \(p\) above the upper bracket, retain \(m\) at the upper-bracket value: \(B=T-1+2s\bar a/\gamma\) increases as \(s\) falls, \(d_0(m)<0\), and \(\gamma T D(m)\) decreases. Just below the bracket the intercept has a positive witness. At .389105 the envelope at \(m=s\) is already −.00292328. Reopening the prices, as in the games below, requires redoing the exterior. Directed bracket

### \(W_2\) at a distribution of cut densities

Consider the three public obstruction rows of §2 with ordinary returns. Use a probability measure \(\beta\) over densities, give the common channels \(T_r/T=\beta_r\), and pair the base and ordinary reads using this same measure. This implements a random cut-density draw with shared prices. For each of these rows the base and ordinary columns are affine in \(t\). The common copied column is affine, and the homogeneous and unexposed common columns are concave: their sole nonlinear term is \(h(m^2+t(m-m^2))\). Thus on **every one of the obstruction rows** the strategy with the single density \(\bar t=\int t\,d\beta\) scores at least the mixture. Point masses are allowed. The supremum of this row game is exactly unchanged, including for continuous \(\beta\). This argument does not require the common exterior to be safe.

The numerical crossing is **.3891008364** on our parity rate grid, with \(\bar t=.540733,T=4.58066,B=3.92494,w_4=1\). The two unexposed active rates are .6842704 and .8554700. The old interval verifier at \(\bar t\) therefore gives the same **.389105 exclusion for the integrated row game**, for every ordinary arity and every cut distribution. The earlier homogeneous exclusion covers the rest of the range above .413052; the unit-price certifier here also includes the ordinary columns throughout. This establishes an upper bound when the proof requires these rows. There is no matching lower certificate on all public records. Rerun interval log · Multi-cut LP

How the experiments are paired matters. If one proves a separate pointwise inequality conditional on the public density label, each label must already pass. For simultaneous sums of records the preceding Jensen result applies to the indicated functions with the same weights. To realize several interior cuts on one parity core, the fully copied record uses already exposed copied informative bits in every component. On the unexposed record typical copied nuisance bits and typical early-exposed late nuisance bits have positive joint mask probability for any finite list of interior cuts. Long parity blocks still hide the copied label at each such cut. Reference-typical hidden-bank densities can distinguish distinct interior densities, allowing different calibrated priors. A proof requiring a single shared priority vector with constrained endpoint records, or an actual continuum of coupled records, still needs its simultaneous record-realization argument. The Jensen inequality is exact for the displayed row functions including their endpoints; it does not prove this coupling claim for every implementation.

If only \(\{T_r\}\) are changed and G and the returns use **a different read law**, the Jensen reduction has a different early fraction on the base and pool. A test allowing a separately free early fraction gives **+.0004490 at .391**, with ordinary early fraction .99327 and common cut .375. This is a relaxed same-record matrix, not a witness for the joint experiment. It illustrates why specifying just the total \(L\) does not specify a multi-cut minimax. A nested branching word is also different from a mixture of words. Separate-order calculation

### Higher common arities and an all-arity certificate

On the homogeneous row write \(z=t m+(1-t)m^k\). On the fully copied informative row the common upper column is
\[
 (1-t)m(1-q^{k-1})\log(q/(1-q))
 =(m-z)\frac{1-q^{k-1}}{1-m^{k-1}}\log(q/(1-q)).
\]
All informative prefix bits are copied, so the input reference at an \(x\)-prefix is \(x\) and the late bit has omission \(x^k\). Subtracting the original input entropy gives this formula after averaging \(x=0,q\). For \(q\ge m>1/2\) it is at most \((m-z)\log(q/(1-q))\). On the homogeneous row the column is \(h(z)-h(m)\). Consequently **even when mixing different common arities and cuts**, replacing their \(z\)'s by their mean upper-bounds these two classes of rows. The shared base and ordinary columns on these tests are independent of the common arity. This envelope allows every \(0\le z\le m\). At an isolated zero cut one can take the full informative late read and calibrate \(W_2=G\) as in the supplied report. For \(k\ge3\), calibration to its constant omission mean gives the allowance \(h(m^k)-e\), bounded by \(h(m^3)-e\) and by the copied allowance on the rates used by the certificate. All comparisons here concern the copied/homogeneous row test. The simultaneous-record qualification for mixtures above also applies here.

The directed LP eliminates \(T\), checks the \(B\) coefficient and every ordinary column, and optionally substitutes \(B=B_{\rm free}+\sum w_j(j-1)(1+2a_j)\). The arity tail uses a floor of 40 for \(j\ge41\), relaxing the constraint. With free \(B\) it excludes all **\(p\ge.39608\)**. With the ordinary arity floor it excludes all **\(p\ge.39446\)**, in both cases for \(p<.5\). The finite copied-row envelope crosses numerically at .39606555 and .39444511 respectively. These are upper tests on even the higher-arity proposals, independent of any winning exterior estimate. In particular a .400 claim with freely optimized prices already fails this common-word test, and a .395 claim fails it when the ordinary arity charge is paid in this way. [Certificate](certify_common.py) · Directed log · Numerical envelope

| Finite adversarial matrix | Common arities | Ordinary arity floor | Numerical crossing |
|---|---|---|---:|
| Receiver-free, nested live rates | 2 through 6 | without / with | .39093681 / .39093681 |
| Parity copied/unexposed, ordinary receivers retained, all-live flag in common prefix | 3 | without | .39149291 |
| Same | 4 | without | .39207696 |
| Same, cut and common-arity distribution | 2,3,4,5,6,8,12 | without / with | .39480489 / .39370490 |
| Pooled constant late forecast on unexposed higher-arity parity row, plus disclosed multi-atom records | 3 / 4 | without | .39159533 / .39207696 |
| Same, one cut | 2,3,4,6,12 | with | .39370490 |

The first line uses a finite rate grid with \(a'\le c\le q\), \(y=mc^{k-1}\), fine late entropy \(y h(q^k)/q^k\), and the exact rank \(h(tm+ry)-t h(m)-r h(y)\). It omits receiver gains by definition. The other matrices retain the ordinary returned-xor price. On an unexposed record with hidden copy label, the fine late entropy is \(b^k h(q^k)\). Treating that as the joined entropy requires that the joined prefix reveal whether all \(k\) arms are live. The ordinary two-rail xor argument only proves this for **two** common arms. The flag lines above explicitly assume the statistic for \(k>2\); they are model comparisons. In the final two lines we remove that assumption and use the larger parity allowance \(h(tm+r m^k)-t h(m)-r e\). The separate disclosed-core columns compute their posterior on the actual joined marker word. None of these numerical optimizations supplies a rigorous lower bound over all histories. In particular the .39055070/.39075806 receiver-free crossings of the prior probe and the above numbers use different sets of rows.

For example, at .391 with \(k=12\), \(t=.757709802,\ T=1.95691054,\ B=2.00265090,\ (w_2,w_3)=(.49734910,.50265090)\), the finite ordinary-floor matrix has margin +.00839292. The active rows are homogeneous and copied \(q=.85490008\). At its .39370490 crossing, \(t=.73569879,\ T=1.81541007,\ B=1.93280073,\ (w_2,w_3)=(.56719927,.43280073)\), with homogeneous and copied \(q=.85408145\) active. The \(k=3\) flag fit at .391 has \(w_3=1,\ t=.64970801,\ T=3.14337,\ B=2.84176\). Neither the full marked exterior constraint nor all continuous nested and partially informative records have been certified at these parameters. Parameters, active rows and margins · Additional shared-forecast tests

## 4. Partial receipts, unordered cuts, and adaptive probabilities

For the full high-count-only protocol the sampled variable has law \(P(X_V\mid K_V,X_C)\). For the disjoint-count protocol it has law \(P(X_V\mid K_{V\setminus C},X_C)\). The experiment first takes the conditioning data from the base pair and then takes independent draws, including its first draw. For the latter sampler, the original \(K_C\) can still be kept as an *analysis* variable in §1. The table for the joint law is
\[
 p(K,U\mid C)=\sum_d p(K,d\mid C)\,\mathcal L\big(\vee_{a=1}^j X^a_V\mid d,C\big),
\]
where \(d\) is precisely the data given to the sampler. The independent draws in this formula are conditional on \(d,C\). Forcing the first draw to equal the original base arm while retaining its private \(K_C\) would change this analysis coupling. The output fibre always uses the actual unconditional output distribution. It remains in the balance with coefficient one.

Removing \(Z_E\) prevents an exterior tag from directly selecting an orientation. The retained data can do it by themselves: in \(\{0^n,1^n\}\) one copied split identifies all remaining bits even with disjoint counts. With two high bits and arbitrary positive input mass the conditional late-bit law on a split can also be biased without any exterior receipt, as the exact counterexample in §1 shows for high counts. On a one-site survivor the high-only and disjoint protocols both have omission \(t m+r[m^2+2a_jm(1-m)]\). The one-survivor fibre counterexample therefore defeats both unrestricted sign claims at any interior cut.

The base contribution still contains \(C_G-H_E\). It can still be decomposed using the *base pair's* \(Z_E\), giving \(C_G=L_E+\lambda+\Xi_E+I_0\). There is no license to insert the ordinary return's B.1 fibre identity into the **new** \(C_U\): its drawn arm pairs need not share the same \(Z_E\). In particular the support argument using identical exterior OR bits in B.1 Step 1 is unavailable. Neither deleting \(\lambda\) everywhere nor giving the new arm the old positive receipt transfers yields the new balance. Direct measurement of \(C_U\) avoids both errors.


For the **disjoint-count** sampler there is a stronger orientation result than the finite sign check. Use a public fixed cut and cut-first order. Conditional on \(K,X_C\), the selected late vectors are independent with conditional law \(P(X_L\mid K_L,X_C)\). The omitted \(K_C\) remains available in the *reference* calculation. Each late vector still respects its zero and double counts. In the fair-split divergence proof of §1, the joint source entropy is now \(H(X_C\mid K)+jH(X_L\mid K_L,X_C)\). Subtracting it from the same reference cross entropy yields
\[
 K_{(1,j)}\ \ge\ (j-1)I(X_C;K_L\mid K_C)+j I(X_L;K_C\mid X_C,K_L)\ \ge0 .
\]
This includes the late leakage and needs no \(\Gamma'\) credit. It holds after averaging the cuts. In particular both count-only hybrids can pay their orientation costs at these conservative prices. They still have the explicit negative one-survivor fibre. Direct single-mask comparisons on every three-bit projection and sampled four-bit projections give a minimum difference from the displayed lower bound above \(-4.0\,10^{-15}\) and a maximum signed identity residual below \(2.5\,10^{-15}\). Disjoint-count verification

A symmetric cut should specify which data are revealed. Coordinatewise \(K_C\) and the unordered pair of **whole** cut words are different. For instance \(\{00,11\}\) and \(\{01,10\}\) both have counts \((1,1)\). Whole-pair disclosure can create correlations across sites without assigning an ordered label. On a full cut with the whole unordered pair known, the \(j\)-union is a selected original with probability \(2a_j\) and otherwise the base union, counting the sampling modes even when words coincide. With counts alone at full cut the channel is the ordinary **high-count-only** return. If \(Z_E\) is also given, full cut recovers the ordinary full-receipt return. At empty cut with no receipt it is the independent \(j\)-fold union. At an interior cut these laws are generally different from ordinary returns on \(V\).

There is a cleaner signed allocation for \(K_C\)-only resampling. On the copied-set indices, which now carry *counts* rather than copied first-arm bits, apply the ordinary orientation identity on the projection \(C\). Its split probability is \(a_j\), with zero future-count loss there. Use the ordinary \(A_j\) on that projection. Given only \(K_C\) the returned orientations are independent between trials, so the ordinary Lemma 8.1 bound on that projection gives \(K_C^{\rm or}\ge0\). With additional \(Z_E\), it gives \(K_C^{\rm or}\ge-(A_j/j)\Gamma_C\). Follow this by the direct late increments \(\mathrm{CE}_i(U)-e_i\) in cut-first order. The early input cross entropy plus the late input cross entropy is the full cross entropy, so the exact exterior is \(C_U-H_E+K_C^{\rm or}\). There is no late count deficit in this allocation. The late local increments can have either sign. In particular one cannot simultaneously retain the old late entropy credit. On a product input the early omission marginal is \(m^2+2a_jm(1-m)\), the late one is \(m^j\). The sufficient inequality \(K_C^{\rm or}\ge0\) was checked directly in the count-only case, including nonuniform laws. [Separate early and late checker](compensation.py)

For comparison, using the *full original count* analysis ledger of §1 for all channels gives the following three-bit results at \(j=3,\theta=.53\). These are distinct allocations of the same overall word balance.

| Sampler data | Min \(K_m\), \(V\) full | Negative cases /121 | Max leakage, \(V\) full | Min \(X_m\) over two retained sites |
|---|---:|---:|---:|---:|
| \(K,Z_E,X_C\) | −.173775 | 94 | .007111 | −.095572 |
| \(K,X_C\) | −.173775 | 94 | .007111 | −.095572 |
| \(K_{V\setminus C},X_C\) | −.173775 | 41 | .009171 | −.095572 |
| \(K_C\) | 0 | 0 | \(<2\,10^{-15}\) | −.204466 |
| \(K_C,Z_E\) | 0 | 0 | \(<2\,10^{-15}\) | −.200734 |
| Unordered whole cut words | −.013398 | 10 | \(<2\,10^{-15}\) | −.204466 |


The same public full-count ledger was also run on **every four-bit family and projection for each of five partial/symmetric protocols**. Across all retained dimensions, the high-only and disjoint versions had negative mask-price orientation in 47,768 and 10,781 cases respectively, and zero negative unit-price cases at this particular cut. The maximum disjoint leakage was .01310566. Unordered whole cut words had negative unit-price orientation even in 33 families with all four sites retained. With symmetric counts plus exterior tags the maximum full-count-ledger leakage reached .03684078. Each protocol's per-case data are in its compressed CSV. High counts · Disjoint counts · Symmetric counts · Symmetric with tags · Whole unordered words

A deterministic rule \(\theta_i\) based on the input **law** gives independent but unequal mask bits. The paired common balance still holds with the actual mask likelihoods and site-specific \(r_i\). The checker used \(\theta_i=.2+.6\Pr(X_i=1)\); a separate record test used a clipped perturbation of the focal density by the difference in omission means. An adaptive rule based on the *sampled* history would require its conditional mask law, and the independence step in §1 need not hold. For degree-dependent rules the one-site-survivor fibre obstruction persists whenever the survivor is sometimes late. The homogeneous entropy cap persists at equal frequencies. These observations do not give a minimax for all functions of the degrees.

The finite partial-receipt game enumerates both public read types, input and output prefixes, and actual stopped/late reference costs on five product or marker laws, with \(j=2,3,4,6\). The markers have two or three possible rates, and some include nested prefixes. On that set alone the free-\(T\) LP is unbounded for **every** partial or symmetric channel tested. These finite inputs have large receiving costs: the base plus common column can be positive on every row. Fixing \(T=9.55\) gives finite values but does not fix the missing adversarial rows. This failure of the test is why the full-receipt .389105 certificate has not been assigned to a partial receipt by analogy. The old parity adversary uses its exterior receipt to calibrate the ordinary receiver, while the partial hybrid sees different conditioning data on the very same law. A complete simultaneous row for both channels is still needed. Exact marker-record results

## 5. Exterior and adversarial stress tests

All three-bit tests include 121 nonempty UC families, all seven nonempty retained masks and hence 847 labeled family/projection pairs per candidate. The exhaustive public four-bit test comprises 74,385 such pairs. The five additional public receipt protocols were also tested exhaustively, for 446,310 four-bit family/protocol/projection tests in all. The other four-bit checks use seeded samples and all 15 projections. Nonuniform checks use generalized fibre contrasts. Probabilities were summed over masks, input pairs and conditional unions, using finite floating-point arithmetic. The residual tolerances are checks of the derivations. Signs reported as interval-certified use the separate Decimal checkers.

| Candidate | Min \(X\), three-bit uniform | Negative /847 | Min \(X\), four-bit uniform sample | Negative /180 |
|---|---:|---:|---:|---:|
| .400 mask-price mixed fit | −.064296 | 273 | −.058677 | 79 |
| .400 mask-price fit with partial-rail rows | −.063868 | 273 | −.058882 | 79 |
| .391 common-3 fit | −.892515 | 132 | −.826397 | 30 |
| .391 common-12 fit with ordinary arity floor | −.687765 | 132 | −.622975 | 30 |

These use the actual \(B,L,w_j\) of the indicated fits, including the ordinary \(K_j\) and the common fibre. Across these mixed balances the residual bounds are below \(2.0\,10^{-15}\). Code 129 with all three bits retained already rejects the .400 exterior. Code 143 at \(V=4\) is the worst three-bit sample for both common fits. Testing the cap on the whole three- and four-bit catalogues gives **zero nontrivial uniform families** eligible at .391 or .400. Thus numerical success restricted to globally eligible small families would be vacuous, and the negative unrestricted results cannot serve as counterexamples under the cap. Per-candidate results including tilted laws

Three additional checks concern adversarial coverage.

- **All eligible zero/live rates at \(m=s\).** For rounded versions of the .400 mask fit and .391 common-3 and common-12 fits, directed subdivision covers every \(m\le q<1\) with \(m h(q)/q>.295\). At larger \(q\) the assumed focal retention test fails. Positive lower bounds for the copied, unexposed and copied-lock *row formulas*, including the two-return receiver, are .0001881, .00000174 and .0001687 respectively. For higher common arities this test uses the smaller all-live-flag column. Even a continuum certificate on these rows leaves the space of joint prefixes and \(m>s\) untested. Rate-interval log
- **Nested, two-atom and three-atom records.** The tables above include the explicitly disclosed encodings and a separate receiver-free nested game. Two laws with the same forecast marginal can have different count and joined-prefix posteriors. No continuum saddle is inferred from the nested grid. The hidden and public games evaluate different local decompositions.
- **All 18,550 archived R3 high phases.** Decode each marginal with its original mean .614888212519, retain all 550 three-atom phases, encode the atoms on nested prefix words, and give the receiver the full-pair-disclosure construction on a fully copied informative record. This specifies a completion of the archived marginals. The smallest net values in archive order are +.022377, +.022249, +.127147 and +.119952 for the four fits in the exterior table, all at phase 0. The archive does not specify the new joint receipt or certify an admissible family for them. [Archive calculation](archive_test.py) · All-phase results

### What the exclusions leave open

With \(\eta_C=1\), the repeated-word test forces at least unit late pricing for a fixed-arity universal orientation repair over all uniform UC projections, even after crediting the conditional extra dependence. At and above those componentwise prices the public full-receipt local proof is blocked at .389105. A different strategy could transfer positive *fibre* terms into \(K\), use the actual frequency cap on all exterior sites, or pool deficits across sites or arities. The present proof supplies no restriction that rules out all such transfers. The sharp threshold for the joint admissible-family problem, including high-arity common gates, partial receipts, adaptive cuts and more general couplings of public records, is unresolved. In particular there is **neither an honest .391 witness nor a universal .389105 impossibility theorem** for that larger class.

## Reproduction

Run from this directory. The executable wrapper sets all three requested thread limits and invokes Python 3 with \(-B\). The row and interval routines are shared with the adjacent coupled-return calculation. The archive test reads the original compressed R3 model. No server is required.

~~~sh
# Run from the directory containing this note.
set -e
./run finite.py > finite.log
./run finite.py --all4 > all4.log
for variant in high disjoint symmetric symmetricZ unordered; do
  ./run finite.py --all4 --kind "$variant" > "all4_$variant.log"
done
./run disjoint_bound.py > disjoint_bound.log
./run compensation.py > compensation.log
./run paired_common.py > paired_common.log
./run branching.py > branching.log
./run witnesses.py > witnesses.log
./run games.py > games.log
./run games.py --disclosed > disclosed.log
./run games.py --rails > rails.log
./run hidden.py --baseline > hidden.log
./run hidden.py > hidden_enlarged.log
./run hidden_certificate.py > hidden_certificate.log
./run ../yz_squeeze_hybrid/certify_records.py > cut_certificate.log
./run certify_unit.py > unit_certificate.log
./run common_game.py > common_game.log
./run more_common.py > more_common.log
./run common_bound.py > common_bound.log
./run certify_common.py > common_certificate.log
./run inherited.py > inherited.log
./run rate_slice.py > rate_slice.log
./run partial_game.py > partial_game.log
./run candidate_exterior.py > candidate_exterior.log
./run archive_test.py > archive.log
~~~

HiGHS proposes a dual or numerical fit. Only interval re-evaluation of rounded nonnegative dual multipliers and the checked arity tail determines acceptance of an exclusion box. The positive grid values, including crossings obtained by numerical root searches, have no corresponding full-game lower certificate.
