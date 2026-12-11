# Homogeneous intercepts, receiving terms and deletion

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**Verdict: PARTIAL.** The published parameters exhaust their homogeneous margin at \(p=0.38886295490\). Reoptimizing the homogeneous intercept alone moves that number to **0.41305186274**. Two other tests fail much earlier. A receiver-free marginal game fails throughout **\(p\ge0.38913\)** in the relevant domain. The sharp, feature-blind deletion argument in Lemma 3.4 stops at **0.38890046912**. These are different obstructions. Neither gives the minimax ceiling of the exact signed identity with its receiving and exterior terms.

I found **no verified 0.391, 0.395 or 0.400 candidate**. At 0.395 there is an explicit rational forecast defeating even the first deletion tier. At 0.400 every arity mixture fails the intercept if the proof pays the B.2 arity charge from \(B\). I do not have a blocking extremizer for every valid exterior proof or every multi-trial extension. The earlier independent audit remains partial. [Primary paper](https://hexagonmath.org/2612.01098v1) · [Independent audit](../../pair-and-boundary/yang-zhang/README.md)

## Decision table

\(p\) denotes occurrence, \(s=1-p\) omission. All entropies below are in nats. A strict intercept condition has a supremum, usually with zero margin at the endpoint.

| Test | Occurrence rate \(p\) | What the number establishes |
|---|---:|---|
| 1A, paper's \(T,\theta(s),w\) | 0.38886295490 | Certified intercept supremum |
| 1A, free \(T,\theta,w_2,w_3\), \(B\ge0\) | 0.41305186274 | Certified intercept supremum |
| 1A, all \(2\le j\le20\), all higher integer arities and the limit | 0.41305186274 | Same global optimum |
| 1A with \(B\ge A\) | 0.40319596208 | Certified intercept supremum under the extra sign constraint |
| 1B, receiver-free nested marginal game | \(\le0.38913\) | Interval-certified exclusion above the bound. A specified finite grid crosses at 0.38910804 |
| 1B, exact pointwise receiving game with only the tested site's retention constraints | \(\le0.41060\) | Necessary bound from an explicit limiting public record and \(C_0>0\). No matching lower bound |
| 1B, records jointly constrained by the actual survivor selection of a single family | undetermined | The limiting record above does not establish this stronger feasibility condition |
| 1C, intercept with \(B\ge\sum_jw_j(j-1)(1+2a_j)\) | 0.39739318588 | Certified for the B.2 coefficient payment, before the other exterior charges |
| 1C, \(u>e\) at every \(0<e\le0.350\) | 0.38890046912 | Sharp endpoint of the feature-blind nonemptiness comparison |
| 1C, \(u>e\) at every \(0<e\le0.295\) | 0.39209651144 | Sharp endpoint of the first-tier comparison |
| 1C, exact \(X_E^*\ge0\) with all other requirements | undetermined | Its pullback from exact 1B is unknown |
| 2A, higher-return mixtures | 0.39739318588 with arity payment | Pure \(j=2\) is optimal for this intercept test |
| 2B, \(k=3,4\) common arms | 0.39055070, 0.39075806 | Numerical crossings of the specified finite marginal game |
| 2B, branching two-cut experiment | 0.39075806 | Numerical finite-game crossing, allowing cuts to coalesce. No strict-interior gain found |
| 2C, three-arm base with matched prices, common \(k=2\) | 0.39170020 homogeneous, 0.34708145 finite-game | Numbers depend on the stated choice of prices. The three-arm base has a large entropy loss |
| 2B/C, mixed base and common channels | 0.39057445 | Numerical finite-game crossing for the specified joint optimization |
| 2D, same-cut hybrid and both-arm return | 0.50000 and 0.38731464 homogeneous | Exact homogeneous suprema under the inherited prices. Minimax with exterior undetermined |
| Genuine \(0.395\) or \(0.400\) certificate | none | No extension passed all of local minimax, exact identity and exterior feasibility |

## 1A. Exact reduction of the intercept

Write \(a_j=2^{-j}\), \(A_j=h(a_j)/\log 2\), \(a=\sum w_j a_j\), \(A=\sum w_j A_j\), \(\gamma=2s-1>0\). Then
\[
 \nu=2sa/\gamma-1,\quad \sigma=a(1-\gamma)/\gamma,\quad B=T+\nu,\quad L=T\gamma .
\]
The paper uses a **signed** \(\nu\). At \(s=.6112\), \(\nu=-.29233812950\), \(\sigma=.45016187050\), \(B=9.25766187050\), and \(\theta=.51805459677\). Requiring \(\nu\ge0\) as a universal rule would exclude the authors' input.

Put \(d_0=h(s^2)-h(s)\), \(D_\theta=h(\theta s+(1-\theta)s^2)-h(s)\), \(f_j=h(s^2+2a_js(1-s))-h(s)\). The exact intercept is
\[
 C_0=\sum w_j f_j+B d_0+L D_\theta .
\]
For \(T>0\), choose the cut putting its entropy argument at \(1/2\) whenever \(s^2\le1/2\le s\). This includes all the reported ceilings. Write \(D=\log 2-h(s)\). Eliminating \(T\) gives
\[
 C_0=\sum w_j f_j+(\gamma-2sa)D+B(d_0+\gamma D).
\]
The coefficient of \(B\) is negative in the upper exclusion ranges. For fixed \(s\) the remaining optimization is an LP, with \(T\ge0,\ w_j\ge0,\ \sum w_j=1\), and the chosen lower bound on \(B\).

**Why arities above three cannot improve the bare endpoint.** Let \(F(x)=h(s^2+2s(1-s)x)\). The line through \(F(1/8),F(1/4)\) majorizes \(F\) at every allowed dyadic \(x\), including zero. This follows from concavity and the absence of an allowed node strictly between those two. If its slope is \(v\), the piecewise-linear majorant has its maximum at \(a_*=\gamma/(2s)\) when \(v-2sD>0\) and \(\gamma v+2s d_0<0\). These signs hold on the global upper exclusion interval. The majorant is still an upper bound if \(a_*\) leaves the admissible interval. At the root, \(1/8<a_*<1/4\) and equality is attained. The defining equation is
\[
 (1-w)F(1/8)+wF(1/4)=h(s),\qquad w=8(a_*-1/8).
\]
This argument applies to arbitrary real probability mixtures of integer arities. A noninteger number of draws does not define the experiment.

| Constraint | \(w_2,w_3\) at the endpoint | \(T\) | \(\theta\) | \(\nu,\sigma,B\) |
|---|---|---:|---:|---|
| \(B\ge0\) | .18508783646, .81491216354 | 0 | arbitrary | 0, .70372804088, 0 |
| \(B\ge A\) | 1, 0 | .27000967442 | .59770415590 | .54126845004, 1.04126845004, .81127812446 |
| \(B\ge\) arity charge | 1, 0 | 1.03175732214 | .57152868833 | .46824267786, .96824267786, 1.5 |

For the last two rows, insert the indicated floor for \(B\) into the affine upper bound. This leaves one column per arity. For \(j\ge4\), upper-bound the pool entropy by its \(a=1/16\) value in the exclusion range, drop the negative term \(-2saD\), and use the floor \(0\) or \(3\), respectively. The interval checks establish each required strict sign. A witness just below each root and a cover above it enclose the global supremum. The fixed-parameter root uses the authors' shifted cut, whose entropy argument is \(1/2-.014s(1-s)\). [Numerical LP and deletion fits](intercept.py) · [Directed certificate](certify.py) · Enclosures

| \(p\) | Fixed \(C_0\) | Best \(C_0\), \(B\ge0\) | Best \(C_0\), \(B\ge A\) | Best \(C_0\), B.2 arity charge |
|---:|---:|---:|---:|---:|
| .38880 | .00077256 | .02206114 | .02125855 | .01999417 |
| .39100 | −.02621942 | .01987470 | .01798941 | .01485679 |
| .39200 | −.03848533 | .01883990 | .01650596 | .01252590 |
| .39500 | −.07527657 | .01557299 | .01206489 | .00554899 |
| .40000 | −.13660246 | .01129866 | .00469309 | −.00602781 |

## 1B. What the local adversary controls

A marginal law \(\mu\) gives \(m=EQ,\ e=Eh(Q),\ u=Eh(QQ')\). It does not specify \(Q(Z_{<i})\), \(Q(U_{<i})\), the law of \((K_i,U_i,U_{<i})\) given \(K_{<i}\), or the stopped-mask posterior. Even \((\mu,v^C,\hat p,\hat t)\) together do not specify all these terms. Feasible copied laws form a martingale under successive revelations. Independent conditional completions have to use the same conditional law within a copied cell. Free choice of a variance in \([0,m(1-m)]\) misses both constraints.

I used the net site score \(N_i=C_0-\theta\epsilon-rd+rP_i^{\rm pair}\), \(r=1-\theta\). A strictly positive constant remainder and a nonnegative paired score require \(N_i>0\) at every required public record. Both debit transfers cancel in \(N_i\). This necessary test also prevents an optimizer from buying an arbitrarily large late credit \(d\) at no cost.

### A marginal game with a rigorous exclusion

This game drops the independent, pooled and common receiving divergences, the stopped-trace divergence, and the common joined-history entropy gain. It keeps the common mask-information contribution and evaluates the count kernel on a specified coarse pair. It gives the marginal proof less information than the full paper uses.

Use nested zero/live forecasts with successively revealed live rates \(a'\le c\le q\), each at least \(m\). At rate \(x\) the law places mass \(m/x\) on \(x\) and the rest on zero. If live at \(x\), remain live at \(y\ge x\) with probability \(x/y\). Thus the early forecast, copied-cell forecast and late forecast form an explicit martingale. The late variance is \(v^C=mc-m^2\). For the common pair the late omission mean is \(y=mc\) and the expected fine entropy is \(mc\,h(q^2)/q^2\).

For either independent read with live rate \(x\), write \(b=m/x,\ e_x=b h(x),\ u_x=b^2h(x^2)\). The coarse count has two cells,
\[
 (\hat p,\hat t)=(x^2,2x(1-x))\ \text{with mass } b^2,\qquad
 (0,2mx/(m+x))\ \text{otherwise}.
\]
The second cell merges the one-live and no-live pairs. Let \(I_K=I(K_i;K_{<i})\) computed from these two conditional three-outcome laws. The pool column and common column are
\[
\begin{aligned}
 F_j(x)&=E h(\hat p+a_j\hat t)-e_x-A_j[2(h(m)-e_x)-I_K],\\
 W&=r[mc\,h(q^2)/q^2-e_q]+h(\theta m+ry)-\theta h(m)-rh(y).
\end{aligned}
\]
Set \(U=\theta(u_{a'}-e_{a'})+r(u_q-e_q)\) and \(F_j=\theta F_j(a')+r F_j(q)\). The whole record scores \(BU+LW+\sum w_jF_j\). For \(a'=c=q=m=s\) this is \(C_0\).

**Certificate.** Substituting \(T=B-\nu\) gives columns \(F_j+(\gamma-2sa_j)W\) and a coefficient \(U+\gamma W\) on \(B\). On each frequency/cut rectangle the verifier constructs a convex mixture of adversarial rows whose interval upper endpoints are strictly negative in *every* column, also in the coefficient of \(B\). It even permits choices with \(T<0\) in this exclusion. For \(j>20\) the binary entropy continuity bound \(|h(x+\delta)-h(x)|\le h(|\delta|)\) controls the entire tail. The verifier checks rounded integer dual weights using outward decimal intervals. It uses \(m\) fixed at the largest \(s\) of each rectangle and checks the deletion features. Together with the bare intercept exclusion this rules out the receiver-free game for every \(p\ge.38913\), \(p<1/2\). [Certificate](game_certificate.py) · Certified frequency intervals and margins

On the reproducible 1,330-record grid at the crossing, the active laws have \(m=.61089196495,\ a'=c=m,\ v^C=0\) and late live rates \(q=.68446366804,.85000000000\). Their dual weights are .70252294 and .29747706. The fitted prover uses pure \(j=4,\ T=4.54758,\ \theta=.54111625\). The grid gives .38910803505. Adding adversarial rows can lower this crossing. Optimizing \(\theta\) numerically and fitting that grid does not establish equality in the continuum game. [Finite game](marginal_game.py) · Active rows

**Direct test of the paper's \(\phi_\lambda,L_t\) expression.** I also minimized the count kernel over its fine-edge interval at each product and maximized the resulting conjugate over the numerical slope range \([-2,3]\). For the common bound I maximized over \(z=t_+^2\in[0,\max(h(x)-kx)]\), with both branches of \(L_t\). For this *isolated* marginal lower bound \(d_h=0,\ t_-=t_+\) is optimal over \(d_h\ge0\), since the minimum defining the two-branch bound is at most its plus branch and equality can be obtained at zero hinge. With the early row credited zero, the most favorable permissible debit has \(\epsilon=0,\ d\uparrow C_0/r\) when \(C_0>0\). The table uses the resulting optimistic net \(C_0+r\,\mathrm{late}\). Reintroducing a separately proved early payment changes this optimization.

| \(p,T,w\) | Late law | Optimized \(\lambda,t_+\) | Net |
|---|---|---|---:|
| .3888, 9.55, paper weights | \(\{0,.685\}\) | .63904, .60182 | +.00069705 |
| same | \(\{0,.850\}\) | .79048, .34236 | +.00922000 |
| .395, 1.1, pure 2 | \(\{0,.685\}\) | .88905, .58151 | −.00794771 |
| same | \(\{0,.850\}\) | 1.09881, .31326 | −.04105024 |
| same | three atoms | .94045, .55298 | −.01359158 |
| same | four atoms | 1.04539, .46615 | −.03036243 |

Slopes outside the proved range of Lemma 8.20 are exploratory values of the formula. Its count-reserve proof must be redone at changed parameters. A failed marginal lower bound can coexist with a positive exact score on the same forecast law. [Dual calculations and atom weights](dual_fit.py) · All results

### Unrelaxed receiving terms on actual nested histories

I instrumented the supplied enumeration to expose \(N_i\) at each public record. It supplies the full receipt before drawing returns and evaluates both mask divergences. At \(p=.395,T=1.1,w_2=1\), target laws with two, three and four distinct forecasts gave smallest \(N_i=.22809368,.16754408,.23394119\) over all public records of those examples. The four-atom rates were \((.06,.41,.83,.92)\) with weights \((.19943275,.23217672,.27864119,.28974934)\) approximately, as given to full displayed precision in the log. A broader seeded search covered 2/3/4/8 rates, retained means ranging above \(s\), and the copied-predecessor record. It also tested a construction allowing different receiving forecasts on atypical output words. These are finite tests. Positive samples cannot certify a minimax lower bound. [Instrumented audit harness](paired.py) · Nested examples · [Exact record search](exact_records.py) · Search with separate output forecasts

**An upper bound using the exact receiving costs.** The following limiting construction gives a necessary test even with all the receiving terms kept. Use a prefix marker that is absent with probability \(b=m/q\). Given its absence the target omission rate is \(q\), and given its presence it is zero. Add \(n\) independent binary prefix coordinates of fixed presence density \(d\in(0,1)\). Consider the public record with all predecessors already exposed as early and the target exposed last. It has positive probability for every finite \(n\) and \(0<\theta<1\). Both possible target reads see the entire prefix.

The base-union marker is absent exactly when both input markers are absent. The optimal base bit cross entropy is \(b^2h(q^2)\). For a \(j\)-return the pooled marker is absent with probability \(\ell_j=b^2+2a_jb(1-b)\). Target omission implies marker absence. Its optimal receiving cross entropy is \(\ell_jh(z_j/\ell_j)\), \(z_j=m^2+2a_jm(1-m)\).

These optimal forecasts can be approached **simultaneously**. Under the original product nuisance law, the nuisance omission densities at input, base union and the \(j\)-pool are \(t=1-d,\ t^2,\ t^2+2a_jt(1-t)\). For each fixed finite list they are distinct. Nuisance coordinates are iid in each output because the nuisance count channels factor independently of the marker and target. Change the input target forecast on disjoint small density intervals around the output values to the required posterior given the output marker. The input probability of these intervals tends to zero. The base experiment changes by \(o(1)\) in total variation, as does each fixed finite resampling experiment: couple the receipt first, then couple its conditional draws, bounding failure by the sum of their conditional total variations. Clip forecasts away from 0 and 1 first, send \(n\) to infinity, then remove the clipping. This also permits rational full-support approximations and an arbitrarily small upward adjustment to \(m\). For a fixed infinite mixture, first truncate its weight tail with clipping held fixed. Conditional bit entropies and clipped cross entropies are uniformly bounded. A limiting \(a=0\) channel agrees with the base output in this construction.

For this last read the pool chain beyond its bit cross entropy contributes \(I(K_i,U_i;U_{<i}\mid K_{<i})-A_j[2I(X_i;X_{<i})-I(K_i;K_{<i})]\). The first term is \(2b(1-b)q h(a_j)\). It comes from a mixed marker pair and a split target count. The expression in square brackets is \(2b(1-b)q\log2\), by conditioning the target count entropy on zero, one or two live markers. They cancel exactly. On the copied record the posterior reference for the last site is the input bit law at the copied prefix times the posterior mask probability given its bit and the public masks. Expanding its stopped and late KL cancels the single-bit mask-information term. The net common contribution is therefore \(r b(q-q^2)\log(q/(1-q))\). The two independent implementations agree on this last-record allocation. [Enumeration and comparison](nested_tests.py) · [Marker calculation](marker.py)

In particular the exact limiting net is
\[
 B[b^2h(q^2)-e]+Lr\,m(1-q)\log\frac q{1-q}
       +\sum_jw_j[\ell_jh(z_j/\ell_j)-e],\qquad e=b h(q).
\]
At \(\theta=1\) the common contribution vanishes. At \(\theta=0\) the actual common channel is the independent union. For the marker rates in the upper certificate its common score is bounded above by the displayed copied-record allowance. This covers the degenerate cuts too.

Requiring both this net and \(C_0\) to be nonnegative excludes **\([.41060,.413052]\)** for every cut and every arity mixture. Here \(m=s\), and each tested target passes the strict entropy/feature stop. The interval proof includes \(a\in[0,2^{-21}]\) as one column and keeps the constraint \(T\ge0\). With the 1A result this gives the upper bound .41060 for the sitewise game. A floating search of a finer marker grid crosses at .41055625. Unlike the .38913 certificate, this obstruction includes the actual pooled receiving cost. [Numerical row search](marker_bound.py) · [Directed certificate](marker_cert.py) · Coverage

The public record can be extremely rare. A proof charging different records against each other could survive a negative value there. Also, an isolated marker can itself have low entropy conditional on the target, or be dominated in the unsmoothed construction. An upper bound against all locally specified retained-target laws does not exclude proofs using simultaneous constraints on the other surviving sites. A separate sparse single-label prefix construction and its optimized cross entropies are included as a sensitivity test. [Sparse construction](sparse.py) · Results

## 1C. Exterior and deletion

Let \(C_G\) be the expected log size of the fibre at the base-union high word. Uniformity and the two chain rules give the following exact simplification:
\[
 \lambda+\Xi_E+I_0=\log N-\mathrm{CE}(G,P_{X_V})-L_E=C_G-L_E .
\]
In the question's \(X_E^*\), use \(A_E=2sH_E-L_E\), \(Q_E=D_E-A_E\), and \(\sigma-\nu-1+2a=0\). All coefficients of \(L_E\) cancel. The result is
\[
 \boxed{X_E^*= B(C_G-H_E)+L(C_W-H_E)+\sum_jw_j(C_j-H_E+K_j).}
\]
This weighted fibre inequality is necessary and sufficient for the exact exterior sign. A lower bound on the coefficient of \(\lambda\) after a particular method of pricing \(K_j\) is only a requirement of that pricing method. For example, when \(E\) is empty the receipt reserve is zero and its proposed price costs nothing. A marginal ratio \(u/e\) alone cannot decide the boxed inequality. The two independently implemented exterior expressions agree to \(7.83\,10^{-15}\) on all 363 original family/retained-set tests. [Cross-check](crosscheck.py) · Result

**B.2 payment.** The original arity cost is \(2.47\lambda\). With the additional mark price cap \(6.121807717454\), the coefficient left before the next transfer is \(B-2.47-.97(6.121807717454)=.84950838\ldots\). The \(0.84950838\) transfer uses nearly all of it. Reusing only the first charge at new weights is already optimistic. The higher-arm mark prices and common exterior gates would need independent bounds. Audit of the exterior menu

| Pure return arity | B.2 charge | Homogeneous crossing with this charge alone |
|---:|---:|---:|
| 2 | 1.5 | .39739319 |
| 3 | 2.5 | .39213417 |
| 4 | 3.375 | .38948330 |
| 5 | 4.25 | .38827014 |
| 6 | 5.15625 | .38773362 |
| 8 | 7.0546875 | .38739644 |

**Sharp deletion test.** Put \(A_0(x)=h(x)/x\). At fixed \(m,e>0\), let \(mA_0(q)=e\). Lemma 3.4 gives \(u\ge m^2 A_0(q^2)\). Equality holds for \((1-m/q)\delta_0+(m/q)\delta_q\), by direct multiplication. Accordingly the exact minimum ratio is
\[
 \frac{u}{e}=m\,\frac{h(q^2)}{q h(q)}.
\]
In the tested deletion range \(q>.8\). The ratio factor increases in \(q\) there by Lemma 3.4, step 3. Since \(A_0\) decreases, the least ratio over \(m\ge s,\ 0<e\le e_*\) is attained at \(m=s,e=e_*\) in the threshold region. At equality one can solve the two scalar equations
\[
 e_*=\frac{h(q)^2}{h(q^2)},\qquad s=\frac{q h(q)}{h(q^2)}.
\]

| \(p\) | \(q\) at .295 | min \(u/e\) at .295 | \(q\) at .350 | min \(u/e\) at .350 |
|---:|---:|---:|---:|---:|
| .38880 | .85556006 | 1.00560270 | .82087259 | 1.00016934 |
| .39100 | .85490018 | 1.00186346 | .82006174 | .99646161 |
| .39200 | .85459848 | 1.00016401 | .81969106 | .99477651 |
| .39500 | .85368671 | .99506645 | .81857099 | .98972208 |
| .40000 | .85214454 | .98657317 | .81667708 | .98130097 |

The .350 equality law has \(q=.82083570291\) and live mass .74448458895. Its feature \(\psi=[h(.91q)/.91-h(q)]/q+\log(.91)\) is about .0902, below .158. Thus it defeats the *feature-blind lemma* beyond its root but is ineligible for deletion by the second-tier feature rule at that entropy. Sharpening that part of the argument could matter at .391 and .392. The .295 equality has \(q=.85456929985\), live mass .71135657303. Its tier imposes no feature requirement.

At **\(p=.395\)**, take the rational \(m=.605,\ q=.854\) and live probability \(605/854\). Then \(e=.29450002458\), \(u=.29306349727\), \(u/e=.99512214875\). This is strictly inside the first deletion tier. It also works as a mean-\(\ge s\) witness at .400. Establishing nonemptiness there requires a changed cutoff, an argument across sites, or a stronger constraint on deletion histories. These witnesses do not prove \(V\) is empty in an actual family. [Directed roots and rational witness](deletion.py) · Enclosures

At \(e=0\), \(Q\in\{0,1\}\) almost surely, \(u=0\), and \(u/e\) is undefined. Along the sharp zero/live boundary \(e\downarrow0\), \(q\uparrow1\) and \(u/e\to2m\). For the alternative law with masses \(1-m-\delta/2,\delta,m-\delta/2\) at \(0,1/2,1\), \(e=\delta\log2\) and \(u=2(m-\delta/2)\delta\log2+\delta^2 h(1/4)\). It has the same limiting ratio. If *every* exterior coordinate is determined by \(V\), the supporting graph is \(E=f(V)\), and union closure forces \(f(x\vee y)=f(x)\vee f(y)\). Hence \(Z_E=f(G)\), the fibres have size one, and \(\lambda=0\). An adversary giving such a layer positive extra receipt information is infeasible. This reasoning does not allow a nearly deterministic site to spend the same reserve twice.

## 2. Signed identities for extensions

The following common normalization exposes the orientation and receipt terms. It also explains why specifying a new sampling experiment alone does not determine a unique *local* ceiling.

Take \(b\) independent base members, counts \(K_i\in\{0,\ldots,b\}\), base union \(G\) on \(V\), receipt \((K,Z_E)\), a supported trace word \(W\), and supported returned words \(U\). Fix an order for the pool chain. For any word \(Y\), uniformity gives
\[
 (C_Y-H_E)+[\mathrm{CE}(Y,P_{X_V})-H(X_V)]=0 .
\]
For each returned word introduce an orientation price \(\eta\) and put
\[
 K_U=\eta[b\,\mathrm{TC}(X_V)-\mathrm{TC}(K)]-\mathrm{TC}(U\mid K)
       -\sum_i I(U_i;K_{>i}\mid K_{\le i}).
\]
The last sum vanishes for the original return channel. With \(Q_i\) the input forecast at the word's own prefix, define
\[
\begin{aligned}
 P_i&=E\,d_B\!\left(P(U_i=0\mid K_{<i},U_{<i})\ \|\ Q_i(U_{<i})\right)
       +I(K_i;U_{<i}\mid K_{<i},U_i),\\
 S_{U,i}&=H(U_i\mid K_{<i})+P_i-e_i
    -\eta[b I(X_i;X_{<i})-I(K_i;K_{<i})].
\end{aligned}
\]
Then \(0=C_U-H_E+K_U+\sum_i S_{U,i}\). To see the extra future-count term, expand \(H(K,U)\) interleaved or with all counts first. In the latter chain replace \(H(U_i\mid K)\) by \(H(U_i\mid K_{\le i})-I(U_i;K_{>i}\mid K_{\le i})\). This gives exactly the displayed sign.

The base site term is \(S_{G,i}=H(G_i\mid K_{<i})+R_i-e_i\), where \(R_i\) is its divergence against the input forecast at the union prefix. For the common channel with public cut information \(M\), use
\[
 S_W=D(W\|P_{X_V})+I(W;M)+
      E_M\sum_i[H(W_i\mid W_{<i},M)-H(X_i\mid X_{<i})]
\]
in an order fixed by \(M\). Conditional on a copy mask the input entropy in that order sums to \(H(X_V)\). The common sum can be split into its single-site mask informations and the remaining whole-mask term. For any nonnegative \(B,L,w\) with \(\sum w=1\) the exact signed identity is
\[
\begin{aligned}
0={}&X_{\rm ext}+B\sum_iS_{G,i}+LS_W+\sum_U w_U\sum_i S_{U,i},\\
X_{\rm ext}={}&B(C_G-H_E)+L(C_W-H_E)+\sum_Uw_U(C_U-H_E+K_U).
\end{aligned}
\]
This is an identity for arbitrary valid cuts and supported outputs. The choice \(\eta=A_j,b=2\) recovers the original orientation split. Regrouping its site terms around the homogeneous values gives the prior \(C_0\). For \(b=3\) a change in \(\eta\) moves signed information between the local and exterior sides. A claimed numerical ceiling must specify it, together with \(B,L\) and how the exterior is paid.

**Independent algebra tests.** All 121 nonempty union-closed families in the 3-bit cube were used, each with 1, 2 and 3 retained sites. Each extension used the actual full receipt, enumerated all masks, and counted fibres in the original family. For independent checks of the split, the base price was 2.37, the common price 1.14 and \(\eta=h(2^{-j})/\log 2\). These algebra checks do not assume that the family satisfies a frequency contradiction. Negative values of \(X_{\rm ext}\) do occur in the unrestricted examples. The original audit harness also passed its 363 uniform and 40 nonuniform tests. [Generalized checker](finite.py) · Extension residuals and exterior minima · Original-harness residuals

| Extension | Runs | Max absolute residual |
|---|---:|---:|
| \(j=4,20\) | 363 each | \(2.32\,10^{-15}\) |
| common \(k=3,4\) | 363 each | \(2.12\,10^{-15}\) |
| nested common \(1,2,4\) active arms | 363 | \(2.12\,10^{-15}\) |
| base \(b=3\), \(j=2,3\) | 363 each | \(6.17\,10^{-15}\) |
| hybrid copying a first-arm cut inside the receipt | 363 | \(1.99\,10^{-15}\) |
| returning both arms | 363 | \(2.05\,10^{-15}\) |

**2A.** For any integer \(j\), exchangeability yields \(P(U_i=0\mid R)=2^{-j}\) on a split. The signed identity and its mixtures follow by linearity. A four-return pool is locally attractive in the receiver-free marginal grid near .38911. Its B.2 charge already costs 3.375 units of \(B\), before further exterior costs. At \(p=.395\) its best arity-paid homogeneous margin is about \(-.02857\). The two-return marginal still has a positive intercept there.

**2B.** With \(k\) conditionally iid arms, a late copied-cell omission mean is \(E[(m^C)^k]\). For \(k>2\) variance alone does not determine it. The homogeneous common gain is \(h(\theta s+(1-\theta)s^k)-h(s)\). Its optimum remains \(\log2-h(s)\) when the cut can put the mixture at \(1/2\). The common proof uses the full \(k\)-fold conditional product entropy. In the nested live-rate game the late terms become \(y=mc^{k-1}\) and \(u^C=mc^{k-1}h(q^k)/q^k\). Copying more arms offers no increase in the optimized homogeneous ceiling and does change the local score.

For two distinct cuts I chose the following branching experiment. Copy the first prefix once. Draw two independent branches through the second prefix. Within each branch draw two independent tails. Union all four leaves. On the first, middle and last intervals the word uses respectively one, two and four effective arms. The homogeneous omission mean is \(t_1s+(t_2-t_1)s^2+(1-t_2)s^4\). In a nested record with successive live rates \(a'\le c_1\le z\le c_2\le q\), the middle and late omission means are \(mc_1\) and \(mc_1c_2^2\). The corresponding fine entropies are those means times \(h(z^2)/z^2\) and \(h(q^4)/q^4\). The finite-game optimization included the boundary cuts as required for a supremum. Covering a continuum of records and proving a new \(C_W\) exterior gate are outstanding.

**2C.** With \(b\) base arms, on count \(d\) the omission channel is \((1-d/b)^j\). Its homogeneous marginal is
\[
 z_{bj}(m)=\sum_{d=0}^b {b\choose d}(1-m)^d m^{b-d}(1-d/b)^j .
\]
For a zero/live law, all \(b\) forecasts live with probability \((m/q)^b\). On this event the count is binomial with presence parameter \(1-q\). The other count law follows by subtracting that component from the unconditional binomial law. This supplies the \(b\)-ary entropy and the orientation correction \(b I_X-I_K\).

For comparison I held the two-arm prices \(\gamma,\nu_j,\eta=A_j\) fixed when changing \(b\). This is a choice of experiment for the numerical comparison; the derivation above verifies its identity. At \(p=.400\) the independent gains for \(b=2,3\) are \(-.01959347,-.15121320\). The \(j=2\) return gains are \(+.01933530,+.01291813\), and \(j=3\) gives \(+.00728033,-.02272394\). Even before optimizing the local terms, a unit of three-arm base price is expensive. No B.2 payment has been derived for its two distinct nontrivial split channels.

| \(b,k\) | Finite-game crossing | Best grid margin at .391 | At .395 | At .400 |
|---|---:|---:|---:|---:|
| 2,2 | .38910812 | −.00221504 | −.00637231 | −.01149952 |
| 2,3 | .39055070 | −.00068184 | −.00498271 | −.01028183 |
| 2,4 | .39075806 | −.00051880 | −.00483525 | −.01015012 |
| 3,2 | .34708145 | −.06561440 | −.07141201 | −.07858704 |
| 3,3 | .35005491 | −.06349131 | −.06953421 | −.07700551 |
| 3,4 | .35118021 | −.06331546 | −.06936291 | −.07684089 |

These rows use \(2\le j\le8\), a specified finite adversarial rate grid, \(B\ge0\), and numerical cut optimization. In the mixed-base test each base has its own nonnegative \(B_b,T_b\), the return mass sums to one, and the common price \(\gamma\sum T_b\) may be split freely between two and three common arms. The same cut is used. Its crossing is .39057445. A pure four-arm common trace and the numerical two-cut supremum both give about .39075806 on their corresponding grids. The interval certificate for the original two-arm marginal game does not apply to these extension numbers. [Pure-channel comparison](extensions.py) · Numerical results · [Mixed and nested optimization](mixed.py) · Results

**2D.** Given \(R\), sample a cut word from the conditional first-arm law, then take \(j\) conditionally independent first arms sharing that word. These are actual members of the family. Their projected union is supported. In general its one-site omission law given \(K\) depends on other count coordinates. The largest measured \(\sum I(U_i;K_{>i}\mid K_{\le i})\) was **.00607720 nats** on the 3-bit enumeration. Omitting this term would give an incorrect signed split. In a homogeneous product model with two base arms, \(p=.4,j=2\), copying a proportion \(1/6\) makes the hybrid omission mean \(1/2\), for a pool entropy gain .02013551. In fact the homogeneous supremum of this hybrid is exactly **1/2** in the domain under study. For pure arity \(j\) choose \(s_j=1/[2(1-a_j)]\), so \(T=B=0\), and choose the cut that makes the hybrid mean \(1/2\). For every \(j\ge3\) this gives a positive margin \(\log 2-h(s_j)\) and \(s_j\downarrow1/2\). Even \(j=3\) gives \(p=3/7\). These witnesses have zero receipt budget and do not pay the new exterior cost. Hybrid witnesses

Returning both arms of one pair gives exactly \(G\) on \(V\), even if further arms from that receipt are added. With the inherited prices, its homogeneous intercept is \((1+\nu)d_0+T(d_0+\gamma D_\theta)\). Its supremum is **.38731463979**, the root of \(d_0+\gamma(\log2-h(s))=0\). Above the root both summands are nonpositive, since \(1+\nu=2sa/\gamma\ge0\). Below it, sufficiently large \(T\) gives positive intercept. Monotonicity in \(s\) near and below the crossing follows from \(s^2<1/2\le s\) and the derivative of binary entropy. Choosing the first or second arm of a fresh pair with an independent biased coin preserves its conditional distribution by exchangeability. A sitewise biased choice that splices different members can leave the support. For example the family \(\{\{1,2\},\{3,4\},\{1,2,3,4\}\}\) permits both smaller members but does not permit their splice \(\{1,3\}\). A rule depending on an observed whole arm can change its law and must pay the resulting entropy terms. No optimization over all imaginable coupled rules is defined by these examples.

## 3. Which parts of the adversary are realizable?

The old .385111787481 archive has 18,550 high phases, including 550 three-atom phases. The early high fit is near .61489 and the last is near .69251. Its middle law has live rate .80298147 and entropy .38. Its low law has entropy about \(6.93\,10^{-15}\). The new marginal obstruction places one phase near the end of the old high range and another close to the *retained entropy floor*, with \(q\) around .85. Archived data already give two choices of which prefix is live with the same middle marginal but independent receiving prices .03981663 and .62258596. A marginal optimizer cannot set that price by itself. Archive model · Prior audit's decoded data

**Exact finite obstruction to the ideal coarse pair.** For a finite binary prefix \(x\) of positive mass with \(Q(x)=0\), the count prefix \(2x\) forces both histories to equal \(x\). Its actual coarse pair is \((0,0)\). A rule placing *every* zero-product history in a cell with \(\hat t=2mq/(m+q)>0\) is incompatible with that observation. This follows from coordinatewise addition even without union closure. The mass of individual diagonal histories can tend to zero.

**Asymptotic construction for the count marginal.** Use \(k\) parity blocks of length \(d\). Draw a syndrome \(S\in\mathbb F_2^k\) with mass \(b=m/q\) at zero and mass \((1-b)/(2^k-1)\) at each nonzero word. Draw each binary block uniformly with its prescribed parity. Make the next omission forecast \(q\) for syndrome zero and zero otherwise. Coordinates may be encoded as a bit and its complement so the union prefix can recover the componentwise counts. The count prefix always reveals the syndrome xor \(D=S_1\oplus S_2\). When every block has a split, the ordered orientations of its splits allow either first parity equally often under the uniform reference. Conditional on actual counts, the first syndrome then has probabilities proportional to \(\pi_z\pi_{z\oplus D}\). For fixed \(k\) the probability of an unsplit block vanishes as \(d\) increases, including when its two prescribed parities agree. A random partial copy also leaves the parities hidden with probability tending to one for every fixed interior cut: in each block it suffices that the two encodings of at least one bit were both missed.

Write \(M=2^k,\ P_0=b^2+(1-b)^2/(M-1)\). On xor zero the conditional probability of both live is \(b^2/P_0\), giving the pair \((q^2,2q(1-q))b^2/P_0\). On nonzero xor the pair is \((0,2qb(1-b)/(1-P_0))\). Taking \(d\) large first and then \(k\) large recovers exactly the two ideal coarse pairs, \(v^C\to0\) for a hidden copied label, and \(g=E h(\hat p)-E h(QQ')\to0\). At \(m=.609,q=.85,k=32\), the limiting-in-\(d\) count gap is \(2.40\,10^{-11}\) nats. [Posterior calculations](syndrome.py) · Convergence

**What union closure alone can impose on one projection.** Every positive rational mass vector on a finite union-closed high support can be obtained as the projection of a uniform union-closed family. Scale to positive integer multiplicities \(n_w\). At every word \(w\) put one exterior word with all tags present. Add \(n_w-1\) exterior words each missing a distinct, globally private tag. Two different missing tags union to the all-present tag word, and the high union is supported. Equal missing tags can only come from the same member. This proves closure and the claimed projection law. For a two-arm base, any split high count forces distinct members and hence the all-present exterior receipt. At entirely even counts the high first arm is already determined. Thus the extra exterior receipt preserves the conditional first-arm *high* law in this lift. For prefix supports initially failing closure, add the missing high words with arbitrarily small rational mass first.

This construction separates three questions. An isolated marginal can occur in a uniform union-closed projection. The count marginal can approach the adverse split. Neither construction establishes a simultaneous family-wide frequency bound, the required survivor selection, small **pooled** receivers, and a feasible exterior. The parity-marker coordinates have frequency \(1/2\), and the private tags in the lift have frequencies near one. These are explicit violations of the frequency hypothesis in those realizations. There is no basis to infer that *every* realization of the limiting marginal violates union closure. I have no exact worst law for the full problem or for the best extension.

## 4. Strategic verdict

* **0.391** requires more than reoptimizing the paper's constants or the receiver-free two-arm marginal inequality. It also requires a sharper nonemptiness argument than the .350 feature-blind comparison. The .295 deletion test still has positive margin.
* **0.395** requires handling a first-tier site with \(u<e\), as well as a new local payment. A two-return intercept can afford the first B.2 charge here. This is insufficient to establish the full exterior.
* **0.400** additionally requires replacing or offsetting the B.2 arity payment within the original normalization. Even its most favorable homogeneous margin is negative with that payment. Three or four common arms improve the tested local margins but do not increase the optimized homogeneous entropy budget.
* **True minimax** remains open in this probe. The pointwise exact-site upper bound .41060 still leaves .400 inside the possible interval. No result here makes .400 feasible, and the .38913 exclusion applies only after dropping receiving information. For progress beyond the numerical grid, the missing mathematical comparison is a joint tradeoff between the distinguishability of the live count cell at the pooled prefix, its receiving cost, and the exterior fibre/receipt payment. The first-tier rational deletion witness supplies a separate test any proposed .395 proof must pass.

## Reproduction and verification

The scripts use Python 3, NumPy and SciPy. Interval certificates use the standard library Decimal logarithm and outward rounding. The LP solver proposes parameters or dual weights. Its floating success status plays no role in acceptance by the interval verifiers. The finite-distribution residuals are double-precision checks. The finite minimax tables use seeded searches or numerical cut optimization; only the explicitly identified interval exclusions are certified.

Run from this directory. The scripts read their project-local modules and do not write to the reference audit.

~~~sh
# Run from the directory containing this note.
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
probe_python=python3
set -e
for probe in intercept certify deletion marginal_game game_certificate dual_fit \
             paired finite crosscheck nested_tests exact_records marker marker_bound \
             marker_cert sparse syndrome extensions mixed hybrid
do
  "$probe_python" -B "$probe.py" > "$probe.log"
done
"$probe_python" -B exact_records.py --nuisance > receiver_search.log
~~~

The core inputs were the supplied audit report, its identity checker and local evaluators, and the extracted primary text, especially §§3–8 and Appendix B. I used the original proof's prices only where stated. The source-download endpoint did not return the ancillary archive during this probe. The outstanding exterior and early proof-record checks from the earlier audit remain outstanding. [Primary record](https://hexagonmath.org/2612.01098v1) · [Local primary text](https://hexagonmath.org/2612.01098v1)

[Selected verification output](checked-output.txt)
