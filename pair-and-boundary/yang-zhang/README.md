# Partial independent audit of Yang and Zhang

This note records the initial audit. The [follow-up audit of the full v1 source](../../entropy-and-boundary/yz_exterior_audit/README.md) checks the exterior account, early and lower covers, and all six replay transcripts.

Partial independent audit. Yang and Zhang state a strict 0.38880 bound in their December 10 preprint. The balance identities, selected numerical reductions and the archive comparison were checked. The full proof and upstream certificate chain have not been independently verified here. The repository’s own formalized bound is 0.3850905. No Lean proof or external ChatGPT review of this audit is recorded. [Yang and Zhang, v1](https://hexagonmath.org/2612.01098v1) · [Ancillary source](https://hexagonmath.org/src/2612.01098v1/files)

## The theorem and three experiments
Theorem 1.1, p. 3, asserts that for every finite union-closed family $\mathcal F$ of finite sets with nonempty union, some $i\in\bigcup\mathcal F$ satisfies $|\{F\in\mathcal F:i\in F\}|>0.38880|\mathcal F|$. The decimal is exact. A single member is immediate. The empty member is allowed. Assume for contradiction $N=|\mathcal F|\ge2$ and all omission means $m_i\ge s=0.61120$.

**Deletion, §§3–4.** For a uniform member $X$, put $Q_i(A)=\Pr(X_i=0\mid X_A)$, $e_i(A)=E h(Q_i(A))$, and $\psi_i(A)=E\chi(Q_i(A))/m_i$, where $\chi(x)=h(0.91x)/0.91-h(x)+x\log(0.91)$. Keep one representative of each maximal incidence class, deleting the other sites first. Exhaust $e_i\le0.295$, then exhaust $e_i\le0.350$ with $\psi_i>0.158$, always conditioning on the current complement. Denote the survivors by $V$, $n=|V|$, and the exterior by $E$. Read $V$ first and $E$ in reverse deletion order. B.2–B.4 subdivide exterior reads for payment.

1. **Independent union.** Sample independent uniform $X,Y$. Set $Z=X\cup Y$, $G=Z_V$, $K=X_V+Y_V$ (coordinatewise presence counts), and $R=(K,Z_E)$.
2. **Common trace.** Give retained sites independent uniform priorities. The early cut $C$ consists of priorities at most $\theta$. Sample $X_C$ with its true marginal. Sample two conditionally iid high completions given that word and take their union $W_V$. In the exterior each arm uses its own correct next-bit law, with a joint transition chosen for the exterior bound. The high word and its fibre cost are independent of the choice of extension.
3. **Full-receipt returns.** Conditional on $R$, draw $j$ independent ordered pairs from $\mathcal L(X,Y\mid R)$. Form $U_j=(X^1\cup\cdots\cup X^j)_V$ from their first arms. Use $j=2,3$ with weights $0.03,0.97$. On count $K_i=0,1,2$, the conditional probability of pool omission is respectively $1,2^{-j},0$. At count one, swapping the two complete members is a symmetry of the receipt. The two arms of a returned pair need not be independent.

Definition 6.1 realizes the same priorities using independent uniforms $u_i$ and independent Bernoulli-$\theta$ mask bits $M_i$. Use priority $\theta(1-u_i)$ if early, $\theta+r u_i$ otherwise, $r=1-\theta$. Expose masks in decreasing $u$. The public record contains $u$ and mask bits on $J_i=\{j:u_j>u_i\}$. Early and late predecessor sets are $C\cap J_i$ and $(C\cap J_i)\cup\{j:u_j<u_i\}$. The stopped outcome is late, early/omitted, or early/present. The reference bias of §6.2 changes the law used to price this reveal. The input family sample remains uniform.


## Independent derivation of the balance
Use natural logarithms, $h(0)=h(1)=0$, and $a_j=2^{-j}$, $A_j=h(a_j)/\log 2$. Write $a=\sum w_ja_j,\ A=\sum w_jA_j,\ \gamma=2s-1,\ T=9.55,\ L=T\gamma,\ \theta=(1/2-s^2)/(s-s^2)-0.014$. Then
$$
\nu=[1-(1-a)(1+\gamma)]/\gamma,\qquad \sigma=a(1-\gamma)/\gamma,\qquad B=T+\nu=257363/27800.
$$
Put $d_0=h(s^2)-h(s),\ \mu_\theta=\theta s+rs^2,\ k=h'(s^2)-h'(\mu_\theta)$, $f(m)=\sum_jw_j h(m^2+2a_jm(1-m))-h(m)$, and $C_0=f(s)+\nu d_0+T[d_0+\gamma(h(\mu_\theta)-h(s))]$.

**Independent chain, (5.2)–(5.3).** Let $e_i=E h(Q_i)$, $u_i=E h(Q_iQ'_i)$ from independent predecessor histories, and $S_i=u_i-e_i-d_0$. Set $H_E=\sum_E e_i,\ L_E=\sum_E u_i,\ A_E=(1+\gamma)H_E-L_E,\ \ell=\log N-L_E-\sum_Vu_i$. Since $G$ is a function of $K$,
$$
H(Z)=H(G)+H(Z_E\mid K)+I(K;Z_E\mid G).
$$
With $\lambda=H(Z_E\mid K)-L_E,\ I_0=I(K;Z_E\mid G),\ \Xi_E=\log N-H(Z)-D(G\|X_V),\ g^G=H(G)-\sum_Vu_i$, this gives $\ell=\lambda+\Xi_E+D(G\|X_V)+I_0+g^G$. The input entropy chain gives $\gamma H_E=A_E-\ell-\sum_V S_i-nd_0$. The Bernoulli cross entropy against $Q_i(Z_{<i})$ minus $H(G_i\mid K_{<i})$ is $R_i$. Summing gives $\sum R_i=D(G\|X_V)+g^G-\sum g_i$, where $g_i=H(G_i\mid K_{<i})-u_i=E d_B(Q_iQ'_i\|E[Q_iQ'_i\mid K_{<i}])$. The product is formed before the count conditioning.

**Common word, (5.4).** For a supported high word $w$, uniformity gives $-\log P_{X_V}(w)=\log N-\log|\mathcal F_{V,w}|$. Let $C_W,C_j$ denote expected log fibre sizes for $W_V,U_j$. Expand the cross entropy of $W_V$ into divergence, mask mutual information, and entropy given the mask. The copied sites have the original joint distribution. Subtracting the input chain leaves $H_E-C_W=D(W_V\|X_V)+I(W_V;M)+E\sum_{\rm late}(u_i^C+g_i^W-e_i)$. Here $u_i^C$ averages independent products *within each copied cell*, and $g_i^W=H(W_i\mid W_{<i},\Pi)-u_i^C$. With $v_i^C=\operatorname{Var}(E[Q_i\mid X_C])$, early and late omission means are $m_i,m_i^2+\bar v_i$, $\bar v_i=E[v_i^C\mid M_i=0]$. Therefore $I(M_i;W_i)=R_\theta(m_i,m_i^2+\bar v_i)$, with $R_\theta(m,y)=h(\theta m+ry)-\theta h(m)-rh(y)$. Put $J_\theta(m,v)=R_\theta(m,m^2+v)-R_\theta(m,m^2)+rkv$.

**Pool chain, Proposition 5.1 step 3.** In $H(K,U_j)$ first reveal all counts, or interleave $U_{j,i}$ then $K_i$ at each site. Given $K$, the one-site pool marginal depends only on $K_i$, even when the pool has dependent sites. Subtracting chains yields
$$
\sum_i H(U_{j,i}\mid K_{<i},U_{j,<i})=\sum_i[H(U_{j,i}\mid K_{<i})+I(K_i;U_{j,<i}\mid K_{<i},U_{j,i})]-\mathrm{TC}(U_j\mid K).
$$
The Bernoulli divergence against $Q_i(U_{j,<i})$ for the posterior given both prefixes, plus the displayed conditional mutual information, is $P_{j,i}$. Write $D_{j,i}=I(U_{j,i};K_{<i})$, $t_i=h(m_i)-e_i$, $O_i=h(m_i^2)-u_i$, and $\alpha_i=I(K_i;K_{<i}\mid G_i)$. Expanding $I(K_i;K_{<i})$ through $G_i$ gives $\mathrm{TC}(K)=\sum(O_i-g_i+\alpha_i)$. The resulting orientation term is $K_j=A_j[2\mathrm{TC}(X_V)-\mathrm{TC}(K)]-\mathrm{TC}(U_j\mid K)$. The last coefficient is minus one.

**Assembly, (5.1).** Set $D_E=\sum_E(2m_ie_i-u_i), Q_E=2\sum_E(m_i-s)e_i$, so $A_E=D_E-Q_E$. The exact exterior is
$$
X_E^*=LC_W-(T+\sigma)A_E+aQ_E+B(\lambda+\Xi_E+I_0)+\sum_jw_j[C_j-(1-a_j)L_E-a_jD_E+K_j].
$$
Write $R_\theta(m)=R_\theta(m,m^2)$,
$B_i=S_i+\gamma[R_\theta(m_i)-R_\theta(s)]+1_{\rm late}\gamma(u_i^C-kv_i^C-e_i-d_0)$, and
$$
\Delta_i=TB_i+(1-2A)t_i+\nu S_i+f(m_i)-f(s)-\sum_jw_jD_{j,i}+AO_i+A\alpha_i+(B-A)g_i.
$$
Multiply the common identity obtained from (5.4) by $T$, add the $w_j$-weighted pool chains, and substitute (5.2)–(5.3). The exterior substitutions use $\nu_j=[1-(1-a_j)(1+\gamma)]/\gamma$, $\nu_j+1-a_j=a_j/\gamma$, and $\sum w_j(\nu_j+1-2a_j)=\sigma$. The result, with $\mathcal M=I(M;W_V)-\sum_i I(M_i;W_i)$, is
$$
0=C_0n+X_E^*+\sum_{i\in V}E[\Delta_i+BR_i+Lg_i^W+\sum_jw_jP_{j,i}]
 +L[D(W_V\|X_V)+\mathcal M+\sum_iJ_\theta(m_i,\bar v_i)]. \tag{5.1}
$$

**Pairing, (6.1)–(6.2).** At fixed $u$, use $P^\sigma(w,b)=P_{X_V}(w)\prod_i P(M_i=b_i\mid W_i=w_i,M_{J_i}=b_{J_i})$. Reverse exposure normalizes the product for each word. Relative to mask posteriors conditioned only on $W_i$, the divergence decreases by $\sum I(M_i;M_{J_i}\mid W_i)$. Mask independence expresses this as the difference of single-site mask informations with and without the public masks. This replaces $\bar v_i$ by $\zeta_i=E[v_i^C\mid\text{record},M_i=0]$ in the rank term since their means agree. The divergence chain under $P^\sigma$ gives stopped-step divergence $d_i^{tr}$ and late-bit divergence $D_i^\sigma$. Thus the last bracket in (5.1) equals $\sum_i E[d_i^{tr}+J_\theta(m_i,\zeta_i)+r\langle D_i^\sigma\rangle_i]$.

Let $\Phi(x)=0.50(0.09-x)_+$, $\epsilon=0.000072$, $d=0.00145$, $m_i^C=E[Q_i\mid X_C]$, and $F_C=E_X\Phi(m_i^C)$. Superscript $A$ is the hypothetical early read. Brackets average over the remaining late masks. The score used in the contradiction is exactly
$$
\begin{aligned}
E_i^A&=\theta(\Delta_i^A+BR_i^A+\epsilon)+Ld_i^{tr}+\theta\langle F_C\rangle_i,\\
Y_i^L&=\langle\Delta_i-(\theta/r)F_C+BR_i+L(g_i^W+D_i^\sigma)\rangle_i+(L/r)J_\theta(m_i,\zeta_i)+\sum_jw_j[(\theta/r)P_{j,i}^A+\langle P_{j,i}\rangle_i],\\
P_i^{pair}&=Y_i^L+d+E_i^A/r,\\
0&=(C_0-\theta\epsilon-rd)n+X_E^*+r\sum_{i\in V}E P_i^{pair}. \tag{6.2}
\end{aligned}
$$
The opposite hinge coefficients cancel after mask weighting. The constant is $0.0000364410471694128\ldots$. The combination $n>0,\ X_E^*\ge0,\ P_i^{pair}\ge0$ at every required record would give the contradiction.

### Checks on actual joint distributions

I enumerated all 255 nonempty subfamilies of the 3-bit cube, kept all 121 union-closed ones, and used the first 1, 2, or 3 sites for $V$. This includes zero bits, deterministic sites, duplicate incidences, singletons, the empty member and empty exterior. Each test enumerates pairs, full-receipt pools, masks and priority permutations. It evaluates uniform fibre sizes by counting members. The paired test constructs the reference law, stopped outcomes, late divergences, and early and late scores at their respective records. The worst absolute residuals for (5.1), (6.1), (6.2) were $5.89\,10^{-15},1.00\,10^{-15},5.33\,10^{-15}$, rounded up. These are algebra tests on arbitrary retained sets. The finite families need not satisfy the contradiction hypothesis. [Enumeration](balance.py) · numerical record

I also used 40 seeded, nonuniform, full-support joint laws with arbitrary dependence on the 3-bit cube. The legitimate extension of the algebra replaces $\log N$ by $H(X)$ and each expected log fibre size by $H(X)-\mathrm{CE}(D,P_{X_V})$. The maximum absolute residual across all three identities and all tests was below $8\,10^{-15}$. The replacement costs can be signed. With unsupported union prefixes the original divergence can even be infinite. Uniform fibre counts and the family support bound require their stated hypotheses.

For an explicit correlation check take the uniform family $\{000,100,010,110,111\}$ and retain the first two sites. Conditional on $K=(1,1)$, four of six original ordered pairs have exterior union 0 and two have exterior union 1. At those two receipts the probabilities of a first arm with high word $00$ are $1/4$ and $1/2$. The probability all three returned first arms have high word $00$ is $(2/3)(1/4)^3+(1/3)(1/2)^3=5/96$. Independent returns given only $K$ would give $1/27$. This is an actual three-trial correlation preserved by the paper’s experiment.


## Reduction audit and remaining proof obligations
| Location | Independent check | Scope or open dependency |
|---|---|---|
| Lemmas 3.3–3.5 | Conditional expectation contracts the convex feature and raises the concave entropy on coarsening. A deleted dominated site has conditional entropy at most $0.38880\log2<0.295$. For the product fit use the size-biased law $x\,d\mu/m$; zero atoms then have no mass. The derivative of $A_0(yA_0^{-1}(a))$ is $\log(1-xy)/(y\log(1-x))$, increasing in $a$ by the decreasing $y^k$ covariance argument. Jensen twice gives $Eh(QQ')\ge m^2 A_0(q^2)$. | $A_0=h(x)/x$ is strictly decreasing; $q\ge m$. At $e=0$, $Q\in\{0,1\}$ a.s. and $u_i=0$. At $0<e\le.350$, the ratio comparison on p. 6 gives $u_i>e_i$ for $m_i\ge s$. If $V$ were empty, conditioning the union chain on both predecessors gives $H(Z)>\log N$. The Appendix A endpoint constants passed. |
| Lemmas 8.1–8.3 | At each split site the $2^j$ possible arm choices have a uniform omitted choice conditional on $K$. Supplying previous orientations can only increase the averaged KL to the product reference. The one-site comparison (8.1) and chain rule therefore price the dependence between returns conditional on $K$ by $(A_j/j)\Gamma_j$. Also $\lambda-I((X_V,Y_V);Z_E\mid K)=H(Z_E\mid X_V,Y_V)-L_E\ge0$. | Counting independent returns at $K$ alone would discard $\Gamma_j$. The example above shows why this term matters. The one-site proof uses the endpoint and uniform minima of its simplex function, with the derivative $-\infty$ at a zero coordinate excluding nonvertex boundary minima. |
| Lemmas 8.4–8.7 | Off the availability event the forecast equals one. Expanding the iid product gives the three terms in (8.2). On two fibres the restrictions revealing opposite arms are independent conditional on the **two** projected words. Their entropies bound the log cardinality of the union fibre from below. Expansion gives (8.3) and its transfer with $w=0.84950838$. | These lemmas by themselves do not prove Estimate 1. The reassembly actually invoked is Proposition 8.9, Corollary 8.10 and B.2–B.4. |
| Exterior, (8.4), (B.1)–(B.12) | The arity charge is $0.03(1+2/4)+0.97\cdot2(1+2/8)=2.47$. On B.2’s marked cells, independence survives conditioning on the full receipt and each return’s **own** predecessor, since the conditional likelihood then factors. The stock lower bound uses $E[t(R)z(R)^2]\ge E[t(R)^3]$ and convexity on the union-presence subprobability measure. Four exact rational price checks and the continuous B/B rectangle comparison passed. | B.1 invokes S1’s prefix and fibre identities. B.2 invokes S4’s simultaneous endpoint/refund allocation, S5’s future-information identity, S11–S16’s endpoint and gate bounds and rational dual planes. The complete dependency chain and the 135-plus-135 plane checks were unavailable. I cannot sign off on $X_E^*\ge0$. |
| Lemmas 8.11–8.14, B.9(i) | Bayes’ rule gives early reference probabilities $a'=\theta m/(m-rd_*),\ b'=\theta(1-m)/(1-m+rd_*)$. With $d_*=m(1-m)-\zeta_i$, the entropy floor and concavity of $h(x)$ in $x(1-x)$ give $d_*\ge.08676(1-.08676)$. The stopped-step proof bounds $Ld_i^{tr}\ge.018\theta t^A$, exceeding the allocation $.01746\theta t^A$. The copied cut refines the early prefix, giving the hinge Jensen sign. | The bracket containing the early site score in Proposition 8.14 still needs B.9’s fitted-score calculation. The paper reports 1,137 and 177 boxes split at 0.8524 with lower margins $6.269\,10^{-9}$ and $0.000555851730$. I did not certify those boxes or all of S3/S6’s reductions. |
| Propositions 8.15–8.18 and Lemma 8.20 | For fine forecasts $p=QQ'$, $t=Q+Q'-2p$, the AM–GM lower edge $2\sqrt p(1-\sqrt p)$ is valid. The coarse count pair is $(\hat p,\hat t)=E[(p,t)\mid K_{<i}]$. Equation (8.7) uses the coarse kernel. In (8.8) the subtracted envelope is at the **fine** product. Curvature in $t$ gives $4(A-a)/(1-p)$, and the tangent loss below the edge is paid by $g_i$ before taking the remaining count reserve. | A direct example is an equal mixture of fine pairs $(Q,Q')=(0,0),(1,1)$ in one conditional cell. Its coarse pair is $(1/2,0)$, below the fine edge. This illustrates the algebraic domain issue in Remark 8.17; the paper explicitly allows it. At $p=1$, $t=0$ and the weighted count contribution is zero. |
| Lemmas 8.21, 8.23, B.20 | The sign of the mixed rank derivative follows from $2m^2(1-m)+2mr(m-y)^2-y(1-y)\ge0$ for $y=m^2+v$. For $m\ge1/\sqrt2$, use $y(1-y)\le m^2(1-m^2)$. The common product is iid **within a label**. At fixed cell mean its power expansion has negative squared higher moments and a linear log-moment, hence is concave in the cell law. The minimum of that energy minus a linear price is achieved with at most two support points. | This two-point reduction applies to an individual affine price at fixed mean. It does not reduce the full final verification to two-atom forecasts. The global feature and entropy intervals can require four. |
| Lemmas 8.25–8.31, B.27–B.31 | More than four positive grid masses admit a two-sided perturbation preserving the active constraints. In (8.9), the denominator is positive since the Green-kernel tilt from interior node $x$ to $y>x$ stochastically raises the curvature ratio $0.09t/(1-0.91t)$. I checked the actual four-mass enumeration, including inactive boundaries, and the common and matrix minorants, below. | Rounding is performed inside each common cell to preserve its mean. The final objective prices the resulting entropy, feature and count errors. The positive/negative moment-split objectives use the same comparison mean and rounded law. One cannot choose the branch on a different law. |

I stress-tested the conditioning issue in Lemma 8.20 by enumerating every partition of the unordered fine-pair outcomes for seven input laws at slopes .58, .745 and .80. In 1,557 of 3,063 cases a coarse cell fell below the fine-pair edge. The smallest reserve slack was $-1.12\,10^{-16}$ or larger, within double roundoff. A separate simplex test of (8.1) on all denominator-1 through denominator-10 orientation laws included vertices and proper faces for both arities. No negative slack was observed. These tests supplement the sign arguments. [Boundary checker](boundary.py) · numerical record

### Exact regions that close (6.2)

| Required sign | Domain and source | Audit status |
|---|---|---|
| $X_E^*\ge0$ | Every exterior on the maximal-incidence-first deletion. B.2’s low-mean tiers use $m<.61230$, the ordinary entropy tier and the $e\le.350,\ \psi>.158$ tier. B.3–B.4 transfer/reassemble the estimates. | Receipt coefficient and B/B support checked. The paper reports unnormalized low-tier margins $0.0000040593,\ 0.000012375161$; no independent result here for these two plane minima. |
| $E_i^A\ge0$, and $P_i^{pair}\ge0$ outside $0.629<q<0.870,\ s\le m<0.640$ | B.9–B.12. Among the paid regions are $q\le.629$; the exact zero/live law at $m=s,\ q\in[.629,.732]$; and the six outer boxes on p. 52. Their $(q_l,q_h;m_{\min})$ are $(.622,.850;.622),(.850,.856;.625),(.850,.902;.640),(.902,.91324;.640),(.850,.85225;.622),(.856,.8595;.625)$. The first four outer rows use allowance .001 and the final two use .00136. The intercept uses both early and late allowances. | Intercept rigorously checked. Early/outer plane, arbitrary-low-fit and reused history estimates remain open here. B.7–B.9 also give intermediate sufficient fitted, separated-support and intermediate-band conditions. |
| $P_i^{pair}\ge0$ on $[.629,.800]$ | $s\le m\le\min(q,.640),\ e>.295$. B.18(i) requires $\mathcal S>0.000000017+2.30m^2(m-s)$ for two arbitrary finite one-arm laws with common mean and entropy moment. (B.37) adds exact nonnegative reserves. | Directed baseline and entire B.24 rounded minimization checked. The Hermite supports, moving-calibration estimates and B.23’s full reciprocal-price certificate are not all independently established. |
| $P_i^{pair}\ge0$ on $[.800,.844]\cupnumerical record. |
| $P_i^{pair}>.00043998+Q_i^{rank}(b)+R_i^{all}+\eta_A$ for some $b$ | B.27, (B.53)–(B.60), $s\le m\le.640,\ e>.295,\ q\in[.844,.85635]$. The extra premise $\psi\le.158$ follows from (3.1) because $e\le.640A_0(.844)<.350$. | All final vertex domains independently exhausted. See the inequalities, counts and coverage below. The exact rank, receivers and early term must still be supplied by their analytic reductions. |

C.4 gives 4 exterior, 4 early, 19 outer, 12 lower, 5 upper and 6 last-group invocations. Some invocations test multiple boxes or rows. The three Section 7 sign obligations should not be confused with 50 logically independent theorems. Entire numbered manifest · Appendices B and C


## Direct test against the R3 archive
Let $m=1-0.385111787481=0.614888212519$. For a phase row with scaled first entries $\ell,b$, the atoms $0,x,1$ have probabilities $1-\ell,\ell-b,b$, where $x=(m-b)/(\ell-b)$. Time weights are in the third column. The first 18,000 rows have two positive masses; the last 550 have three. The middle component has atoms $0,z$ with $\Pr(Q=z)=m/z,\ z=0.80298146622414$. The low component has atoms $0,1/2,1$ of masses $1-m-a_0/2,a_0,m-a_0/2$, $a_0=10^{-14}$. The finite flag construction in UPPER.md distinguishes a designated coordinate from a simultaneous realization of all groups.

| Model component | Computed fit $q$ | Independent result |
|---|---:|---|
| 3,457 high two-atom phases | .6148895323–.6289974744 | In the paper’s lowest fitted region. Included in the directed bound below. |
| 14,543 high two-atom phases | .6290015564–.6883643146 | Minimum directly evaluated B.18 scalar $0.0419552918974$ at phase 17999, zero-based. |
| 550 high three-atom phases | .6883718555–.6925090344 | Minimum directly evaluated B.18 scalar $0.0419634292316$ at phase 18000. |
| Middle | .80298146622414 | $e=.379999999999535,\ u=.381511693153706$. In the first positive B.25 row. |
| Low | $1-q$ of order $10^{-16}$ | $e=a_0\log2=6.93147\,10^{-15}$. At this read the retained condition $e>.295$ fails. Its negative copied-prefix $\Delta_i$ in one test is outside the retained domain and is not a counterexample. |

**A directed test that does not guess the history label.** In (8.6) put
$$
K_0(p,t)=\sum_j w_jh(p+a_jt)-A(1-p)h(t/(1-p)),\qquad
\phi_\lambda(p)=\min_{2\sqrt p(1-\sqrt p)\le t\le 1-p}(K_0(p,t)-\lambda t).
$$
Write $M_0=B-A,\ \beta=B+L-(2A-1),\ d_h=.50\theta/(rL)$, and $C_\lambda(m)=-(B+L)d_0+L[R_\theta(m)-R_\theta(s)]-f(s)+d+2m(1-m)(\lambda-A\log2)$. For a late marginal $\mu$, the following lower bound follows from (8.8), Proposition 8.18 and Lemma 8.23, retaining the rank, receiving and count reserves separately:
$$
 C_\lambda(m)-\beta Eh(Q)+E_{\mu\otimes\mu}[M_0h(QQ')+\phi_\lambda(QQ')]
 + L\{km^2-t_+^2+E_\mu \min[L_{t_+}(Q)+t_+^2,L_{t_-}(Q)+t_-^2+d_h Q]\}.
$$
Here $F(p)=h(p)-kp$, $L_t(x)=2t\sqrt{F(x^2)}-t^2$ up to the **larger** crossing $F(x^2)=t^2$, then $L_t(x)=F(x^2)$. The root is only used where it exists. I chose $\lambda=.62,\ t_+=.57,\ t_-^2=t_+^2-.09d_h$. These choices satisfy the common and count lemmas independently of the fit. They are my choices for this archive, not the paper’s moving calibration. B.18’s exact scalar uses the same expression with $\lambda=\partial_t K_0(0,2mq/(m+q))$, $t_+=m\sqrt{A_0(q^2)-k}$, and the mean of the two marginal common prices for cross laws.

I enclosed every block of 32 phase rows, using interval masses and rates, the concave count envelope on the enclosed product range, and the global strong-convexity lower bound for an interior trial. The resulting lower endpoints exceed **0.0170999613982 for every high phase** and **0.00435572438764 for the middle law**. These bound the displayed part of the late score including $d$; applying the bounds to a paper record additionally requires its common/independent/pool laws and the sign of its other terms. The separate CSV includes $e,\psi,q,Eh(QQ')$, both fine-label pool entropies, the exact late $\Delta_i$ of (8.7) under two specified label completions, and B.18’s scalar where its fit applies. On nested prefix words the count prefix identifies the unordered pair of rates. The two chosen copied cuts reveal none or all of that prefix. [Independent archive bound](archive_bound.py) · numerical record · all phases · [decoder and direct evaluation](archive.py)

**What the old product model actually lacks.** Write $u=m/z$ for the middle live probability. Realize the live and dead states with a single history bit. A live state has conditional omission probability $z$, a dead state has omission probability zero. Label the live state first by 0, then by 1. Both constructions have exactly the archived forecast law. In the second construction a mixed live/dead pair has union history 1, so the original-law forecast at the union is $z$; in the first construction that forecast is zero. The true product omission on a mixed pair is zero in both cases. Thus the second $R_i$ exceeds the first by $2u(1-u)[-\log(1-z)]$. Direct enumeration gives $0.0398166348404$ and $0.622585963267$, respectively. Both supports are union-closed, although the assigned laws are nonuniform. The generalized identities also pass on explicit nested-history completions of the middle and terminal three-atom high laws. numerical record

No unique violated three-trial correlation can be read off the JSON. The model can have those marginals and obey the full-receipt singleton channel. What fails as an obstruction is the inference that the old product and shared-prefix budgets suffice to price the new experiment on an actual family. The common record for the returns, the cross entropy at the *pooled word*, and the exterior log fibre sizes are additional joint data. The positive marginal-only bound explains directly why the archive’s designated high phases do not refute the new local inequality.


## Independent interval certificates and adversarial search
I used the specified repository Python, version 3.15.2, with NumPy 2.5.5 and SciPy 1.18.1. The interval code is a fresh implementation from the PDF. Scalar endpoints use 46-significant-digit Decimal arithmetic. Each elementary interval operation widens the rounded results by one adjacent Decimal on each side. Binary entropy takes the upper value at $1/2$ if the interval straddles its maximum. Logarithms, square roots and exponentials use the corresponding correctly rounded Decimal operations and widen. Binary64 vertex arrays widen elementary operations with nextafter, take all four endpoint products and assert positive denominator intervals for division. Trial roots only select an evaluation point. The derivative residual and curvature, or an explicit supporting tangent, give the bound. Numerical eigensolutions serve only to propose factors. [Scalar arithmetic and polynomial check](directed.py) · [vertex arithmetic](final_row.py) · [count and matrix checks](count_grid.py)

| Independent directed check | Result |
|---|---|
| Appendix A.2 | All 12 strict enclosures passed. The intercept is between .000036441047 and .000036441048. numerical record |
| B.2, pp. 34–40 | All four exact rational mark prices lie below their published upper bounds. The unused receipt coefficient is exactly $5904083272783859/6950000000000000>.84950838$. A separate rectangle cover verified the B/B band inequality and tail coefficient. [Checker](exterior.py) · numerical record |
| B.21(c), (B.42) | Over the **entire** closed interval $q\in[.629,.800]$ at $m=s$, 124 adaptive mean-value boxes give $S_2\ge.00003093080396197$, exceeding .000030894641. Weakest box $[.648037109375,.6482041015625]$. numerical record |
| Mean transfer | On the full feasible $(m,q)$ domain in B.21(c), 28 boxes give $\partial_m(S_2/m^2)>5.90970$. Independent enclosures also give lower bounds 3.51881819 and 3.51863819 for the uncorrected normalized derivative numerators in B.11 and B.12. [Checker](transfer.py) · numerical record |
| B.24, (B.44)–(B.46) | Independently rounded both arms, enclosed the entropy-chord loss by .000095136794, and enumerated **46,254,706** feasible or potentially feasible vertices over 200 closed tiles. This exactly matches the paper’s count. With its motion allowance $4\lvert q-q_0\rvert$ and univariate support as inputs, the rounded lower endpoint is **.0003275324153451**. The weakest tile is $[.7995,.8000]$; the reported bound is .000327532304. This tests the terminal minimization. The validity of its upstream moving Hermite support is a separate obligation. [Checker](lower_vertices.py) · numerical record |
| B.11, pp. 82–83 | Proved the polynomial minorant lies under $\phi_\lambda$ on all $p\in[0,1]$, with slack at least **.0000188498729397**. Independent bisection accepted 67 closed intervals. Weakest interval $[.9296875,.9375]$. The endpoint at 1 uses the finite logarithmic chord bound. The coefficient test for concavity of the supported energy in the weights also passed. numerical record |
| B.25, (B.48), (B.51)–(B.52) | At each comparison mean, all **22** B.11 rounded objectives exceeded its row’s $b_0$. The independent check used 105 subdivisions of the half grid for every row and evaluated 14,820,834 potentially feasible vertices across the rows. Negative constants in the last six rows are intentional; their sufficient extra tests are $I_i^L\ge-b_0/8.14$ or $m_i\ge m_0\sqrt{1-b_0/(b_0+1.7592)}$. [Checker](adjacent.py) · all 22 results |
| B.27, (B.55)–(B.60), C.5 | All **27** parameter comparisons passed: 21 standard rows, one grid-75 comparison, four grid-92 objectives and one grid-61 comparison. **127,007,118** potentially feasible vertex evaluations, counting each objective separately. Lowest certified endpoint **.0004403745429828**, on row 18. Standard rows · special rows |

**Final feature band.** I extracted the dyadic grid $x_j=2^{-104}\lfloor2^{104}j^2/(2N^2)\rfloor$ and its reflected half, including one copy of $1/2$. The entropy and feature slabs in (B.56) are enlarged in their respective rounding directions. For each outer pair bracketing the mean I tested the two-point law, each three-point law with an active entropy or feature endpoint, and all four-point laws with both active. An interval which merely overlaps feasibility is retained. Every pair of positive weights must satisfy the necessary ratio screen used before (8.9). At weight zero the smaller support is included. The mean lies strictly between nodes in these computations.

For each common price I proposed radii and verified all node-pair inequalities (B.57), then used (B.58). On the count-corrected rows, directed matrix multiplication encloses $P K_gP+NN^\mathsf T-UU^\mathsf T$ entry by entry. Its maximum absolute entry is debited from the objective. On the exact-envelope grid-92 rows this debit was below $1.88\,10^{-12}$ in my implementation. It is larger than the authors’ reported debit and still permits the stated margin. I used a tangent upper bound on the concave rank conjugate and the exact entropy-chord supremum from the entropy conjugate. These choices and the independently generated radii explain why the endpoints can differ. [Final grid checker](final_row.py) · [Gram/residual checker](count_grid.py)

| Final comparison selected for inspection | Independent lower endpoint | Relevant details |
|---|---:|---|
| Grid 63, row 18 | .00044037454298 | $q\in[.8525,.85557]$, $\psi\in[.149,.154]$, $b=.303,\ t_+=.414$. One two-point, 11,191 three-point and 3,425,358 four-point candidates. The weakest enclosed vertex used nodes 28, 29, 59, 113. The paper reports .000439984700 and the same total of 3,436,550. |
| Grid 75 | .00045474788438 | $q\in[.85557,.85635]$, $\psi\in[.149,.154]$. |
| Grid 92, first tile | .00144519354541 and .00073644496668 | $q\in[.8525,.85560]$, $\psi\in[.154,.158]$, low/high rounded second moment respectively. |
| Grid 92, second tile | .00232144316367 and .00131271645551 | $q\in[.85560,.85585]$, same feature and split. |
| Grid 61 | .00321204572388 | $q\in[.85585,.85635]$, $\psi\in[.154,.158]$. |

The standard fit cuts are .844, .848, .8525, .85557, .85635. The feature cuts are 0, .112, .125, .140, .149, .154, .158. The special rows replace parts of the highest two bands. On the split rows the low-moment objective adds $+.95(M_2^\#-.516)$; the high-moment objective adds $-.15(M_2^\#-.516)$. Each addition is nonpositive on its selected half; both include equality. Testing both objectives over the entire enlarged polytope avoids pruning a record on the split. The printed table’s unused rows 19 and 22–24 therefore do not leave a hole. These are results for the finite objectives. The logical transfers from a family to those objectives still have hypotheses.

**Independent search.** I minimized the exact B.18(i) scalar for two different three-atom laws sharing the specified mean and fitted entropy. The search mixes an endpoint pair with the point mass at the mean, solving the mixing weight to impose the entropy, and rejects infeasible parameters. Differential evolution used seed 1098 and 3,981 objective evaluations. The smallest slack it found over $0.000000017+2.30m^2(m-s)$ was **.00020895527**. The separate zero/live test of (B.42) found **.00003331185445** at $m=s,\ q\simeq.6475579673$. Endpoint probes include $q=.629,.700,.800$, $m=s$, and $m=\min(q,.640)$, including the collapsed distribution $m=q$. The arbitrary-law search covers a parameterized subset; the closed-interval baseline certificate above covers the entire zero/live curve at $m=s$. [Scalar definitions and search](scalar.py) · numerical record

For (B.45) I implemented the normalized pointwise expression, including the $+\epsilon R-\epsilon w$ and $-wV/R$ terms, and evaluated the contact by its removable limit. Searches on both compact components outside $|x-q|<.012$, including $x=2^{-28},1$, found lower values about .00059645 and .00058884. The smallest sampled contact intercept over 501 fits was .0000882582. These are floating-point observations. The authors’ **.000000047323** is a directed lower endpoint of their compact certificate; it is not a predicted value at a minimizer. I have no independent interval certificate for all (B.45) boxes, the analytic small tail, and the contact band taken together. [Implementation](scalar.py)

## Reproduction

Run in this directory with Python 3. NumPy and SciPy are used by the numerical programs. The last command checks row 18. Use `--grid63` and `--special` for the other final rows. The archive comparison uses the included compressed model.

```sh
python3 balance.py
python3 archive.py
python3 archive_bound.py
python3 directed.py
python3 final_row.py
```
