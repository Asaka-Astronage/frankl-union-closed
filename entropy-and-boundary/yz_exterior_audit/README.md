# Yang–Zhang v1: exterior and interval certificates

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**Verdict — VERIFIED for the theorem-critical route in v1.** The exterior receipt is spent once, both 135-plane certificates and the weakest early and lower signs survive independent directed arithmetic, and the local comparisons cover the survivor domain. All 50 terminal cases reproduce byte for byte. I found three incorrect historical transcript digests and no mathematical counterexample. Fresh pinned-input runs recover the historical numerical outputs. The finite tests below distinguish exact physical quantities, rigorous bounding witnesses and floating-point diagnostics. This is a mathematical and computational audit of the five targets. Its conclusions use the earlier independent adjacent and final grid audits.

I used the local December 10 v1, checked all 77 digests in its manifest, and prepared a separate calculation tree, restoring 650 files. Decimal constants below denote exact inputs or downward-truncated lower bounds unless identified as numerical observations. Entropies are in nats. The prior audit supplies the independent final and adjacent grid checks. I ran the upstream grids for transcript comparison and did not repeat the prior independent vertex enumerations. The companion probe's 0.389105 obstruction concerns a different cap and supplies no witness against this theorem. [v1 TeX](https://hexagonmath.org/2612.01098v1) · [Prior independent report](../../pair-and-boundary/yang-zhang/README.md) · Digest and dependency results

## 1. Exterior account

Let $G=Z_V$, $H=(X_V,Y_V)$, $K=X_V+Y_V$ in presence multiplicities, and $R^{lit}=(K,Z_E)$. Use the original independent pair for $e_i=H(X_i\mid X_{<i})$, $u_i=H(Z_i\mid X_{<i},Y_{<i})$, $m_i=\Pr(X_i=0)$, $D_i=2m_i e_i-u_i$, and $Q_i^m=2(m_i-s)e_i$. Thus $H_E=\sum e_i$, $L_E=\sum u_i$, $D_E=\sum D_i$, $Q_E=\sum Q_i^m$, and $A_E=(1+\gamma)H_E-L_E=D_E-Q_E$. A bar below averages over $j=2,3$ with weights $.03,.97$. The minus sign on $A_E$ matters. The local endpoint $J_i$ vanishes by convention on tier one.

| Source and step | Resource operation | Balance or reason |
|---|---|---|
| Main definition, TeX 609–627 | Start with $LC_W-(T+\sigma)A_E+aQ_E+B(\lambda+\Xi_E+I_0)+\overline{C_j-(1-a_j)L_E-a_jD_E+K_j}$. | $C_W$ and $C_j$ are expectations of log fibre size under **different high-word laws**. Uniform native rows make $H(U_j)+D_{U,j}=\log N-C_j$. |
| S1, single return | $\lambda=H(Z_E\mid K)-L_E$, $\iota=I(H;Z_E\mid K)$. For high pairs of $j$ returns, $\Gamma_j=jH(H\mid K)-H(H^1,\ldots,H^j\mid K)$. | One returned ordered pair has exactly the native joint law including its receipt. Given the full receipt the complete ordered pairs are iid. |
| S1, prefix | Write $Z_{\rm def}=\sum_i[u_i-H(T_i\mid C_i)]$, where $C_i$ contains the full returned predecessors. Then $Z_{\rm def}=(j-1)\lambda-\Gamma_j-J_{\rm pre,j}$. | At site $i$ take the increase of conditional total correlation on adding its pair bits to all returned prefixes. Both terms use the **same** receipt prefix including $T_i$. Data processing gives a nonnegative increase. The shift to the next receipt prefix gives the displayed telescope. |
| S1, fibre | $C_j=(1-a_j)[L_E-(j-1)\lambda+\Gamma_j+J_{\rm pre,j}]+(J_{\rm or,j}+D_{\rm bit,j})/2$. | Opposite orientations have the same marginal. The two bit divergences price the actual predicted pooled words. Their average is nonnegative. |
| B.1, grouped orientation | $J_{\rm or,j}/2=a_j[D_E-Z_{\rm def}-2J_{\rm pre,j}/j+\mathscr S_j]$. | Combine the preceding two rows **before** dropping any contribution. The remaining fibre is $(1-a_j)L_E+a_jD_E-(j-1)\lambda+\Gamma_j+(1-2a_j/j)J_{\rm pre,j}+a_j\mathscr S_j+D_{\rm bit,j}/2$. |
| Held comparison and S2 | $K_j\ge-(A_j/j)\Gamma_j$, $A_j=h(a_j)/\ln2$, $a_j=2^{-j}$. | Swap of the two whole rows preserves the receipt. The pool has omission channel $1,a_j,0$ at counts $0,1,2$. Held entropy consumes only $A_j\Gamma_j/j$. The separate S2 total-correlation bound is not a second credit. |
| S4 and S10 | In $\mathscr S_j$ keep the posterior endpoint, the omitted-pool term $\mathcal L_i$ and the within-group orientation dispersion. Pay at most $2I_{*,j}$ for the endpoint, with $I_{*,j}=(j-1)\lambda-\Gamma_j-(1-1/j)J_{\rm pre,j}$. | The omitted term is the gain from the pooled orientation omitting the bit. Dispersion is curvature **within** the grouped orientations. The posterior KL correction is the entropy-chain correction in a third term. S4 groups the four endpoint assignments by convexity; each mixture has the native product next-pair law as its barycentre. |
| S4, unused KL | Set the local KL coefficient to 0 on deterministic native laws and on $xy\ge1/2$ with $\sqrt{x(1-y)}+\sqrt{(1-x)y}+\sqrt{(1-x)(1-y)}\le1$, and to 2 elsewhere. | On the first cells $J_0^\sharp=J_2^\sharp$. The saved amount is **only** $D_{\rm refund}=\sum_j(2w_ja_j/j)\sum_{i,b}\mathbb E[1_{\mathcal A_{ib}}D(P_{ib}\Vert Q_{ib})]$. The dispersion is weighted separately by $w_ja_j$. No unrestricted $2I_*$ refund is available. |
| S4, net arity coefficients | $\Gamma_j$ has $1-A_j/j+2a_j$, $J_{\rm pre,j}$ has $1+2a_j-4a_j/j$, and $\lambda$ has $-(j-1)(1+2a_j)$. | The first two coefficients are positive. Discarding them and $D_{\rm bit,j}/2$ gives a lower bound. The weighted receipt cost is $.03(1.5)+.97(2.5)=2.47$. The weighted endpoint is $aJ_i$, $a=.12875$. |
| S12, common gate | $C_W\ge\sum_i P_i^+$. | In a fixed copied trace, use the native one-arm kernels, with the shared gate randomness prescribed by S12. Each arm keeps its marginal. The conditional entropy of their exterior union is bounded by log fibre size over its high word. The lower square and perspective pass through trace averaging by Jensen; the zero-denominator numerator vanishes. |
| B.2, local mark | At arity three only, $.125\mathcal L_i+c_i\nu_i\ge X_i^{\rm mark}$. Multiply by $.97$. | The mark is chosen from the marginal law, once per site. A maximum over four marks is permitted. Taking the sum of all four payoffs would use the same omitted-pool income repeatedly. |
| (8.4) | $B(\Xi_E+I_0)+\sum_i[(T+\sigma+a)Q_i^m+LP_i^+-(T+\sigma)D_i+aJ_i+.97X_i^{\rm mark}]+(B-2.47)\lambda-.97\sum_i c_i\nu_i+\mathcal D_{\rm disp}+D_{\rm refund}$. | This is the lower bound for $X_E^*$. The $L_E,D_E$ terms from the fibre cancel those subtracted in the definition. $B(\Xi_E+I_0)$ has never funded an endpoint. |
| S5, Cor. 8.10 | $\sum_i\nu_i=\lambda-\iota$; replace the last two signed receipt terms by $(B-2.47-.97C_{\max})\lambda+.97C_{\max}\iota+.97\sum_i(C_{\max}-c_i)\nu_i$. | For one returned pair $B_i'$, $T_i$ is determined both by it and by the receipt. $I(B_i';R^{lit}\mid C_i^b,T_i)=H(B_i'\mid C_i^b)-H(T_i\mid C_i^b)-H(B_i'\mid C_i^b,R^{lit})$. Summing gives the identity. $I_0=I(K;Z_E\mid G)$ and $\Xi_E=D(Z\Vert X)-D(G\Vert X_V)$ are separately nonnegative. |

