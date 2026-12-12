# Phase 15 · Track 5 | Deleted and joint monotone tilts

**AIRTIGHT_CLOSURE for the four simultaneous gates on a realized law.** At identical prices, the allocated score is the negative of the remaining exterior. No physical example can pass gates 2 and 4. This observation applies at every cap, including the one where the upstream contradiction proof succeeds. **It gives no ceiling on contradiction proofs.** A claim that every use of tilting in such proofs is exhausted at .389105 would go beyond the evidence.

There are additional obstructions that use no assumed sign for the exterior.

* A surviving .85545 late row at .389105 requires **at least .402438956928 nats** of total conditional exterior entropy. This excludes the requested pairing with an empty exterior, a single deleted bit, or any entire exterior below .295. The two advertised rows cannot both be present in such a panel.
* The fully held monotone upper bound is nonpositive for every single deleted bit, for all dominated exteriors, and for further classes of arbitrary dimension described in §4. In these classes the bound holds on the moving law, even if the tilt changes every channel.
* In the Phase 12 enabled-cube construction there is a sharp asymptotic optimization. For a fixed old panel the baseline loss relative to the surviving old contribution is first order in the appended fraction, while the maximum recovery using new bits and visible bits is **quadratic**. Section 6 gives the precise inequality and an attaining tilt. It also gives a separate sufficient condition covering arbitrary joint tilts in the product limit.

All logs are natural. We use the supplied [Phase 14 identities](../coupled-record-audit/HINGE.md), [adversarial formulas](../coupled-record-audit/README.md), weighted ledger (earlier working note), deleted-bit construction (earlier working note) and [exterior audit](../yz_exterior_audit/README.md) as project inputs. The .38880 result is taken from that audit. No new unconditional frequency bound is claimed.

## 1. Exactly what is conserved

