# Phase 16A · An all-law candidate at 0.38890

**Proof candidate at p = 0.38890.** The claim submitted for audit is that in every finite union-closed family of at least two distinct sets, some element occurs in **strictly more** than .38890 of the sets. The argument combines entropy inequalities with computer-checked estimates. It needs independent review. I make no priority or external verification claim.

Yang and Zhang report a strict bound of 0.38880. Later public drafts report strictly higher constants, including Correia’s 0.40111 and Long’s 0.4016611. The 0.38890 figure is a separate certificate for the deletion method. [Yang–Zhang](https://hexagonmath.org/2612.01098v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long, dated draft](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

The first cut suffices. The second deletion pass is essential to **this certificate**. With only the .295 pass the old partial disclosure still defeats these prices in the comparison used below. I also change the local verification method and the exterior KL menu. Simply substituting new constants into the published numerical appendices would not prove the result.

| choice | exact value |
|---|---|
| cap \(p\), omission floor \(s\), \(\gamma=2s-1\) | .38890, .61110, .22220 |
| \((w_2,w_3,w_4), T\) | \((0,1,0),8.59\) |
| \(\theta,r=1-\theta\) | .523, .477 |
| \(a,A\) | \(1/8,h(1/8)/\ln2\) |
| \(\sigma,B,L\) | \(a(1-\gamma)/\gamma,\ T-1+2sa/\gamma,\ \gamma T\) |
| \(B,L\) numerically | \(8.27755625562556\ldots,1.908698\) |
| entropy passes, second feature, low tier | .295, .330, .103, .09 |
| rank coefficient, hinge | \(\rho=.016,\ \Phi(x)=.5(.09-x)_+\) |
| integrated high lower bound per survivor | \(>.0000254\) nats |
| two cuts with equal mass | .523 and .523001, lower bound \(>.0000144\) |

The exterior covers the entire .295 pass at these exact prices and also the newly selected laws above .295. Thus the result uses the pure-three ray of the proposed price range, with its certificate rebuilt. The key local change is a **finite set of pairwise inequalities** on a mean-preserving grid. These bound the independent-product term by three variances plus a linear functional. Every distribution of the three means is covered by dual inequalities. There is no need to classify a near-extremal law as having one positive rate.

## 1. Experiments, deletion, and the identity

Write \(X,Y\) for independent uniform members of a finite family of size \(N\ge2\). Identify sets with their presence bits. Assume for contradiction that every presence probability is at most \(p\). All information units are nats, \(h\) denotes binary entropy with the continuous endpoint convention, and \(d\) denotes binary relative entropy. In any native read let \(x\) be the conditional probability of **omission** given the specified prefix, \(\mu\) its law, \(m=Ex\ge s,\ e=Eh(x)\). Define
\[
 \chi(x)=h(.91x)/.91-h(x)+x\ln(.91),\qquad \psi=E\chi(x)/m.
\]
The feature is convex and \(h+\chi\) is concave since \(\chi''/(-h'')=.09x/(1-.91x)\le1\). Less conditioning increases \(e\) and decreases \(\psi\) weakly.

1. Keep one representative per maximal incidence class and first remove all others, keeping a dominator present for each removal. Here incidence is the set of family members containing the coordinate, ordered by inclusion. The conditional entropy given the dominator alone is at most \(p\ln2<.295\).
2. Repeatedly remove any coordinate with \(e\le.295\) given all other current coordinates. Then repeatedly remove any with \(e\le.330\) and \(\psi>.103\) under the same conditioning rule.
3. Call the remainder \(V\), the removed set \(E\). Read \(E\) after \(V\) in reverse deletion order. Each exterior prefix is exactly the set used for that deletion. Every survivor at **every** predecessor subset satisfies
\[
 e>.295,\qquad e>.330\quad\text{or}\quad \psi\le.103. \tag{1}
\]
This follows by exhaustion and monotonicity. In particular \(h(m)>.295\) gives \(m<.91324\).

**Nonemptiness.** For independent copies \(x,y\) put \(u=Eh(xy)\). If \(e>0\) fit \(a_0(q)=e/m\), \(a_0(x)=h(x)/x\), so \(q\ge m\). Under the size-biased law \(x\,d\mu/m\), \(a_0\) has mean \(e/m\). For \(0<y\le1\), \(a_0(y a_0^{-1}(\cdot))\) is convex. Its derivative at \(a_0(x)\) is \(\ln(1-xy)/(y\ln(1-x))\), the mean of \(y^{k-1}\) with weights proportional to \(x^k/k,\ k\ge1\). That mean decreases with \(x\) by the covariance sign, and \(a_0'(x)=\ln(1-x)/x^2<0\). Two applications of Jensen give \(u\ge m^2a_0(q^2)\).

For clarity, \(R(x)=a_0(x^2)/a_0(x)\) increases on \([.8,1)\). Put \(v=1-x,\ J=-\ln v,\ J_2=J-\ln(1+x),\ K=\ln(1+x)-vJ\). Differentiation gives the sign of \(2(-\ln x)K-v^2 JJ_2/x\). Here \(K\) increases, \(2xK\ge(8/5)(\ln(9/5)-\ln(5)/5)>.42\), and with \(c=\ln(9/5)\),
\(vJJ_2\le e^{-J}(J-c/2)^2\le4\exp(-2)/\sqrt{9/5}<9/22\).
Use \(-\ln x\ge v\). The scalar and exterior verifiers check these constants, \(s a_0(.83)>.330\) and \(sR(.83)>1.00127\) (the assertion requires \(>1\)). Thus \(u>e\) throughout the positive-entropy deletion range. At \(e=0\) both vanish. If \(V\) were empty, the entropy chain for \(Z=X\vee Y\), supplying both native prefixes, would give \(H(Z)\ge\sum u>\sum e=\ln N\), impossible by closure. At least one entropy is positive since \(N\ge2\).

**Conserved quantities.** Write \(P=\mathcal L(X_V)\), \(H_E=H(X_E\mid X_V)\), \(K=X_V+Y_V\) coordinatewise, \(G=Z_V\). Given a receipt \((K,Z_E)\) sampled from the original pair, draw three independent ordered full pairs from its conditional law. Let \(U\) be the visible union of their first arms. Independently for the common experiment, copy each visible coordinate with probability \(\theta\) via a mask \(M\), draw its trace from \(P\) and take the visible union \(W\) of two independent native completions of that trace. Full continuations are always allowed. All output words lie in the indicated projections by closure.

For a visible word law \(Q\) put \(C_Q=E_Q\ln(NP(\text{word}))\). This is the expected log size of its native exterior fibre. Write \({\rm TC}\) for the sum of coordinate entropies minus joint entropy, conditioned throughout when indicated. Define
\[
 K^*= A[2{\rm TC}(X_V)-{\rm TC}(K)]-{\rm TC}(U\mid K).
\]
The high score and exterior are
\[
\begin{aligned}
 S={}& B({\rm CE}(G,P)-H(P))+L({\rm CE}(W,P)-H(P))
       +{\rm CE}(U,P)-H(P)-K^*,\\
 X_E^*={}&B(C_G-H_E)+L(C_W-H_E)+C_U-H_E+K^* .
\end{aligned}
\]
Since \({\rm CE}(Q,P)=\ln N-C_Q\), \(H_E=\ln N-H(P)\), we have \(S+X_E^*=0\). We prove \(S>0,\ X_E^*\ge0\) under the cap assumption.

## 2. Visible reads and summable rank information

### 2.1 Independent and returned words

Fix a predecessor set \(S_0\) for a focal coordinate \(i\). Use independent native forecasts \(x,y\), \(p'=xy,\ b=x+y-2xy\). Hats mean conditioning these quantities on \(D=K_{S_0}\) and taking expectations. Write \(f\) for the native omission forecast on a given visible prefix. Put
\[
 O=2m(1-m)\ln2-2e+H(K_i\mid D)
   =2(h(m)-e)-I(K_i;D)\in[0,2\ln2],
\]
by data processing from the ordered pair. The high contribution exclusive of the common experiment is bounded below by the integral along the order of
\[
 D_{S_0}=B[Eh(\hat p')-e]+Eh(\hat p'+a\hat b)-e-AO. \tag{2}
\]
This holds for every order. Indeed \(O\) sums to \(2{\rm TC}(X_V)-{\rm TC}(K)\). The omission channel of \(U_i\) given **all** counts has probabilities \(1,a,0\) at counts \(0,1,2\), by the independent arm swaps conditional on the receipt. Write \(Y'=U_i,\ V'=U_{S_0}\). The chain rule on \((K,U)\) in coordinate pairs gives
\[
 {\rm TC}(U\mid K)=\sum_i I(K_i,Y';V'\mid D).
\]
To see this, subtract the chain expansion of \(H(U\mid K)=H(K,U)-H(K)\) from \(\sum H(Y'\mid K_i)\). Splitting the displayed information first at \(Y'\), and expanding cross entropy along the order, gives the exact discarded terms \(B R+P_3\), where
\[
 R=E\,d(\hat p'\Vert f(G_{S_0})),\quad
 P_3=E\,d(\Pr(Y'=0\mid D,V')\Vert f(V'))+I(K_i;V'\mid D,Y').
\]
This allows all count coarsenings induced by the native prefixes.

### 2.2 Public records

Use independent uniform priorities and expose the mask bits in decreasing priority. Order the copied coordinates first in decreasing priority and the late coordinates next in increasing priority. At \(i\) fix the priorities and the **earlier mask bits** in exposure order. Let \(A_0\) be the earlier copies, \(C\) the set of all other copies, \(S_1\) all other copies together with lower-priority late sites. Thus \(S_1=A_0\cup\{\text{lower priorities}\}\) is already fixed and \(A_0\subseteq C\subseteq S_1\). Use \(Q_A,Q_C,Q_S\) for the native forecasts there and \(e_A,e_S\) for their entropy moments. Averages include whichever future masks and trace values are still random. In particular \(y_*=E Q_C^2\) is a **record average**. Let \(u_C\) be the expected \(h(xx')\) for independent draws of \(Q_S\) conditional on the same copied set and trace values.

The mean of (2) in this order is \(\theta D_{A_0}+rD_{S_1}\). For the common word use \({\rm CE}(W,P)\ge H(W)=H(W\mid M)+I(M;W)\). In \(H(W\mid M)-H(P)\) the copied terms cancel. Giving both arm prefixes at late reads gives the lower term \(r(u_C-e_S)\). In the mask chain for \(I(M;W)\) retain only the values on \(A_0\) and the focal bit, as in Track 1 (17). The earlier copied values have their native law independent of the focal mask. Thus the rank contribution dominates
\[
 E\,J_\theta(Q_A,E[Q_C^2\mid X_{A_0}]),\qquad
 J_t(x,y)=h(tx+(1-t)y)-t h(x)-(1-t)h(y). \tag{3}
\]
Summation and public-record averaging are understood. In particular we never condition on all the other mask bits for free.

### 2.3 A uniform fraction of the rank gain

For \(t\in[.523,.523001]\), \(r_t=1-t\), the expression in (3) at \(t\) is at least
\[
 J_t(m,y_*)+t\rho [h(m)-e_A]/L. \tag{4}
\]
Here is the stopped-step argument. The gap above \(J_t(m,y_*)\) is the conditional information of the focal mask with the earlier copied values given the focal output. Write it as a posterior divergence, then condition on those values. If \(\xi\) is the focal output omission probability given those values and \(q=Q_A\), forgetting the output in the late case bounds the divergence from below by that of
\[
 (r_t,tq,t(1-q))\quad\text{from}\quad
 (1-a'\xi-b'(1-\xi),a'\xi,b'(1-\xi)),
\quad
 a'=\frac{tm}{m-d},\quad b'=\frac{t(1-m)}{1-m+d},\quad d=r_t(m-y_*).
\]
These are Bayes' probabilities under the public posterior. By (1), \(m-y_*=E Q_C(1-Q_C)\ge.08676(1-.08676)\). Indeed \(h(x)\) is increasing concave as a function of \(x(1-x)\), with derivative \(2\operatorname{atanh}(u)/u,\ u=|1-2x|\), and \(h(.08676)<.295\). Also \(d\le r_t m(1-m)\).

For completeness put \(a'_*=(1-b')/(a'-b')=a_*,\ b_*=r_t/t\). Then \(a_*>1+b_*\) since \([r_t(1-m)+d](m-d)>d\), minimized after subtraction at maximal \(d\) where the sign is \(m-r_t(1-m^2)>0\). Minimize the divergence over \(\xi\), calling its value \(F(q)\). The stationary equation is \(q=\xi+b_*\xi(1-\xi)/(a_*-\xi)\), strictly increasing from 0 to 1 with derivative at least \(1-b_* /(a_*-1)>0\). It gives both endpoints by continuity. Direct differentiation yields \(F(m)=F'(m)=0\) and
\[
 \frac{q(1-q)F''(q)}t=
 \frac{b_*\xi(1-\xi)}{(a_*-\xi)^2-r_t a_*(a_*-1)} .
\]
The derivative in \(\xi\) has sign \(C_*(1-2\xi)+(2a_*-1)\xi^2\), \(C_*=a_*^2-r_t a_*(a_*-1)>2a_*-1\). The ratio has just one maximum. Hence the endpoint bounds suffice for \(F\ge t\rho\,d_{\rm bin}(q\Vert m)/L\). Otherwise, if the curvature comparison fails at \(m\), it fails all the way to one endpoint, contradicting that endpoint bound. If it holds at \(m\), use convexity of the difference on the central interval and concavity on both tails.

At 0 and 1 use \(d_{\rm bin}(t\Vert b'),d_{\rm bin}(t\Vert a')\ge 2(t-b')^2,2(t-a')^2\) respectively by curvature. With \(d_0=r_t(.08676)(1-.08676)\), `local.stop` checks both ratios
\[
 \frac{2Lt d_0^2}{(1-m+d_0)^2[-\ln(1-m)]},\qquad
 \frac{2Lt d_0^2}{(m-d_0)^2[-\ln m]}
\]
above .01653639 on all 303 thousandth intervals covering \([.611,.914]\). Averaging proves (4). Here \(d_{\rm bin}\) denotes the same binary divergence as \(d(\cdot\Vert\cdot)\), distinct from the shift named \(d\) in this step.

### 2.4 Two local targets

Write \(D_0=B[h(s^2)-h(s)]+h(s^2+2as(1-s))-h(s)\). At the main cut define
\[
\begin{aligned}
 E_*&=D_{A_0}+\rho(h(m)-e_A)+E\Phi(Q_A)-D_0,\\
 Y_*&=D_{S_1}+(L/r)J_\theta(m,y_*)+L(u_C-e_S)
         -(\theta/r)E\Phi(Q_C)+(\theta/r)D_0.
\end{aligned}
\]
Since \(E\Phi(Q_A)\le E\Phi(Q_C)\), \(\theta E_*+rY_*\) lower bounds the paid high read. Sections 3–4 prove \(E_*>-.000276,\ Y_*>.000356\) separately for every allowed record. The weighted sum exceeds .000025464. No receiver lower bound is needed for this step.

## 3. Uniform local estimates

### 3.1 The count envelope at four new slopes

Set \(M_h=B-A,\ \beta=B+1-2A\). Dropping hats temporarily in a function argument, put
\[
 K_0(p,b)=h(p+ab)-A(1-p)h(b/(1-p)),\quad
 \phi_\ell(p)=\min_{2\sqrt p(1-\sqrt p)\le b\le1-p}(K_0(p,b)-\ell b),
 \quad K_\ell(p)=M_h h(p)+\phi_\ell(p).
\]
The value at \(p=1\) is zero. For \(\ell=.57,.605,.68,.78\),
\[
 D_{S_0}\ge E K_\ell(xy)+2m(1-m)(\ell-A\ln2)-\beta e. \tag{5}
\]
Here are details of the required version of the YZ count argument. Expanding the ternary entropy in (2) gives \(E[M_h h(\hat p')+K_0(\hat p',\hat b)]-\beta e-2Am(1-m)\ln2\). The fine lower edge follows from \(x+y\ge2\sqrt{xy}\), but the coarse point can be below that edge.

Put \(v=b/(1-p),\ z=p+ab,\ D_a=A-a\). The second derivative in \(b\) of \(K_0-\ell b\) is at least \(D_a/[(1-p)v(1-v)]\ge4D_a/(1-p)\), using \(z\ge av,\ 1-z\ge(1-p)(1-v)\). At \(p=u^2\) the lower edge derivative of \(K_0\) is
\[
 d_e(u)=D_a\ln\frac{u}{1-u}+A\ln2+
 a\ln\frac{1+(1-2a)u}{2a+(1-2a)u}.
\]
The last term has derivative at least \(-a/u\), so \(A>2a\) implies strict increase. The crossing \(d_e=\ell\) is in \((.55,.7)\). The upper edge has infinite positive derivative. Thus the minimizer is interior until the crossing, then on the lower edge.

The second directional derivative in direction \((1,b')\) is
\[
 -\frac{(1+ab')^2}{z(1-z)}+\frac{A(b'+v)^2}{(1-p)v(1-v)}.
\]
In the interior the minimized second derivative is at most this value for \(b'=-v\). On the edge take \(b'=1/u-2\). Multiplying by \(p(1-p)\) gives positive part \(A(1-u)/(2u)\), smaller than the negative magnitude \(\ge(3/4)^2\,2u/(1+u)\) for \(u\ge.55\). The edge curvature adds \(-(d_e(u)-\ell)/(2u^3)\le0\). Derivatives match at the join. Thus \(\phi_\ell\), and hence \(K_\ell\), are concave on the entire closed interval.

At coarse \(p=E[p'\mid D]\in(0,1)\) the possible downward displacement in \(b\) is at most \(2(\sqrt p-E[\sqrt{p'}\mid D])\). For \(0\le z'\le1\),
\[
 2(\sqrt p+(z'-p)/(2\sqrt p)-\sqrt{z'})
 \le \frac{\sqrt p}{-\ln(1-p)}d(z'\Vert p).
\]
The ratio of second derivatives of \(-2\sqrt z\) and \(-h(z)\) is decreasing, \((1-z)/(2\sqrt z)\). Ratios of their first and then second integrals away from \(p\) are weighted averages, so the largest tangent remainder ratio is attained at 0. On the active edge \(d_e(u)-\ell\le D_a[-\ln(1-u)]\) since \(A\ln2+a\ln4<.57\). The verifier checks \(u[-\ln(1-u)]/[-\ln(1-u^2)]\le1.5\) on \([.55,.9]\), then uses \(\ln10>3\ln2\) beyond. Thus at most \(1.5D_a\) times the conditional divergence is lost by convex support in \(b\). This is paid by the \(M_h\) entropy Jensen gap. At 0 or 1 there is no displacement. Apply concavity of \(\phi_\ell\) and use \(E\hat b=2m(1-m)\) to obtain (5).

### 3.2 Rank tangents and a conditional common-cell inequality

At a chosen \(0<y_0<s\), let \(z_0=\theta s+r y_0,\ k=h'(y_0)-h'(z_0)>0,\ \alpha=\theta(h'(z_0)-h'(s))\), and \(c_J=J_\theta(s,y_0)-\alpha s+r k y_0\). By joint convexity in a fixed-input binary channel (log-sum inequality),
\[
 J_\theta(m,y_*)\ge c_J+\alpha m-r k y_*.
\]
For a calibration \(t>0\) put \(\delta=.5\theta/(rL)\), \(v^2=t^2-.09\delta>0\), \(F(z)=h(z)-kz\). The verifier checks \(F(.37)>t^2\). For \(q=t,v\), let \(z_q\) be the largest \(x\) with \(F(x^2)\ge q^2\). Define
\[
 A_q(x)=
 \begin{cases}2q\sqrt{F(x^2)}&x\le z_q,\\ F(x^2)+q^2&x>z_q,\end{cases}
 \qquad H(x)=\min\{A_t(x),A_v(x)+\delta x\}.
\]
Then
\[
 u_C-k y_*-\delta E(.09-Q_C)_+\ \ge\ -t^2+E H(Q_S). \tag{6}
\]

To prove this on each common cell take independent \(x,y\) drawn from its conditional law, of fixed mean \(Q_C\). First \(EF(xy)\ge E[A_q(x)-q^2]\). Put \(r_q(x)=|\sqrt{F(x^2)}-q|\) up to \(z_q\), zero beyond. Then \(A_q-q^2=F(x^2)-r_q(x)^2\). For both arguments up to \(z_q\), \(F(xy)\ge\sqrt{F(x^2)F(y^2)}\) by log concavity in logarithmic coordinates. Indeed
\(\exp(w)F(\exp(-w))=1-k+w-\sum_{n\ge1}\exp(-nw)/(n(n+1))\)
is concave and its logarithm is concave where positive. This gives
\[
 F(x^2)+F(y^2)-2F(xy)\le(r_q(x)+r_q(y))^2.
\]
For \(x\le y\) past the upper crossing in \(y\), the derivative of the left side is \(2[y^2 F'(y^2)-xyF'(xy)]/y\le0\), since \(zF'(z)\) is nonnegative before the maximum of \(F\) and decreasing thereafter. Compare to \(y=z_q\) or \(y=x\) as appropriate.

On a finite support at fixed mean \(m_c\), the product expectation equals
\[
 (1-k)m_c^2-2m_c E[x\ln x]-\sum_{n\ge2}(E x^n)^2/[n(n-1)] .
\]
Subtracting the linear expectation of \(A_q-q^2\) leaves a concave functional. An extreme law at fixed mass and mean has at most two atoms. For masses \(b,1-b\) the difference is at least \((b r_q(x)-(1-b)r_q(y))^2\) by the last inequality. This suffices even for arbitrary initial laws by the finite rounding below, or by uniform approximation preserving the mean. Use \(q=t\) for \(m_c\ge.09\), \(q=v\) otherwise, subtract the hinge and take the pointwise minimum. This proves (6). On the grid, if \(x>.708\) and \(F(x^2)<q^2\) is proved, the upper branch applies since the maximizer is at most \(1/2\) in the squared argument. Otherwise the square-root branch is a safe lower bound wherever \(F(x^2)\ge0\), checked at each use. At 1 the upper branch applies.

## 4. The replacement for the local fit and box computations

### 4.1 Rounding the whole law

The 831 positive decimal nodes in `grid.json` include .09 and 1. Adjoin 0. Round a rate to adjacent nodes with probabilities preserving its mean. Do this independently in the product estimates, also conditionally inside each common cell. All cell means and \(m\) stay fixed. The right side product in (5) and the common entropy \(u_C\) can only decrease by separate concavity. Apply (6) **after** rounding. The hinge expectation is preserved exactly. Write \(\epsilon=.0000025\). The loss of entropy is at most \(\epsilon\), and the gain of the feature numerator is at most the same by concavity of \(h+\chi\). Interior chord loss on \([l,u]\) is at most \((u-l)^2/(8\min\{l(1-l),u(1-u)\})\). At either endpoint the loss is at most the interval width times \(\ln2\), by revealing an independent flag selecting a variable bit with that probability and a constant bit otherwise. The maximum checked bound is below .000002107.

With \(\nu=x\mu_{\rm round}/m\) on positive nodes define \(U_h=E_\nu h(x)/x,\ R_h=E_\nu 1/x\). The exact mass at zero is \(1-mR_h\). For threshold \(c_e=.330\) or .295 we have
\[
 mR_h\le1,\quad c_e-\epsilon\le mU_h\le e\le mU_h+\epsilon.
\]
On the .295 branch also impose \(E_\nu\chi(x)/x\le.103+\epsilon/s\). This union of two domains includes both boundaries. The reduction preserves arbitrary intermediate and continuous forecasts.

### 4.2 Four independent pair checks

For each \(\ell\) the certificate supplies \(c_\ell<K_\ell(0)\), a vector \(b_{\ell i}\), and three nonnegative coefficients \(w_{\ell j}\) on the same three functions \(f_j\) of the grid node. Check for every positive pair
\[
 \frac{2(K_\ell(x_i x_k)-c_\ell)}{x_i x_k}
 > b_{\ell i}+b_{\ell k}+\sum_{j=1}^3 w_{\ell j}(f_j(x_i)-f_j(x_k))^2 . \tag{7}
\]
The values in the file need no spectral or interpolation hypothesis. Taking iid expectations and keeping \(c_\ell\) also on pairs involving zero gives
\[
 E K_\ell(xy)\ \ge\ c_\ell+m^2 E_\nu
 \left[b_{\ell i}+\sum_j w_{\ell j}(f_j(x_i)-l_j)(f_j(x_i)-u_j)\right] \tag{8}
\]
whenever \(l_j\le E_\nu f_j\le u_j\). The variance is bounded below by the indicated expectation since \((E_\nu f_j-l_j)(E_\nu f_j-u_j)\le0\).

`kernel.py` checks the regularity constants and evaluates lower ordinates at 17,782 product knots per slope. At a trial \(v\in(0,1)\) subtract
\((1-p)[a h'(p+a(1-p)v)-A h'(v)-\ell]^2/(8D_a)\)
from the trial value by strong convexity, even if the trial falls outside the constrained interval. Alternatively use the exact active edge after proving the derivative sign. At \(p=1\) use 0. Up to \(10^{-8}\) use the chord from \(c_\ell\) at 0 for \(\phi_\ell\). Concavity then justifies lower chords for \(K_\ell-c_\ell\) between adjacent knots. The grid product and axis differences are exact finite decimals. The slope is rounded down, and for a negative slope the nonnegative horizontal offset is rounded up. The right side is rounded up.

| \(\ell\) | unordered pairs including diagonal | minimum slack in (7), rounded down |
|---|---:|---:|
| .570 | 345,696 | .000002712 |
| .605 | 345,696 | .000002729 |
| .680 | 345,696 | .000002764 |
| .780 | 345,696 | .000002647 |

### 4.3 Arbitrary means and the dual cover

Here are exact reconstruction instructions for `local.py`. Each leaf mixes the four (8) bounds by nonnegative normalized integer weights. A late leaf also independently mixes (6) and the paired channel tangents by normalized integer weights. Bars below denote the corresponding mixtures. Write \(b_*(x)\) for the mixed bracket in (8), \(D_*=2(\bar\ell-A\ln2)\), \(z=1/m\), and \(H_*\) for the desired early or late floor. Take \(\beta'=\beta+\rho\) early and \(\beta+L\) late. Divide the difference from the floor by \(m^2\). Add
\(v_0 z[(c_e-\epsilon)z-U_h]\le0\) for a nonnegative dual multiplier. In both cases a lower bound is
\[
 C z^2+P_0 z-D_*+E_\nu b_*(x)-(\beta'+v_0)z U_h+
 zE_\nu V_0(x)+{\bf1}_{\rm early}\rho z^2 h(1/z), \tag{9}
\]
where \(C_0=\bar c-H_*-\beta'\epsilon+v_0(c_e-\epsilon)\) and the remaining coefficients are

| read | \(C\) | \(P_0\) | \(V_0(x)\) |
|---|---|---|---|
| early | \(C_0+.045-D_0\) | \(D_*\) | \(-.5\min(1,.09/x)\) |
| late | \(C_0+\theta D_0/r+L\overline{(c_J/r-t^2)}\) | \(D_*+L\bar\alpha/r\) | \(L\bar H(x)/x\) |

Hold the grid law fixed. On the segment from the actual \(z\) to \(1/s\), the derivative of (9) is negative. Bound \(2Cz+P_0\) over \([1,1/s]\). Early, add at most \(-(\beta'+v_0)(.295-\epsilon)+\rho[2\ln2/s-h'(.914)]\). Late, add at most
\[
 \max_i\{V_0(x_i)-(\beta'+v_0-4)h(x_i)/x_i\}-4(.295-\epsilon).
\]
This includes the positive channel term. The only entropy fact required along this segment is \(U_h\ge.295-\epsilon\) at the original law. Feasibility at the endpoint is unnecessary.

At \(z=1/s\), multiply by \(s^2\). Add nonnegative multiples of \(s/x-1\), of \(\chi(x)/x-.103-\epsilon/s\) when required, and of \(l_j-f_j(x), f_j(x)-u_j\). Each has nonpositive expectation for the original rounded law. Check the resulting expression **at every positive node**. In particular the term \(-s^2D_*\) is retained. The first dual vector in the JSON has scale \(10^{-12}\) in order mass, entropy, optional feature, then low/high for each axis. The root is \([-1.3,1.9]\times[-.4,.6]\times[-1.5,.3]\), checked to contain the range of each axis. An integer node selects a midpoint split. Both closed children are always traversed. No feasibility pruning is used.

| file suffix | domain | leaves | node tests | least excess above target | derivative upper |
|---|---|---:|---:|---:|---:|
| 10 | early .330 | 70 | 58,170 | >.000010115 | <−1.931 |
| 11 | early .295 + feature | 73 | 60,663 | >.000010115 | <−2.102 |
| 00 | late .330 | 91 | 75,621 | >.000001342 | <−.911 |
| 01 | late .295 + feature | 79 | 65,649 | >.000001342 | <−1.221 |

Thus both local targets hold. In particular there is no initial band, outer domain, low-fit interval, compact kernel range or tail left to import from the old proof. This is a different global verification of the same entropy reads. The strictly positive average proves \(S>0\) because \(V\ne\varnothing\).

### 4.4 A second cut

For a fixed focal priority use an iid subset process \(S_\alpha\) on the other coordinates, retaining each when its own independent uniform is \(\le\alpha\). With \(v\) the fraction of priorities above the focal one in probability, the three sets at cut \(t\) have the coupled representation \(S_{tv}, S_t, S_{1-(1-t)v}\). The four region probabilities are \(tv,t(1-v),(1-t)(1-v),(1-t)v\). Internal orders can be filled conditionally. This is a coupling of the focal experiments at all cuts. In particular \(t\int f(S_{tv})\,dv+(1-t)\int f(S_{1-(1-t)v})\,dv=\int f(S_\alpha)\,d\alpha\) for a native read. For rank information the intermediate subset remains hidden until its proper exposure.

At a record of a shifted cut keep the underlying conditional laws fixed. The comparison after (4) is
\[
 tD_{A_0}+(1-t)D_{S_1}+L[J_t(m,y_*)+(1-t)(u_C-e_S)]+t\rho(h(m)-e_A).
\]
The estimate at the reference coefficient .523 applies to these laws since it used only nesting, cell means and (1). Increasing the cut by \(10^{-6}\) cannot hurt the last term. Each \(D\) lies in \([-(B+1+2A)\ln2,(B+1)\ln2]\). The rank argument lies in \([s^2,.914]\) where \(|h'|<3\). Thus the loss is at most \(10^{-6}[2(B+1+A)\ln2+L(2\ln2+3)]<.000021988\). Averaging equally with the original cut leaves \(>.0000144\). This establishes a genuine distinct-cut tuple, without claiming that the separation improves the threshold.

## 5. Exterior entropy and the receipt budget

All sums over sites in this section are over the deleted coordinates. The numerical proof uses a slightly wasteful entropy comparison so that the accounting can be proved here directly.

### 5.1 Three entropy chains

Use \(u=Eh(xy),\ D_e=2me-u,\ Q^m=2(m-s)e\) at a native exterior step, with independent forecasts. Define
\[
 \lambda=H(Z_E\mid K)-\sum u,\quad
 \iota=I(X_V,Y_V;Z_E\mid K),\quad I_0=I(K;Z_E\mid G),\quad
 \Xi=D_{\rm KL}(Z\Vert X)-D_{\rm KL}(G\Vert P).
\]
Then \(\Xi\ge0\) by projection, \(C_G=\sum u+\lambda+I_0+\Xi\) by the conditional divergence identity for the uniform fibre, and \(\lambda\ge\iota\) by supplying both native prefixes to the union entropy chain.

At a given step write \(T_i\) for the current union bit, \(B_b\) for the current ordered bit pair in return \(b\), \(C_b\) for its two full preceding histories and \(C^*\) for all three such histories. These histories include the ordered visible words. Every return has the original independent-pair marginal, and every \(B_b\) has the same union bit. Define
\[
 z_i=u-H(T_i\mid C^*),\quad d_i=\tfrac13\sum_b I(B_b;C^*\mid C_b),\quad
 \nu_i=I(B_1;K,Z_E\mid C_1,T_i).
\]
Thus \(0\le z_i\le d_i\) by marginalization. Also \(\sum\nu_i=\lambda-\iota\). Indeed the information of the exterior pair with the receipt given its high pair is \(H(Z_E\mid X_V,Y_V)\). At each step the union bit is determined by each of the receipt and current pair, accounting for \(H(T_i\mid C_1)=u\) before the residual \(\nu_i\).

Let \(H_b\) now denote the visible ordered pair in return \(b\), and \(\Gamma=\sum_b H(H_b\mid K)-H((H_b)_b\mid K)\ge0\). Since the receipt is determined by each return and returns are conditionally iid given it, their full joint entropy is \(6H(X)-2H(K,Z_E)\). Their visible joint entropy is \(6H(P)-2H(K)-\Gamma\). Subtracting gives
\[
 6H_E-2H(Z_E\mid K)+\Gamma
 =\sum_i H((B_b)_b\mid C^*)
 \le 6H_E-3\sum_i d_i-2\sum_i(u-z_i).
\]
The inequality counts the common bit just once and uses subadditivity conditional on it. Consequently
\[
 0\le\sum z_i\le\sum d_i\le3\sum d_i-2\sum z_i\le2\lambda-\Gamma . \tag{10}
\]

### 5.2 Held term

We need \(K^*\ge-A\Gamma/3\). Conditional on \(K\), each split site has exactly one of the eight orientation choices (one arm from each return) that omits it. This choice is marginally uniform. For an eight-point law \(x\) and the uniform law \(u_8\),
\[
 \sum_b d(x_b\Vert 1/8)\le b_0 D_{\rm KL}(x\Vert u_8),
 \qquad b_0=8h(1/8)/\ln8.
\]
For a proof the difference is \(\sum f(x_b)\), \(f(v)=(b_0-1)v\ln v-(1-v)\ln(1-v)\). It vanishes at a vertex and at the uniform vector. We have \(8/7<b_0<2\). A boundary minimum away from vertices is impossible since \(f'(0+)=-\infty\). At an interior minimum at most one coordinate is above \((b_0-1)/b_0\) by the sign of \(f''\), and the rest are equal by stationarity and strict increase of \(f'\) below that point. Along the remaining curve \((t,v,\ldots,v),\ v=(1-t)/7,\ t\ge1/8\), the derivative of the sum is \((b_0-1)\ln(t/v)+\ln(7/(t/v+6))\). As a function of \(t/v\ge1\) this starts at 0, first increases and then decreases to \(-\infty\) by differentiation. Thus the minimum is at an endpoint.

Apply the chain rule for each pool word against its product reference, giving the whole past orientation vector instead of just past bits in that pool. Convexity can only increase the divergence. Apply the last inequality sitewise. All eight pool divergences agree by arm swaps. The orientation word given \(K\) determines all ordered high pairs, so its divergence from the product of independent uniform choices, averaged over \(K\), is \(3[2{\rm TC}(X_V)-{\rm TC}(K)]+\Gamma\). The multiplier after division by eight is \(A/3\). This proves the held estimate.

### 5.3 The common fibre

Use independent full continuations of the two arms given the copied visible trace. The log fibre size bounds the entropy of the exterior union given the visible union. Giving both arm histories and the trace lowers that conditional entropy. At fixed trace the native rates have a common conditional law \(\mu'\) and are independent. Put \(g(x)=\sqrt{h(x^2)}\). By the log concavity argument in §3.2 at \(k=0\), \(h(xy)\ge g(x)g(y)\). For any threshold set \(H=\{x>t_0\}\), put \(a_H=\int_H x,\ G_+=\int_H g,\ G_-=\int_{H^c}g\). On cross pairs use \(h(xy)\ge xh(y)\) for \(x\in H\). On the lower part of mass \(w\), \(G_-^2\le 2w\int_{H^c}h\) since \(h(x^2)\le2h(x)\). Thus the score is at least \(G_+^2+G_-^2/(1-a_H)\), using \(w+a_H\le1\). A zero denominator contributes zero. Average over traces by convexity of the square and quadratic perspective. The averaged rate law is the native \(\mu\). Hence
\[
 C_W\ge\sum_i P_i^+,\qquad P^+=\sup_H\left\{G_+^2+\frac{G_-^2}{1-a_H}\right\}.
\]
We include the whole square \((\int g)^2\). This works for either cut.

### 5.4 The returned fibre and posterior correction

Take the exterior continuation in each orientation as the union of the same selected arms. Its visible word has law \(U\). Thus \(C_U\) dominates the sum over steps of the orientation-average entropy of its next union bit given \(C^*\). Fix a pair \(b\) and a value of \(C^*\). Let \(v_0\) be the probability of union absence. For its arm \(\ell=1,2\), let \(w_\ell\) be the probability that this arm alone omits within the pair, \(v_\ell\) the part where both other pairs also split. Additional orientation omissions when the union is present require all pairs to split and then determine a unique orientation. Within the four choices using arm \(\ell\), the extra masses sum to \(v_\ell\). For concave \(h\), the sum of increments from \(v_0\) dominates the increment at their sum. Summing the two groups gives a lower bound on the sum over the eight orientations of
\[
 6h(v_0)+\sum_{\ell=1}^2\min\{h(v_0),h(v_0+w_\ell)\}
 +\sum_{\ell=1}^2 L_\ell,\qquad
 L_\ell=h(v_0+v_\ell)-\min\{h(v_0),h(v_0+w_\ell)\}\ge0 .
\]
Let \(\mathcal L_i\) be the expected final sum averaged over pair indices.

Given just \(C_b\) the native law \(Q\) of the current pair is product with omission rates \(x,y\). Given \(C^*\) write \(P'\) for its posterior. The mean of \(P'\) at fixed \(C_b\) is \(Q\). Put \(j(x)=w(x)\sqrt{(1-x)h(x)}\) with step weights determined by the following inclusive lower endpoints, zero below .50.

| rate | .50 | .55 | .59 | .62 | .66 | .69 | .708 |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(w(x)\) | .20 | .32 | .43 | .50 | .75 | .90 | 1 |

The conditional expected sum of the two minima is at least
\[
 xh(y)+yh(x)+2j(x)j(y)-3E[D_{\rm KL}(P'\Vert Q)\mid C_b]. \tag{11}
\]
If either weight is zero or a rate deterministic, each minimum dominates the posterior entropy of the union given the opposite arm. Its mean loses at most the mean pair divergence relative to that entropy under \(Q\), by the chain rule. This pays even with coefficient 2.

Otherwise choose \(V_\ell\) to be the minimizing variable for each posterior, either the arm bit or the union bit. Expand both entropies as cross entropies under \(Q\) minus projected divergences. Subtract the cross entropy of the whole pair. By the variational inequality \(E_{P'}\ln f\le D_{\rm KL}(P'\Vert Q)+\ln E_Q f\) (Jensen), the additional loss is at most one pair divergence plus
\(\ln E_Q[Q(V_1)Q(V_2)/Q(B_b)]\).
Here probabilities are evaluated on the respective realized outputs. Relative to both arms the moment is 1, for a single replacement it is \(1+(1-x)(1-2xy)\) or its exchange, and for two it is \((xy)^2+3(1-xy)^2\). This holds for each choice even when the minimizer depends on \(P'\). For \(xy\ge1/2\) the maximum is 1. Below \(1/2\) the double replacement is largest. With \(V=(1-x)h(y)+(1-y)h(x)\), `scalar.endpoint` checks
\[
 (1-w(x)w(y))V\ge\ln[(xy)^2+3(1-xy)^2]
\]
on the compact band rectangles through .99. Cells with minimum product \(\ge1/2\) use the analytic sign. In the remaining tail take \(y\ge.99,\ x<.5/.99\). The logarithm is at most \(2(1-2xy)(1-xy)\le1.01(1-y)\), while the left side is at least \(.8(1-.5/.99)\ln(100)(1-y)\). Finally the mean pair cross entropy is \(h(x)+h(y)\) and \(w(x)w(y)V\ge2j(x)j(y)\). This proves (11).

Set \(J_i^+=2(\int j\,d\mu)^2\). Average (11), multiply the orientation sum by \(a\), and use (10). Since \((1-2a)+3a=1+a\),
\[
 C_U\ge\sum_i[(1-a)u+a D_e+aJ_i^++a\mathcal L_i]-(1+a)(2\lambda-\Gamma).
\]
We can weaken \(1+a\) to \(1+2a\) because the multiplied quantity is nonnegative. With the held estimate the leftover \(\Gamma\) coefficient is \(1+2a-A/3>0\).

### 5.5 The one receipt charge

Write \(M_e=T+\sigma\). Combining the three chains and using \(B+1-a=M_e+a,\ B+1+L=2s(M_e+a)\) proves
\[
 X_E^*\ge B(\Xi+I_0)+(B-2.5)\lambda+
 \sum_i[(M_e+a)Q^m+LP_i^+-M_eD_e+aJ_i^++a\mathcal L_i]. \tag{12}
\]
Use \(\tau=5.6\). After crediting \(\tau\nu_i\) to each site, the remaining receipt income is
\[
 (B-2.5-\tau)\lambda+\tau\iota+B(\Xi+I_0)\ge0.
\]
The first coefficient exceeds .17755625. No additional transfer to removed representatives, no tilt income and no second use of the \(\nu_i\)'s occurs.

## 6. All exterior rate laws

### 6.1 Direct KL mark

Here the Phase 15 Track 1 payment is recalibrated for three returns. Set
\[
 H_n(z)=\sum_{k=1}^n\frac{1-(1-2z)^{2k}}{2k(2k-1)},\quad d_n=\sum_{k=1}^n\frac{2}{2k-1}.
\]
These are the partial sums of the entropy expansion obtained by integrating \(h'\) about \(1/2\) and fixing the endpoint value at 0. Each summand is symmetric concave and \(H_n'(0)=d_n\). The increment from §5.4 satisfies
\[
 L_\ell\ge(1-v_0)H_n(v_\ell/(1-v_0))-d_n v_0 . \tag{13}
\]
Use zero for the perspective at \(v_0=1\). If \(v_0+v_\ell\le1-v_0\), the omitted series has nonnegative increment from \(v_0\). Use concavity at \(v_0+v_\ell=v_0\cdot1+(1-v_0)v_\ell/(1-v_0)\) and \(H_n(v_0)\le d_n v_0\). Otherwise the right side is nonpositive by symmetry and the tangent at 1.

Mark a pair history if one native rate is in \([0,\eta]\) and the other in \((\eta,.9]\). Retain (13) only when all three are marked, only for the higher-rate arm of the designated pair. On union presence, the native probabilities of high sole omission and of split are at most \(.9\) and \((.9+\eta-1.8\eta)/(1-.9\eta)<.901\) respectively by maximizing the two conditional pair probabilities. Given the receipt and separate histories, returns are conditionally independent. The ratio in (13) is thus a conditional average of \(\prod_{b=1}^3 t_b\), one posterior high sole probability and two posterior split probabilities. Apply concavity before averaging over receipts.

For \(q=(\prod t_b)^{1/3}\), the scalar check is
\[
 H_n(q^3)+8\tau\,d(q\Vert.901)\ge b q^3\quad(.901\le q\le1). \tag{14}
\]
Below .901 use \(H_n(z)/z\) decreasing, with no divergence. Above it the average of the three posterior-to-native binary divergences dominates the displayed divergence by joint convexity, arithmetic mean at least geometric mean, and monotonicity on that side of the reference. Multiply by \(a\) and integrate. Each divergence is paid from \(\nu_i\) by dropping the other marking restrictions and projecting the corresponding returned pair conditional on its own past and the union bit. The event choice for that pair depends only on its own history. This spends at most \(\tau\nu_i\) after the **average** over the three divergences.

Let \(A_\eta=\int_{[0,\eta]}(1-x),\ D_\eta=\int_{[0,\eta]}x,\ C_\eta=\int_{(\eta,.9]}x\), all against \(\mu\). On the receipt subprobability of union presence of mass \(1-m^2\), let \(t,z\) be single-return probabilities of marked high sole and marked split. Then \(z\ge t,\ \int t=2A_\eta C_\eta\) and \(\int tz^2\ge\int t^3\ge(2A_\eta C_\eta)^3/(1-m^2)^2\). The leakage term uses at most one marked pair with union absence, of mass \(2D_\eta C_\eta\). Hence
\[
 a\mathcal L_i+\tau\nu_i\ge
 b(A_\eta C_\eta)^3/(1-s^2)^2-(d_n/4)D_\eta C_\eta . \tag{15}
\]
At \(m=1\) the right side vanishes. A subconvex combination of these supports is legal since the left side is nonnegative. The KL in (14) is lower bounded at each closed interval's left endpoint.

| \(\eta\) | \(n\) | \(b\) | intervals | least margin in (14) |
|---|---:|---:|---:|---:|
| .005 | 16 | .740 | 17 | >.0003072 |
| .010 | 8 | .724 | 23 | >.0001489 |
| .020 | 4 | .687 | 25 | >.0001361 |
| .040 | 2 | .620 | 23 | >.0003201 |

### 6.2 The low tier

Use the vector \(v_x=((x-x^k)/\sqrt{k(k-1)})_{k\ge2}\). Expanding the entropy gives
\[
 d_0(x,y)=xh(y)+yh(x)-h(xy)=\langle v_x,v_y\rangle,\quad
 f(x)=\|v_x\|\le x,\quad D_e=\left\|\int v_x\right\|^2\le\left(\int f\right)^2 .
\]
For \(e\le.09\) we prove \(D_e\le.192P^+\) by the following S15 calculation. Locally let \(f_0=f/\sqrt{.192}\), \(s_0=.61,\ r_0=.09/s_0,\ u=.999,\ c=.18,\ \varepsilon=.109,\ b=.706,\ d=.1203,\ j_0=.331,\ k=6\). The pointwise tests are
\[
 \begin{array}{ll}
 f_0-g\le\varepsilon g,\quad f_0-g\le c(h-r_0 x),\quad
 g\ge j_0x+k(f_0-g), &x<u,\\
 f_0\le b g,\quad g\le dx, &x\ge u.
 \end{array}
\]
Below .05 use \(f\le x,\ g^2\ge2x^2\ln20,\ h\ge x\ln20\). Above .9999 use \(f^2\le2(1-x)\ln2\) and \(g^2\ge(1-x^2)(-\ln(1-x^2)+x^2)\), with the remaining factors increasing after cancellation. The upper ratio \(g/x\) decreases. The compact check uses \(f^2=(1-x)[(1+x)\ln(1+x)+(1-x)\ln(1-x)]\), with increasing bracket, on 1,163 and 54 closed tiles in the two bands.

Take \(a_0=\int_{[u,1]}x,\ G_\pm\) as in §5.3 on these bands, \(\Delta=\int_{[0,u)}(f_0-g)\). The inclusive high set also follows by a threshold limit. If \(\Delta\le(1-b)G_+\) use the whole square. Otherwise \(0<\Delta\le c r_0a_0\) since \(e\le r_0m\), and \(\Delta\le\varepsilon G_-\), so \(0<a_0<1\). Write \(y=G_+/G_-\le\varepsilon/(1-b)\),
\[
 M_0=\max_{0\le y\le\varepsilon/(1-b)}[(1+\varepsilon+b y)^2-y^2],\qquad a_*=1-1/M_0 .
\]
The maximum is at the right endpoint by the checked vertex location. If \(a_0\ge a_*\), the perspective covers \((\int f_0)^2\) by the definition of \(M_0\). Otherwise \(z=\Delta/a_0\le cr_0<(1-b)d\),
\(G_-\ge j_0(s_0-a_0)+ka_0z,\ G_+/a_0<z/(1-b)\).
The 512-tile check at both endpoints in \(z\) gives
\[
 \frac{j_0(s_0-a_0)+ka_0z}{\sqrt{1-a_0}(1+\sqrt{1-a_0})}-\frac{z}{1-b}>.00618 .
\]
It follows that \(\int f_0\le G_-/\sqrt{1-a_0}\). This proves the low comparison, including the deterministic endpoints. The coefficient \(L-.192 M_e>.17540719\) suffices in (12) even without marks or endpoint income.

### 6.3 The two continuous exterior covers

Let \(F=\int f,\ Q=\int_{(.02,.9]} x\). A refinement of the vector bound uses the normalized difference \(w\) of \(v_{.94}/f(.94)\) and \(v_{.76}/f(.76)\). Set \(z(x)=.055 f(x)+\langle v_x,w\rangle,\ Z_1=\int z,\ R(x)=z(x)^2/f(x)\) with value 0 at zero denominator. Then
\[
 D_e\le F^2-F\int R+Z_1^2 .
\]
Indeed the variance of unit vectors \(v_x/f(x)\) under \(f\,d\mu/F\) dominates their scalar projection variance, unchanged by the shift. At \(F=0\) use the trivial identity. All functions are computed via \(d_0\), including the normalization. Since \(|z|\le1.055 f\), the full root \(F,Q\in[0,1]\) may introduce \(Z_1\in[-2,2]\) at any node.

`exterior.py` reconstructs the following linear inequalities from the two exact trees. Every internal cut is checked to lie strictly inside its parent interval. Both closed children are visited, including boxes with no feasible law.

* Lower bound the first site term in (12) by \(.18(M_e+a)(m-s)\). Upper bound \(F^2\) and, when used, \(Z_1^2\) by \((l+u)x-lu\) on their boxes. Use \(F_{\rm lo}\int R\) in the positive correction.
* For the gate use \(2bG_+-b^2+2dG_--d^2(1-a_H)\). Any threshold chosen by the verifier works. For the endpoint use \(4r'\int j-2(r')^2\). These tangent weights sum to at most \(L,a\) respectively.
* For (15), lower bound \(C_\eta\) by \(Q_{\rm lo}\) if \(\eta\le.02\), otherwise by \(\max(0,Q_{\rm lo}-\eta)\). In the leakage use \(Q_{\rm hi}\) if \(\eta\ge.02\), otherwise \(\min(1,Q_{\rm hi}+.02)\). Minorize \(A_\eta^3\) by \(3v^2 A_\eta-2v^3\). The weights total at most one.
* Add nonnegative multiples of constraints of sign \(\le0\) for \(m\in[s,1]\), \(e\in[.09,c_e]\), and the three box bounds when active. In the second tree add the constraint \(.103m-\int\chi\le0\). The order in the integer vector is lower, upper for each of \(m,e,F,Q\), then \(Z_1\) when used and finally the optional feature. Decode at scale \(10^{-12}\). Shrink support weights by .9999999 and check all budgets anew.
* The result is the integral of a single function in the basis \(1,x,h,f,g,\sqrt{(1-x)h(x)},z,R,\chi\) with piecewise constant coefficients. Check its lower bound at 0, 1, every threshold and separately on the closure of **each** intervening open interval using that side's coefficients. Bisect as needed using direct intervals, monotonicity or the mean-value formula. The bound on \(R\) at uncertain zero uses \(0\le R\le1.055^2 f\). A failed derivative evaluation falls back to subdivision. Every point and interval must clear \(10^{-6}\).

| domain | leaves | points and accepted rate intervals | minimum lower enclosure |
|---|---:|---:|---:|
| \(.09\le e\le.295\) | 45 | 11,401 | >.00000111841 |
| \(.09\le e\le.330,\ \psi\ge.103\) | 144 | 65,242 | >.00000111852 |

For context the two-rate laws on \(\{0,q\}\) of mean \(s\) at \(q=.856,.92501\) have \(e=.29424088\ldots,.17596803\ldots\). The plain square plus endpoint without the mark gives approximately −.00328720 and +.03094413 respectively. Both are included in the **first** tree with the mark. The second tree is a separate price-matched verification of an enlarged deletion region.

This proves \(X_E^*\ge0\) at exactly the prices used for \(S>0\). The identity in §1 now gives the proposed contradiction. Neither the negative tests below nor a small-family conjecture are inputs to this implication.

## 7. Hostile tests and what a physical receiver must pay

### 7.1 Tests of the prices

At the printed \(T=9.55,\ (w_2,w_3)=(.03,.97),\ \theta=6011117/11603250\), the following are nats rounded for display. The second column is the homogeneous intercept. The third uses the jump at the cut from \(m=s\) to zero/live with \(q=.647\), trace still constant, and (3) with receivers dropped. These are checked with intervals in `attacks.py`. This tests the printed prices in the indicated comparison, without asserting that a real family can suppress its receivers.

| cap | homogeneous | jump |
|---|---:|---:|
| .38880 | +.00077256 | +.00008994 |
| .38885 | +.00015740 | −.00050290 |
| .38890 | −.00045777 | −.00109570 |
| .38895 | −.00107296 | −.00168846 |
| .38900 | −.00168817 | −.00228118 |
| .38905 | −.00230340 | −.00287386 |
| .38910 | −.00291865 | −.00346650 |

At the new prices the homogeneous value is +.00134056. For a partial disclosure let \(x<y,\ b=\Pr(Q=x),\ c=(m-bx)/y,\ o=1-b-c\), and use the intermediate trace \(\{l=bx/(1-c),y\}\) of masses \(1-c,c\). At the jump the lower comparison uses this trace and the fine law immediately afterward. Merge all pair cells touching a zero, and reveal the other pair types. The merged cell has mass \(o(2-o)\), \(\hat p'=0,\ \hat b=2m/(2-o)\). This specifies (2) exactly. The common term before multiplication by \(L\) is
\[
 J_t(m,(bx)^2/(1-c)+cy^2)+(1-t)[b^2h(x^2)/(1-c)+c h(y^2)-e].
\]
The printed Track 1 attack \((.725,.939,.3546)\) gives **−.00120084562** at .38890, \(e=.29516834\ldots,\ \psi=.11278677\ldots\). It fails (1) and the second exterior tree covers it. Merely raising \(T\) and retaining the first deletion alone would have missed this failure. In contrast the eligible \((x,y,bx)=(.78,.92,.3397869011)\) has \(e=.31174451\ldots,\ \psi=.10299900\ldots\) and gives **+.00064852931**.

`stress.py` also minimizes over the mean, positive locations and masses, separately on both survivor domains. Its count observation is as above. The gradual four-valued experiment reveals membership in the last class at .28, the remaining coarse classes at the cut and the final zero split at .61. It uses conditional (3) with the early class when known. The continuous test replaces each of two positive atoms by a uniform band and uses 24-point Gauss–Legendre quadrature per band. These are adversarial numerical searches, never hypotheses in the proof.

| search | lowest found across the two branches, approximately |
|---|---:|
| zero/live | +.00031018 |
| three-valued partial | +.00050454 |
| four-valued partial | +.00050578 |
| four-valued gradual | +.00082979 |
| zero plus two continuous bands | +.00050800 |

The proof permits different count coarsenings, arbitrarily many classes, and any trace refinement. There is no reliance on the optimizer finding a global minimum.

### 7.2 A support-sensitive joint constraint

There is an obstruction to setting all physical losses to zero even at a single literal late row. Suppose the native forecast on the same fixed predecessor set has positive mass \(w=\Pr(Q>0)\) and all its positive values are at least \(x>0\). Closure implies that whenever \(\hat p'>0\), the native forecast at the union prefix is positive, hence at least \(x\). Put \(v=\Pr(\hat p'>0)\). Every pair with two positive rates belongs to that event almost surely, so \(v\ge w^2\), and \(E\hat p'=m^2\). Joint convexity of KL on the event yields
\[
 \boxed{R\ge w^2 d(m^2/w^2\Vert x)\quad\text{if }m^2/w^2<x.}
\]
Indeed \(v d(m^2/v\Vert x)\) increases in \(v\) on this range by differentiation. This holds with *any* count coarsening. If the positive-pair types are isolated one also has \(R\ge b^2d(x^2\Vert x)+2bc\,d(xy\Vert x)\). At the two rows in §7.1 the respective arbitrary-count bounds exceed .00098184 and .00928473, and the isolated bounds exceed .01253943 and .01690794. Thus \(BR+\sum w_jP_j\) plus any discarded nonnegative common posterior costs is already bounded below by \(B\) times these applicable receiver bounds. For a literal chain use the appropriate time mass as well. A small probability of additional very low positive forecasts can destroy this particular support bound. It does not supply a uniform limit theorem for approximate rows.

There is also a separate stock constraint. In the uniform case fix the other visible values and let \(q\) be the omission probability. The conditional entropy of exterior values given omission is at least \(h(t)\) for \(1/2\le t=(1-q)/q<1\), and at least \(-\ln t\) for \(t\le1/2\), whenever \(1/2<q<1\). Indeed each omission atom has at most the whole presence mass by uniformity, so use concentration under a maximum-atom bound. With \(b_0(q)=h(q)\) up to \(1/2\), \(2(1-q)\ln2\) thereafter, and \(c_*=(3/2)\ln(3/2)/\ln2-1/2\), this gives Track 5's
\[
 .295<H(X_i\mid X_{V\setminus i})\le E b_0(Q)+c_*H_E .
\]
For the scalar check subtract \(f(t)=(1+t)\ln(1+t)-t\ln t-2t\ln2\) from \(c_* h(t)\) on \([1/2,1]\). The difference is concave and zero at the endpoints. On \((0,1/2]\), \(-c_*\ln t-f(t)\) is convex and zero with negative derivative at \(1/2\). Multiply by \(q\), average and use concavity of \(b_0\) when coarsening. The deterministic branches obey the inequality directly.

For .85545 zero/live this forces \(H_E>.402438956928\) at \(m=.610895\), and \(>.40231172955\) at the candidate mean .61110. At the two partial rows the bounds are \(>.33894802\) and \(>.34292573\). A single deleted site has entropy at most .330 here. Many deleted sites can meet the total. This stock cannot be added as unspent income in (12). A sharp simultaneous lower bound on common posterior and receiver costs for **limits** of physical multi-site chains remains open.

## 8. What can be bounded from above?

### 8.1 Exact scope of the comparison

The upper test concerns the following projected problem. Keep (1), arbitrary native forecast filtrations on a nested subset path, independent ordered pair priors and count labels obtained by coarsening pair information. At each arity \(j=2,3,4\) use (2) with \(a_j=2^{-j}, A_j=h(a_j)/\ln2\), sharing the base term. Use exactly the common comparison (3) plus the conditional fine product entropy minus the native late entropy. Drop \(R,P_j\), the remaining mask information, joined-history surplus and common word divergence. Allow arbitrary cut weights. Require a positive lower bound for **every** such abstract experiment. Keep the receipt bill \(B\ge\sum_j w_j c_j,\ c_j=(j-1)(1+2a_j)\), and \(L=\gamma(B+1)-2s\sum w_j a_j\ge0\). Requiring the full KL exterior only restricts these prices further.

The following brackets apply to this comparison with the stated deletion rule and bill, with or without additionally requiring the exterior certificate of `5–6 wherever available. The lower endpoint includes a full exterior proof. The upper tests use a **superset** of the possible prices for this comparison. They neither characterize the physical exterior nor exclude a stronger lower bound based on joint receivers or a changed survivor rule.

| cuts | feasible | excluded from | cover leaves | largest verified upper value for normalized columns |
|---|---:|---:|---:|---:|
| one | .38890 | .38895 | 44 | <−.0000003305 |
| two | .38890 | .38914 | 628 | <−.00000003567 |

These are certified enclosures of the suprema of those games, without a sharp value inside either interval.

### 8.2 Adversarial laws and all price mixtures

At an upper endpoint \(p_0\) take \(m=1-p_0\). The following menu is exact. Zero/live \(q\) assigns probability \(m/q\) to \(q\). A partial row is specified by \((x,y,bx)\) as in §7.1.

| endpoint | zero/live \(q\) | partial rows |
|---|---|---|
| .38895 | .664, .70, .8554 | \((.78,.92,.3397590998)\) |
| .38914 | .664, .70, .704, .8554 | \((.78,.92,.3396534551), (.79,.92,.3566380576)\) |

The endpoint tests in `ceiling.py` verify all mass, entropy and feature inequalities. The partial rows have \(\psi\) near .102999. Coarsening improves the survivor constraints. Each path is a martingale obtained by revealing a class and sampling a terminal Bernoulli omission bit of its specified rate. It is a single-site abstraction. The count label is constant before the jump and has the merged form of §7.1 after it. These are legal nested coarsenings in the comparison. An arbitrary tie at a disclosure can equivalently be approached by two jumps straddling a cut. The negative margins tolerate taking the corresponding one-sided limits for distinct interior cuts.

Write \(D^0,D^1\) for the vectors with components base \(d\) and ordinary \(f_2,f_3,f_4\) from (2) at the constant and fine laws, respectively, before multiplying by \(B,w_j\). For each row jump at the cut \(z\), using the partially revealed trace there (constant for zero/live). The vector for the whole path is \(zD^0+(1-z)D^1\). All earlier positive-length reads see the constant law up to that jump. For two cuts \(t<u\) include both jump choices.

* At its own cut the common value \(W_z\) is the formula in §7.1.
* For a jump at \(u\), the earlier cut has \(W_t=J_t(m,m^2)+(u-t)D^0_{\rm base}+(1-u)D^1_{\rm base}\). Its trace reveals nothing.
* For a jump at \(t\), put \(Y=bx^2+cy^2\). The upper cut has
\[
 W_u=(t/u)J_u(m,Y)+(1-t/u)[bJ_u(x,x^2)+cJ_u(y,y^2)]
 +(1-u)[b h(x^2)+c h(y^2)-e].
\]
This uses (3) including its gain on the fraction \(1-t/u\) of early reads after the jump. For zero/live take \(x=y=q,\ c=0\).
* Additionally include each zero/live row with immediate full disclosure after the initial mean. Its integrated vector is \(D^1\) and at either positive cut \(v\) its value is \((m/q)J_v(q,q^2)+(1-v)[(m/q)h(q^2)-e]\). At cut zero the empty trace gives the smaller product \((m/q)^2 h(q^2)\), so the same upper estimate works. On any box touching zero the verifier requires zero weight on a partial jump at the lower cut. All other lower jumps there have a constant trace. At cut one the common term is zero independently of the trace. A jump scheduled at one can retain the constant law throughout the open interval. The one-cut certificate handles coincident cuts, including the origin.

For any \(s\le m\) in the range \(p_0\le p<1/2\) the same laws qualify. With \(g_0=2m-1\), \(L\le g_0(B+1)-2m\sum w_j a_j\), since the expression increases in \(s\) at fixed \(B,w\). For a common value \(W\) test all columns
\[
 f_j+c_jd+[g_0(1+c_j)-2ma_j]W,\qquad 7(d+g_0W)
\]
and the same columns with \(W=0\). The scale 7 is arbitrary positive. A weighted sum of the first three columns plus \((B-\sum w_j c_j)/7\) times the last gives the desired score at maximal \(L\). Interpolate with the zero-\(L\) version. Thus negative averages against every column cover **all** mixtures and every \(T\) allowed by the bill, including the whole high-price interval. Requiring negativity separately at both cuts covers any mixing mass and even independently chosen admissible prices at each cut.

For each dyadic cut box, upper bound \(J_v\) by its tangent at the midpoint in \(v\), using concavity. In the post-jump formula first replace \(t/u\) by \(t_{\rm lo}/u_{\rm hi}\), an upper estimate for the combined information since joint channel convexity gives \(J_u(m,Y)\le bJ_u(x,x^2)+cJ_u(y,y^2)\). The resulting upper functions are affine in the cuts. Check the same nonnegative integer mixture of adversaries at every corner, for every column. At least one of its paths therefore defeats each tuple. The files `cap1.json` and `cap2.json` give all mixtures in the listed order, first the lower jump, then the upper jump if present, then immediate zero/live rows. Splits bisect the longer side, first side on ties. Only boxes strictly outside the ordered triangle are discarded. A diagonal schedule is just a single cut. No inference of joint UC realizability is used.

### 8.3 High prices in the Track 1 ray range

For a sharper conditional exclusion impose the numerical price constraint
\[
 T\ge17w_2+8.6w_3+4.57964w_4,\qquad T\ge h_0 .
\]
This includes the indicated three- and four-return prices at .38900 and the higher three-return anchor 8.9 at .389105, and the Track 1 two-return anchor 17. The inequality specifies a region for an **upper test**. There is no premise that every such price pays the extra feature pass. A new exterior method allowing cheaper rays need not satisfy it.

The same verifier tests all vertices at \(m=1-p_0\). At each pure ray replace \(c_j\) in §8.2 by \(T_j-1+2ma_j/g_0\). Retain pure 2 and 3, raise pure 4 to \(h_0\), and use the two intersections of the lower price face with \(T=h_0\) on the edges from pure 4 to pure 2 and 3. The latter use weights \((h_0-T_4)/(T_j-T_4)\) on \(j\). Together with the increasing-\(B\) direction these generate the entire epigraph, by splitting the weight simplex at that line. As before include zero common price. Since \(s/(2s-1)\) decreases, an actual smaller \(s\) still has at least this \(B\) at the same \(T,w\), and \(L\) obeys the same upper bound.

All menus use zero/live \(q\) in the table plus .70, .704, .8554, and two partial rows with \(y=.92\). The last two rate columns specify \(bx\). All cut pairs and masses are covered, including prices above 11.

| \(h_0\) | excluded from \(p_0\) | first \(q\) | \(x=.78\) | \(x=.79\) | leaves | maximum upper |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | .38900 | .664 | .3397312986 | .3567197937 | 105 | <−.000001267 |
| 6 | .38905 | .668 | .3397034973 | .3566906022 | 48 | <−.000018938 |
| 5 | .38910 | .676 | .3396756961 | .3566614108 | 50 | <−.000004327 |

### 8.4 Search between the bounds

`proposals/sweep.py` searches both cuts and the mixing mass and solves an inner LP at **shared** prices for each trial. Its 3,382 rows include jump tests at both cuts, variable \((x,y,b)\), 384 sampled laws with three positive rates plus zero at both jump locations, and gradual zero/live paths with an intermediate rate between the cuts. In the latter, starting at \(m\), the live rate goes to \(q_1\) just after \(t\), then \(q_2\ge q_1\) just after \(u\). Conditional survival given a live first label has probability \(q_1/q_2\). The second rank uses
\((t/u)J_u(m,mq_1)+(1-t/u)(m/q_1)J_u(q_1,q_1^2)\).
These tests use the fixed survivor domain (1), the nominal ray lower prices \(17,T_3,4.57964\), and a second run with \(7\le T\le11\). They are **floating-point diagnostics only**. No candidate in this table inherits an exterior sign for the additional feature pass. No optimization tolerance enters an upper certificate.

| cap | nominal \(T_3\) | best sampled \(T\) | sampled minimum | sampled minimum at high \(T\) |
|---|---:|---:|---:|---:|
| .38885 | 8.2 | 8.2 | +.00157092 | +.00157092 |
| .38890 | 8.3 | 4.77215 | +.00115213 | +.00102122 |
| .38895 | 8.6 | 4.69840 | +.00086612 | +.00039570 |
| .38900 | 8.6 | 4.65922 | +.00059455 | −.00003188 |
| .38905 | 8.9 | 4.61508 | +.00032606 | −.00066871 |
| .38910 | 8.9 | 4.58184 | +.00006366 | −.00110262 |

For example the high-price .38895 search gives \(T=7,\ w_3\simeq.602026,\ w_4\simeq.397974,\ t\simeq.527994,\ u\simeq.663669\), first mass about .969223. It lacks both an all-law coupled local certificate and the matching feature exterior. At .38910 the positive sampled value uses almost pure four below \(T=5\). The table cannot decide whether an all-law two-cut proof exists at .38895, .38900, .38905 or .38910 outside the exclusions just proved.

## 9. Checks, provenance and limits

Run `./run.sh` here. It sets the requested environment and interpreter, disables optimized execution, runs the independent verifiers, waits for every status and writes separate logs under `logs/`. The proof inputs are `params.py`, `directed.py`, `grid.json`, the four `tree*.json` files, and `ext0.json` and `ext1.json`. The scripts `kernel.py`, `local.py`, `scalar.py` and `exterior.py` check the lower certificate. `finite.py` checks bookkeeping. `attacks.py` and `ceiling.py` verify the specified comparisons, the latter with `cap1.json`, `cap2.json` and `high5.json` through `high7.json`. `stress.py` and the final sweep are numerical diagnostics. The sweep and stress tests need NumPy and SciPy. The lower verifications use the Python standard library.

**Arithmetic.** The Decimal precision is 50. The interval class encloses rounded elementary operations, logarithms and square roots with adjacent decimals, using entropy monotonicity on either side of \(1/2\). Square-root truncation at zero is applied to quantities known nonnegative. The pair loops use explicit downward and upward contexts. Other exact decimal operations are on short terminating inputs, or choose freely selectable partition or calibration points. The trial minimizer in `kernel.phi` may use binary floats because its error is subtracted by the convex support formula before any sign decision. In `local.cm` the lower endpoint of each channel ordinate is frozen as the chosen minorant. Both its derivative calculation in (9) and the endpoint test refer to that same minorant. All multipliers are checked for sign and normalized or budgeted as appropriate. No solver feasibility result is trusted.

**Finite census.** All nonempty labelled union-closed families were enumerated by bitmask, with every visible panel. Simultaneous coordinate renamings reuse equivalent computations. The code builds exact integer distributions using common denominators, including three convoluted arms conditional on the literal receipt, and sums all masks at both cuts. It checks the split probabilities, cross-entropy chain, held term, interleaved returned-word identity and total cancellation. Each residual must enclose zero and have absolute upper bound below \(10^{-14}\).

| bits | families | labelled panels | representatives | maximum absolute enclosure |
|---:|---:|---:|---:|---:|
| 3 | 121 | 968 | 224 | <\(1.38\,10^{-46}\) |
| 4 | 4,959 | 79,344 | 4,427 | <\(5.11\,10^{-46}\) |

Neither census has a nonsingleton globally capped family. These are bookkeeping checks. They supply no independent evidence for tightness of the bound.

**Relation to the supplied work.** The main analytic sources are the [YZ manuscript](https://hexagonmath.org/pdf/2612.01098v1) on the product fit, orientation, stopped step, count reserve and common-cell lemma, [the exterior audit](../yz_exterior_audit/README.md) including S12, S13 and S15, [Phase 15 Track 1](../coupled-exterior/REPORT.md) equations (1), (3)–(7), (9), (10), (17), and [Track 5](../joint-deletion-tilts/REPORT.md) Theorem 2. The [ceiling probe](../yz_ceiling_probe/README.md) and [squeeze analysis](../yz_squeeze_hybrid/README.md) informed the tests of the printed parameters and of omitted costs. The interval implementation and exterior verifier adapt Track 1's `directed.py` and `exterior.py`. The analytic arguments needed for the candidate are included above, including a direct replacement for the S1–S5 and B.1 receipt algebra. In the supplied audit the plane replay pertains to the exterior. The early transport, initial box, Hermite and lower-cover programs certify pieces of the original parameter-dependent local partition. The new pair checks and dual trees replace that partition. The numerical constants of the published B.23 fit cover, initial-box transport and the historical exterior plane files are never imported at a changed threshold. The current proof replaces those numerical subproblems. No external file or upstream verification is needed to replay it.

The trust boundary is the written derivations, correspondence between formulas and code, Python's Decimal semantics and execution of the supplied scripts. The derivations have not been checked by a theorem prover or independently peer-reviewed. Earlier search attempts in `.exploration/` are superseded and have no certificate role. The proposed lower result is unconditional in its mathematical hypotheses. The upper results apply only to the explicitly defined comparisons. Exact optima over cuts and prices, a general physical obstruction, and priority relative to other work remain unestablished.
