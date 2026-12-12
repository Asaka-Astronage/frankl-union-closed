# Coupled Yang–Zhang cuts with a common exterior account

**Literature update, 13 December 2026.** Yang and Zhang report a strict bound of 0.38880. Later public drafts report strictly higher constants, including Correia’s 0.40111 and Long’s 0.4016611. The 0.38890 figure is a separate certificate for the deletion method. [Yang–Zhang](https://hexagonmath.org/2612.01098v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long, dated draft](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

**Verdict • partial.** At \(p=.389105\) the Phase 14 disclosed table and a sufficient proof of the **whole exterior sign** can coexist at exactly the Phase 14 prices. The troublesome deleted row at .856 is payable. The local table still misses a dangerous three-valued forecast. I get **no improvement to the verified .38880 bound for uniform union-closed families** and no sharp cap on the general architecture.

| Question | Result in nats, with scope |
|---|---|
| Same prices as Phase 14, \(j=4,\ T=4.57964\) | Independently replayed disclosed floor \(>5.50330\,10^{-6}\). New all-law exterior middle tier \(>10^{-6}\), low tier nonnegative, legal nonempty deletion. |
| Arbitrarily gradual changes of the one positive forecast rate, with a common trace | New integrated lower bounds \(> .000024\) at .389105 and \(>.000005\) at .389112. They allow arbitrary count coarsening and discard nonnegative receiver prices. |
| Sharpness at fixed \(j=4,T=4.57795,t=.536,u=.604,r=.944\) | Supremum in \([.38911583,.38911585]\) for the **zero/live, fine conditional entropy comparison** defined in §4. Exterior passes at the lower endpoint. |
| Allow two positive forecast values plus zero | The first schedule scores \(<-.00312596\) at .389105 in the integrated relaxation, \(<-.00203745\) even at .38885. Selected partially disclosed records also defeat the weaker pairwise game with actual limiting receivers. |
| Allow any cut distribution and any finite-price arity mixture | Upper exclusions from .38916 for the disclosed pattern game and from .38930 for a trajectory comparison. Both allow the bare receipt bill. Neither is a general UC exclusion. |

All claims of computational certification below use outward Decimal arithmetic or explicitly identified upstream results. Optimization, quadrature and finite tests are labeled separately. I use the [exterior audit, §§1–2](../yz_exterior_audit/README.md), [C1, §1](../coupled-record-audit/SCALAR-CHECKS.md), [ceiling probe, §1C](../yz_ceiling_probe/README.md), [receivers, §1](../yz_squeeze_hybrid/README.md) and [Phase 14](../coupled-record-audit/README.md) as mathematical inputs. In particular the earlier real-variable and finite-family lemmas and the historical 135-plane and S24 computations are **not** independently re-proved by this directory. The new numerical certificates need no upstream files.

## 1. Which quantities must have the same prices?

Write \(X,Y\) for independent uniform rows in a union-closed family of size \(N\ge2\), \(V\) for the surviving coordinates, \(E\) for the rest. Bits indicate presence. Entropies use natural logarithms, \(h\) is binary entropy and \(d\) binary KL. Write \(Z=X\vee Y,\ G=Z_V,\ K=X_V+Y_V\) with counts in \(\{0,1,2\}\). Draw \(j\) independent ordered pairs conditional on the **same** receipt \((K,Z_E)\). Write \(U_j\) for the high union of their first arms. For the common word \(W_t\) draw an iid Bernoulli-\(t\) mask \(M\) on \(V\), draw a native trace on \(M\) and take the high union of two independent conditional completions. All common quantities with no subscript average the relevant *scores* over the chosen cuts.

Use
\[
 s=1-p,\quad\gamma=2s-1,\quad a_j=2^{-j},\quad A_j=h(a_j)/\log 2,\quad
 a=\sum w_j a_j,\quad \sigma=a(1-\gamma)/\gamma,
\quad B=T-1+2sa/\gamma,\quad L=\gamma T .
\]
Here \(w\) is a probability law on integer \(j\ge2\) and \(B,L,T\ge0\). Write \(C_Q=E\log|\mathcal F_{Q}|\) for expected log **native** exterior fibre size over a random high word. Put \(P=\mathcal L(X_V),\ H_E=H(X_E\mid X_V)\). With TC denoting total correlation, define
\[
 K_j^*=A_j[2\,{\rm TC}(X_V)-{\rm TC}(K)]-{\rm TC}(U_j\mid K).
\]
The exact exterior tested here is
\[
 X_E^*=B(C_G-H_E)+L(C_W-H_E)+\sum_j w_j(C_{U_j}-H_E+K_j^*).
\]
Indeed \({\rm CE}(Q,P)=\log N-C_Q\). The high score uses the three cross entropies minus \(H(P)\) at the same respective weights, subtracting \(K_j^*\) in each ordinary column. It sums with \(X_E^*\) to zero. This is why positivity of a proper lower bound for the entire high score would contradict the exterior sign.

### Legal order and nonemptiness

Use one representative of each maximal incidence class. Delete all other coordinates first, keeping a dominating representative present throughout. For an omitted representative duplicate or dominated \(i\), \(H(X_i\mid X_j)\le p\log2<.295\) for its dominator \(j\). Next exhaust deletions at conditional entropy \(\le.295\). There is **no** optional feature pass. In reverse order the conditioning set is exactly the complement present at each deletion. Determine the .09 tier after fixing the order. Every survivor has full-complement entropy \(>.295\).

At an exterior read let \(\mu\) be the law of the native omission forecast \(x\) given its own past. Set
\[
 m=Ex\ge s,\quad e=Eh(x),\quad u_0=E h(xy),\quad D=2me-u_0,\quad Q^m=2(m-s)e
\]
with \(y\) independent of \(x\) and identically distributed. For \(e>0\) fit \(m h(q)/q=e\). The product-entropy comparison in the ceiling probe gives \(u_0/e\ge m h(q^2)/(q h(q))\), with the quotient increasing on the range used here. [exterior.py](exterior.py) checks \(s h(.855)/.855>.295\), \(s h(.855^2)/(.855h(.855))>1\) at each anchor. Hence \(q>.855\) and \(u_0>e\). At \(e=0\) both vanish. If \(V\) were empty the chain would give \(H(Z)\ge\sum u_0>\sum e=\log N\), impossible by closure. This argument uses the cap at **all** deleted coordinates.

## 2. Paying the exterior

### 2.1 Receipt and endpoint ledger

Here are the upstream identities and signs used from S1–S5, S10, S12, S13, S15 and B.1. The all-arity use follows the C1 account. Define
\[
 \lambda=H(Z_E\mid K)-\sum_i u_{0i},\quad
 \iota=I(X_V,Y_V;Z_E\mid K),\quad I_0=I(K;Z_E\mid G),\quad
 \Xi=D_{\rm KL}(Z\Vert X)-D_{\rm KL}(G\Vert P).
\]
All are nonnegative. The high-pair conditional total correlation of the \(j\) returns is \(\Gamma_j\). The nonnegative prefix increases are \(J_{{\rm pre},j}\). The S1 entropy deficit for the current union bits given all returned predecessors telescopes to \((j-1)\lambda-\Gamma_j-J_{{\rm pre},j}\). After B.1 the fibre terms above \((1-a_j)\sum u_{0i}+a_j\sum D_i\) are
\[
 -(j-1)\lambda+\Gamma_j+(1-2a_j/j)J_{{\rm pre},j}+a_j\mathscr S_j+D_{{\rm bit},j}/2 .
\]
The held comparison costs at most \(A_j\Gamma_j/j\). In \(\mathscr S_j\) retain the native endpoint \(J_i\) and the omitted-pool increment \(\mathcal L_{ij}\), dropping within-group dispersion. Pay the S4 posterior correction at most \(2[(j-1)\lambda-\Gamma_j-(1-1/j)J_{{\rm pre},j}]\) before multiplication by \(a_j\). The remaining coefficients are \(1-A_j/j+2a_j\) and \(1+2a_j-4a_j/j\) on \(\Gamma_j,J_{{\rm pre},j}\). Thus the bill is \(c_j=(j-1)(1+2a_j)\). Expanding \(C_G=\sum u_{0i}+\lambda+\Xi+I_0\) and using S12 gives, with \(M_0=T+\sigma\),
\[
 X_E^*\ \ge\ B(\Xi+I_0)+(B-\bar c)\lambda+
 \sum_i\left[(M_0+a)Q_i^m+LP_i^+-M_0 D_i+aJ_i+\sum_j w_j a_j\mathcal L_{ij}\right]. \tag{1}
\]
Here \(\bar c=\sum w_j c_j\). The unused held terms, divergence and dispersion have their original signs. For a single return let \(\nu_i\) be the information of its next pair about the full receipt given its own pair past and current union bit. S5 gives \(\sum_i\nu_i=\lambda-\iota\). The union bit is a function both of that pair and of the receipt, which gives the subtraction in this entropy chain. Charging \(\tau_j\nu_i\) once at each site requires only \(B\ge\bar c+\sum w_j\tau_j\). More generally a uniform \(b_\lambda\lambda+b_\nu(\lambda-\iota)+d_0\iota\) requires \(B\ge\bar c+b_\lambda+\max(b_\nu,d_0)\) on the abstract resource interval. There is no paid selection in these fixed schedules.

B.3/B.4 replace **one** share of \(\lambda+\Xi+I_0\) by the cross-entropy costs \(C_R+C_D\) of removed representatives and dominated coordinates. In the dominated block \(C_D=B_D+\Omega_D+\sum_D(D_i-Q_i^m)=\Omega_D-H_{\rm gap}-U_D\) in the audit's notation. Further suffix reallocations spend their \(I_0\) and \(\nu\) terms. They supply no free extra coefficient. I use zero such transfer, in particular none of the historical .84950838. This leaves a single ledger even when there are no dominated sites.

### 2.2 The scalar falsifiers and the real two-return payment

For **fixed** support functions the scalar feasibility test is the intersection over all deleted \(\mu\) of
\[
 T[Q^m+\gamma P^+-D]+(\sigma+a)Q^m-\sigma D+aJ+\text{paid mark}\ \ge0 . \tag{2}
\]
Equivalently take each slope's lower, upper or constant test and intersect with the bill. This is exact for that comparison. Historical B.2 uses \(w_3 X_3\) and a uniform \(6.121807717454w_3\) reserve. Failure of (2) for one menu does not imply failure of \(X_E^*\). A necessary and sufficient physical cone is unknown.

For \((1-s/q)\delta_0+(s/q)\delta_q\) and \(q^2>2/3\), divide out \((s/q)^2\). The independent gate, deficit and endpoint are \(P_q=h(q^2),D_q=2qh(q)-P_q,J_q=2(1-q)h(q)\). The high diagonal cannot improve that gate. With no mark the required \(T\) is \((\sigma D_q-aJ_q)/(\gamma P_q-D_q)\) for positive slope. At .389105, pure four, \(T=4.57964\), [directed output](exterior.log) gives

| \(q\) | \(e\) approximately | unmarked \(T\) needed | actual unmarked scalar score |
|---|---:|---:|---:|
| .856 | .294142176 | 5.474495914 | −.001666265383 |
| .92501 | .175909005 | 1.299285764 | +.016563762369 |

The second row also avoids the entire historical cubic band. It forces \(T/a>20.78857\) there. The first row is the more damaging one here.

S22/S24 at .390, pure two, \(T=6,\ B=281/44\), cover the .30 pass, including every .295 deletion. They use \(.750972\nu_i+\lambda_i\) in the middle tier, hence the bill \(1.5+1.750972\). The six-box sign \(>10^{-6}\) is an imported result. [two.py](two.py) checks the low coefficient \(.22(6)-.192(6+39/44)+.012/.724>.01439276\) and held coefficient \(215/44-1-h(.25)/\log2>3.07508551\). The bare scalar wants \(T>32.09649\) at .8553, and \(>31.03185\) at .856. This discrepancy is real. Transplanting the reserve alone to new prices would not establish the site signs.

At the **new** prices .389105 and \(T=4.57964\) the argument below with reference .857 on the exact .856 row uses \((j,N,b,\tau)=(2,8,.62,1.750972),(4,4,.97,.54)\). The respective net lower values are approximately −.001982119 and +.002021383. The mixture \(w_2=.25,w_4=.75\) has receipt slack \(>.43316867\) and net \(>.00102050\) [on this row](two.log). This uses the two-return *amount* via S5, with a new comparison. It is a row test only. The all-law repair below works even for pure four.

### 2.3 A direct KL payment for the omitted-pool increment

This is the main change to the exterior proof. For \(n\ge1\) put
\[
 H_n(z)=\sum_{k=1}^n {1-(1-2z)^{2k}\over 2k(2k-1)},\qquad
 d_n=\sum_{k=1}^n {2\over 2k-1}.
\]
These are concave entropy truncations with \(H_n'(0)=d_n\). Fix an ordered returned pair index \(b_0\). Condition on **all** returned pair pasts \(C\), including high words. Denote by \(v_0\) the conditional probability that the union bit is absent. Let \(w_\ell\) be the probability that arm \(\ell\) of this pair is the sole omitter in the pair, and \(v_\ell\) the part also requiring every other return to split. In the orientation sum the extra omission events beyond union absence partition \(v_\ell\) when grouped by this arm. Concavity gives \(\sum_s[h(v_0+\delta_s)-h(v_0)]\ge h(v_0+v_\ell)-h(v_0)\) for their probabilities \(\delta_s\). The S10 residual retained in (1) is the sum over arms, averaged over \(b_0\) and histories, of
\[
 h(v_0+v_\ell)-\min\{h(v_0),h(v_0+w_\ell)\}\ \ge\
 (1-v_0)H_n(v_\ell/(1-v_0))-d_n v_0 . \tag{3}
\]
Indeed for \(v_0+v_\ell\le1-v_0\), the discarded entropy series has nonnegative increment by symmetry and monotonicity toward \(1/2\). Use concavity of \(H_n\) and \(H_n(v_0)\le d_n v_0\). Otherwise the RHS is nonpositive by symmetry and the same tangent bound at 1. Use zero for the perspective at zero mass. The left side is always nonnegative. This is separate from the S4 endpoint payment.

Mark a pair past if one native rate is \(\le\epsilon\) and the other is in \((\epsilon,U]\), \(U=.9\). Keep only histories with all \(j\) pairs marked, and only the higher-rate arm of \(b_0\). Conditional on union **presence**, the product-law references for high sole and split have respective upper bounds \(U\) and \((U+\epsilon-2U\epsilon)/(1-U\epsilon)<.901\). These follow by maximizing \(x(1-y)/(1-xy)\) and \((x+y-2xy)/(1-xy)\) on the rectangle. One lower rate zero gives the sharper .857 bound in the .856 test above.

Now condition further on the full receipt. The returns are iid given that receipt, and prescribing each return's own past preserves conditional independence. Thus \(v_\ell/(1-v_0)\) is the conditional average of a product of \(j\) posterior probabilities \(t_i\), one high sole and \(j-1\) splits. Use concavity in (3) before integrating over that receipt. With \(\ell_*=(\prod t_i)^{1/j}\) and reference cap \(r_*=.901\), verify
\[
 H_n(\ell_*^j)+2^j\tau\,d(\ell_*\Vert r_*)\ \ge\ b\ell_*^j
 \qquad(r_*\le\ell_*\le1). \tag{4}
\]
Below the cap use the decreasing quotient \(H_n(z)/z\) and omit the KL. Above it the average of the \(j\) binary KLs to their individual references dominates \(d(\ell_*\Vert r_*)\) by joint convexity and arithmetic mean at least geometric mean. After the factor \(a_j\), integration of the average KL is bounded by \(\tau\nu_i\). Indeed the reference for each factor uses only **its own past** and the union bit. Drop the all-marked indicator for the nonnegative KLs, apply binary data processing to that pair and integrate the receipt. The choice of high arm depends only on its own past. This proof does not assume independence conditional only on the union bit.

Write \(A_\epsilon=\int_{[0,\epsilon]}(1-x)d\mu,\ D_\epsilon=\int_{[0,\epsilon]}x\,d\mu,\ C_\epsilon=\int_{(\epsilon,U]}x\,d\mu\). On the receipt subprobability of mass \(1-m^2\) with union presence, let \(t,z\) denote the single-return probabilities of marked high sole and marked split. Then
\[
 \int t z^{j-1}\ge\int t^j\ge (2A_\epsilon C_\epsilon)^j/(1-m^2)^{j-1}.
\]
The omission leakage is bounded by the one-mark mass \(2D_\epsilon C_\epsilon\). For \(m=1\) take the trivial zero mark. Consequently
\[
 a_j\mathcal L_{ij}+\tau\nu_i\ \ge\
 \frac{b(A_\epsilon C_\epsilon)^j}{(1-s^2)^{j-1}}
 -2^{1-j}d_n D_\epsilon C_\epsilon . \tag{5}
\]
One may use the maximum including zero, or a subconvex combination, **once**. The [scalar interval check](exterior.py) uses the KL at each interval's lower endpoint since it increases above \(r_*\). It covers the following four menus per arity.

| \(\epsilon\) | \(n\) | \(b,\ j=4,\ \tau=.54\) | \(b,\ j=3,\ \tau=4.5\) |
|---:|---:|---:|---:|
| .005 | 4 | .68 | .68 |
| .01 | 2 | .62 | .615 |
| .02 | 2 | .61 | .61 |
| .04 | 1 | .523 | .51 |

For pure four at the Phase 14 prices, \(B=3.923938097299247\ldots,\ L=1.0157183556\) and \(c_4+\tau=3.915\). Just the first mark takes the .856 scalar to **\(>.00091889019\)**. No change of \(T\), panel or cut is needed.

### 2.4 Every deleted law, including continuous laws

Below .09 use the audited \(D\le.192P^+\) for \(m\ge.61\) and drop the endpoint and mark. The verifier checks \(L-.192 M_0>0\). For \(.09\le e\le.295\) use the unconditional S12 square and perspective and S13 band support. For any threshold set \(H=\{x>t_0\}\), \(g(x)=\sqrt{h(x^2)}\), they give
\[
 P^+\ge (\int_H g)^2+\frac{(\int_{H^c} g)^2}{1-\int_H x},\qquad
 J\ge2\left(\int \beta(x)\sqrt{(1-x)h(x)}\right)^2 .
\]
All integrals here are against \(\mu\). At vanishing denominator use zero. The band weight starts at zero, taking successive values \((.2,.32,.43,.5,.75,.9,1)\) from \((.50,.55,.59,.62,.66,.69,.708)\) inclusive. A strict gate threshold follows by a one-sided limit. Convexity allows common trace averaging before taking these supports.

A useful tightening of the Gram estimate is as follows. Put
\[
 v_x=((x-x^k)/\sqrt{k(k-1)})_{k\ge2},\quad f(x)=\|v_x\|,\quad F=\int f .
\]
Expanding \(h\) gives \(\langle v_x,v_y\rangle=xh(y)+yh(x)-h(xy)\), so \(D=\|\int v_x\|^2\le F^2,\ f(x)\le x\). Let \(w\) be the normalized difference of the unit vectors at .94 and .76. With \(z(x)=.055 f(x)+\langle v_x,w\rangle,\ Z_1=\int z,\ R(x)=z(x)^2/f(x)\) (zero if \(f=0\)),
\[
 D\le F^2-F\int R+Z_1^2. \tag{6}
\]
For \(F>0\) use the probability law \(f\,d\mu/F\). The variance of the random unit vector dominates that of its projection, unchanged by adding .055. This proves (6), including the trivial \(F=0\) case by continuity. The shift helps when linearizing.

[mark.py](mark.py) proposes splitting trees with nonnegative dual multipliers. [exterior.py](exterior.py) reconstructs the inequalities from scratch. The root covers \(F,Q\in[0,1]\) with \(Q=\int_{(.02,.9]}x\), and whenever (6) is activated the additional coordinate \(Z_1\in[-2,2]\) is introduced with its **entire** range. Every binary split covers both closed children. At each leaf do the following.

1. Replace \(Q^m\) below by \(.18(m-s)\). Use the secant \((l+r)x-lr\) for each upper square bound on \([l,r]\), and \(F_{\rm lo}\int R\) for the positive correction in \(-D\).
2. Use \(2b\int_H g-b^2+2d\int_{H^c}g-d^2(1-\int_H x)\) for the gate. Use \(4r\int\beta\sqrt{(1-x)h(x)}-2r^2\) for the endpoint. Choosing a new gate threshold numerically is harmless, since every chosen threshold is checked. Their total weights are at most \(L,a\).
3. In (5) replace \(C_\epsilon\) in the positive term by \(Q_{\rm lo}\) if \(\epsilon\le.02\), else by \(\max(0,Q_{\rm lo}-\epsilon)\). In the leakage use \(Q_{\rm hi}\) if \(\epsilon\ge.02\), else \(\min(1,Q_{\rm hi}+.02)\). Minorize \(A_\epsilon^j\) by \(jr^{j-1}A_\epsilon-(j-1)r^j\). Mark weights sum to at most one.
4. Add nonnegative multiples of constraints of sign \(\le0\) for \(s\le m\le1\), the entropy interval and leaf bounds. The result is an integral of a one-variable function. Verify it **pointwise** above \(10^{-6}\) at every discontinuity and on every intervening interval. For the latter check the continuous extension from that side. Interval derivatives, monotonicity and the mean-value form are used when direct intervals are loose.

Integer coefficients are decoded at scale \(10^{-12}\), with weights shrunk by .9999999 and budget checked afterwards. No optimizer assertion is used on replay. Endpoints including 0, 1 and arbitrary threshold atoms are covered. In particular this includes all the zero/live exterior tests with any \(m\ge s\) and eligible \(q\). This proves a sufficient sign for (1) with the new payment. The verifier never requires bare B.2 and a replacement payment both to pass separately.

| cap | \(T_3\) | \(T_4\) | 4-return leaves | 4-return rate cells and points |
|---:|---:|---:|---:|---:|
| .38885 | 8.2 | 4.57964 | 42 | 10,299 |
| .38890 | 8.3 | 4.57964 | 46 | 11,728 |
| .38900 | 8.6 | 4.57964 | 61 | 15,960 |
| .389105 | 8.9 | 4.57964 | 96 | 27,574 |
| .389112 | — | 4.57795 | 96 | 27,722 |
| .38911583 | — | 4.57795 | 97 | 27,775 |
| .38930 | 9.8 | 4.91 | 88 | 24,531 |
| .38950 | 11 | 5.5 | 50 | 12,632 |
| .39000 | 15 | 7.2 | 37 | 8,501 |

A further two-return anchor at .389105 uses \(T_2=17\) and \(\tau_2=1.750972\) with the same four \(\epsilon\)'s and \((n,b)=(8,.445),(4,.416),(2,.37),(1,.309)\). This spends the entire two-return amount as a \(\nu\) tariff by (5). It has 49 leaves and 12,507 rate cells and points with floor \(>.00000827865\). The bare .856 requirement is \(T>21.89798\) here. This new all-law two-return estimate does not use the .390 six-box transplant.

All 17 [anchor tests](exterior.log) pass. In particular the middle floors at .389105 and .38911583 for four returns exceed .00000100138 and .00000130707. Increasing \(T\) costs nothing further in receipt tariffs and has site slope \(Q^m+\gamma P^+-D\ge Q^m+(\gamma-.218)P^+\) by the S22 .30-pass bound. For unpriced arities the same bound gives \(T\ge.218\sigma/(\gamma-.218)\), subject also to the bill. Convex combinations at fixed \(p\) are legal because (1) is affine in the prices with the same deletion. For example, a .25/.75 mixture of the S22 and four-return anchors at .390 works at \(T=6.9\) on this pass. These are sufficient rays, with no assertion of minimality.

## 3. What independent priorities actually couple

### 3.1 A single chain for each focal site

Fix a focal site \(i\). Give every other site an independent uniform \(V_k\), independent of the rows. Set \(S_\alpha=\{k:V_k\le\alpha\}\). Conditional on focal priority \(v\), use
\[
 S_{tv}\ \subseteq\ S_t\ \subseteq\ S_{1-(1-t)v}
\]
for the early predecessors, all other copied sites (trace), and late predecessors. The four probabilities are \(tv,t(1-v),(1-t)(1-v),(1-t)v\). These are exactly the iid four-way classes in the exposure experiment. Fill in internal orders conditional on them. This is a coupling of marginal experiments at a focal site. It need not be one simultaneous choice of permutations for every focal site. Earlier public records average over still-hidden future masks. Use the extra trace in conditional entropy computations, without granting that information to the early receiver.

For \(t<u\), the late set at \(t\) is inside the early set at \(u\) when \(v\ge1/(1+u-t)\). This gives the Phase 14 mass and, more strongly, a whole tower of conditional expectations in sorted \(\alpha\). Conditional on the priority path put \(Q_\alpha=P(X_i=0\mid X_{S_\alpha})\). Then
\[
 E[Q_\beta\mid X_{S_\alpha}]=Q_\alpha,\quad
 E h(Q_\alpha)-E h(Q_\beta)=E\,d(Q_\beta\Vert Q_\alpha)
 =I(X_i;X_{S_\beta\setminus S_\alpha}\mid X_{S_\alpha})\quad(\alpha\le\beta).
\]
The count and output posteriors on their respective nested observations are martingales too. Each binary refinement kernel at finite nodes must have its parent's mean. This is sufficient to generate a binary target in a single abstract chain by sampling the terminal bit. It is only necessary for the full panel.

For **any** bounded expected read observable \(f_i(S)\) independent of the other scheduling details and of the cut, the exact weighted combination is
\[
 t\int_0^1 E f_i(S_{tv})\,dv+(1-t)\int_0^1 E f_i(S_{1-(1-t)v})\,dv
 =\int_0^1 E f_i(S_\alpha)\,d\alpha. \tag{7}
\]
Thus genuine base and ordinary contributions use the same integral for every cut. Splitting their optimizations by cut loses this constraint. Common scores depend also on the intermediate trace \(S_t\).

### 3.2 The entropy curve and its sharp monotone projection

For \(n=|V|-1\) let \(H_k\) be the average conditional entropy of \(X_i\) given a uniform \(k\)-subset of the others. The exact finite curve is
\[
 H_i(\alpha)=\sum_{k=0}^n {n\choose k}\alpha^k(1-\alpha)^{n-k}H_k,\qquad
 h(m)=H_0\ge\ldots\ge H_n>.295 .
\]
The derivative is the negative sum over other sites of expected conditional mutual informations given an iid subset excluding the two sites. Equivalently its Bernstein coefficients are \(n(H_{k+1}-H_k)\). The second derivative has no uniform sign. For the uniform UC families with three-bit words encoded by integers, \(\{0,7\}\) has \(H_0-2H_1+H_2=\log2\) at bit 1. For \(\{1,2,3,7\}\) at that bit the difference is approximately −.04586252 (numerical check in [finite.log](finite.log)). In the second example the values are \(h(3/4),\, [\frac34 h(1/3)+\frac34 h(1/3)]/2,\,\log(2)/2\), giving \(\tfrac14\log(2^{14}/3^9)<0\). Submodularity of joint entropy controls the first difference here.

Write \(H=h(m)-\int {\bf1}_{z\le\alpha}\,d\eta(z)\), with \(\eta\ge0\) of mass at most \(h(m)-.295\), allowing one-sided limits at atoms. Then the simultaneous early and late **losses** from \(h(m)\) are exactly
\[
 \left(\int{(t-z)_+\over t}\,d\eta(z),\
       \int\min\{1,(1-z)/(1-t)\}\,d\eta(z)\right). \tag{8}
\]
For any number of cuts the sharp closed region under monotonicity is the scaled convex hull of zero and this vector at a single \(z\). All linear tests reduce to support functions on \(z\), piecewise linear between the cut nodes. For a single cut every ordered pair of losses between zero and the budget is possible in this closure, by placing mass at \(0,t\) and leaving unused budget. A jump at the cut permits full late revelation with none early. Adding the trace value imposes the corresponding step indicator with either side at a jump. The same layer-cake argument works before averaging \(v\), replacing the two kernels by indicators. At fixed finite \(n\) the Bernstein representation is stronger.

There is a useful sharpness check for single-site entropy projections without cap or selection. Encode a hidden signal bit by many conditionally independent length-\(d\) uniform parity shares with that parity. Every incomplete block reveals nothing. With \(\lceil z^{-d}\rceil\) blocks the chance of at least one complete block tends to zero below \(z\) and one above. For a finite signal use one collection per bit. One can encode nested signals, for example successive independent flags revealing a fixed latent binary predictor until its desired entropy is reached. Choose the successive reveal probabilities to realize the drop masses, and draw the target conditional on the predictor with residual entropy at least .295. Every uncompleted group is independent noise. Endpoints follow by limits. Rational laws on the projection can be approximated by uniform UC lifts as in §5. This justifies sharpness in a limiting projection sense. It supplies neither legal selected blocks nor typical count or receiver costs.

### 3.3 Exact high read and the common term

For any fixed predecessor set \(S\), let \(x,y\) be the two independent native forecasts, \(D_S=K_S,\ P_0=E[xy\mid D_S],\ P_1=E[x+y-2xy\mid D_S]\), and \(e=Eh(x)\). Write \(f(z)=P(X_i=0\mid X_S=z)\) and
\[
 O=2(h(m)-e)-I(K_i;D_S)
 =2m(1-m)\log2-2e+H(K_i\mid D_S).
\]
With \(Y'=U_{j,i},\,V'=U_{j,S}\), the true receiving costs are
\[
 R=E\,d(P_0\Vert f(G_S)),\qquad
 P_j=E\,d(P(Y'=0\mid D_S,V')\Vert f(V'))+I(K_i;V'\mid D_S,Y').
\]
The exact base plus ordinary summand for (7) is
\[
 B[Eh(P_0)-e+R]
 +\sum_j w_j[Eh(P_0+a_jP_1)-e-A_jO+P_j]. \tag{9}
\]
To see this, expand the cross entropies along a permutation. The \(O\)'s sum to \(2{\rm TC}(X_V)-{\rm TC}(K)\). Expand \(H(U_j,K)\) by interleaving the count and output bits. Since the conditional output channel given all counts has omission \(1,a_j,0\) at counts \(0,1,2\), the extra \({\rm TC}(U_j\mid K)\) contributes the chain increments \(I(K_i,Y';V'\mid D_S)\). Splitting these gives (9). In particular the count distribution cannot in general be read off from the marginal forecast law.

For the common score use
\[
 {\rm CE}(W_t,P)-H(P)
 =D_{\rm KL}(W_t\Vert P)+I(M;W_t)+H(W_t\mid M)-H(P).
\]
Read copied sites first, then late sites. The copied entropies cancel. For the late conditional entropy, revealing both arm prefixes reduces the joined entropy, leaving \(E h(xy)\) for two forecasts at \(S_\alpha\) drawn independently conditional on the common trace at \(S_t\). Denote this quantity by \(U(t,\alpha)\), averaging also over the priorities. Write
\[
 J_t(m,y)=h(tm+(1-t)y)-t h(m)-(1-t)h(y).
\]
The rank term satisfies \(I(M;W_t)\ge\sum_i J_t(m_i,E Q_{i,t}^2)\). The exact gap is the expected KL of the mask posterior given the word to the product of the posteriors of each mask bit given its own word bit. This follows by independence of the mask bits and the entropy chain. The second argument of \(J\) averages **before** taking \(J\). It is the omission probability conditional on the focal bit being late. Thus a valid lower contribution is
\[
 J_t(m,E Q_t^2)+\int_t^1 [U(t,\alpha)-H_i(\alpha)]\,d\alpha . \tag{10}
\]
It omits potentially large nonnegative terms. For example, \(J_t\) is convex in \(y\) by joint convexity of mutual information in the channel at fixed input law. Averaging individual path values instead could overstate this lower contribution.

Two useful exact whole-panel constraints are
\[
 \sum_i\int_0^1 H_i(\alpha)d\alpha=H(P),\qquad
 \sum_i R_i=D_{\rm KL}(G\Vert P)+\sum_i I(G_i;K_{<i}\mid G_{<i})
\]
for the entropy integral and any fixed permutation in the receiver identity. Average the latter over the permutations in (7). For each \(i\), projection gives only \(d(m_i^2\Vert m_i)\) in **total**. The exact same-site decomposition for pooled reads replaces the receiver KL by \(I(Y';D_S\mid V')+E\,d(P(Y'=0\mid V')\Vert f(V'))\) and keeps the last conditional information in \(P_j\). Summing the second term gives \(D_{\rm KL}(U_j\Vert P)\). These may be extensive, but a fixed one-bit projection gives no uniform positive per-site constant as \(|V|\) grows.

### 3.4 Variational problem and its relaxations

For fixed prices and a finite set of candidate public experiments the minimax problem for cut weights is an LP when each experiment includes its full conditional probabilities. Maximize \(z\) with \(\sum r_k=1,\ r_k\ge0,\ \sum_k r_k S_{ak}\ge z\) for each adversarial experiment \(a\). Here \(S_{ak}\) is (9) integrated by (7) plus \(L\) times the common score, with the actual KLs and common posterior residuals for a physical experiment. For fixed cut weights optimizing \(w,T,z\) is also linear on a specified exterior cone. Joint optimization has products of prices and cut weights. Making all experiments endogenous requires the full joint laws. One exact description takes a single UC support, the uniform law, one legal panel and its receipt kernels, and enumerates all subset chains with their actual probabilities. This yields a semi-infinite family of constraints as the size varies. Separate chains satisfying the martingale equations alone give a relaxation.

For a finite forecast tree the edge probabilities obey \(\sum_y p_{xy}=p_x,\ \sum_y y p_{xy}=xp_x\), with child conservation and entropy constraints. Refinements through several levels retain ancestry. For fixed conditional kernels, both arm draws in (10) use the *same* trace node and independent descendant draws. Two-arm products and joint receivers prevent the general endogenous problem from being an LP in those edge masses. Below I solve a restricted variational comparison with a matching upper witness to high precision, give broader explicit falsifiers and keep the unsolved quantifier visible.

## 4. A certified intermediate-state result and its exact scope

### 4.1 Native law supported on zero and one positive value

At each fixed predecessor set assume the forecast law is supported on \(\{0,q\}\), where the positive value may depend on the entire priority path and level. This includes continuous changes of rate in the limit. For \(m\le q\) let
\[
 A_0(x)=h(x)/x,\quad e(q)=m A_0(q),\quad v=(m/q)^2,\quad
 b(q)=v h(q^2)-e(q),\quad z=2mq/(m+q),\quad \ell=2q/(1+q).
\]
The entropy requirement is \(q\le Q(m)\), with \(m A_0(Q(m))=.295\), on the domain \(m\ge s,\ h(m)\ge.295\). On a path the \(q_\alpha\)'s are nondecreasing. Given a live forecast \(x\) the transition to \(y\ge x\) survives with probability \(x/y\), otherwise it goes to zero forever. This is the unique martingale kernel on the rates. All these paths can be generated abstractly with a single uniform survival variable, starting at \(q_0=m\). The trace \(c_t=q_t\) lies between the left and right limits. The fine two-arm entropy in (10) along the path is
\[
 (m/c_t)(c_t/q_\alpha)^2 h(q_\alpha^2)=m c_t A_0(q_\alpha^2).
\]

Define the merged ordinary score
\[
 \begin{aligned}
 O_q&=2m(1-m)\log2-2e(q)+v[h(q^2)+(1-q^2)h(\ell)]+(1-v)h(z),\\
 F_j(q)&=v h(q^2+2a_jq(1-q))+(1-v)h(a_jz)-e(q)-A_j O_q,\\
 D(q)&=B b(q)+F_4(q).
 \end{aligned} \tag{11}
\]
In this section \(w_4=1\). In (11) the count label distinguishes two live donors and merges all other pairs. The name \(D(q)\) in §§4–6 denotes a high score, distinct from the exterior deficit in (1).

**Why this merge is a lower bound for arbitrary count labels here.** In any label cell let \(\lambda'\) be the probability both donors are live. On that event the count probabilities at 0 and 1 are \(q^2,2q(1-q)\). Otherwise they are \(0,z_0\) for some \(0\le z_0\le1\). The average \(z_0\) over the latter cells is \(z\) when their mass is positive. Write \(a=1/16,\ A=A_4\). Split the label by the live flag. The base entropy gain from keeping the merged cell is
\[
 \Delta=h(\lambda' q^2)-\lambda' h(q^2).
\]
The ordinary pooled entropy is concave, and the count entropy charge loses \(A\Delta\) plus \(A\) times the conditional information of the flag about a split given a nonzero count, weighted by nonzero mass. For that residual information use any reference Bernoulli rate \(w\). Its upper bound is
\[
 \lambda'(1-q^2)d(\ell\Vert w)+(1-\lambda')d(z_0\Vert w).
\]
Meanwhile \(h(a z_0)-A h(z_0)\) exceeds its tangent at \(z\) by \(A d(z_0\Vert z)-d(a z_0\Vert a z)\ge(A-a)d(z_0\Vert z)\) by independent thinning with its coin revealed. The tangent integrates to the merged dead score.

By the two chords of the concave \(\Delta\) through \(\lambda'=1/2\),
\[
 (B-A)\Delta\ge\min(\lambda',1-\lambda')(B-A)[2h(q^2/2)-h(q^2)].
\]
The bracket increases with \(q\). For \(\lambda'\ge1/2\) use \(w=\ell\), with worst charge per \(1-\lambda'\) at most \(A\log((1+q)/(1-q))\). Otherwise use \(w=(1-a/A)z+(a/A)z_0\). The dead tangent surplus pays the dead KL by convexity in the reference. Both \(w,1-w\) are at least \((1-a/A)(1-q)\), since \(m\le z\le q,\ m>.61\) at these anchors. The live cost per \(\lambda'\) is at most \(A(1-q^2)[-\log((1-a/A)(1-q))]\). The [interval check](trajectory.log) uses \(q<.914\), from \(h(q)\ge e(q)\ge.295\). At .389105 the chord pays \(>1.08268\) against worst charge \(<1.04648\). Thus (9) is bounded below by \(D(q)\) even with arbitrary labels and nonnegative receiving costs. There is no assumption that literal UC receivers can vanish at this law.

### 4.2 The exact reduced objective

Let \(\pi\) range over distributions of the monotone paths just described at one \(m\). For a cut distribution \(\rho\) take the infimum over \(m,\pi\) of
\[
 \mathcal V=E_\pi\int_0^1 D(q_\alpha)\,d\alpha
 +L\int \left[J_t(m,m E_\pi c_t)
 + E_\pi\int_t^1\left\{b(q_\alpha)+m(c_t-m) A_0(q_\alpha^2)\right\}d\alpha\right] d\rho(t). \tag{12}
\]
This is the objective of the **reduced comparison**, and a lower bound under the support hypothesis for the high part of the actual experiment. The comparison sets receiver and common residuals to zero and uses (11). For discrete cuts and rate grids one can use monotone paths as LP columns, fixing the trace means or supporting each convex \(J\) by all its tangents. With means fixed, minimization is linear. Between successive traces an extremal path can use a single minimizing intermediate rate, because the integrand is constant in the time coordinate given the traces. This explains the short paths in the upper witness.

Let \(t<u\) have probabilities \(r,1-r\) and write \(k_t(y)=h'(y)-h'(tm+(1-t)y)\). The tangent slope is \(-(1-t)k_t(y)\). At \(y=m^2\) the available credit per \(c_t-m\) before the cut weight is at least
\[
 L(1-t)m[A_0(Q(m)^2)-k_t(m^2)] .
\]
This is \(>.07\) at the first cut and \(>.05\) at the second in the first two tests. Because \(q_\alpha\le c_t\) on the preceding segment, place these credits on the segment means. The three expressions below are averaged with **normalized** time in their respective segments. Put \(J_*=rJ_t(m,m^2)+(1-r)J_u(m,m^2)\).
\[
 \begin{aligned}
 E(q)&=tD(q)+r(.07)(q-m)+LJ_*,\\
 M(q)&=(u-t)[D(q)+rLb(q)]+(1-r)(.05)(q-m),\\
 F(q)&=(1-u)[D(q)+Lb(q)] .
 \end{aligned}
\]
[trajectory.py](trajectory.py) checks the entire \((m,q)\) domain separately for each expression. It bounds the inverse entropy cutoff from above on 2,000 slabs. The segment verifier uses interval differentiation and mean-value bounds on rectangles, discarding only boxes outside \(q\ge m,\ e(q)\ge.295\).

| \(p,T\) | \(t,u,r\) | lower \(E\) | lower \(M\) | lower \(F\) | sum | accepted boxes |
|---|---|---:|---:|---:|---:|---:|
| .389105, 4.57964 | .537515, .603835, .96129 | .015625 | −.002148 | −.013453 | .000024 | 888 |
| .389112, 4.57795 | .536, .604, .944 | .015636 | −.002176 | −.013455 | .000005 | 928 |

In particular smooth partial changes of a **single positive rate** cannot defeat these schedules in this game. It is the trace that matters. The result uses more than just the early/late entropy order. The same exterior and nonemptiness checks apply by §2.

### 4.3 A tight bracket at fixed prices and schedule

Define \(p_*\) here to be the supremum of caps \(p<1/2\) passing the positive-infimum test (12) with \(T=4.57795,\ w_4=1,\ t=.536,\ u=.604,\ r=.944\), \(B,L\) given by §1, and simultaneous exterior and deletion. It is enough to test the exterior on the lower side for this bracket. [sharp.py](sharp.py) proves
\[
                    .38911583\ \le p_*\ \le .38911585 . \tag{13}
\]
This specifies the threshold variationally and encloses it within \(2\,10^{-8}\). It does not give an exact decimal root or optimize the schedule.

For the lower sign use the \(t\) tangent at \(m^2\) and the \(u\) tangent at \(z=m(m+.000312)\). In \(J_*\) replace \(J_u(m,m^2)\) by \(J_u(m,z)+(1-u)k_u(z)(z-m^2)\). For every tail rate \(y\) the second weighted credit satisfies
\[
 L(1-r)(1-u)m[A_0(y^2)-k_u(z)]\ge
 \begin{cases}.006&y\le.79\\ .0028796&y>.79\end{cases}
 -.03(m-s).
\]
This and the .07 first credit are proved on 142 slabs. Charge \(.01(m-s)\) to \(E\), since \(.03(c_u-m)\le.03(.914-s)<.01\). On each path independently sample one middle and one tail time with normalized measure. Use \(q_{\rm mid}\le c_u\) and apply the remaining positive coefficient selected by the sampled tail to \(q_{\rm mid}-m\), replacing the old \((1-r).05\). This is valid even if a single tail visits both ranges. The five verified lower endpoints in 1,501 accepted boxes give
\[
 .015628099+\min\{- .002168244-.013459832,\ - .002171639-.013456437\}=.000000023 .
\]

For the upper sign take \(m=.61088415\). Both paths stay at \(m\) through \(t\). Their middle values apply on \((t,u]\) and their tail values on \((u,1]\).

| mass | middle | tail |
|---:|---:|---:|
| .97106 | \(m\) | .684512 |
| .02894 | .62166668 | .85546564 |

The largest rate passes \(e>.295\). The aggregate base is approximately −.006912170406, the common coefficient +.025577601270, and the [directed score](sharp.log) is below \(-5.92426\,10^{-8}\) with \(J_u\) evaluated at the **mixed** trace moment. For larger caps the same \(m\) is allowed, \(B\) increases and \(L\) falls. The upper sign persists. This tests the proof functional, which omits positive terms. It supplies no UC family attaining that score.

## 5. Two positive rates break the extrapolation

### 5.1 An explicit partial disclosure

Use \(m=s,\ x=.725,\ y=.939,\ b=.3546,\ c=(m-bx)/y,\ d=1-b-c,\ k=1-c,\ l=bx/k\). The final forecast takes \(x,y,0\) with probabilities \(b,c,d\). The intermediate observation reveals the \(y\)-class exactly. Its forecasts are \(l,y\) with probabilities \(k,c\). The \(l\) node goes to \(x,0\) with probabilities \(b/k,d/k\). The \(y\) node stays at \(y\). This is a binary-target martingale. At .389105 the successive entropies are approximately
\[
 .66834605841806,\quad .50893905369406,\quad .29511819414707 .
\]
The upper rate .939 violates no entropy constraint on the **law**. A bound on every individual positive rate obtained from \(m h(q)/q\) would be wrong in this example.

Consider first the integrated comparison (9)–(10) dropping receiver and common residuals. Take no information below \(t\), the intermediate node at \(t\), and the fine law above \(t\). Thus the entropy curve uses precisely these three values. In the abstract chain one can insert a vanishing plateau around \(t\) with the cut inside it. For continuous entropy transitions one can randomize the two reveal times on opposite sides of \(t\) in shrinking intervals. The change to the bounded integrals vanishes. This argument addresses the trajectory functional, not the feasibility of the count experiments for a typical random subset.

For the fine read let the count label reveal the unordered positive pair if both rates are positive, and otherwise merge everything. On a positive pair \(X,Y\in\{x,y\}\) use \(P_0=XY,\ P_1=X+Y-2XY\) in (9) with mass \(w_Xw_Y,\ w_x=b,w_y=c\), summing ordered pairs. On the remaining mass \(d(2-d)\) use \(P_0=0,\ P_1=2m/(2-d)\). Denote the resulting four-return score with zero receiver costs by \(D_1\), and the initial score by \(D_0=D(m)\). With \(e=bh(x)+ch(y)\) define
\[
 \begin{aligned}
 C_1(t)&=J_t(m,kl^2+cy^2)+(1-t)[(b^2/k)h(x^2)+c h(y^2)-e],\\
 C_2(u)&=J_u(m,bx^2+cy^2)+(1-u)[b h(x^2)+c h(y^2)-e],\\
 C_3(u)&=(1-u)\sum_{X=x,y} w_X X(1-X)\log(X/(1-X)).
 \end{aligned}
\]
For \(C_1\) the late donors share the coarse class and are independent conditional on it. For \(C_2\) they share the fine rate. \(C_3\) instead prices an entirely copied public prefix including its common reference costs. The integrated test value is
\[
 t D_0+(1-t)D_1+L[r C_1(t)+(1-r)C_2(u)]. \tag{14}
\]
At .389105 the two reads are approximately −.024439255 and +.004964663 and the three common terms are .006342933, .038688729 and .050526921. In particular using the second trace in the first common term is a large error.

There is also a **different**, weaker test of public records. Let \(A(t)=tD_0+(1-t)D_1+LC_1(t)\) be the partially disclosed record and \(C(u)=D_1+LC_3(u)\) the copied record. Use \(r A(t)+(1-r)C(u)\) on separated pairs. Alternatively use two partial records on the free mass and this pair on the separated mass, for
\[
 r A(t)+(1-r)[(1-\delta') A(u)+\delta' C(u)],\qquad \delta'=(u-t)/(1+u-t).
\]
At the separated pair the first late and second early entropies are **equal** at the fine value. These tests are allowed by the pairwise predecessor requirement. They place arbitrary adversarial choices on the two strata.

[obstruction.py](obstruction.py) checks strict negative signs and \(e>.295\) with outward intervals. Entries below are rounded, with the [enclosures in the log](obstruction.log). Schedule A is the Phase 14 choice and B the choice in (13).

| cap | schedule | \(A(t)\) | separated pair | two strata | integrated (14) |
|---:|:---:|---:|---:|---:|---:|
| .38885 | A | −.00331121 | −.00097233 | −.00321002 | −.00203745 |
| .389105 | A | −.00439775 | −.00204869 | −.00429728 | −.00312596 |
| .389112 | B | −.00440896 | −.00101460 | −.00426009 | −.00256950 |
| .38911583 | B | −.00442526 | −.00103068 | −.00427640 | −.00258584 |

These are tests of **fixed** designs. In particular the .38885 calculation uses schedule A at that cap, not the mixed design from the numerical search. A score below zero in (14) excludes a proof by that lower comparison at those prices. The KL terms dropped in (14) could increase the physical score.

### 5.2 How to attain the selected record limits including receivers

Here is a two-class extension of the [disclosed syndrome construction](../yz_squeeze_hybrid/README.md). It explains why assuming a fixed positive local receiver price for these *selected* records is unsafe. This analytic limiting argument is separate from the numerical verification of the limiting formulas.

**Input and count labels.** Use a uniform coarse syndrome \(g\in\mathbb F_2^k\), where in this paragraph \(k\) denotes a dimension. A subset \(B_c\) of density tending to \(c\) marks the \(y\)-class. Off it pick \(x\) or zero in ratio \(b:d\). Choose the subsets so every nonzero translation has overlap density \(c^2+o(1)\), uniformly. Bernoulli-\(c\) membership works by concentration on the disjoint pairs of each nonzero translation followed by a union bound over translations. Density concentrates as well. Thus the xor of two independent coarse syndromes asymptotically hides the class pair, apart from a vanishing zero-xor event.

Independently given the type, a fine syndrome in \(\mathbb F_2^{2n}\) is uniform on the first \(n\) basis vectors for \(x\), the other \(n\) for \(y\), and the whole group for zero. A fine xor with two nonzero positions identifies the unordered positive types except for probability \(o(1)\). Collisions among equal types cost \(O(1/n)\) and a pair containing a dead donor has uniform xor. Thus away from the decoded pairs the entire remaining class is asymptotically merged. Combining the two xors does not split this class, by the coarse overlap property and conditional independence. Generate the target bit with its indicated omission rate.

Encode each syndrome bit by a long uniform raw parity block, with both complementary rails for each raw bit. Repeat **each raw position** in the coarse blocks sufficiently often that under any of the finitely many interior cuts every coarse position has at least one rail copied with probability tending to one. For instance a squared logarithm of the block length suffices at fixed dimensions. Do not repeat fine positions. Each fine block then has a position with neither rail copied with probability tending to one. The random copied trace reveals the coarse type and leaves the fine syndrome hidden beyond that information. The complete late joined word decodes the fine xor, and the shared coarse raw bits are unchanged. Its target posterior therefore approaches \(y^2\) on the \(y\)-class, \(x^2\) on two positive donors in the other class, and zero otherwise. This gives the entropy and second moment in \(C_1\).

At an ordinary full read, both base union and counts decode the two xors. With a split in each block the posterior over syndromes given raw counts uses only their xors. This follows by counting uniform orientations satisfying one parity per block. Fix dimensions before taking lengths large, so blocks with too few splits have negligible probability. Repeated positions are copies of a single raw bit, counted once in this argument.

**Returns.** Give each input an exterior one-hot tag of its full syndrome tuple. Its union reveals the unordered pair. Add independent fair two-bit diagnostic groups with three predicates, namely positive type, \(x\)-type, and \(y\)-type. Use independent groups for each predicate. A member satisfying the predicate gives its two-bit value a one-hot exterior tag and the alternative tag is saturated. For a predicate true on both members the pooled probability of the all-zero output is \(1/16+3a_j/8\). Otherwise it is \((1/4+a_j/2)^2\). Their difference \(a_j(1-2a_j)/8\) allows the pooled word to identify the three positive pair classes or the residual class by frequencies. Given counts and that class the diagnostic group outputs have no extra target dependence. This uses independence of the groups and invariance under swapping the two values in a disclosed group.

In a split raw position the four fair orientation bits, conditional on a mixed output, are uniform on 14 nonconstant vectors. No nontrivial binary character is constant on these vectors. The conditional parity bias contracts by a fixed factor per mixed position. Under the uniform reference the positions are independent, and with high probability there are linearly many mixed positions per block. At fixed dimensions, conditioning the orientations on the finite list of possible returned syndromes costs only a bounded density factor on count cells with enough splits. Finite Fourier inversion therefore gives convergence in total variation to a pooled observation hiding the returned parities **given counts**. The same argument holds conditioning on target labels, since these only reweight the finite possibilities and do not impose raw-position constraints. Copies in the coarse blocks give repeated identical output observations. The diagnostic class is already determined by the counts up to negligible errors. Consequently \(I(K_i;V'\mid D_S,Y')\to0\), and the pooled output plus the class gives the needed bit posterior up to vanishing error. The base word identifies its count class directly. This last step uses the binary and ternary entropy continuity bounds, independent of prefix alphabet size. The argument uses \(j=4\). A surviving two-return parity character would require extra payment.

**A single native forecast, including the stopped common reference.** For the low public record use three independent fair nuisance banks \(F,H,N_0\). Put \(F\) already copied, \(H\) already late, and the informative blocks, diagnostic bits and \(N_0\) later in exposure order. Early sees \(F\) and late sees \(F,N_0\) and all the informative and diagnostic blocks. Use full-support smoothing on the core when defining forecasts at invalid rail words. Input, base and four-return omission densities in a fair bank are \(1/2,1/4,9/32\). On input-typical \(H\) retain the intended input law on input-typical \(F\). On each output-typical \(F\) prescribe the corresponding early posterior for input-typical \(N_0\), and the late posterior given its observed class for output-typical \(N_0\). Thus \(R,P_4\to0\) at both reads. To use the all-copied record as well, set the full posterior when all three banks are typical of the same base or pooled output. This last prescription uses \(H\) output-typical and leaves the low prescriptions unchanged in the limit.

For clarity, in the stopped likelihood calculation of the receiver report let \(\tau=1/2,\ \mu_H=t\tau+(1-t)\tau^2\). Earlier late \(H\) has reference omission odds multiplied by
\[
 (\tau^2/\mu_H)/((1-\tau^2)/(1-\mu_H)).
\]
This defines an input-atypical \(H\) density. On that reference region with input-typical \(N_0\) set the target prior to \(\mu=tm+(1-t)Y\), \(Y=kl^2+cy^2\). The focal copied likelihoods \(tm/\mu,\ t(1-m)/(1-\mu)\) then reproduce the stopped triple \(tm,t(1-m),1-t\). On the real common late prefix \(N_0\) instead has density \(\mu_H\). For desired joined posterior \(y'\) set the prior odds there to
\[
 {y'\over1-y'}\,{(1-Y)/(1-\mu)\over Y/\mu}.
\]
The late likelihood cancels the second factor. The copied \(F\) factors cancel, and the unobserved earlier late factors depend only on \(H\). These choices remove the stopped and late reference divergences in the low record limit. For two different interior cut densities take distinct, sufficiently narrow reference intervals for \(H\). If considering the fully copied high record, all informative and nuisance predecessors are copied. Then the native forecast itself prices the common bit. The common contribution is the conditional cross entropy against \(X\)'s forecast minus its entropy on the late branch, giving exactly \(C_3\) including the reference charges.

Fix the core and clipping away from 0 and 1 before sending the nuisance sizes to infinity. Errors on typical sets decay exponentially in bank length. Changes of input probability \(\varepsilon\) perturb the fixed-mask conditional resamplings by \(O_j(\varepsilon)\) in total variation by coupling the conditioning record first, then the draws. Uniform marginal bounds for the fair nuisance bits make the earlier likelihood product error \(\exp(O(|H|\varepsilon))-1=o(1)\). The unobserved future mask factors integrate to one at stopping. Next send the block and diagnostic lengths to infinity at fixed label dimensions, then enlarge labels and remove clipping. Small smoothing, rational approximation and a slight upward mean adjustment can be taken at each finite stage. All displayed signs have strict slack.

Finally close the finite projected support including tags under union with arbitrarily small added masses. Clear denominators and give every projected word one extension with all private tags present and additional distinct extensions each missing its own globally private coordinate. Distinct missing tags join to all-present. At split counts the donors must be distinct, so the extra union tags disclose no new orientations. At entirely even high counts the high arms are fixed. This realizes the limiting **selected** focal experiments on uniform UC projections. The high and low predecessor patterns have positive probability for the corresponding interior strata of the coupling in §3.1. For the separated stratum put the later-exposed low blocks inside the high early set and the low earlier-late bank in the gap between the low late and high early sets. For the free stratum put the informative blocks in the overlap of the two future sets.

There are three crucial limitations. The calibration uses input-atypical words. The fixed predecessor patterns can have exponentially small probability. Repetitions and tags can violate the frequency cap and survivor selection. In particular, a typical iid subset in this construction can learn the repeated coarse bits very early. It does **not** implement the jump in (14) under a common uniform order. No claim about the sum of physical receiving costs follows from their infimum at selected prefixes.

## 6. Price and cut optimization

### 6.1 Disclosed table and the simultaneous positive sign

For this section use (11) with the additional limiting two-return price from the receiver report,
\[
 P_2=(1-v)\left[(1-z/4)h\!\left({1/2-z/4\over1-z/4}\right)
              -(3z/4)h(1/3)-(1-z)\log2\right].
\]
Set \(D(q)=B b(q)+\sum_j w_j(F_j(q)+{\bf1}_{j=2}P_2)\), \(c(q)=m(1-q)\log(q/(1-q))\). The three disclosed formulas are
\[
 \begin{aligned}
 U(t,q)&=tD(m)+(1-t)[D(q)+Lb(q)]+LJ_t(m,m^2),\\
 H(t)&=U(t,m),\\
 C(t,q)&=D(q)+L(1-t)c(q).
 \end{aligned} \tag{15}
\]
The [Phase 14 interval verifier](../coupled-record-audit/certify_cuts.py) at schedule A covered all \(s\le m\le q,\ e(q)\ge.295\). Its four lower endpoints for \(U(t),U(u),C(u),H(t)\) are \(-.00002298,-.00047875,.01868,.0007496\). Since \(C(t)\ge C(u)\), the free value uses both \(U\) bounds. On the separated mass use the smaller of \(rH(t)+(1-r)U(u)\) and \(rU(t)+(1-r)C(u)\) with the indicated lower endpoints. Integration gives **\(>.00000550330\)**. That exact tuple passes §§1–2. This answers the simultaneous disclosed question affirmatively at .389105. The answer depends on paying for omitted-pool income. The old unmarked scalar still fails.

[disclosed.py](disclosed.py) independently rechecks these four bounds with 50-digit intervals over the entire continuous domain, using a two-variable mean-value form. It also checks three smaller caps and a mixed design at .389105. In the mixed case it **drops** the nonnegative \(P_2\) to make the result independent of the optimality of the two-return receiver. Use the same cuts and masses throughout. Here are strict lower bounds from [the replay](disclosed.log).

| cap | \(w_2, w_4\) | \(T\) | accepted boxes | integrated disclosed floor |
|---:|---:|---:|---:|---:|
| .38885 | 0, 1 | 4.57964 | 648 | .00108950417 |
| .38890 | 0, 1 | 4.57964 | 756 | .00086006168 |
| .38900 | 0, 1 | 4.57964 | 768 | .00042928937 |
| .389105 | 0, 1 | 4.57964 | 5,445 | .00000550330 |
| .389105 | .0002, .9998 | 4.582124072 | 3,002 | .00000262480 |

For the last line the prices are the exact mixture of \(T_2=17\) and \(T_4=4.57964\), giving \(B=3.92662874815762658\ldots, L=1.01626929792888\). Both exterior arguments use the same cutoff and the same cap. For example the .856 row by itself would cost the mixture more than 5.47 without the stocks. The mixed construction is a feasibility check. The pure four margin is larger.

### 6.2 Numerical search, no optimality claims

[sweep.py](sweep.py) searches at \(m=s\) with arities 2–12, using the sufficient rays in §2, the published S22 anchor at .390, the new two-return ray at .389105 and the unmarked .218 sufficient ray elsewhere for arities without a new anchor. The pure two ray conservatively retains the 1.750972 reserve. The search imposes \(T\ge\sum w_j T_j\) and \(T\le30\), so expensive columns can enter as fractions. It also reports the maximum of the unmarked two-rate ratio \(T/a\) on a grid starting at the .295 fit. At .389105 the latter is about 89.1754 at .85546889. It is a diagnostic for the old comparison. The independent verification of the new rays covers arbitrary laws all the way to rate 1.

For ordered cuts the **pattern game** allows an initial homogeneous segment, a contiguous unexposed segment and a terminal copied segment. Their rate choices are minimized separately. For fixed focal priority \(v\) the width of the unexposed block must be at most \((1-v)/v\). This is the threshold-straddling constraint. The game relaxes rate consistency inside and between blocks. Integrating the minimum is exact on a fixed grid by sorting block widths \(d\) and weighting changes at \(1/(1+d)\). For a uniform band \([a_0,b_0]\) of width \(w\), the script searches only the branch where copied losses force the unexposed block to end at the right endpoint. If \(G_0=D(m)+Lb(m)-\min_q(D(q)+Lb(q))\), the benefit relative to homogeneous is \((1-t)G_0\). A sufficient condition is \(C_{\min}-H\ge (1-a_0)G_0\) everywhere, since moving the block earlier costs at least as much copied length as the newly recovered length. A sampled guard with buffer is used in the search. The integrated loss from the homogeneous mean then equals
\[
 \frac{G_0}{w}\int_{a_0}^{b_0}{1-t\over1+b_0-t}\,dt
 =G_0[1-b_0\log(1+w)/w].
\]
The missing *fraction* on this band is at least \(1-\log(1+w)/w\). This calculation tests a uniform band, not all continuous densities.

Differential evolution and local search alternate with a price LP separated by the minimizing pattern. Search grid 401, evaluation grid 12,001, ten-node Gauss quadrature for smooth band averages. All entries are **floating-point search results**. The three-cut search can nearly merge two cuts. Its tiny deficits to the two-cut search are within numerical and search effects.

| cap | 2 cuts | 3 cuts | uniform band | 2-cut \(T,B,L\) | 2-cut \(t,u,r\) |
|---:|---:|---:|---:|---|---|
| .38885 | .001412382 | .001412379 | .001381834 | 6.17307, 5.66798, 1.37227 | .536354, .602949, .961131 |
| .38890 | .001112565 | .001112565 | .001086195 | 4.77529, 4.13714, 1.06107 | .536892, .603653, .958369 |
| .38900 | .000559052 | .000559052 | .000534296 | 4.66084, 4.01182, 1.03471 | .537174, .603690, .960016 |
| .389105 | .000005803 | .000005803 | −.000017744 | 4.57964, 3.92394, 1.01572 | .537519, .603835, .961289 |
| .38930 | −.001630560 | −.001630560 | −.001644965 | 4.91000, 4.25479, 1.08707 | .536522, .601424, .978919 |
| .38950 | −.004198540 | −.004198540 | −.004203628 | 5.50000, 4.84531, 1.21550 | .535945, .599668, .993565 |
| .39000 | −.008489536 | −.008489541 | −.013202168 | 6.03021, 5.85246, 1.32665 | .544516, .611654, .936465 |

The first three two-cut fits use \(w_3\) approximately .440131, .052588, .020198 and the rest four. The next three are pure four. At .39000 the fit uses \(w_2\approx.565969\) and the rest six. [Full search output](sweep.log) includes weights, prices, cuts and masses for all 21 searches. A positive grid value alone says nothing about the infimum over \(m\) and continuous records.

### 6.3 Dual bounds against arbitrary cut distributions

The following upper certificates address two separate comparisons. Choose a fixed \(m=1-p_0\) and paths with rate \(m\) through a jump position \(x\), then rate \(q\). The ordinary contribution is \(xD(m)+(1-x)D(q)\). For the **pattern game**, before the jump use \(H\) if even the late set precedes the jump, \(U\) otherwise. After the jump use \(U\) if the early set precedes it, \(C\) otherwise. This satisfies the predecessor entropy ordering for every focal priority. Its common contribution before multiplication by \(L\) is
\[
 W(t)=\begin{cases}
 J_t(m,m^2)+(x-t)b(m)+(1-x)b(q)& t\le x,\\
 (x/t)[J_t(m,m^2)+(1-t)b(q)]+(1-x/t)(1-t)c(q)&t>x .
 \end{cases} \tag{16}
\]
In fact the respective probabilities of \(U\) are \((1-x)/(1-t)\) and \(x/t\) in the two regimes. For \(t>x\) this permits a hidden row despite an informative trace. It is a bound for the disclosed score menu only.

For the **chain comparison** keep the first branch and replace the second by
\[
 J_t(m,mq)+(1-t)(m/q)[h(q^2)-h(q)].
\]
This is (12) for a single jump. Taking the expectation pathwise gives an upper bound for the mixed-path value by convexity of \(J\). At a jump the trace can take the lower rate. The calculation even allows the displayed \(P_2\) in the ordinary column, and thus also excludes the weaker version dropping it. No receiver realization along these whole paths is needed for a bound on the comparison.

[ceiling.py](ceiling.py) proposes integer path masses. [upper.py](upper.py) independently checks eligibility and integrates ordinary scores, then bounds the weighted \(W(t)\) above by \(W_*>0\) for **all** \(0\le t\le1\). Split at every jump and cover both limiting values. Use a concave tangent for \(J\) in \(t\). On the post-jump branch of (16) the remaining reciprocal is bounded using \(1/t-1/c=-(t-c)/(ct)\) at the midpoint \(c\). Every distribution of cuts satisfies the same upper bound.

Write \(\bar b,\bar F_j\) for the averaged base and ordinary columns excluding prices, \(g_0=2m-1\). For any \(p\ge p_0\) below \(1/2\),
\[
 L\le g_0(B+1)-2ma,\qquad
 \bar b+g_0 W_*<0 .
\]
The first slack equals \(2(m-s)(B+1-a)\). Hence \(B\ge\sum w_j c_j\) makes the whole value at most the maximum of
\[
 \bar F_j+(g_0-2ma_j)W_*+c_j(\bar b+g_0W_*).
\]
For \(j\ge32\), use \(\bar F_j\le\bar b+h(2^{-32})\) by entropy continuity and \(O_q\ge0\) by data processing, with \(c_j\ge31\). All smaller integer arities are checked individually. The [directed upper results](upper.log) are

| menu | \(p_0\) | paths | tiles | \(W_*\) rounded up | slope upper | score upper |
|---|---:|---:|---:|---:|---:|---:|
| [disclosed](disclosed.json) | .38916 | 6 | 20 | .026644945 | −.000015895 | −.000129649 |
| [chain](chain.json) | .38930 | 55 | 59 | .026712451 | −.000042741 | −.000550853 |

Thus .38930 is out for both proof menus even before imposing any stronger exterior inventory. These tests give no upper bound on what retaining the actual receiver, common posterior or other whole-panel terms might prove.

## 7. Additional population test and audit boundary

### 7.1 A stronger rank inequality that can be summed

There is more accessible mask information than the unconditional Jensen term in (10). In any mask exposure permutation, condition on the earlier mask bits, and retain from the word only their copied values and the focal output bit. Call the earlier indices, mask bits and copied values \(\mathcal A\). Write \(q_e=P(X_i=0\mid\mathcal A)\) and \(y_e=E[Q_t^2\mid\mathcal A]\), where the latter averages over future masks and copied values. The earlier copied observations have their native distribution independent of the focal mask bit, whether that bit is copied or late. Thus
\[
 I(M;W_t)=\sum_i I(M_i;W_t\mid M_{<i})
 \ge \sum_i E J_t(q_e,y_e)
 \ge \sum_i J_t(m_i,E Q_{i,t}^2). \tag{17}
\]
The last step uses convexity of mutual information in both rows of the channel jointly. The gap in the first step is an explicit sum of conditional informations with the remainder of the word. This is a true order-averaged receiver constraint. It shares the same rank income as (10), so replace that rank term when using (17).

One tempting alternative is to condition on **all** other mask bits, giving a per-site lower bound \(E J_t(Q_t,Q_t^2)\) on \(I(M_i;W_t\mid M_{-i})\). But the sum of these conditional informations equals
\[
 I(M;W_t)+H(M\mid W_t)-\sum_i H(M_i\mid M_{-i},W_t).
\]
The extra conditional dual total correlation is nonnegative and would have to be paid. This direction rules out simply using the full-trace bound as free income.

For (14) take the abstract jump with no ancillary early signal before the first revelation. At the lower cut all earlier reads are uninformative up to a null set. At the upper cut a fraction \(1-t/u\) of earlier reads already know the fine rate. The added contribution of (17) in that model is exactly
\[
 L(1-r)(1-t/u)
 \left[bJ_u(x,x^2)+cJ_u(y,y^2)-J_u(m,bx^2+cy^2)\right].
\]
At .389105 it lies between .00002177350 and .00002177351. The corrected value is **below −.00310418982**. At .38885 it remains below −.00201563. In contrast, the fully conditioned lower-cut gap before weighting is
\[
 kJ_t(l,l^2)+cJ_t(y,y^2)-J_t(m,kl^2+cy^2).
\]
Recovering a fraction between .33800492 and .33800493 of this last quantity at its actual weight would bring the .389105 example to zero. This is a diagnostic target from [obstruction.py](obstruction.py), not a universal lower bound on recoverable information. The bracket (13) concerns exactly (12), which does not take the stronger rank price in (17).

### 7.2 Finite stress tests

[finite.py](finite.py) enumerates all nonempty labeled UC families on three and four sites and every panel, reusing calculations up to permutations. The masks and receipt fibres are summed, with two OR convolutions for four draws conditional on a receipt. The main test uses the .389112 prices and cuts. It checks native martingales and entropy order, (7) for the base chain, the posterior one-bit count law, the pooled cross-entropy decomposition in one order per representative, (17) averaged over predecessor sets, and the exact exterior formula on panels admitting some reverse reading with eligible **exterior** site means and entropies. The latter need not follow the maximal-first selection. It tests a larger set of panels locally. The implementation uses floating arithmetic throughout this census.

| bits | families | family/panel pairs | representatives | eligible nonempty exterior representatives | max absolute identity residual |
|---:|---:|---:|---:|---:|---:|
| 3 | 121 | 968 | 224 | 15 | \(1.12\,10^{-15}\) |
| 4 | 4,959 | 79,344 | 4,427 | 97 | \(3.11\,10^{-15}\) |

The minimum measured exterior values were zero and approximately \(-4.44\,10^{-16}\). The largest total base receiving costs were approximately .81570 and 1.07631, the largest observed total four-return prices .61213 and .81570, and the largest gains from (17) .01198 and .02043. [Full output](finite.log). There were **zero** nonsingleton globally capped families at either size. The tests validate bookkeeping in small instances. They cannot serve as positive-cap evidence. The continuous checks include the previously active rates near .6845, .6873, .85, .85236 and .85545 whenever eligible, and the exterior check explicitly prints .856 and .92501. I have not reproduced every extremal record of the full published YZ high proof.

**Independent numerical controls with outward intervals.** [two.py](two.py) applies (15) at .389105 to .68446366804, .6845, .6873, .85, .85236, .8554 and .85545. For example, the unexposed scores at .6845 are approximately −.00002274141 and −.00047847552. At .85545 they are −.00002226370 and −.00047806631. These are scores of disclosed limits. For an exactly two-valued native forecast on a UC prefix the receiving lower bound is instead
\[
 R\ge(m/q)^2 d(q^2\Vert q).
\]
Indeed \(P_0>0\) requires \(f(G_S)>0\) by closure, so \(f(G_S)=q\), and \(P_0\le q^2\). Use the decreasing quotient \(d(z\Vert q)/z\) on \(0<z<q\) and \(E P_0=m^2\). The two respective receiver floors exceed .07927707 and .02627953. Small perturbations on exceptional native sets can avoid this literal argument.

At the historical control \(p=.38880,T=9.55,w_2=.03,w_3=.97,t=6011117/11603250\), the [homogeneous intercept](two.log) is between .00077256181 and .00077256182. The [two-positive partial-disclosure score](obstruction.log) from §5, with the same \(x,y,b\) and with \(c,d\) adjusted for \(m=.6112\), exceeds .00209456 even dropping the two-return receiving price. Thus the new falsifier at the Phase 14 prices does not contradict this published control.

### 7.3 Reproduction and trust boundary

Run `./run.sh` here. It fixes the requested interpreter, suppresses bytecode and limits BLAS and OpenMP threads. It regenerates the proposal JSONs and logs. `REPLAY_ONLY=1 ./run.sh` skips the two proposal generators and uses the stored coefficients. No work outside this directory is required.

| Calculation | Files | Status |
|---|---|---|
| Supporting plane and all-cut proposal search | [mark.py](mark.py), [ceiling.py](ceiling.py), [explore.py](explore.py), [anchors.py](anchors.py) | Floating LP, untrusted proposals |
| Rate, receipt, deletion, mixed row | [exterior.py](exterior.py), [two.py](two.py) | Outward checks with the lemmas of §§1–2 |
| Continuous disclosed table | [disclosed.py](disclosed.py) | Outward check, arbitrary eligible \(m,q\) in (15) |
| Path comparison | [trajectory.py](trajectory.py), [sharp.py](sharp.py) | Outward lower and explicit upper |
| Multi-rate attack and price duals | [obstruction.py](obstruction.py), [upper.py](upper.py) | Outward values for the indicated comparisons |
| Search and enumeration | [sweep.py](sweep.py), [finite.py](finite.py) | Numerical only |

[directed.py](directed.py) uses 50 significant Decimal digits, with every interval arithmetic primitive rounded out via adjacent representable values, including correctly rounded logarithm and square root. Signs at endpoints of \(h\) are handled by continuity, and intervals spanning \(1/2\) include its maximum. Square-root clipping uses proved nonnegative radicands. Midpoints used to partition a domain can be rounded because both closed children use the same point. Derivative checks use inclusion intervals, not sampled gradients. Discrete decisions used only to generate proposals do not certify an inequality. The verifiers check weights, budgets, complete covers and strict signs. Do not disable Python assertions.

### 7.4 Remaining mathematical work

The immediate experiment is to retain the conditional information omitted in (17) and the joined-history excess in (10) on the **same** subset process as the count disclosures in (9). In particular, test whether a family with a rapid \(m\to\{l,y\}\to\{0,x,y\}\) refinement can simultaneously hide the coarse class from early counts, reveal the positive-pair label immediately afterward, and make the common posterior and receiver residuals small on a positive fraction of focal sites. A serious necessary condition would bound this fraction or force a compensating total price. A converse construction would have to control the subset probabilities, the legal selected panel, all auxiliary-site frequencies and the exterior returns. Selected public records alone cannot decide it.

The exact all-law optimum for general intermediate forecasts, the necessary physical exterior cone and the sharp crossing for unrestricted cut schedules remain open here. In particular the .38885 attack does not cap the architecture at .38885, and the .38911583 lower sign does not raise the one-point theorem.