In S10 the omitted-pool and dispersion credits come from distinct differences in the same entropy decomposition. For a fixed return and arm, $u$ is the unconditional-in-cell omission probability of the union bit and $w_l$ is the additional sole-omitter mass on that arm. The increment $v_l$ also requires the other returns to split, so $0\le v_l\le w_l$. Within-group curvature is extracted first. Replacing the remaining grouped entropy $h(u+v_l)$ by $\min(h(u),h(u+w_l))$ then leaves a nonnegative difference by concavity; precisely this difference supplies the mark. The conditional KL paid in S4 comes from the group-average posterior relative to its own predecessor product law. Its conditional total-correlation residual has nonnegative sign. This separates the three resources even on a marked cell with nonzero dispersion. [S10](https://hexagonmath.org/2612.01098v1) · [S4](https://hexagonmath.org/2612.01098v1)

The exact constants are $s=.61120$, $\gamma=.2224$, $T=9.55$, $L=2.12392$, $B=257363/27800$, and $\sigma=25029/55600$. Taking the **upper** price $C_{\max}=6.121807717454$ gives $B-2.47-.97C_{\max}=5904083272783859/6950000000000000$. After transferring $w=.84950838$, the exact remaining coefficient is $31783859/6950000000000000>4.5732\times10^{-9}$. Replacing the raw coefficient by $w$ and then spending $w$ again would be an error. [S1](https://hexagonmath.org/2612.01098v1) · [S2](https://hexagonmath.org/2612.01098v1) · [S3](https://hexagonmath.org/2612.01098v1) · [S4](https://hexagonmath.org/2612.01098v1) · [S5](https://hexagonmath.org/2612.01098v1) · [S10](https://hexagonmath.org/2612.01098v1) · [B.1](https://hexagonmath.org/2612.01098v1) · [B.2](https://hexagonmath.org/2612.01098v1)

### Conditioning in the marked cells

A native single pair conditioned on its own two predecessors has a product law. On the low–middle mark, those rates specify which arm is the high-rate arm. The two reference caps on the union-presence cell are $U=.925$ and $r_\epsilon=(U+\epsilon-2U\epsilon)/(1-U\epsilon)$. They bound the reference probabilities from above; the actual probabilities may be below one half. The Bernoulli KL curvature proof uses the upper reference in $[1/2,C)$.

For the three-return refinement, condition first on $R^{lit}$. Each return's further predecessor is a function of that return, so conditioning on all three preserves the product of their **own conditional** kernels. If $t,z$ are the single-return marked high-sole and marked split probabilities, the integrated all-marked increment is $\int tz^2\ge\int t^3\ge\eta^3/(1-m^2)^2$ on the union-presence subprobability measure. The all-marked omission mass is at most the one-mark mass $\xi$. The truncated concave entropy chord costs $(b_N+d_N)$ on excess beyond $C^3(1-u)$. Raising the three factors to at least $C$ bounds their excess product by $[C+(1-C)^2/3]\sum_b(t_b-C)_+$. For reference cap $r_*$, data processing bounds each integrated overflow by $r_*(1-r_*)\nu_i/[2(C-r_*)]$. The price contains **one** high-sole and **two** split charges and the arity factor $1/8$. At $m=1$ the mark is inactive. This argument does not posit iid returns conditional only on $K$, on union presence, or on the union predecessor. [Marked-cell derivation](https://hexagonmath.org/2612.01098v1) · [Finite conditional-product checks](marked_steps.py)

### Maximal-first deletion and alternative reassemblies

Write $P$ for maximal representatives, $R_0=P\setminus V$, $D_*=U\setminus P$. Deleting $D_*$ first retains a dominating $j\in P$ even for duplicate incidences. $H(X_i\mid X_j)\le.38880\ln2<.295$ proves eligibility in any order. The conditioning set in reverse reading is exactly the complementary set at deletion. The $.09$ price class is assigned **after** the order is fixed. There is no need to delete all its members first. After the $.295$ pass, further deletions only coarsen a surviving site's conditioning. On such a prefix $e$ can only increase and $\mathbb E\chi$ can only decrease because $\chi$ is convex. Thus feature deletion above $.295$ and the survivor disjunction use the correct directions. If $V$ were empty, the native chain has $\sum e_i=\ln N>0$. The product-fit bound gives $u_i>e_i$ at every positive-entropy deleted read ($m_i\ge s$, $e_i\le.350$), and $u_i=0$ at zero entropy. Closure implies $H(Z)\le\ln N$, contradicting $H(Z)\ge\sum u_i$.

| Transfer | Exact identity or inequality |
|---|---|
| B.3 cross entropy | $C_R+C_D=\lambda+\Xi_E+I_0$. Each is conditional native cross entropy at the union word less the corresponding sum of $u_i$. The finer pair histories reduce conditional entropy. Empty blocks have zero cost. |
| B.3 fibre | For $i\in D_*$ let $\alpha_i$ be the native probability its $P$-fibre admits presence, $p_i=1-m_i$, $v_i=\alpha_i-p_i$. Every $P$-fibre admitting presence at $i$ has the dominating representative present. Thus $\alpha_i\le p_j\le.38880$. Put $B_D=2\sum_D(.38880-\alpha_i)e_i\ge0$. Then $C_D=B_D+\Omega_D+\sum_D(D_i-Q_i^m)$. The fibre injection retains each donor's projection on sites absent throughout the other donor fibre. The resulting union distinguishes both projections. Averaging log cardinalities supplies $2\sum_D(1-\alpha_i)e_i$ and leaves $\Omega_D\ge0$. |
| B.3 price | Replace **one** $w(\lambda+\Xi_E+I_0)$ by $w(C_R+C_D)$. This adds $w(D_i-Q_i^m)$ at dominated sites and $w(C_R+B_D+\Omega_D)$ globally. The native $.30$ bound $D_i\le.218P_i^+$ gives $L-.218(T+\sigma-w)>.1288$. |
| B.4 availability | $Q=1$ off availability, $e=\alpha e'$, $u=2\alpha(1-\alpha)e'+\alpha^2u'$. With $z=v/\alpha$, $h(xy)\ge xh(y)$ gives $D_i\le v_i e_i$. Thus $H_{gap}=\sum_Dv_i e_i\ge0$, $U_D=\sum_D(v_ie_i-D_i)\ge0$, and $C_D=\Omega_D-H_{gap}-U_D$. If $m<.61230$, $v<.00110$ and $e\le h(v)<.011$, so no dominated mark can be charged. Larger means already have zero mark on these tiers. |
| B.4 joint transfer | The dominated part becomes $LP_D^++(T+\sigma+a)B_D+(T+\sigma+2a-w)H_{gap}+(T+\sigma-w)U_D+aJ_D+w(C_R+\Omega_D)$. This is the **same** allocation as B.3. |
| B.4 information | $\mathcal A=I_0+\iota$, $\sum_D\nu_i=\mathcal G_{D\mid P}=H(Z_D\mid X_P,Y_P)-\sum_Du_i$. Add $.97C_{\max}(\mathcal A+\mathcal G_{D\mid P})$. Debit $.97C_{\max}I_0$ from the old $I_0$ term and use the dominated part of the price-difference sum. The suffix telescopes only because both full $P$ words have been read. |
| B.4 remainder | The $R_0$ site scores and marks, $(B-w)\Xi_E$, $(B-w-.97C_{\max})I_0$, $(B-2.47-.97C_{\max}-w)\lambda$, $.97\sum_{R_0}(C_{\max}-c_i)\nu_i$, dispersion, and endpoint refund. The two divergence coefficients are positive. The secondary replacement $D_P+G_P=D_Z+G_V+C_R$ also consumes its $C_R$ once. |

The main-text corollary already follows from the site prices and S5. B.3 and B.4 provide equivalent stronger accounts. Their supplementary whole-family inequalities divide retained charges by a positive quantity below $2.44$; those inequalities do not supply extra resources to the main-text balance. [B.3](https://hexagonmath.org/2612.01098v1) · [B.4](https://hexagonmath.org/2612.01098v1) · Block tests · Additional $.218$ replay

### Finite-family stress tests

All 121 nonempty union-closed subfamilies on three labelled sites were included, with every $V$ and every permutation of its complement, even when a deletion would be illegal. This gives 1,936 panel/orders. Restricting to the true support and $N\ge2$, an additional legal-path traversal tries all 130 maximal-representative choices and finds 60 completed two-pass paths, including six with at least two exterior reads. On four, five and six bits I used 50 seeded uniform union-closures at each size, subject to an enumeration budget for heavy receipt cells. The generator skips individual proposed panels over budget. I added the explicit 49-member family with low words $2,\ldots,31$ and high words $32+13,\ldots,32+31$. After budget filtering and adding that family, the numbers of distinct families actually tested at four, five and six bits were 50, 50 and 46. Total coverage was 2,341 panel/orders and 4,935 exterior reads. Of these reads, 1,389 have $e\le.09$, 382 fall in the next entropy tier, 79 in the feature tier, and 3,085 outside the deletion classes. There are 94 nonempty exteriors meeting the local site hypotheses and zero nonempty supports meeting the global cap. [Enumeration](families.py) · [Legal orders](legal_paths.py) · Cases attaining observed extrema

A tuple of $j$ ordered pairs from a receipt fibre of cardinality $g$ has probability $1/(N^2g^{j-1})$. One verifier reduces every entropy and native cross entropy to a rational linear combination of $\ln p$ for primes $p$ and cancels coefficients. This gives **exact zero** maximum absolute residual for each of S1(1), the predecessor telescope, the S1 fibre identity, the B.1 substituted fibre identity, and S2(3), on 4,682 arity/panel cases each. S5 has exact zero maximum residual on all 2,341 panels. Six additional block identities have exact zero maximum residual on the 879 compatible maximal-first panels. The smallest rigorous slacks for $C_R,C_D,\Omega_D,U_D,\mathcal G_{D\mid P}-\mathfrak D_{D\mid P},\Xi_E,\lambda,I_0$ and both projection inequalities are all exactly zero, attained. Exact receipt chains · Exact block identities and directed slacks

There are 288 distinct finite predictor laws. The following minima are rigorously isolated over all applicable tested laws. Entries specify masses at rates $(0,1/2,1)$, so each exact real value is specified by substitution at its rational witness. These comparisons use the explicit independent-threshold gate and the finite S13 switch lower support.

| Tested surplus | Masses at the minimizing law | Lower endpoint |
|---|---|---:|
| Transported $D/P$, second tier | $(1/5,2/15,2/3)$ | .00414535567053733884 |
| Site payment, second tier | $(1/4,1/4,1/2)$ | .11842927104882378843 |
| Transported $D/P$, feature tier | $(1/9,4/9,4/9)$ | .01728154406009511656 |
| Site payment, feature tier | $(1/9,4/9,4/9)$ | .52008048130609787871 |

The **only** possible reduced fraction $m$ in $calculation record

Four additional **seven-bit, 49-member uniform families** exercise precisely the low-mean cases that six bits cannot reach. Each has seven incomparable incidence classes. Site 6 has omission $30/49$. The construction checks closure and runs both deletion passes before enumerating true full-receipt returns. The parameter $d$ counts doubled fibres over the other six bits. Selected stocks below are numerical observations.

| $d$ | $e$ | $\psi$ | Legal action | Best prescribed mark stock |
|---:|---:|---:|---|---:|
| 4 | .1131668866 | .2109129648 | Ordinary deletion | .00002194923587 |
| 10 | .2829172166 | .1700597118 | Ordinary deletion | .00007407867106 |
| 11 | .3112089382 | .1632508363 | Feature deletion | .00006924902623 |
| 12 | .3395006599 | .1564419608 | Retained | Inactive |

The three deleted cases use 204,697, 193,525 and 199,975 ordered triples, respectively. The smallest observed site surpluses were $.03653244619$ in the ordinary tier and $.14499026870$ in the feature tier. The smallest (8.4) surplus with the stronger witnesses was $.75143374863$. A separate exact-witness calculation on the three legal deletions encloses the actual optimized site surpluses above $.12212291878986884$ and $.29573169714737039$ for the ordinary and feature tiers. The corresponding transported gate surpluses exceed $.01206576177795278$ and $.02862476747386447$. All four families are outside the hypothesized counterexample cap on the full support. Native optimized marked-site certificates [Constructive family definitions](marked_families.py) · All intermediate results

The following table gives the minimum signed computational slack for each inequality in the principal stress script and maximum absolute residual for each identity. These are double-precision diagnostics except where the exact checks above apply. On special cells the endpoint has its exact S4 value. Elsewhere the observed conditional mixture gives a feasible primal upper bound, and the S13 switch dual gives a separate lower bound. For the gate upper bound the verifier allows each atom its own maximizing diagonal in $[q^2,q]$. These choices stress both directions of the resource inequality without numerically solving every convex-roof optimization. [Site bounds](family_extensions.py) · [Four marked-cell checks](marked_steps.py)

| Finite comparison | Instances | Worst observed value |
|---|---:|---:|
| inequality S11 affine pointwise | 16,912 | 0 |
| inequality B2 band support | 16,912 | -2.77555756156e-17 |
| inequality B2 Gram bound | 4,935 | -2.22044604925e-16 |
| inequality B2 D nonnegative | 4,935 | 0 |
| inequality S15 first tier | 486 | 0 |
| inequality B2 site payment tier 0 | 486 | 0 |
| inequality S5 nonnegative future information | 4,935 | -5.3290705182e-15 |
| inequality B4 availability debit | 966 | 0 |
| inequality B4 availability entropy | 966 | -0 |
| inequality common fibre minus upper bound on all gates | 2,341 | -2.22044604925e-16 |
| identity S5 future chain | 2,341 | 7.07212066686e-14 |
| inequality Xi | 2,341 | -4.4408920985e-16 |
| inequality I0 | 2,341 | -8.881784197e-16 |
| identity A=D-Q | 2,341 | 5.55111512313e-16 |
| inequality Omega | 879 | 0 |
| inequality C_R | 879 | -3.33066907388e-16 |
| inequality C_D | 879 | 0 |
| identity B3 split | 879 | 1.33226762955e-15 |
| identity B4 C_D | 879 | 2.22044604925e-16 |
| identity B4 A split | 879 | 0 |
| identity B4 suffix | 879 | 4.88498130835e-15 |
| inequality held orientation j2 | 2,341 | -4.1589953684e-15 |
| inequality S2 total correlation cap | 4,682 | -9.63832649572e-13 |
| inequality B1 Jpre increment | 9,870 | -8.01563260211e-11 |
| inequality B1 local S | 9,870 | -4.47641923529e-13 |
| inequality S4 primal upper minus S13 dual | 9,870 | -3.77475828373e-15 |
| inequality S10 literal stock | 9,870 | 0 |
| inequality S4 joint stock with primal endpoint | 9,870 | -3.18323145621e-12 |
| identity prefix telescoping | 4,682 | 7.91771648245e-11 |
| inequality S4 information allocation | 4,682 | -3.83308199995e-12 |
| identity S1 fibre identity | 4,682 | 6.79115652602e-11 |
| identity B1 fibre substitution | 4,682 | 7.78087594355e-11 |
| identity S1 equation 1 | 4,682 | 1.35653488442e-10 |
| identity S2 equation 3 | 4,682 | 6.79130640613e-11 |
| inequality held orientation j3 | 2,341 | -4.40631377259e-14 |
| inequality B2 single menu | 19,740 | -3.26235450252e-14 |
| identity B3 joint reassembly | 879 | 4.19442258703e-13 |
| identity B4 joint reassembly | 879 | 4.19442258703e-13 |
| inequality 8.4 with endpoint and gate upper witnesses | 2,341 | -5.93969318174e-16 |
| inequality exterior sign on locally eligible sites | 215 | -5.93969318174e-16 |
| inequality B2 marked omission subset | 18,024 | 0 |
| identity B2 iid given receipt | 18,024 | 2.98372437868e-14 |
| inequality B2 marked product Jensen | 18,024 | 0 |
| inequality B2 mark data processing | 54,072 | -5.3290705182e-15 |
| inequality B2 posterior overflow price | 54,072 | -2.46337397581e-14 |
| identity B2 own-history product | 18,024 | 1.11716191853e-14 |
| inequality B2 overflow Jensen | 18,024 | 0 |
| inequality B2 product overflow | 18,024 | 0 |
| inequality B2 polynomial clipping | 18,024 | 0 |
| inequality B2 mark uses one omitted pool | 18,024 | 0 |
| inequality B2 transported D/P tier 2 | 77 | 0.0172815440601 |
| inequality B2 site payment tier 2 | 77 | 0.520080481306 |
| inequality B2 transported D/P tier 1 | 50 | 0.00414535567054 |
| inequality B2 site payment tier 1 | 50 | 0.118429271049 |

The largest absolute numerical identity residual is under $1.36\times10^{-10}$. S1(1) cancels exactly even on the family giving that residual. A separate symbolic calculation cancels every coefficient of both full B.3 and B.4 reassemblies, including the availability identity $Q_D=B_D+2H_{gap}$, for arbitrary values of their formal resources. Both arity substitutions have formal residual zero. Exact coefficient identities

**Exact extrema in the principal finite suite.** Of the 54 rows, 50 admit a point-mass equality witness among the requested 121 families. Every original and returned word in such a case is constant, every entropy, KL and variance is zero, every fibre has size one, the threshold-gate score is zero, and the S4 roof has its single-point value zero. In the marked tests either the mark is empty or its split event is empty. These give exact zero for the true nonnegative inequalities and the true identities in those rows, including (8.4). For the extra numerical diagnostics using an upper witness in place of an optimized gate, the table reports the observed minimum. An equality witness in itself only proves attainability. The singleton cases are degenerate extensions of the identities. Two supported multirow examples in the same log exercise the zero-price cases on nonempty panels. In the family with bitmask rows $0,1,7$, exterior bit 2 is determined by its retained duplicate, bit 1. Its legal local entropy and priced first-tier score are both exactly zero. With rows $1,3$, the exterior constant bit and single retained Bernoulli site give equality in (8.4). No family in this search satisfies the theorem's counterexample premise on its nonempty support. All 50 witnesses

For the **other four rows**, I also enclosed the actual optimized, copied-trace gate and S4 roof on every eligible site. For each trace I bound every gate by its atomwise entropy maximum and use several admissible single calibrations below. At the extremizing traces, the only rates are $0,1/2,1$ and the single gate $t=1/2$ attains the upper bound simultaneously. For the fair/fair product the exact S4 roof is $2h(1/4)-h(1/2)$. To see this, use $f_{AA}$ in S4(5)–(6). For a branch with $k$ letters B, $\exp[(f_{AA}-f_\alpha)/2]=[1/(2Q_T(T))]^{k/2}$. The bracket has expectation one under $Q$, so its powers for $k=0,1,2$ have expectation at most one by concavity. The Gibbs inequality pays for the switch with $2D(P\Vert Q)$. The single component $P=Q$ attains the bound. At a deterministic operand the roof is zero. All other candidate sites are bounded using a feasible S13 dual and the primal $P=Q$. The exact real minimum is the minimum of the explicit finite sums on the one or two isolated witnesses in the log. The two displayed endpoints for each minimum differ by less than $3\times10^{-40}$.

| Actual physical surplus, 3–6 bits | Eligible reads | Certified lower endpoint |
|---|---:|---:|
| $.21576P_i^+-D_i$, ordinary | 50 | .01151687587831934370 |
| $.215668P_i^+-D_i$, feature | 77 | .02731246678626511681 |
| Ordinary site score less $.00397453P_i^+$ | 50 | .24899244348347717818 |
| Feature site score less $.00480046P_i^+$ | 77 | .62099092025491076531 |

The weaker surrogate bounds earlier in this section are useful for checking the duals separately. The stronger values above are for the native gate under the copied mask. [Physical optimizer verifier](optimized_sites.py) · Exact witness families, masks, orders and enclosures


## 2. Independent exterior certificates

The upstream programs separate search from verification. Floating-point LP proposals and displays do not decide acceptance. The archived JSONs supply rational anchors, nonnegative multipliers and closed rectangles. The upstream verifier uses rationals for prices and outward integer intervals on a $2^{-104}$ scale for entropy, roots, derivatives and bisection. My checker reads only the two JSON witnesses from upstream, constructs the coefficients from B.2 using fractions, and checks the integrands using 42-digit outward Decimal arithmetic. Logarithms and roots use correctly rounded nearest results expanded by one representable neighbour. Each breakpoint is checked separately, along with the continuous extension on the closed interval of each intervening band. [Independent checker](planes.py) · [Interval primitive](dint.py) · Numerical certificate

The coordinates $F=\int\sqrt{2xh(x)-h(x^2)}\,d\mu$ and $Q=\int_{(.02,.925]}x\,d\mu$ lie in $[0,.61230]^2$. The positive Gram expansion gives $D\le F^2\le(F_l+F_r)F-F_lF_r$. The two endpoint supports are $J\ge(D-.1898P^+)/.1259$ and $J\ge2(\int j)^2$. Only the improvement over the first is available. If the endpoint tangent mass is $W_J$, the gate allowance is $\rho+\delta_G W_J$. The mark tangent mass and $W_J$ are each at most one. The gate uses tangents to the square and the quadratic-over-linear perspective. The cubic tangent $3p^2\ell-2p^3$ uses the lower mark mass; the leak uses the upper mark mass. Moving the low-band cutoff moves the middle mass in the direction specified in B.2. The normalizer $T+\sigma-a/.1259>8.977524857000$ is positive. The feature multiplier appends $.158m-\int\chi\le0$. These budgets prevent using the two endpoint supports as additive credits. [S11](https://hexagonmath.org/2612.01098v1) · [S12](https://hexagonmath.org/2612.01098v1) · [S13](https://hexagonmath.org/2612.01098v1) · [S14](https://hexagonmath.org/2612.01098v1) · [S15](https://hexagonmath.org/2612.01098v1) · [S16](https://hexagonmath.org/2612.01098v1)

| Class | Upstream planes / rate cells and points | Independent planes / rate cells and points | Independent normalized floor | Independent site floor |
|---|---:|---:|---:|---:|
| $.09\le e\le.295$ | 135 / 8,833 | 135 / 8,833 | .0000004521694272887261 | **.00000405936227306036** |
| $.09\le e\le.350$, $\psi\ge.158$ | 135 / 5,389 | 135 / 5,576 | .0000013784602917107522 | **.00001237516153322187** |

Both checks cover the full moment square by cutting at every rectangle edge and checking containment of each closed elementary cell. The independent feature traversal requires the desired site threshold of every accepted leaf, giving a different subdivision. These are certified lower bounds. The rates $0,1$, threshold atoms, empty marked bands and zero gate denominator are included. I separately reran the directed checker for the $.1898,.1259$ support on 52,124 compact cells and 27 tails, with slack above $3.30508\times10^{-10}$. The prior audit checked the B/B switch inequality. Affine support replay · Terminal exterior checks

The fourth exterior replay also finds a **negative** endpoint-only contact payment, between $-.000041011176$ and $-.000041011174$ at $T=10.35$. The countercomparison omits the omitted-pool income and receipt resources. The theorem uses the whole four-state allocation at $T=9.55$. The sign of that diagnostic is consistent with the paid calculation and explains why it matters to keep the mark's source explicit. Anchor-budget transcript

Tier one uses $D\le.192P^+$ for $m\ge.61$. For higher means the second and feature tiers use $.21576$ at $m\ge.61135$ and $.215668$ at $m\ge.61128$. Below the source mean, appending mass at 1 preserves the feature lower bound, scales $D$ by the square of the retained fraction, and bounds the new fixed-threshold gate by the old gate times that fraction. The resulting coefficients remain below $\gamma$. At $m\ge.61230$, $P^+\le2e$ gives positive gate coefficients $.003974534748$ and $.004800467035$. The first-tier coefficient exceeds $.203888920863$. The largest menu price is the $.020$ entry; the $.005,.034,.055$ entries cost at most $5.597803213560,5.503908474799,3.800556820648$. First tier · Second tier · Feature tier

## 3. Early and outer reductions

The early and late fits use their own physical predecessor sets, fixed by the public record. The native early bracket adds $\rho_A t^A$ with $\rho_A=.01746$ and allowance $.000072$. It subtracts $\theta\rho_A t^A$ from the stopped trace. The trace command's $.01735$ argument affects the displayed comparison; the uniform coefficient exceeds $.017471089536>.01746$. The copied trace refines the early prefix, which gives the hinge Jensen sign. On the late side $g^K+\mathcal R$ is the native conditional KL to the receiver at the joined predecessor. Rank-slope changes use the public record, and the variance is averaged on that record before charging its conjugate. The net intercept exceeds **.000036441047** after both allowances. [S3](https://hexagonmath.org/2612.01098v1) · [S6](https://hexagonmath.org/2612.01098v1) · [Outer account](https://hexagonmath.org/2612.01098v1) · Early transcript

**Why the early fitted inequality applies to an arbitrary native forecast.** Fix the public early history set. With $Q,Q'$ independent before the two-history observation, count symmetry gives $H(U_j\mid K_{<i})\ge\mathbb E h(a_j(Q+Q')+(1-2a_j)QQ')$. The one-site channel is determined by the focal count on the full receipt, then averaged down to the actual label. This step does not require independence after observing that label. The fitted $\{0,q\}$ law matches the two linear moments $\mathbb E Q=m$ and $\mathbb E h(Q)=e$. In the $A_0$ coordinate the product-tangent remainder $J_q$ has nonnegative curvature. With $p(x)=-\ln(1-x)/x$, its derivative determinant has paired coefficients $(j-k)(y^k-y^j)/[(j+1)(k+1)]\ge0$. Keeping $k=0$ gives $D_y\ge(1-y)p'$. Two independent-operand replacements and the Pinsker variance ceiling give the history credit $[m+q d_*/(-\ln(1-q))]\mathcal L$, where $\mathcal L=\mathbb E QJ_q(Q)$ and $d_*=[m(1-m)-(h(m)-e)/2]_+$. The pooled entropy tangent is exact at $0,q$ and tangent at $q$. Its second derivative changes from negative to positive at most once on the relevant initial segment, by the concave quadratic in the source. The strong-convexity improvement in its partner coordinate has the **fourth** power $(1-a_j)^4$. The hinge has only one kink at $.09$ and its maximum tangent-debit ratio occurs there. [Original transport argument](https://hexagonmath.org/2612.01098v1) · [Independent formulas](scalar_checks.py)

For the optional orientation price, condition on the actual count label. The linear Bernoulli log-tilt at $\widehat p$ gives a partition remainder with nonpositive third derivative. Its Hermite interpolant at $0,q^2,q^2$ is an upper bound on the entire unit interval since $x(x-q^2)^2\ge0$. Pinsker and conditional orthogonality bound the label error by a linear and a square-root term in $g=\mathbb E d_B(p\Vert\widehat p)$. Completing the square gives the $C_4$ debit only when the remaining history coefficient is positive. With $\delta=\mathbb E Q^2-mq$, $\mathbb E Q^3-mq^2\ge2q\delta$ follows by expanding $\mathbb E Q(Q-q)^2$. In the resulting quadratic debit the code requires positive curvature before taking the two extreme signs of $\delta$. Its ratios to $\mathcal L$ are bounded by $1/.48$ and $2/(1-q)$. The lower-ratio proof uses $1-.853^5>.48$ and separately checks powers two and three. The upper uses $D_q\ge(1-q)p'$ and $p\le2p'$. These inequalities transport the certificate to arbitrary finite forecasts, including zero rates by continuity. I corrected the exponent in my own initial implementation and reran the entire cover. All early numbers reported here use the corrected expression. Independent endpoint and rational coefficient checks

The upstream 1,137 and 177 rectangles use directed fixed point. The first band's orientation improvement requires $e>.30$; $sA_0(.8524)>.30009558$ supplies it on the entire band. The second band uses the $.295$ floor. The independent checker rebuilds the fitted objective and debit, encloses the baseline in mean-value form using analytic interval derivatives, and prunes only infeasible means.

| Early domain | Upstream lower endpoint | Independent closed leaves | Independent lower endpoint |
|---|---:|---:|---:|
| $s\le q\le.8524$ | .000000006269 | 7,699 | **.00000000652287020030** |
| $.8524\le q\le.91324$ | .000555851730 | 395 | **.000558092251246540** |

The first original weakest leaf is near $q=[.6230951172,.6232128906]$, $m=[.6112,.6113030518]$. Natural interval evaluation on 12,264 subrectangles gives $.0000003498091753$ there. On the second weakest rectangle, near $q=[.85430125,.855251875]$, 387 subrectangles give $.00055616294245$. The authors report an enclosure endpoint, so finer subdivision can improve it considerably. [Full early cover](early_full.py) · Results · Weakest boxes

For B.6/S32 at $q\le.629$ the channels use $a_2=1/4,a_3=1/8$ individually. The exact polynomials use reference $.61160$ and the $.037$ centred correction, with square coefficient $.30$. The conditional concavity test in $(p,S_m)$ has second derivative $-2(.30)p$ in $S_m$ and mixed derivative $G'(p)-2(.30)S_m$. The Schur bound is convex in the formal orientation and affine in its auxiliary parameter, so four endpoint combinations suffice. The infimum over the auxiliary parameter is concave, giving the required conditional Jensen direction. Independent channel, Hessian and Gram floors are $.00001787521857$, $8.1221757324$ and $.00278024640031$. For the two-operand fit, the proposed 130 slices cover $[0,1]$ exactly, the defect intercepts are zero, and their nonnegative entropy prices have nonpositive expected deviation for both original and fitted partners. Independent closed boxes on the whole $(x,y,m)$ domain give defect slack $.00043683210196$. Since $sA_0(.629)>.640823$, the historical $.30$ floor is safe here. The reciprocal constraint loosens on descending to $s$. The Gram pivots give concavity of the resulting moment functional. The 18 terminal one/two-rate comparisons and singleton joins are replayed at the new cap, with the first row extended to $.61120$. [S32](https://hexagonmath.org/2612.01098v1) · [B.6](https://hexagonmath.org/2612.01098v1) · Channel, Hessian and Gram · [Operand check](operands.py) · Results

The binomial information contraction in S29 applies to any posterior union mass and conditional split rate. Its Fenchel dual first maximizes a Bernoulli tilt over the conditional rate and then another over the union mass. In the resulting scalar comparison the derivative has the sign of a strictly concave function of $u>0$ that is negative at both ends. Concavity of $u/[1-(1+u)^{-b}]$ for $0<b<1$ follows by applying Cauchy–Schwarz to the first two derivatives of its reciprocal Stieltjes integral. Equality at the native rate and the zero limit at the right force the derivative signs in order $-,+,-$. Thus the conditional channel coefficient is below $a_j$, and the coefficient on observed multiplicity information is $\xi_j(m)$ at the current $m$. This proof needs only $m\ge.60$ and $0<a_j<1/2$. Fitting separately inside the one-arm common label preserves each cell mean. The two independent-operand replacements use the size-biased fitted marginal; the equal-label term still uses two conditional draws within that label. [Original universal binomial contraction](https://hexagonmath.org/2612.01098v1) · [S29](https://hexagonmath.org/2612.01098v1)

In S29 the nonnegative multiplier $\eta$ adds the nonpositive term $\eta(m_0\int x^{-1}d\Lambda-1)$. Both common-root branches enter before minimizing at fixed entropy coordinate. The two-rate weight dependence gives a concave quadratic, whose minimum on the admitted weight interval is at an endpoint. The fitted mean transfer uses a positive derivative (times $m^3$ above $.29524$ or $.29516$). My checker reconstructs $k-.014$, the second common root, the independent history price, entropy coefficient and constant offset directly from the physical parameters. It uses the tile's selected rational root and comparison mean. Each entry below covers the **entire original weakest leaf** in its category by outward Decimal. The full remainder of the 133 fit tiles was checked by the original directed replay.

| Check | Closed fit range | Mean floor | Fit tiles | Late allowance | Independent compact leaf | Independent small-rate tail leaf |
|---|---|---:|---:|---:|---:|---:|
| outer 5 | [.622,.850] | .622 | 48 | .001 | .003165428111 | .000071731321 |
| outer 6 | [.850,.856] | .625 | 16 | .001 | .002877814355 | .000403442082 |
| outer 7 | [.850,.902] | .640 | 34 | .001 | .009716332069 | .000848768062 |
| outer 8 | [.902,.91324] | .640 | 24 | .001 | .061711512712 | .044418871154 |
| outer 9 | [.850,.85225] | .622 | 6 | .00136 | .000044202942 | .001464257329 |
| outer 10 | [.856,.8595] | .625 | 5 | .00136 | .000144517058 | .005034384191 |

The last two rows allow the $.00036$ loss, and $Ld_s(.014)<.00009$ keeps the total within $.00145$. Outer 11–12 run the radius and separated-rank checks. Outer 13–15 test the tight stripe with history price $8.26$ and rank reserved on the selected feature row. Outer 16–19 dispatch to the inner-bridge code with the current clock. Some directed excesses over its negative targets are below $10^{-9}$. The central interval has its own positive full-score grid. [S29](https://hexagonmath.org/2612.01098v1) · [Physical reconstruction](scalar_checks.py) · Outer weak-box results · All 19 checks

### Boundary ownership

| Boundary or regime | Closure and applicable comparison |
|---|---|
| $e=0$, including Boolean predictors | $u=D=0$. Tier one applies. No division by an entropy fit or by a zero mark mass is required. |
| $e=.09,.295,.350$ | Equality at $.09$ is tier one. Equality at $.295$ qualifies in the first pass. Equality at $.350$ qualifies in the feature pass only if $\psi>.158$. |
| $\psi=.158$ | The feature pass leaves equality. The final grid includes equality. The exterior dual even admits equality in its feature floor. |
| $m=s,.61230$ | The plane square includes both. At $.61230$ the large-mean gate price also applies. The distinct $.61135$ and $.61128$ are thresholds of imported scalar inequalities with the mean extension described above. |
| $m=q$ and $q$ near 1 | The one/two-point mixture degenerates to a single live rate at $m=q$. Both baseline and one-atom tests include it. For survivors $e=mA_0(q)\le h(q)$ and $h(.91324)<.295$, hence $q<.91324$. The exterior rate variable itself may equal 1 and was checked as a point. |
| $.622,.625,.640$ | All six outer mean floors are inclusive on their own fit ranges. Elsewhere the lower, adjacent and final cases allow $s\le m\le.640$. With $m\ge.640$, $q\ge m$ and the first, third and fourth outer rows cover the possible fits. No universal $.622$ or $.625$ lower bound on survivors is imposed. |
| $q=.629$ | Both very-low and lower proofs include equality. |
| $q=.700,.800$ | Both Hermite supports apply at $.700$; the lower and adjacent intervals both include $.800$. |
| $q=.844$ | Positive adjacent row ends here. The final feature grid starts here. On its entire domain $e\le.640A_0(.844)<.328324<.350$, so exhaustion supplies $\psi\le.158$. |
| $q=.8524$ | Both early enclosures include it. The late central grid covers it independently. |
| $q=.85635$ | Final grid ends here, and the positive adjacent grid starts here. Special grid/second-moment replacements have the closed overlap and signs checked in the prior audit. |
| $q=.864,.870,.91324$ | On a residual record $m<.640$ and $.640 A_0(.864)<.294545<.295$, so even equality at $.864$ is impossible. Higher-mean reads are already paid by the outer cases. The roof $.91324$ is excluded by the entropy floor. |

No numerical seam was found. An unused adjacent table includes negative values (for example $-.01773$); the theorem's central tiles have their own certificates. A negative comparison on a superseded row does not exhibit a negative physical score. [Main case split](https://hexagonmath.org/2612.01098v1) · Adjacent replay · Final replay

## 4. B.18 and B.23

The lower argument changes the measure on positive rates to the size-biased law $d\nu=x\,d\mu/m$. This retains $\int A_0\,d\nu=A_0(q)$ and $m\int x^{-1}d\nu\le1$. The atom at zero is restored from the unused reciprocal mass. There is no division by zero in the original law. The two arms may have different laws with the same mean and fit. After Hermite support, each nonconstant power term in the interaction has a nonpositive coefficient. The cross expectation exceeds the average diagonal energy by a sum of squared differences of moments with nonnegative coefficients. This is the step that permits diagonal tests for two different laws.

| Step | Directed verification and interpretation |
|---|---|
| Count calibration, lower 1–2 | Upstream slopes are between $.583006590398$ and $.790538618006$, and the uniform edge slack exceeds $.070536680178$. At $m=s$, 114 closed fit intervals give $S_2>.000030894641$. The prior audit independently checked the baseline. The “source-only” example changes the score by a negative amount and is not used as a lower bound. |
| Mean movement, lower 5 | The upstream derivative of $S_2/m^2$ in $m$ exceeds $5.90174328$. Independent automatic differentiation of the full two-rate identity, including the rank and marginal terms, gives $7.15735746044726$ over eight closed rectangles covering $s\le m\le\min(q,.640)$. Mean-transfer calculation Two moving independent terms can lose at most $2(1.8)(m-s)$, and the normalized common term is nondecreasing. Thus $2.30(m-s)$ remains. This uses the loosened reciprocal constraints at $s$. |
| Quadratic support, $.629\le q\le.700$ | Independent Decimal checks on 34,587 off-contact and 13,824 curvature cells give curvature at least $1.13044873$ and first moment coefficient above $5.50886305$. |
| Entropic support, $.700\le q\le.800$ | Independent checks on both sides of $p=q^2$ give curvature above $.36484731$ and coefficient above $5.82086883$. The bound on calibration motion across the fit tiles is below $3.306<4$. |
| B.23 contact, $|x-q|\le.012$ | 128 $q$ tiles, each with 32 subintervals spanning the **whole integration segment**, give $u_2-wv_2/d_2>1.30087700$. The common square-root arm is certified active. Taylor integration and the two-rate intercept give at least $.000075$, including the removable $V/R$ at equality. |
| Small tail, $0<x\le2^{-28}$ | $R\ge1/(2x)$, $U\ge-6t-41$, $V\le60(1+t)^2$, $t=-\ln x$. The resulting lower comparison at $2^{-28}$ exceeds **1184.72836747**. Its derivative in $t$ is positive from there. The atom $x=0$ has zero size-biased mass. |
| B.23 whole compact domain | Independent adaptive Decimal cover of all 32 fit tiles on $[.629,.700]$, from $x=2^{-28}$ to $1$, outside the certified contact strip. **93,947** accepted leaves give **.00000289473072691317**, above the upstream $.000000047323$. Per-block floors |
| B.23 weakest original compact leaf | The lower 10 minimum occurs in the tile block 16–24, near $q=[.67698046875,.6772578125]$, $x=[.51475561523,.51516168213]$. A direct outward evaluation on 16 subrectangles gives **.0251946542146** over this entire leaf. The original $4.7323\times10^{-8}$ is a certified enclosure floor, not an observed physical minimizer. |
| High-fit rounding, lower 12 | $200$ fit tiles, $46,254,706$ feasible or potentially feasible vertices, entropy chord loss below $.000095136804$ and final directed lower bound $.000327532304$. Fixed-point entropy bounds feed binary64 arrays with outward nextafter at each elementary operation. The motion debit is four times the fit displacement. Replayed here; the prior audit provides the independent finite-objective comparison. |

The Hermite verifier encloses the edge stationary slope and curvature in $|p-q^2|\le.055$. Off that strip, concavity of the minimizing envelope gives a lower divided difference from the right endpoint. If the minimizer is interior, a floating-point bisection proposes a feasible scalar trial point. Decimal evaluates the trial, its derivative and the strong-convexity correction $-(1-p)|W_t|^2/[8(A-a)]$. A trial at zero gives an upper bound for the subtracted dead value. The four entropic run logs may count some abandoned coarse tiles before refinement; those cells do not create uncovered points. [Hermite verifier](hermite_check.py) · Quadratic branch · Entropic last quarter · Contact and tail · Upstream lower replay

For the compact cover, the independent calculation uses the direct formula for $U,R,V$ or factors out $(x-q)^2$ and $(x-q)^4$. For $A_0$'s repeated second divided difference both endpoints are monotone because $A_0'''<0$, by $A_0=1-\ln x-D(x)$ and the positive series for $D$. The power-series tail for $V$ is bounded before multiplying by its negative price. The intercept is the larger of the established $.000075$ reserve and an independent interval derivative enclosure of (B.42) at $m=s$. The traversal skips a rectangle only if it lies wholly inside the separately certified contact band. The closed compact domain starts at $2^{-28}$ and ends at 1. [Independent compact cover](lower_cover.py) · [Baseline reconstruction](baseline.py)

## 5. Replays, historical files and theorem dependencies

All original group logs and all instrumented group logs compare byte for byte. The initial six-case `last` run took about 203 seconds, measured from creation to final write of its fresh transcript. It completed in full. The fresh preparation hashes every catalog slice, including the historical transcript catalog. Two further complete replay series tracked Python file reads and disallowed opening any individual transcript from a terminal calculation subprocess. The final series invoked every child through the explicit `-B` wrapper. The final series found 50 children, six drivers, 80 calculation Python files and nine JSON inputs across the children, with zero individual log inputs. Four low-fit commands rewrite their own argument vectors to dispatch to the common checker; the trace verifier accounts for the exact rewrite. This is direct evidence about the files needed at run time. Preparation · All commands and actual read sets · Byte comparisons and hashes

| Group | Cases | Identical bytes | SHA-256 prefix |
|---|---:|---:|---|
| exterior | 4 | 4,797 | 779256ca908def61 |
| early | 4 | 3,820 | 015474182ac1aae1 |
| outer | 19 | 37,139 | 5f172f119f751542 |
| lower | 12 | 3,233 | 8fa08929d62724ae |
| upper | 5 | 4,339 | cb35d41b15567326 |
| last | 6 | 12,649 | 163b5b6420719a56 |

I expanded the proof index and all four shards, checked all referenced IDs, normalized TeX-escaped underscores and traced explicit record references. There are 806 records. All 806 are reachable from the union of the appendix and supplementary roots. The machine-readable paths give an actual shortest chain for each affected root and artifact. [Record extractor and graph](source_audit.py) · Complete paths

| Missing checker suffix | Record naming it | Reachable appendix records |
|---|---|---|
| max3_bounded_upper_seed_038827.py | 4bdabed31f1734dd | B3, B4, B7–B12 |
| max3_paired_forecast_late_038827.py | 67367e869ce807c2 | same |
| max3_sharp_pooled_tangent_038827.py | 6f594bc2960bfdf9 | same |
| max3_affine_upper_seed_038827.py | 02b5710a04de2a20 | same |
| max3_pairwise_seed_038827.py | f2bb7b1673eae070 | same |
| max3_disclosed_late_bounds_038827.py | f309ce496be26fb9 | same |
| max2_fixed_donor_union_support.py | a56de07c532b5737 | B1–B12 |
| max2_near_root_cap_gain.py | e475631a91a0e121 | B1–B12 |

The two lower-cap missing comparators can be substantially reconstructed. On the precise final square-completion inequality in e475631a91a0e121, the independent directed contradiction exceeds **.0007044687579262**. For a56de07c532b5737 the three bias/secant rows, positive mixing densities, common comparison and two fixed-donor comparisons pass. The before margin exceeds **.0001029246480735** and the after excess exceeds **.0000986936328002**. Its incoming use by 2b4b43ef35a85efc explicitly concerns the matched $.3875$ example. These missing files therefore supply no unexplained numerical sign in the reconstructed comparisons. [Historical scalar replacements](historical_scalars.py) · Results

The fixed-donor record has a single immediate parent, 2b4b43ef35a85efc, which explicitly asks for the before example on the $.3875$ projected law. The near-root record has five immediate parents. They use common-cut covariance/rank cancellation (402d17f8790fa7b3), notation for the exterior charge (6573a23159663e69), repricing at a new fixed cap (6c5f4904a69d87b7), the size-biased covariance identity and a separate failed-regression comparison (8e1974942224aa2c), and convexity of the gate square/perspective plus refitted bands (bcfcb164e7149dbb). The identities here follow by conditional expectation, expansion of squared moments, and Jensen applied to a convex perspective on the copied cell. The current-cap argument uses the explicit S12 gate construction and its own two exterior planes and $m,q$ comparisons. It requires no sign for the historical near-root cap sweep. Incoming references with their actual text

The three old reprice logs exist. Each actual digest matches the data catalog and **differs from the digest quoted in the associated proof**. All three records are transitively reachable from B1–B12. For example, S15 reaches the 6928 record through 8aa722bdc597f16f and six further records. S15 uses the old $\kappa<.812$ comparison in a separate fitted-surplus argument. Its $.192$ gate claim used in B.2 has its own scalar proof and passing checker. The old reprice programs also expect the separately published Astronage release tarball; restoring its JSON score alone does not provide that archive. No use of the old reprice output was observed in any current terminal subprocess. Quoted and actual full digests · [S15](https://hexagonmath.org/2612.01098v1)

| Historical record | Quoted SHA-256 prefix | Supplied and rehashed prefix |
|---|---|---|
| 247b832feaf7eb42 | 188f9261fad03eb4 | 72d859331c5c03f8 |
| 32fab3b739801756 | bee4ba3a892afd95 | 53e619fd71b5d0c5 |
| a1b073c2968bc005 | 0c6158cd175ecd32 | 9c244d3b1eaaee1a |

The historical raw-audit wrapper reads 29 named or dynamically constructed record logs. Only its thread ledger is present after preparation. The two specifically named inputs `sub54_higher_three_38840_thread_early_lower.log` and `sub54_higher_three_38840_thread_early_upper.log` are absent, as are 26 generated raw-comparison log paths. The count of 28 describes the **distributed tree after restoration**. The paper's count of two describes files absent from the original calculation archive. The current low-fit checker reads a 130-slice JSON witness with “38840_raw_low” in its name, then recomputes curvature and the new cap's signs. It does not run that historical wrapper. The present independent operand checker also verifies the witness from its coefficients. Full path list · Per-command read sets

**Fresh recovery of the three disputed computations.** I retrieved the separately cited Astronage release into the working copy. Its SHA-256 is `558337c6bca88029d2798c877c309d3dc7b910de57e80606bcdd5fdb97509262`. The three original commands ran with their required positive rational comparisons enabled. After removing the supplied log's single macOS process-wrapper banner, every remaining byte agrees in each case, including all large rational numerators and denominators. The high margins for the residual run and the two sharp runs were respectively $.05077384983894$, $35.31982635604,67.94037108009$, and $1.63723275532,14.54064357180$. The three quoted hashes still disagree. The banner explains the difference between the fresh and the supplied logs. It does not explain the hashes quoted in the records. [Pinned source archive](https://codeload.github.com/Asaka-Astronage/frankl-3850905/tar.gz/67375c795007517d947ea4bf97e092bfc8dc4fb9) · Exact comparisons

**Which mathematical claims actually enter Theorem 1.1.** The proof dictionary at TeX lines 1711–1741 gives a shorter route than taking the union of the bibliography of every appendix. The six missing $.38827$ checkers have paths to precisely B.3, B.4 and B.7–B.12. None of their records is reachable from B.1, B.2, B.5 or B.6. No record names the old raw-audit collector as a checker. The graph records citations to whole records, including alternative claims and historical examples. The following cut is at the level of the individual mathematical claims. I traced the incoming branches as follows. Direct edges with paths to the missing six · [Source for the case split](https://hexagonmath.org/2612.01098v1)

| Used clause | Why the old numerical comparisons can be removed |
|---|---|
| B.3 transfer and B.4 reassembly | Eligibility of an initially dominated site follows by conditioning on a dominating representative. Reverse reading gives the exact deletion conditioning set. The B.2 sign therefore applies on this order. The stronger B.3/B.4 reassembly follows from the block entropy and availability identities in §1. The additional necessary whole-family comparisons involving S17 and S18 supply no site price in Corollary 8.10. |
| B.10 local positivity on $[.629,.800]$ | B.10's outgoing branches reaching the old six are B.3, B.4, B.7–B.9, S17 and S18. The direct scalar bound is the two Hermite branches and B.18/B.23. In the count expansion at TeX lines 4333–4345 the coarse count group is already at least $8.14g+2D_aO\ge0$. The optional fine-split in lines 4351–4356 refines that group. The variance decomposed at line 4359 is already included in the scalar. The exclusions and whole-family comparison following line 4367 concern support of a signed residual. Local positivity uses the unexcluded domain, the paid early term and B.3's order. |
| B.11 positive adjacent rows | The outgoing branches are B.3, B.4 and B.10. Apply the B.10 count expansion at the new fixed slope. Its linear change cancels by $\mathbb E\widehat t=2m(1-m)$. The first sixteen positive rows apply on their stated mean/entropy domains. The ceiling $q<.864$ on the residual comes directly from B.5's $m<.640$ and $e>.295$. The stronger signed split in B.4 and the intermediate B.7–B.9 exclusions are unnecessary here. |
| B.12 final tiles | The outgoing branches are B.3, B.10, B.11 and S40. The first three contribute order, count expansion and the preceding local comparisons. The S40 invocations use the conditional identity $g=\mathbb E d_B(p\Vert\widehat p)$, conditional iid partners with $\mathbb E m_C^2=m^2+\zeta$, and a support-size bound. The first is the Bernoulli cross-entropy chain. The second follows by squaring the conditional cell mean and averaging. For the third, any more than $2+k$ positive grid masses have a nonzero two-sided perturbation preserving mass, mean and $k$ independent active slabs, so such a law is not a vertex. None of these statements needs the old cap's price tests. |
| Two lower-cap example programs and the missing logs | The lower-cap fitted examples share foundational record citations with the present estimates. Their scalar comparisons are independently recovered above. The present gate, fit and mark estimates use their own current-cap witnesses. The raw collector has no incoming proof-record use, and the full traced current replays have no log input from calculation children. |

Consequently **none of the eight absent program files, the two absent historical input logs, or the three originally quoted transcript byte strings is needed to establish the checked theorem route**. The eight original programs have not been recovered as historical artifacts. The supplied three logs do preserve the recomputed mathematics.

## 6. Reproduction

Obtain the v1 source archive from the [authors’ release](https://hexagonmath.org/2612.01098v1). Extract it so that `upstream/anc/checksums.json` and `upstream/frankl-038880-paper.tex` exist beneath this directory. The SHA-256 of `anc/checksums.json` is `6b2ea6984108ed997147460ac6f38c160103f2ef54c0000b0113f5e959bd2904`. The verifier reconciles all 77 manifest entries. Run with Python 3, NumPy, SciPy, Bash and a C++ toolchain where required by the original package. The reproduction script generates the large intermediate data and reference transcripts locally.


Run from this audit directory. The single command below includes preparation, both series of 50 terminal tests, finite-law enumeration, full independent Decimal covers, coefficient-level tests and the optional historical reruns. It writes its logs and restoration under this directory. It reuses the locally verified Astronage archive, fetching the pinned copy if absent. The interpreter wrapper sets the three requested thread limits and runs the specified interpreter with `-B`. The replay driver passes that wrapper to every child. The finite-family generator uses seed 1098.

```sh
# Run from the directory containing this note.
./reproduce.sh
```

For the most sensitive checks individually, after preparation and with the saved weakest-leaf coordinates present, run the following.

```sh
./run.sh reassembly_exact.py
./run.sh planes.py
./run.sh early_full.py
./run.sh scalar_checks.py
./run.sh optimized_sites.py
./run.sh marked_families.py
./run.sh hermite_check.py 0
./run.sh hermite_check.py 1
./run.sh lower_check.py
./run.sh lower_cover.py 0 32
./run.sh claim_slice.py
./run.sh verify_outputs.py
./run.sh legacy_results.py
```

The exact per-case commands and read sets are in the runtime inventory. The archived 127-million-row and adjacent independent checks are documented in the prior report. This audit separately executed the current entry points against the supplied transcripts. [Complete reproduction script](reproduce.sh) · Runtime inventory · [Previously certified grids](../../pair-and-boundary/yang-zhang/README.md)

**Closing Theorem 1.1.** Suppose every supported site occurs in at most $.38880|\mathcal F|$ members. The deletion argument in §1 leaves $n>0$. The paired identity (6.2) then reads
\[
0=(C_0-\theta\epsilon-rd)n+X_E^*+r\sum_{i\in V}\mathbb E P_i^{\rm pair}.
\]
The intercept exceeds $.00003644104$, the exterior account is nonnegative, $r>0$, and the early/outer and three band comparisons above give $P_i^{\rm pair}\ge0$ on every public record. Thus the right side is strictly positive. This contradicts the cap, including equality, and yields an element in strictly more than $.38880|\mathcal F|$ members.

**Interpretation of the verdict.** The recomputed plane, early and B.23 numbers are lower bounds on continuous domains. They are not assertions that a physical family attains the displayed decimal. The six outer rows received independent Decimal checks on their weakest compact and tail leaves, and upstream directed checks on their entire domains. The finite-family census contains no counterexample satisfying the global cap; the theorem uses the resource identities and universal inequalities to cover that case. The historical digest errors affect identification of original output bytes. I found no remaining unpaid term or unsupported numerical sign in the theorem route examined here.

[Selected verification output](checked-output.txt)