Use a nontrivial finite union-closed support, uniform full baseline \(U\), and \(P=Ue^F/E_Ue^F\) with finite inclusion-increasing (weakly increasing) \(F\). Fix a panel \(V\) and complementary ordered exterior \(E\). Use independent union \(Z\), copied-mask union \(W\) with its specified exterior continuation, and \(Y_j\), the union of the first arms of \(j\) iid posterior pairs given the literal receipt \((C,Z_E)\), where \(C=X_V+X'_V\). Write \(G=Z_V\), \(U_j=(Y_j)_V\), \(Q_b\) for full outputs and \(\Delta_b=E_{Q_b}-E_P\). Weights are \(B,L,w_j\) with \(\sum w_j=1\). Put
\[
 a_j=2^{-j},\quad A_j=h(a_j)/\ln2,\quad a=\sum w_j a_j,\quad
 s=1-p,\quad\gamma=2s-1,\quad B=T-1+2sa/\gamma,\quad L=T\gamma .
\]
The held term is
\[
 K=\sum_j w_j\{A_j[2\,{\rm TC}(X_V)-{\rm TC}(C)]-{\rm TC}(U_j\mid C)\}.
\]
Here total correlation is the sum of coordinate entropies minus joint entropy, conditional throughout when indicated. The formulas below include the entire intercept. They are aggregate identities.

Write \(H_E=H_P(E\mid V)\), \(c_b=E_{Q_b}[-\ln P(E\mid V)]\), and let \(H_b^\uparrow\) denote the **output-weighted** conditional floor. Put \(m_v=|\mathcal F_v|\), \(g(v)=\ln E_U(e^F\mid v)\). The exact ledger is
\[
\begin{aligned}
 S&=\sum b\Delta_b(-\ln P_V)-K, &\mathcal D&=\sum b\Delta_b F,\\
 A(P):=S+\mathcal D&=\sum b\Delta_b(-\ln m_V)-K+R,
 &R&=\sum b\Delta_b(F-g),\\
 A(P)&=\sum b(H_E-c_b)-K, &
 X_E^{*(P)}&=-S,\qquad X_E^{*(P)}-\mathcal D=-A(P).
\end{aligned}
\]
Indeed \(\ln P_V=\ln m_V+g-\ln|\mathcal F|-\ln E_Ue^F\), and \(F-g=\ln(m_V P_{E|V})\). The last exterior equality uses the convention of Phase 11 Eq. (5), before subtracting stock. It is also obtained by writing the high credit of each arm as \(H(P)-{\rm CE}(Q_{b,V},P_V)=c_b+\Delta_b F\). Each output contains a native arm, so \(\mathcal D\ge0\).

**Theorem 1 (realized-law test).** With \(J=X_E^{*(P)}-\mathcal D\),
\[
 \boxed{A+J=0,\qquad A+X_E^{*(P)}=\mathcal D,\qquad
 U_{\rm mon}+J=\sum b(c_b-H_b^\uparrow)\ge0.}
\]
Consequently gate 4 implies \(A\le0\), even if \(U_{\rm mon}>0\). A positive floor upper bound would have to exceed the entire cross-entropy gap to make \(A>0\), at which point \(J<0\). Using only \(X_E^*\ge0\) is a weaker, different gate. Adding the unsubtracted exterior to the allocated score counts the stock twice relative to the balanced split.

For the same panel and prices let \(\Phi(P)=\sum b\Delta_b(-\ln m_V)\). Then
\[
 A(P)-S(U)=R+\Phi(P)-\Phi(U)-[K(P)-K(U)]=-[J(P)-J(U)].
\]
This includes the change of returns from their new receipts. If prices, mask or panel move, each endpoint still sums to zero with its own exterior. The same-panel comparison uses \(U\) on the selected panel. A change of panel requires comparing its two full baselines too. No sign constraint forbids a positive **increment** when the starting score is negative.

This gives an obstruction to a family-dependent recipe producing a positive minimum with gate 4 on any **nonempty** set of realized inputs. It makes no existence assertion for that set. Proving incompatible lower bounds under a counterexample hypothesis is precisely how a YZ proof works. To exclude such proofs would require an obstruction to the lower-bound arguments, not the identity they intend to contradict.

## 2. Which near-tight records can have little exterior?

### Prices and local data

The rates \(q\) are **omissions**. The forecast is \(q\) with probability \(m/q\), otherwise zero, where \(m=.610895\). The near-zero numbers use pure \(j=4,T=4.58066,\theta=.540733\) from the Phase 14 YS comparison. These differ from the printed mix \(w_2=.03,w_3=.97,T=9.55,\theta=(.5-s^2)/(sp)-.014\). We use the latter as a second schedule, with no extrapolation of its .38880 tier proof.

For reproducibility put \(v=(m/q)^2,\ z=2mq/(m+q),\ e=(m/q)h(q),\ u=vh(q^2),\ d_0=h(m^2)-h(m)\), and
\[
\begin{aligned}
 O&=-2e+2m(1-m)\ln2+u+v(1-q^2)h(2q/(1+q))+(1-v)h(z),\\
 F_4&=v h(q^2+2a q(1-q))+(1-v)h(az)-e-A_4O,\\
 H_4&=h(m^2+2am(1-m))-h(m),\\
 J_\theta&=h(\theta m+(1-\theta)m^2)-\theta h(m)-(1-\theta)h(m^2),\\
 U_{\rm row}&=\theta(Bd_0+H_4)+(1-\theta)((B+L)(u-e)+F_4)+LJ_\theta,\\
 C_{\rm row}&=B(u-e)+F_4+L(1-\theta)m(1-q)\ln(q/(1-q)).
\end{aligned}
\]
The unexposed and copied scores use limiting calibrated receivers. Neither number gives \(S(U)\) for a whole family. In particular, they supply no full receipt, panel size, exterior fibre sizes, or global \(K\). [Directed scalar enclosures](certificate.log)

| \(q\) | \(e\) | \(U_{\rm row}\) | \(C_{\rm row}\) | maximum visible final entropy if \(E=\varnothing\) | necessary \(H_E\) |
|---:|---:|---:|---:|---:|---:|
| .6845 | .556392668 | −.000022750 | .041673389 | .390344387 | ≥0 |
| .85545 | .295030505 | −.000018053 | .037793559 | .143101931 | >.402438956927 |
| .8554 | .295111232 | −.000016814 | .037807248 | .143159797 | >.402285645010 |
| .85236 | .300010174 | +.000055183 | .038620088 | .146690843 | >.392930488348 |

### Theorem 2 (entropy needed to hide an unbalanced branch)

Let \(i\in V\) and let \(Q\) be its omission forecast on a fixed subset of \(V\setminus\{i\}\), averaged over the native prefix values. Independent random choice of a predecessor set is allowed. For any positive monotone law on a finite UC support,
\[
 \boxed{H(X_i\mid V\setminus i)\ \le\
 E b(Q)+c_* H_E,\qquad
 c_*=\frac{(3/2)\ln(3/2)}{\ln2}-\frac12= .377443751081734\ldots .}
\]
Here \(b(x)=h(x)\) for \(0\le x\le 1/2\), and \(b(x)=2(1-x)\ln2\) for \(1/2<x\le1\). A conditioning set denotes its random word. The bound concerns native forecasts. Conditioning an adversarially selected subset of **values** to have a bad row is a different experiment.

**Proof.** Fix the other visible values \(w\), let \(x=P(X_i=0\mid w)\).
Only \(1/2<x<1\) needs proof. The union of all words above \(w\) is supported, has the same \(w\), has \(i\) present, and lies above every atom there. Thus each omission atom has mass at most the entire presence mass. Conditional on \(w,i=0\), no exterior atom can exceed \(t=(1-x)/x\). Its entropy is at least \(h(t)\) for \(t\ge1/2\) by concentration into two atoms, and at least \(-\ln t\) for \(t\le1/2\) by maximum mass. The deficit divided by \(x\) is
\[
 f(t)=(1+t)\ln(1+t)-t\ln t-2t\ln2 .
\]
On \([1/2,1]\), \(c_* h(t)-f(t)\) vanishes at both ends and is concave since \(c_*>1/3\ge(1-t)/(1+t)\). On \((0,1/2]\), \(-c_*\ln t-f(t)\) is convex, zero at \(1/2\), with derivative \(-2c_*+\ln(4/3)<0\) there. Multiply by \(x\) and average. Finally \(b\) is concave (the slope drops at \(1/2\)), so coarsening the other visibles can only increase \(E b\). The constant is sharp in this local inequality on the uniform chain \((i,E)=00,01,11\). The chain is off cap.

For the zero/live forecast, \(E b(Q)=2(m/q)(1-q)\ln2\) when \(q\ge1/2\). Exhaustion requires \(H(X_i\mid V\setminus i)>.295\). Thus
\[
 H_E>\frac{.295-2(m/q)(1-q)\ln2}{c_*}.
\]
The inequality becomes weak at the limit, with the same numerical exclusion because \(b\) is continuous. Even at \(m=.61120\) the .85545 requirement exceeds .402. A single site has \(H_E\le.350\) under either legal pass, and two sites with total \(H_E<.295\) fare no better. A set of many individually cheap sites can exceed the total. With \(E=\varnothing\), \(q\le .741654180725\) is necessary at the test mean. This rules out the high member of the pair on a pure visible panel. It does not establish the existence or impossibility of every sub-half pure visible family. The [Phase 14 transfer](../coupled-record-audit/TRANSFER.md) uses auxiliary survivors and deleted signals and assumes a strict seed.

## 3. Exact floor and the one-bit sign

On each nonempty fibre of a finite poset, write \(q_x\) for the conditional output masses. An exact algorithm is to take a nonempty lower ideal of minimum average mass in the remaining induced poset, give each of its atoms that average, remove it and repeat. Denote the result by \(r\). Compute
\[
 H^\uparrow(q)=H(r)=\inf_{\pi>0\text{ increasing}}{\rm CE}(q,\pi)
\]
where \(\pi\) is a probability law. This handles any number of deleted bits, arbitrary holes and atoms of output mass zero.

To see this, successive averages cannot decrease, since adjoining the next lower ideal to the previous one would lower the previous average. Within a removed block every lower ideal has at least its assigned mass by minimality. Consequently \(r\) has no more mass on any lower ideal than \(q\). Equivalently it can be coupled above \(q\), by the finite transportation criterion (every set of sources has enough target mass in its upward closure). The law \(r\) is increasing. The block averages give \({\rm CE}(q,r)=H(r)\), interpreted by mixing \(r\) with arbitrarily little uniform mass. For any upward transport and any increasing reference, expected surprise only decreases, and the new surprise is at least the transported entropy. This proves both optima. It also proves **exact tensorization** for product conditional laws by product couplings and product references. The minimum uses a separate reference for each arm. At fixed finite size a single reference can be tested more strongly by pooling arms with their true \(bQ_{b,V}(v)\) weights before taking the floor.

For one bit, write \(z_v=P(E=1\mid v)\), \(y_b(v)=Q_b(E=1\mid v)\) on the two-row fibres \(D\). The exact formula for **all** inputs is
\[
 U_{\rm mon}=(B+L+1)\sum_vP_V(v)h(z_v)
 -\sum_b b\sum_{v\in D} Q_{b,V}(v) h(\max(1/2,y_b(v)))-K.
\]
Singletons contribute zero even if their output is always absent. At the base,
\[
 Q_{Z,V}(v)y_Z(v)=\sum_{u\vee w=v}P_V(u)P_V(w)[1-(1-z_u)(1-z_w)].
\]
A union dominates a donor marginally. It need not dominate the native **conditional** at the same visible word. For example, in the uniform nine-word family consisting of a visible three-cube with exterior zero plus \(1111\), \(z_{111}=1/2\), \(y_Z(111)=17/44\). Its peak is \(5/9\). Even two cap-respecting projected laws with the same distribution of \(z_v\) can give different floors. Take independent visible bits with \((r,x)=(2,1/8)\) or \((3,1/4)\), enabling a fair exterior only at top. Top mass is \(1/64\) in both. Base floors are \((225/4096)\ln2\) and \((343/4096)\ln2\). Both projected full laws violate atom monotonicity. [Enumeration](direct.log)

The homogeneous algebra is correct on \(0<z<1\) under \(y=2z-z^2\). For \(z<1/2\) the sign is strictly positive only for \(y>1-z\), a stronger condition than \(y>1/2\). The crossing is \((3-\sqrt5)/2=.38196601125\ldots\) with entropy .66501838644. For \(z\ge1/2\) one needs \(y>z\). In a physical monotone two-row fibre \(z_v\ge1/2\) by comparison of the actual atoms. The interval \((0,1/2)\) is unavailable there. It can occur after marginalizing later exterior bits. A zero/live example with a fair live bit can have positive same-live gain and still lose after output weighting.

## 4. A held upper bound valid before gate 4

**Theorem 3.** Use actual posterior returns, nonnegative prices as in §1 and an exterior order. Write \(x_i\) for the omission forecast given the visible word and all earlier exterior coordinates, and \(x_i'\) for an independent copy. Use
\[
 e_i=E h(x_i),\quad m_i=E x_i,\quad u_i=E h(x_ix_i'),\quad
 D_i=2m_i e_i-u_i,\quad M=B+1-a=T+a/\gamma .
\]
Suppose \(\sum_i P_i\le H(W_E\mid W_V)\), with \(P_i\ge0\) supplied by the actual common experiment. If \(B\ge\sum w_j(1-a_j)(j-1)\), then
\[
 \boxed{-U_{\rm mon}\ \ge\
 \sum_i \{M[2(m_i-s)e_i-D_i]+LP_i\}.} \tag{1}
\]
This also bounds the unrestricted conditional-entropy relaxation. The result applies independently of the high cap when the site hypotheses being used still hold. We give the proof to clarify the receipt cost at pure four.

**Base and returns.** Put \(u=\sum u_i\), \(\lambda=H(Z_E\mid C)-u\ge0\) by conditioning on both donor histories. The base floor is at least \(u+\lambda\). Let \(Z_i\) denote the receipt OR at read \(i\), and let \(C_{*,i}\) supply all \(j\) ordered pair predecessors, including highs and counts. The Phase 11 S1 prefix telescope gives
\[
 \sum_i H(Z_i\mid C_{*,i})=u-(j-1)\lambda+\Gamma_j+J_{{\rm pre},j},
\]
where \(\Gamma_j\) is total correlation of the returned high pairs conditional on \(C\) and \(J_{{\rm pre},j}\ge0\). Indeed, given the receipt prefix, the information from the full vector of predecessors is the sum of the individual informations minus their initial total correlation plus their total correlation after revealing \(Z_i\). Appending the individual pair bits increases this last correlation by data processing. The final correlation conditional on the full receipt is zero, and every single return restores the donor pair. These facts give the stated telescope.

For each fixed vector of predecessors, average over the \(2^j\) selections of one arm per pair. On \(Z_i=0\) all outputs omit. On \(Z_i=1\) at most one selection omits, since every pair has union presence. Concavity of binary entropy therefore gives average entropy at least \((1-a_j)H(Z_i\mid C_{*,i})\) within the cell. Whole-pair swaps give identical integrated values for each selection. Supplying predecessors refines the pooled prefix including its high word, so
\[
 H((Y_j)_E\mid U_j)\ge(1-a_j)[u-(j-1)\lambda+\Gamma_j].
\]
This uses the entropy part of the argument, with no requirement on a receiving reference.

**Held charge.** We use \(K_j\ge-(A_j/j)\Gamma_j\). Here is a proof for arbitrary finite \(j\ge2\). At each split condition on counts and all preceding orientations in the \(j\) draws. Let \(r\) be the conditional law of the \(j\)-bit vector there. Whole-arm swaps average the pooled entropy to \(N^{-1}\sum_{k=1}^N h(r_k)\), \(N=2^j\). This is at least \(h(1/N)H(r)/\ln N\). To verify the scalar inequality minimize
\(\sum[-(1-r_k)\ln(1-r_k)+c\,r_k\ln r_k]\)
with \(c=-(N-1)\ln(1-1/N)/\ln N\). A nonvertex minimum has no zero entries, by the infinite negative derivative at zero. The summand changes curvature once from convex to concave, so an interior minimum has all equal entries or one larger entry and equal smaller entries. With large-to-small ratio \(t\ge1\), the derivative in the large mass is
\(\ln((N-1)/(N-2+t))+c\ln t\).
It is concave in \(\ln t\), zero at one, and eventually negative. The minimum occurs at an endpoint, both giving zero. Summing the resulting split inequalities and dropping conditioning gives
\[
 H(U_j\mid C)\ge A_j H((X_V,X'_V)\mid C)-(A_j/j)\Gamma_j.
\]
Subtract the two split entropy sums in the definition of \(K_j\). This proves the charge, including \(K\ge0\) with no exterior. In particular for \(E=\varnothing\), \(R=0\) and \(A=U_{\rm mon}=-K\le0\) for **any** increasing tilt. Changes of \(K\) can still change the score.

Combining the bounds leaves nonnegative coefficients \(1-a_j-A_j/j\) on \(\Gamma_j\) and \(B-\sum w_j(1-a_j)(j-1)\) on \(\lambda\). Use \(B+L+1=2sM\) to obtain (1).

### Consequences for whole classes of fibres

1. **All single bits, including inhomogeneous ones.** More generally assume every \(x_i\) lies in \([0,1/2]\cup\{1\}\), \(m_i\ge s\). This condition holds for the sole exterior bit of every monotone full law. Choose the shared fair sign with amplitudes \(\min(x,1-x)\) on the common arm, or any continuation certifying at least the bound below. Write \(l(x)=\sqrt{h(2x^2)}\) on \([0,1/2]\), \(l(1)=0\). Then
\[
 P_i=(E l(x_i))^2,\qquad D_i\le .196 P_i .
\]
Indeed conditional on the copied trace and earlier shared signs the histories are iid. On a low-low pair the joint omission is \(2xy\), and \(h(2xy)\ge l(x)l(y)\). For the last fact, \(h(z)/z=1-\ln z-\sum_{n\ge2}z^{n-1}/[n(n-1)]\) is positive and concave in \(\ln z\), hence \(\ln h(z)\) is concave there. Use Jensen on the conditional square. At a rate one the proposed lower bound is zero.

For the debit, expansion gives the Gram kernel
\[
 xh(y)+yh(x)-h(xy)=\sum_{n\ge2}\frac{(x-x^n)(y-y^n)}{n(n-1)} .
\]
By Cauchy it suffices to check the diagonal. For \(0<x\le1/2\),
\[
 2xh(x)-h(x^2)\le x^2(1-x+x^2/6),\qquad
 h(2x^2)\ge-4x^2\ln x .
\]
For the first bound, pair each positive term \(x^{2n}/[n(n-1)]\), \(n\ge3\), with \(-2x^{n+2}/[n(n+1)]\). The second uses \(-(1-z)\ln(1-z)\ge z\ln2\) up to \(z=1/2\). The difference \(-4(.196)\ln x-1+x-x^2/6\) decreases to a positive value at \(1/2\). Zero and one have zero debit. Thus \(U_{\rm mon}\le-(L-.196M)\sum P_i\), strictly negative for positive entropy throughout \([.38880,.395]\) on both schedules. The ratio \(L/M\) increases with \(\gamma\), and at .395 exceeds .19718 and .19733 respectively. At .389105 the two slack coefficients are .06290279 and .13251570. This also yields the exact supremum zero over the one-bit local tests allowing deterministic sites, for instance a deterministic duplicate with one visible bit and \(K=0\). The duplicate at sub-half bias is only a projected test.

2. **All dominated exteriors, including any cube enabled only above a retained bit.** Let \(\alpha_i\) be the native probability of a predecessor at which presence is possible. If \(\alpha_i\le p\), set \(v_i=\alpha_i-(1-m_i)\). Off availability the omission rate is one. Cross terms of the Gram debit vanish there. On availability use \(h(xy)\ge xh(y)\) and symmetry to get \(D_i\le v_i e_i\). Thus \(2(m_i-s)e_i-D_i\ge v_i e_i\). This proves strict negativity for any positive entropy, all dimensions, arbitrary dependence and arbitrary common continuation. It is enough that each site be dominated by an already read coordinate with frequency at most \(p\).

3. **Arbitrary numbers of cheap reads.** Under the first-tier, calibrated common hypotheses of the [exterior audit §2](../yz_exterior_audit/README.md), \(e_i\le.09,\ m_i\ge.61\) give \(D_i\le.192P_i^+\). With \(m_i\ge s\) and \(p\le.390\) in our range, (1) therefore applies to arbitrary such chains on either schedule. At .389105 the coefficients \(L-.192M\) exceed .08235 and .17303. This uses the supplied scalar theorem. It covers low-entropy masked rails when the stated gate is used. Any other deleted sites in a lift still need their own payment. The three tests can be combined sitewise if a single continuation supplies all the stated bounds.

4. **General chains.** The exact finite floor is §3. Inequality (1) is a sufficient test, not an equivalence. In a multi-bit fibre an early omission can exceed \(1/2\) even though full atom masses are monotone, as on the uniform chain \(00,01,11\). The printed .38880 exterior proof cannot simply be carried to the .389105 prices. For example in the inherited scalar middle test at \(q=.856\), \(P=h(q^2), D=2qh(q)-P,J=2(1-q)h(q)\). The pure-four payment is
\[
 (s/q)^2\{T(\gamma P-D)-a[(1-\gamma)D/\gamma-J]\}=-.00166436609\ldots .
\]
It requires \(T>5.47449\) for nonnegativity. This is a failure of that scalar payment. It neither provides a full channel law nor proves positive \(U_{\rm mon}\). For unrestricted exteriors the joint obstruction given gate 4 is exact. A gate-4-free sign theorem for all .295 and feature-tier chains at .389105 has not been established here.

## 5. Full channel calculations near zero

### Two distinct tests

Add a block of \(r\) visible sites with a fair \(d\)-cube above the all-one visible word and only zero elsewhere. All new sites are dominated by every block visible site. They may be deleted first. At a physical sub-half cap any such dominated site has conditional entropy at most \(p\ln2<.295\). In the controls the code instead directly checks the stronger applicable bound \(\pi\ln2<.295\), with \(\pi\) the high top mass. All old sites in these blocks have final conditional entropy \(>.35\) and incomparable incidences (or one high representative).

**Capped projection.** Take visible iid presence \(1/8\) and fair conditional cubes. This is a complete probabilistic experiment, cap-respecting on these coordinates, with decreasing full atom masses. It is ineligible as a monotone full law. The floor comparison still applies because the within-fibre references are monotone. In this table the displayed net is \(S+\sum b\Delta_b\ln P\), using the **literal** full credit, which can be negative. It is not a uniform-baseline tilt gain.

| \(r,d\) | \(H_E\) | \(K\) | upper with ordinary entropy | \(U_{\rm mon}\) | literal net |
|---|---:|---:|---:|---:|---:|
| 1,1 | .08664340 | 0 | −.39863325 | −.39863325 | −.39927265 |
| 1,2 | .17328680 | 0 | −.79712923 | −.79712923 | −.79854531 |
| 1,3 | .25993019 | 0 | −1.19546636 | −1.19546636 | −1.19781796 |
| 2,2 | .02166085 | −.00144647 | −.21745350 | −.28083247 | −.28083247 |
| 4,3 | .00050768 | −.00012104 | −.00826239 | −.02849366 | −.02849366 |
| 5,2 | .00004231 | −.00001733 | −.00093670 | −.00454375 | −.00454375 |
| 5,8 | .00016923 | −.00002448 | −.00204091 | −.01822823 | −.01822823 |

One can couple this block independently to either diagnostic core before taking its limit. Counts and literal posterior kernels factor, the held terms add, and the masked experiment factors with independent masks and separate continuation randomness. The companion leaves the two focal records in §2 unchanged. For **any** completion of those records the changes to its total \(U_{\rm mon}\) are therefore the same numbers in the fifth column, on both rows. For example the \(5,2\) block changes either ceiling by −.00454374534. It adds no asymptotic room above its own literal net. There is no legitimate operation that takes the two focal \(U_{\rm row}\)'s as two complete starting \(S\)'s. In particular for the .85545 row a monotone completion must already include additional exterior by Theorem 2. The cap-respecting block alone does not construct that completion.

**Uniform UC, off cap in every row.** Now take every distinct full word once. The peak \((2^{r-1}+2^d-1)/(2^r+2^d-1)>1/2\). The table evaluates the pure-four schedule at .389105. It falsifies the inference that closeness of the starting score to zero suffices for tilt leverage. It supplies no evidence of an improved sub-half bound.

| \(r,d\) | \(S_0\) | \(U_{\rm mon}(U)\) | tested \(A\) at \(F=.2\,{\rm wt}(E)\) | physical peak at baseline |
|---|---:|---:|---:|---:|
| 30,1 | −.00052069343 | −.00052069343 | −.00059956281 | >.5 |
| 34,2 | −.00032597107 | −.00032597107 | −.00037534628 | >.5 |
| 38,3 | −.00015331572 | −.00015331572 | −.00017653865 | >.5 |
| 45,5 | −.00003368244 | −.00003368244 | −.00003878436 | >.5 |
| 56,8 | −.00000224528 | −.00000224528 | −.00000258538 | >.5 |
| 72,16 | −.00000004450 | −.00000004450 | −.00000005124 | >.5 |

In the \(34,2\) test, \(K=-6.3\,10^{-10}\) approximately. The base, common and return floors are .00007833234, .00000009152 and .00001842949. With the tilt the changes in \(S,\mathcal D,R,A,J\) are respectively −.00004937558, +.00000000037, −.00004937495, −.00004937521 and +.00004937521. Holding the uniform panel at \(34,2\), repricing pure four at .38880, .390, .395 gives \(U_{\rm mon}=-.00032591078,-.00032614992,-.00032720543\). The printed mix at .389105 gives −.00072950248. [Full values and both price schedules](panels.log)

### Exact formulas behind the computation

Start with visible product parameter \(x\) and multiply the top weight by \(z\). Put \(N=1+(z-1)x^r,\ \pi=zx^r/N\). On top let the deleted coordinates be conditionally iid of bias \(u\). Use \((x,z,u)=(1/8,1,1/2)\) for the projection, or \(x=1/2,\ z=(1+e^t)^d,\ u=e^t/(1+e^t)\) for the tilted uniform family. Write \(\mu_v\) for the product law of bias \(v\) on the cube. Only the high top has a nontrivial exterior reference.

* Given \(l\) copied high sites set \(y=x^{r-l}\) and \(D_l=x^l/[N(1+(z-1)y)]\). Top output mass is
\(g_l=D_l[(2x-x^2)^{r-l}+2(z-1)y+(z-1)^2y^2]\).
Both donors are top with mass \(b_l=D_l z^2 y^2\), exactly one with mass \(c_l=2(\pi-b_l)\). Thus the exterior sublaw at top is
\((g_l-b_l-c_l)\delta_0+c_l\mu_u+b_l\mu_v\).
Use \(l=0,\ v=1-(1-u)^2\) at base. Average over binomial \(l\) with \(v=1-2(1-u)^2\) for the shared-sign common arm.
* At a count with no zero and \(k>0\) splits, the orientation weights are one except for the two extreme vectors with weight \(z\). The unnormalized total is \(C_k=2^k-2+2z\), and the probability of this count type is \({r\choose k}x^{2r-k}(1-x)^k C_k/N^2\). The zero exterior receipt replaces \(z\) by \(z(1-u)^d\). The nonzero receipt restricts to the two extremes. Pooling uses iid draws from the corresponding posterior, then averages back **before** computing entropy given counts. With nonzero receipt the high pool is top with probability \(1-a_j\), in which case it carries the entire receipt. With zero receipt use OR convolution or inclusion-exclusion. With no splits and both donors top the exterior pool has product bias \((2u-u^2)[1-((1-u)/(2-u))^j]\). Count words containing a zero contribute nothing to the top law or the held defect.
* The conditional held summand at a count is \(H(U_j\mid C=c)-A_j H(\text{one orientation}\mid C=c)\), by cancellation of the split terms. For each channel use §3 on the normalized exterior law at top and multiply back by its top mass. By permutation symmetry the entropy maximizer is constant at each rank. Stochastic order then means ordered rank tails (couple uniform subsets by nested initial segments of a random permutation). Thus pooling adjacent decreasing per-atom masses with binomial multiplicities computes the exact floor.
* The equality \(S_0=U_{\rm mon}\) in the second table is exact. Set \(M_d=2^d\), \(N_0=2^r-1+M_d\). At baseline every nonzero exterior atom in the base or return top sublaw has mass at most \((2\cdot2^r+M_d^2)/N_0^2\) by separating one and two top donors. Top mass is at least \((5/2)^r/N_0^2\). For the returns, count the uniform zero-receipt orientations on all positive counts and sum \({r\choose k}2^k(1-a_j)^k\). The base has \(3^r\) old pairs reaching top. In each row \(M_d(2\cdot2^r+M_d^2)<(5/2)^r\) by [integer checks](certificate.log). The resulting deficit at every nonzero atom can be filled from the empty subset. The common arm is a mixture of the empty subset and a fair cube. All floors equal the uniform cross entropy.

[Independent enumeration](direct.py) checks all masks, ordered donor pairs, posterior ORs, actual deletion tests, count entropies and the two score calculations on 18 small cases. The largest absolute discrepancy was below \(10^{-14}\). It also verifies all lower-set constraints, monotonicity and equality on levels using exact rational arithmetic on 605 output laws over all 121 nonempty UC supports in three dimensions. These diagnostics are separate from the all-dimension proof.

## 6. Sharp marginal cost of the Phase 12 enabled cube

### Fixed repeated panels

Fix a finite uniform UC seed with nonempty visible panel and a fixed finite menu. Let \(h_0=\ln|\mathcal B|,\ v=H(X_V)>0\). Denote the seed's baseline by \(S_0\) and write \(C_Z,C_W,C_j\) for the **visible** cross entropies against the seed law. Use an interior iid mask and tensorizing common experiment. Form \(r\) copies and add the Phase 12 top branch with enable flag and a fair \(d\)-cube. Take \(d\ln2=r h_0+O(1)\), appended fraction \(\epsilon_r=2^d/(|\mathcal B|^r+2^d)\to\epsilon\in(0,1)\) along a subsequence. Put \(c=1-\epsilon\). Read the repeated old panel as visible. The new coordinates are all exterior. Assume that in the common arm old-old pairs use the old tensor continuation up to \(o(1)\) in TV, and on appended-appended pairs the fair payload is copied by shared signs. One implementation draws the branch conditionally on the high words, then uses independent block gates for old continuations and shared fair signs at fair payload reads. For the estimates below the pertinent laws must actually use these continuations.

**Theorem 4 (fixed-panel asymptotic).** At the same prices let
\[
 D_0= B C_Z+\sum_j w_j C_j-K-2a v,\qquad
 y_j=\tfrac34(1-3^{-j}),\quad
 \rho=B(1-h(3/4)/\ln2)+\sum_jw_j(1-h(y_j)/\ln2).
\]
Then for the uniform extension
\[
 \lim S_{0,r}/r = c S_0-c\epsilon D_0. \tag{2}
\]
Over increasing tilts of the **new bits and all visible bits**, excluding old deleted bits as arguments, with native and full channel TV distance \(o(1)\) from these extension laws, the sharp asymptotic recovery is
\[
 \boxed{\limsup \frac{A_r-S_{0,r}}{r}\le\epsilon^2\rho h_0} \tag{3}
\]
and the rate is attainable under the fixed continuous kernels described below. This includes a direct rare tilt and an iterated limit of repeated hinges. No gate-4 assumption is used.

**Proof of (2).** Away from the visible top the new reference surprise is the old sum minus \(\ln(1-\epsilon_r)\). At top it is \(O(1)\). The high entropy per block tends to \(cv\), by conditioning on the branch (at most \(\ln2\) mixing entropy). In the base arm the old-old part has visible CE \(c^2 C_Z\) per block including its mass, and the other parts reach top. Old-only outputs reach top with exponentially small probability since at least one visible site has nonconstant marginal. In the common experiment each copied trace distinguishes the branches with vanishing average error. Indeed, for a seed coordinate of presence \(p_i<1\), an old donor matches the all-one trace on its \(r\) positions with probability \((1-\theta(1-p_i))^r\). The chances of different branches in two posterior completions are at most twice the old-branch mass on compatible traces. The old-old sublaw differs in total mass norm by \(o(1)\) from the independent seed-block common experiment weighted by \(c\). Thus its limiting CE is \(c C_W\).

A zero enable receipt forces old-old and restores the product experiment exactly. A mixed receipt with at least one visible count one identifies the complete old visible word and the payload. Each returned first arm chooses the old word with probability \(1/2\). The visible pool is that word with probability \(a_j\), and top otherwise. The ambiguous mixed case requires an old top trace and has exponentially small probability. Two appended donors give top. Thus the return CE limit is \(c^2 C_j+2c\epsilon a_j v\).

For the held term use
\(K_j=H(U_j\mid C)-A_jH((X_V,X'_V)\mid C)\).
Giving the three branch types costs at most \(\ln3\) per conditional entropy. With old-old the result tensors, with mixed donors each of the two conditional entropies costs at most \(\ln2\) outside the negligible ambiguous event, and with two appended donors both vanish. Hence \(K_r/r\to c^2 K\). Substitution gives (2). All statements with \(\epsilon_r\) have the same limits on every convergent subsequence.

**Proof of (3).** The change in the uniform-reference term and in \(K\) is \(o(r)\) under the TV hypothesis. Surprises are bounded by \(O(r)\), and the log alphabet sizes in the two held entropies are \(O(r)\). The native conditional KL in \(R\) is subtracted. For high words other than top, the conditional likelihood ratio is one, since the new bits all vanish and the tilt does not use the old exterior. At top the log cardinality is \(r h_0+O(1)\). The output contribution to \(R\) is bounded by its mass times that log cardinality less the output conditional entropy there. This upper bound is continuous up to \(o(r)\) under the TV hypothesis. It avoids passing limits through an unbounded tilted log loss.

Condition on donor type for entropy lower bounds. A mixed base pair carries the entire fair payload. A mixed return pool reaching top also carries the entire fair payload, except on the negligible ambiguous event. Conditional on any nonambiguous mixed receipt there is a fair orientation on each draw, independent of the payload. In the common arm the top branch has a fair payload. These cases consume the entire log cardinality to first order. Only two appended donors in the independent channel and returns leave a possible saving. Their union bias is \(3/4\), and resampling from the bitwise OR receipt has bias \(y_j\), since a supplied arm omits with probability \(1/3\) given OR presence. The bits are independent in both output laws. The available savings on this mass \(\epsilon^2\) are exactly the right side of (3).

For attainment take \(k\) the payload weight and \(\mathcal Y=\{3/4\}\cup\{y_j:w_j>0\}\), with the base rate included. Define
\[
 f_d(k)=\left(\max_{y\in\mathcal Y}
 [k\ln(2y)+(d-k)\ln(2(1-y))]-\sqrt d\right)_+ .
\]
All slopes are positive. On a fair cube \(E(e^{f_d}-1)\le|\mathcal Y|e^{-\sqrt d}\) by the likelihood-ratio identity. This bounds the change in native TV and the conditional log normalizer uniformly at every visible word. The native tilted mean is \(o(d)\) by boundedness per bit and the same tail estimate. At output bias \(y\in\mathcal Y\), the limiting mean per bit is \(\ln2-h(y)\) by the law of large numbers and the KL inequality comparing slopes. It is zero at the fair bias and at an inactive payload. Hence a single \(F=f_d\) attains (3). Conditional resampling preserves \(o(1)\) TV for a fixed menu by disintegration. For the common arm one may couple high pairs first and use the same gate randomness at each step. For fixed Lipschitz sign gates the error is \(O(r\,{\rm TV})=o(1)\) by averaging the conditional errors at each native prefix. No continuity of a discontinuously reoptimized gate is asserted.

**Eligibility under the hypothetical strict seed.** Suppose the seed maximum is strictly below \(p\) and a maximal-first path to this nonempty panel has strict decision margins. Choose \(d=\lfloor r h_0/\ln2\rfloor-h\) with a sufficiently large fixed integer \(h\). This makes \(\epsilon_r\) small, bounded below away from zero, inside cap slack and with \(h_{\rm bin}(\epsilon_r)<.09\). All old marginals rise by at most \(\epsilon_r\), every new bit is dominated by an old maximal representative, and the old incidence comparisons persist. After dropping new bits, at every step of the repeated old path the old-word law is within \(\epsilon_r\) in TV of the unextended product. Binary conditional entropy has a dimension-free continuity bound (condition on a maximal coupling's mismatch indicator), and the feature numerator is the mean of a bounded continuous function of a binary posterior. Mean conditional TV gives uniform continuity of that average as well. There are only finitely many distinct seed decisions before perturbation. Run the original passes across blocks in phase order, then use the strict margins to absorb the small tilt. This argument is conditional on the seed and on the indicated path. Neither the arithmetic nor the off-cap tests produce a strict seed.

### An explicit no-rescue region

If the old visible cap is \(p\) and every visible final conditional entropy is above .295, then
\[
 C_Z\ge H(G)\ge s v,\quad
 K\le\kappa v,\quad
 \kappa=\frac{\sum_j w_j h(a_j)}{2(.295)},\qquad
 D_0\ge(Bs-\kappa-2a)v .
\]
For the first inequality in the chain argument, supply both donor prefixes and use \(h(xy)\ge xh(y)\) for omission forecasts. For the second, discard the nonnegative conditional total correlation subtracted in \(K\) and bound the count orientation deficit by the sum of split entropies, at most \(|V|\ln2/2\). The entropy chain gives \(v>.295|V|\). The following constants are checked in [certificate.log](certificate.log) at .389105.

| Schedule | \(Bs-\kappa\) | \(Bs-\kappa-2a\) | \(\rho\) | \(2a/(Bs-\kappa)\) |
|---|---:|---:|---:|---:|
| pure four | 2.001480228 | 1.876480228 | .915098927 | .062453777 |
| printed mix | 5.008403020 | 4.750903020 | 1.893041898 | .051413594 |

For **any** old \(S_0\le0\), including arbitrarily close to zero, the best new absolute score per block is strictly negative if
\[
 \epsilon/(1-\epsilon)<(Bs-\kappa-2a)v/(\rho h_0).
\]
This holds for every sufficiently small fixed appended fraction for a fixed seed. Thus even an extensive positive increment of the kind in Phase 12 cannot repair this baseline in that regime. The comparison keeps the old experiment and panel fixed.

**If old deleted bits are also used**, the step assigning zero likelihood ratio change away from top no longer holds. There is still an all-tilt sufficient bound. Let \(U_0\) be the old monotone upper bound, and \(z,y,w\) the old conditional floors of base, averaged returns and common. Then
\[
 \limsup U_{{\rm mon},r}/r
 \le c U_0+c\epsilon[Bz+y+K-(B+1-2a)h_0]+\epsilon^2\rho h_0
 \le c U_0-c\epsilon[(Bs-\kappa)v-2a h_0]+\epsilon^2\rho h_0 . \tag{4}
\]
Indeed the native exterior entropy tends per block to \(c(h_0-v)+\epsilon h_0\). In the old-only terms retain the tensorized upward transports, valid also in the enlarged top fibre. Their floor contributions are at least \(c^2 z,c^2 y,cw\) respectively. In the other terms retain the fair and biased payload entropies from (3), giving no credit for the all-old mixed return. Mixing transports cannot decrease their averaged entropy. This proves the first line. Since a transported old law still lives on \(|\mathcal B|\) words and keeps its visible output, \(z\le h_0-H(G),\ y\le h_0\). Use the preceding estimates to finish. Applying a fixed transport to perturbed outputs, extended by identity on null states, and using entropy continuity proves the same upper bound under the stated TV convergence. For \(U_0\le0\), \(v/h_0>2a/(Bs-\kappa)\) and sufficiently small \(\epsilon\), (4) kills even these joint tilts. The hypotheses on \(U_0\) and the entropy ratio matter.

### Repeated hinges and numerical optimum in the cube limit

On \(n\) independent copies of a fixed finite block use the single increasing tilt
\(F_n=(\sum f(X_i)-n b_0)_+\), with \(b_0>\ln E_U e^f\). The [Phase 14 formula](../coupled-record-audit/HINGE.md) gives
\[
 \lim R_n/n=\sum b[(E_{Q_b} f-b_0)_+-(E_{Q_b}\ln E_U(e^f\mid V)-b_0)_+].
\]
The two means have units per copy. For fixed \(f\) the optimum subject to a specified positive gap occurs at the lower endpoint or one of these means. The conditional log moment of the hinge differs from the hinge of the conditional log moments by at most \(\ln2\). This and the exponentially small input perturbation justify the formula under tensorization and output stability. Strict repeated-panel decisions persist as above. For the upper bound (3) in this iterated limit, the conditional ratio depends only on top slots and the high words, since other slots have forced new bits. Sum their individual entropy bounds using product outputs. Equivalently, the positive-part difference for each arm is bounded by \([E_{Q_b}(f-g)]_+\) with \(g=\ln E_U(e^f\mid V)\). The integrand vanishes off top, and on top its conditional expectation is bounded by log cardinality minus conditional entropy. For attainment let \(n\to\infty\) first and use the likelihood-ratio score above with \(\ln d\) in place of \(\sqrt d\), \(b_0=\ln E e^f+10^{-8}\). Its fair moment is at most \(1+|\mathcal Y|/d\), so the same rate follows after dividing by \(d\) and letting \(d\to\infty\).

No near-tight physical candidate passed the filter. The following extra tests measure tightness on the **off-cap** family from §5 with \(r=d+7\) old fair bits. It has no separate enable flag. The one old top word is merged with the empty payload row. For comparison with the flagged family in the limit, the exceptional native row has mass \(O(2^{-d})\). The additional receipt flag is determined from the payload union except on an event of this order. The posterior laws therefore agree to \(o(1)\) on average, by conditional TV. The common high law also changes by \(o(1)\), and at top the fair copied continuation has the same limit. The extra bottom element in the flagged fibre has vanishing output mass. Transporting this mass to the enabled empty payload recovers the cube order, and removing the bottom affects entropy per bit by \(o(1)\). Thus the two variants have the same rates. The fair control limit has \(h_0=v=\ln2,\ S_0=K=0\), and \(C_Z=C_j=\ln2\). Use (2) directly here, without the sub-half cap estimate.

| Pure four, off cap | baseline | optimized .2 rank gain | optimized likelihood-ratio gain | absolute with latter | \(U_{\rm mon}\) |
|---|---:|---:|---:|---:|---:|
| \(d=64\) | −1.63784763 | .00029516 | .00045018 | −1.63739746 | −1.63704273 |
| \(128\) | −3.27569476 | .00090886 | .00286948 | −3.27282527 | −3.27271680 |
| \(512\) | −13.10277904 | .00373118 | .01753632 | −13.08524272 | −13.08519711 |
| limit **per \(d\)** | −.02559136530 | .00000728755 | .00003811659 | −.02555324871 | −.02555324871 |

The rank score is \(.2(k-.625d)_+\). The finite optimization is over the threshold for each specified score. The limit is optimal over the stated TV class by (3) and the matching construction. The printed mix has limiting baseline −.05332516184, recovery .00007885083 and best absolute −.05324631101 per \(d\). Here \(\epsilon=1/129\), and the limiting physical maximum is \(65/129\). For the six near-zero uniform controls of §5, the supremum gain per copy for **every** TV-small repeated monotone hinge is exactly zero, by tensorization of the saturated floor and the no-change option. [Hinge log](hinge.log)

## 7. Reproduction and scope

Run `./run.sh` here. It sets the three requested environment variables, uses the specified Python interpreter with `-B`, and writes only local logs.

| Program | Verification |
|---|---|
| [certificate.py](certificate.py) | Directed scalar enclosures, threshold signs, seed constants, exact rational identities and integer plateau checks |
| [panels.py](panels.py) | Finite count sums, rank pooling, common masks, received scores and changes at 72-digit Decimal precision |
| [direct.py](direct.py) | Independent floating enumeration and exact rational order checks |
| [hinge.py](hinge.py) | Threshold breakpoints and limiting gains |

The closed formulas and analytic inequalities give the proofs. Numerical model tables are rounded diagnostics. The scalar checker rounds elementary operations outward and widens correctly rounded Decimal logs and square roots by one neighbor. The upstream scalar first-tier result and .38880 theorem are imported, not reverified in this directory.

**Decision.** Close the literal four-gate search, the proposed small-total-exterior pairing of the two rows, and the fixed-panel rare-cube rescue in the regimes proved above. The sign of a general exterior in a new contradiction proof, the population of limiting records, and large law-changing joint tilts without a prior same-price exterior certificate remain distinct research questions. A global claim that .389105 is a ceiling on YZ does not follow.
