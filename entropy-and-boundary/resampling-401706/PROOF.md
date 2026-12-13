# A strict all-size frequency bound by two resampling experiments

## 1. Statement and constants

**Theorem.** If a finite union-closed family of distinct finite sets has nonempty union, its maximum element frequency is strictly greater than
\[
 \boxed{\frac{5421658451300000000000}{13496573449367616872291}}
 =0.40170629024021147236\ldots .
\]
The computer-assisted part consists of `cert.txt`, `verify.cpp`, `tiny_verify.py` and `lift_verify.py`. Run `./run.sh`. No optimizer, numerical search claim or external lemma specific to union-closed families is needed. This proof develops the Mira and Long resampling method and uses the two-group lift of Note 42. The research report identifies the sources and the changes.

Use natural logarithms, \(0\log0=0\), binary entropy \(h\), Shannon entropy \(H\), and relative entropy \(D(P\|Q)=\sum P_i\log(P_i/Q_i)\), infinite when support inclusion fails. We also use \(d(p\|q)\) for binary divergence. The parameters are
\[
 q=\frac{1196589}{2000000},\quad c=1-q,\quad
 k_0=\frac{191}{250},\quad k_1=\frac{17}{20},\quad s=\frac1{40},
 \qquad \epsilon=\frac{26550632383127709}{10400000000000000000000}.
\]
Put \(D=1+k_0+s(1+k_1)=7241/4000\), \(A=1/2+k_0+s(1/2+k_1)=5191/4000\). We distinguish the number \(D\) from divergence with arguments.

Here are the elementary entropy facts used below. Nonnegativity of divergence follows from \(\log u\le u-1\), with equality only for identical laws. Comparison to uniform gives the support bound. Against nonnegative weights of sum at most one it gives \(H(P)\le-\sum P_j\log w_j\) by normalizing. For positive weights it gives \(\log\sum w_j=\max_P(H(P)+\sum P_j\log w_j)\), also valid by dropping zero weights. Expanding log probabilities into marginal and conditional terms gives the entropy and divergence chain rules. In particular grouping outcomes can only decrease divergence. The drop in entropy upon further conditioning is an average of divergences of the refined conditional laws from the coarser ones. This also proves subadditivity. All laws in the construction are finite.

## 2. Coupling and the common record

Take any random finite bit vector \(X\) with omission probability \(q\) at every coordinate. Fix an order. At a coordinate, let \(x\) be the conditional probability of omission given one row's past, \(\mu\) its single-row law, and \(e=\int h\,d\mu\). Thus \(\int x\,d\mu=q\) and \(e\le h(q)\). Null pasts may be assigned arbitrary forecasts.

In each of two experiments produce a pair \(P\) one coordinate at a time. Conditional on both pasts, with forecasts \(x,y\), the probabilities of the four labels (both omit, only first omits, only second omits, neither omits) are
\[
 \pi=(g,x-g,y-g,1-x-y+g),\quad
 g=xy+\rho\,a(x)a(y)/(d(1-d)),\quad
 a(x)=\min(x(1-d),d(1-x)),\quad d=31/50 .
\]
Experiment 0 always has \(\rho=0\). For experiment 1 the successive rates are \(0,23/200,9/40\) on the ranges cut at \(e=0.53,0.57\) as encoded by the blocks of the certificate. Use a single selected block at an endpoint. Since \(a(x)\le x(1-d)\) and \(a(y)\le d(1-y)\), the increment lies in \([0,x(1-y)]\), and similarly in \([0,(1-x)y]\). Also \(g\ge xy\ge x+y-1\). The conditional margins are exactly \(x,y\), so each row has law \(X\). The rules depend on the predetermined marginal law and the coordinate. Pair 0 is independent.

Every joint law of the two prefixes in either experiment is a symmetric positive semidefinite (PSD) matrix. Indeed, for one prefix \(H\) and next omission bit \(B\), any real test on the extended prefix has form \(u(H)+(B-x)v(H)\). For the two prefixes the expected product of the same extended test is
\[
 E[u(H)u(H')]+\frac{\rho}{d(1-d)}
 E[a(x)v(H)a(y)v(H')] .
\]
Both terms are nonnegative inductively, starting with empty prefixes. The mixed terms vanish by the conditional margins. Symmetry is preserved by the rule. Centering a test of the forecast therefore gives, for the forecast pair law \(\nu\) in experiment 1,
\[
 E_\nu V(x)V(y)\ge(\textstyle\int V\,d\mu)^2 . \tag{1}
\]
This works also for a zero rate at the present coordinate. Independence of the two pasts in experiment 1 is never required. The same argument applies to the final rows.

In each experiment let \(G\) be the bitwise union of \(P\). Given \(P\), independently generate one signal symbol \(M_i\) per coordinate as specified below. Draw \(P'\) independently of \(P\) conditional on \(Z=(G,M)\), from the same posterior. Thus both pairs have the same joint law with \(Z\). Write \(U_{ab}\) for the union of arm \(a\) of \(P\) with arm \(b\) of \(P'\), \(a,b=1,2\). Write \(\bar H(U)\) for the average of their four entropies. Using this average avoids any reliance on tie-breaking symmetry of trial weights.

At this coordinate let \(F_0\) be the four pasts, \(S,S'\) the two labels, \(T\) the common indicator of label zero, and \(D_i\) the signal alphabet size. Define
\[
 p_{ab}=\Pr(T=1\mid F_0)+\Pr(S=a,S'=b\mid F_0),\quad
 L=\tfrac14\sum_{a,b}E h(p_{ab}),\quad
 R=2E H(\pi)+2H(M_i\mid P)-\log D_i-H(S,S',M_i\mid F_0).
\]
The four \(p\)'s are exactly the conditional omission probabilities. Their union pasts are functions of \(F_0\), so \(\bar H(U)\ge\sum_i L_i\). Also
\[
 H(P,P',M)=2H(P,M)-H(G,M)
\]
by conditional independence and determination of \(G\) by each pair. Bound the left side above by \(\sum_i H(S,S',M_i\mid F_0)\) by discarding past signals in the chain rule. Use \(H(P)=\sum E H(\pi)\), conditional independence of the symbols given \(P\), and \(H(M\mid G)\le\sum\log D_i\). Rearranging gives \(H(G)\ge\sum_i R_i\).

It remains to prove at each coordinate
\[
 L_0+k_0R_0+s(L_1+k_1R_1)\ge(D+\epsilon)e. \tag{2}
\]
The subscripts identify the experiment. The following local reductions hold irrespective of the signals at the other coordinates. When local scores \(J_b\) satisfy \(L_b+k_bR_b\ge E_bJ_b\), it suffices to find
\[
 C(x,y)=u(x)+u(y)+v(x)v(y),\quad
 J_1\ge C,\quad J_0+sC\ge B,\quad
 E_{\mu\otimes\mu}B\ge(D+\epsilon)e. \tag{3}
\]
Indeed (1) compares the expectations of \(C\) in the correct direction.

## 3. Two entropy lemmas for the constant signal

The following details include the analytic estimates needed in the low range.

**Disjoint increments.** Take \(t,a_1,\ldots,a_n,d_0\ge0\) of sum one, \(w=1-t\), \(c_0=\sum a_i\), \(r_i=a_i/c_0\), and \(H^c(r)=-\sum(1-r_i)\log(1-r_i)\). Then
\[
 \sum_i h(t+a_i)\ge(n-1)h(t)+w h(c_0/w)+c_0H^c(r). \tag{4}
\]
Vanishing factors are interpreted by continuity. For one increment condition on the common event of mass \(t\). For two, the pair of indicators has masses \(t,a_1,a_2,d_0\), and \(H^c(r)=H(r)\), so use subadditivity. A zero \(a_i\) reduces the dimension. For \(t=0\), subadditivity on disjoint indicators gives \(h(c_0)+c_0 H(r)\). Here \(H(r)\ge H^c(r)\) since \(f(z)=-z\log z+(1-z)\log(1-z)\) is concave and nonnegative on \([0,1/2]\) and odd around the midpoint. If one coordinate exceeds half, the sum of \(f\) on the others is at least \(f\) of their sum by concavity and \(f(0)=0\).

For \(d_0=0\), consider \((\sum h(c_0(1-r_i))-(n-1)h(c_0))/c_0\). Its limit at zero is \(H^c(r)\). Its derivative times \(c_0^2\) equals \(\log[\prod(1-c_0+c_0r_i)/(1-c_0)^{n-1}]\ge0\), by keeping just the constant and linear terms in the \(r_i\).

For an interior minimum of the difference \(\Delta\) in (4) with \(n\ge3\), let \(u_i=1-r_i\), \(P_0=\prod u_i\), \(\delta=d_0/c_0\), \(y=t/c_0\). Expanding,
\[
 \Delta=\sum h(t+a_i)-(n-1)h(t)-w\log w+d_0\log d_0
 -(n-2)c_0\log c_0+\sum (c_0-a_i)\log(c_0-a_i).
\]
Differentiating in \(a_i\) with \(t\) fixed gives
\((\delta+u_i)/(y+1-u_i)=\delta u_i/P_0\).
Thus all \(u_i+P_0/u_i\) agree. Two distinct values would have product \(P_0\), impossible since the remaining factors are strictly below one. Write \(u=(n-1)/n\). At stationarity subtract \(t\partial_t\Delta+\sum a_i\partial_{a_i}\Delta=0\) from the expansion. This gives
\[
 e^\Delta=\frac{d_0 w^{n-2}}{\prod(w-a_i)}
 =\frac{\delta(1+\delta)^{n-2}(1+\delta+y)}{(\delta+u)^n}
 =\frac{(1+\delta)^{n-2}(\delta+u^{n-1})}{(\delta+u)^{n-1}}\ge1.
\]
The last equality uses the stationary relation, and the inequality uses convexity of the power \(n-1\) with weights \(\delta,1\) normalized. This covers the compact simplex.

**Divergence and a product estimate.** For probability vectors \(r,m\),
\[
 \sum_i d(r_i\|m_i)\le2D(r\|m). \tag{5}
\]
Indeed the function \(2H(r)-\sum h(r_i)\) is concave. The Hessian test on \(\sum z_i=0\) is \(\sum z_i^2/(1-r_i)\le\sum z_i^2/r_i\). If \(r_k>1/2\), use \((1-2r_i)/(1-r_i)\ge(2r_k-1)/r_k\) for \(i\ne k\) and \(\sum_{i\ne k}z_i^2/r_i\ge z_k^2/(1-r_k)\). Otherwise it is termwise. The tangent inequality proves (5), with limits at the boundary.

Take priors \(\tilde\tau=(t s_1,t s_2,1-t)\), \(s_1+s_2=1\), and similarly primed. Here \(t\) is a new variable. For a joint law \(P_0\) on the nine nonzero label pairs let \(c_0\) be its mass on \(\{1,2\}^2\) and \(r\) the distribution within that group. Put \(m=s\otimes s'\) (in this paragraph \(s\) denotes a two-vector), \(b=tt'\),
\[
 C_*=\tfrac13\sum_{ij}(1-s_i s'_j)^{3/2},\qquad
 K_*=-2\log[(1-b)^{3/2}+b^{3/2}C_*^3].
\]
Let \(f(t,s)\) be the square root of \(K_*\) on the diagonal. Then
\[
 h(c_0)+c_0H^c(r)+3D(P_0\|\tilde\tau\otimes\tilde\tau')
 \ \ge K_*\ \ge f(t,s)f(t',s'). \tag{6}
\]
For the first comparison group the divergence to obtain at least \(d(c_0\|b)+c_0D(r\|m)\). For \(\bar r_i=(1-r_i)/3\) and likewise \(\bar m\), (5) gives \(3D(\bar r\|\bar m)\le D(r\|m)\). The normalized \(3/2\) powers of weights \(q_i\) give by divergence
\(H(p)+3\sum p_i\log(p_i/q_i)\ge-2\log\sum q_i^{3/2}\).
Use this first on \(\bar r,\bar m\), multiplying by three and subtracting \(3\log3\), to get \(H^c(r)+3D(r\|m)\ge-6\log C_*\). Next use weights \(1-b,bC_*^2\) against \(1-c_0,c_0\).

For the second comparison, in \((1-z)^{3/2}\) all coefficients from degree two onward are positive. Summing the series shows \(C_*-5/6\) is a PSD kernel, since each remaining term factors into sums of like powers of the two vectors. Endpoints follow by limits. Also \(C_*\le1\). Write its diagonal as \((5+\exp(-v))/6\). Cauchy–Schwarz bounds its cross value by \((5+\exp(-(v+v')/2))/6\). It suffices to show log-concavity of
\[
 F(u,v)=-\log[(1-e^{-u})^{3/2}+e^{-3u/2}((5+e^{-v})/6)^3],\quad u>0,\ v\ge0 .
\]
Indeed use the midpoint of \((-2\log t,v)\) and its primed counterpart, observing the sign of the log.

Here are the calculus details. Set \(a=3/2,\ z=e^{-u},\ c_1=((5+e^{-v})/6)^3,\ f_0=-a\log(1-z),\ g_0=au-\log c_1\). Let \(S=e^{-f_0}+e^{-g_0},\ p=e^{-f_0}/S,\ r=1-p,\ D_*=r+pF,\ \eta=5e^v/3\). We have \(1/\sqrt5\le S<1\) by minimizing with \(c_1=1/2\), hence \(0<F<1\). For a direction with \(X=df_0,Y=dg_0\),
\[
 dF=pX+rY,\quad d^2F=pX^2/(az)-r\eta(Y+(1-z)X/z)^2-pr(X-Y)^2 .
\]
In \((dF)^2-Fd^2F\), complete the square using
\[
 (pX+rY)^2+Fpr(X-Y)^2
 =FpX^2/D_*+rD_*(Y-(1-1/D_*)X)^2 .
\]
Minimizing the sum of the two remaining squares in \(Y\) leaves the comparison
\[
 Fp/D_*+\frac{rD_*F\eta}{D_*+F\eta}(1/z-1/D_*)^2\ge Fp/(az).
\]
It holds immediately for \(D_*\le az\). Otherwise it is equivalent to
\(pz(D_*-az)(F+D_*/\eta)\le ar(D_*-z)^2\).
Write \(x=\sqrt{z/(1-z)},\ d_*=D_*/z\). Since \(r/p=c_1x^3\), \(F\le D_*\), and \((1+1/\eta)/c_1\le216/125\) by the cubic expansion, it suffices that
\[
 d_*(d_*-3/2)/(d_*-1)^2\le125x(1+x^2)/144 .
\]
The left side increases up to \(d_*=3\) and has maximum \(9/8\), settling \(x\ge1\). For \(x\le1\),
\[
 D_*=\frac{(3/2)\log(1+x^2)+c_1x^3-\log(1+c_1x^3)}{1+c_1x^3}.
\]
The derivative in \(c_1x^3\) is \(-F/(1+c_1x^3)^2\). Substitute \(c_1=1/2\) for an upper bound and use \(\log(1+y)\le y-y^2/2+y^3/3,\ y-\log(1+y)\le y^2/2\) for \(y\ge0\), by differentiation. This gives \(d_*\le N/M<3\) where \(N=12+6x^2-x^4+5x^6,\ M=8+4x^3\). Here \(N\le23\) by monotonicity. After substitution the polynomial
\([125x(1+x^2)(N-M)^2-144N^2+216NM]/x\)
has positive degree-14 Bernstein coefficients as checked by `tiny_verify.py`. For a polynomial with coefficients \(a_i\) in increasing powers the degree-\(n\) Bernstein coefficients are \(\sum_{i\le j}a_i\binom ji/\binom ni\), by the binomial theorem. Their basis \(\binom nj x^j(1-x)^{n-j}\) is nonnegative and sums to one. This proves (6).

## 4. Scores at low entropy

Throughout \(e\le0.366\) use a constant signal and \(g=xy\) in both experiments. Work in one experiment at price \(k\), with \(\alpha=k+3/4\), \(u=E h(g)\). Let \(\tau=(\pi_1,\pi_2,\pi_3)/(1-g)\) when defined. Conditional on \(F_0\), put \(w=\Pr(T=0\mid F_0)\) and let \(P_0\) be the conditional joint label distribution given \(T=0\). Use arbitrary values for conditional distributions on null events. For a positive trial \(\tilde\tau\) depending on the two forecasts, with prime indicating evaluation at the repeated pair, expansion gives
\[
 R=2u-H(T\mid F_0)+E wD(P_0\|\tilde\tau\otimes\tilde\tau')
     -2E(1-g)D(\tau\|\tilde\tau). \tag{7}
\]
Indeed \(H(\pi)=h(g)+(1-g)H(\tau)\) and the two expected trial log scores agree by the one-pair marginals. The identity also holds with the actual prior on its support. Since \(T\) conditional on the first two histories has parameter \(g\), \(H(T\mid F_0)\le u\).

Apply (4) with four increments \(wP_0(a,b)\) for mixed labels and common mass \(1-w\), then (6) and \(4k\ge3\). The entropy terms \(2ku+(3/4-k)H(T\mid F_0)\) are at least \(\alpha u\). The feature contribution uses
\[
 E[wff']=E[(1-T)(E[f\mid Z])^2]
 \ge (E[(1-g)f])^2/E(1-g),
\]
by posterior independence and the fact that \(T\) is determined by \(Z\). The denominator is at least \(1-q\). Linearizing \(a^2/(4b)\ge\lambda a-\lambda^2b\), and using \(H(\pi)=h(x)+h(y)\) since this step has product transitions, gives \(L+kR\ge E J\), where
\[
 J=2k\left(h(x)+h(y)+\sum_{j=1}^3\pi_j\log\tilde\tau_j\right)
 +(3/4-k)h(xy)+(1-xy)\lambda(f-\lambda). \tag{8}
\]

### The interval \(0\le e\le 1/10000\)

We give the additional argument needed as \(e\) goes to zero. In experiment 0 choose the larger mixed probability \(m\) of \(\tau\) and the analogous probability \(m'\) in the repeat. The selected entry has probability \(b=mm'\) under the actual prior product and probability \(z_0\) under \(P_0\). In (4), \(h(c_0)+c_0H^c(r)\ge h(z_0)\), since \(H^c(r)\ge h(r_j)\) for the selected index by summing the concave function \(-(1-z)\log(1-z)\) on the others, then grouping. In (7) the divergence dominates \(d(z_0\|b)\). The same power estimate gives
\[
 h(z_0)+3d(z_0\|b)\ge-2\log(b^{3/2}+(1-b)^{3/2})\ge\tfrac83 b(1-b).
\]
Indeed with \(z=\sqrt{b(1-b)}\), the square inside the log is \(1-V\) with \(V=3z^2-2z^3\). Use \(-\log(1-V)\ge V+V^2/2+V^3/3\). After division by \(z^2\), the degree-7 Bernstein coefficients in \(2z\) are at least \(8/3\), checked in `tiny_verify.py`. Since \(1-mm'\ge\sqrt{(1-m^2)(1-m'^2)}\), we may replace the feature in the square argument by \(f_0(m)=\sqrt{8/3}\,m\sqrt{1-m^2}\), without a prior penalty.

Write
\[
 D_0(x)=2xh(x)-h(x^2)=(1-x)^2\log(1-x)+(1-x^2)\log(1+x).
\]
Expanding \(-\log(1-z)\) gives
\[
 xh(y)+yh(x)-h(xy)=\sum_{n\ge2}(x-x^n)(y-y^n)/(n(n-1)).
\]
Consequently \(0\le D_0(x)\le x^2\) and Cauchy–Schwarz followed by independence gives \(u_0\ge2qe-(\int\sqrt{D_0}\,d\mu)^2\).

For \(x\le0.9\), \(D_0(x)\le h(x)^2\). Through \(1/2\) use \(h(x)\ge2x\log2\). Otherwise let \(r=1-x,\ t=\log(1/r)\). We have
\[
 D_0(x)\le r[2\log2-r(t+\log2+1-r/2)],\qquad h(x)\ge r(t+1-r)
\]
from \(\log(1-r/2)\le-r/2\) and \(-\log(1-r)\ge r\). The function \(r[(t+1-r)^2+t+\log2+1-r/2]\) has second derivative \((1+2r)(-2t-1+3r)/r<0\) on \([0.1,0.5]\). Its endpoint values exceed \(2\log2\), checked rationally below.

For \(x>0.9\), \(D_0(x)/(1-x^2)\le\log2-(1+\log10)(1-x)/2\le x^2\log2\), with the endpoint by limit. For \(x\ge y\) we have \(m=x(1-y)/(1-xy)\le x\), so \((1-xy)f_0(m)\ge(1-y)f_0(x)\). For \(x\ge y>0.9\) the squared ratio is \((1-2xy/(1+x))/(1-xy)^2>4\). Indeed it is increasing in \(xy\) at fixed \(x\) on \(xy\le x\), and increasing in \(x\) at fixed \(xy\), so use \(xy=0.81,x=0.9\). Also \(f_0(x)/(1-x)\) is increasing. Thus the left side covers the sum of \((1-y)f_0(x)\) when \(x>0.9\) and the reversed term when \(y>0.9\). Use continuity at endpoints. Averaging, then using the square with denominator \(4(1-q^2)\), proves
\[
 L_0+k_0R_0\ge \alpha_0 u_0+\eta S_0^2,\quad
 S_0=\int_{x>0.9}\sqrt{D_0(x)}\,d\mu,\quad
 \eta=\frac{8(1-q)}{3(1+q)\log2},\qquad \alpha_i=k_i+3/4 .
\]

In experiment 1, dropping the nonnegative increment and divergence terms with actual prior gives \(L_1+k_1R_1\ge\alpha_1 u_1\). For \(t>0\) the positive function \(e^t h(e^{-t})=t+1-\sum_{n\ge1}e^{-nt}/[n(n+1)]\) is concave. Its logarithm is concave, and subtracting \(t\) preserves concavity. The midpoint inequality implies \(h(xy)\ge\sqrt{h(x^2)h(y^2)}\) including endpoints. By (1),
\(u_1\ge(\int\sqrt{h(x^2)}\,d\mu)^2\).

Let \(a=\sqrt{\alpha_0}\int\sqrt{D_0}\,d\mu,\ b=\sqrt\eta S_0,\ c_1=\sqrt{s\alpha_1}\int\sqrt{h(x^2)}\,d\mu\). The possible loss from \(2q\alpha_0e\) is bounded by \(a^2-b^2-c_1^2\). If positive, its square root is at most \(\sqrt{1+U^2+V^2}\,a-Ub-Vc_1\) by Cauchy–Schwarz on the three components (square root, \(b,c_1\)). Take \(U=2.1,V=1.8\). The integrand of this last upper bound is at most \(3.7h(x)\). To see this, the coefficient on \(\sqrt{D_0}\) before subtraction is below \(3.62\), sufficient for \(x\le0.9\). For \(0.9<x<1\) use
\[
 D_0\le(1-x^2)\log2,\quad
 h(x)\ge r(t+0.9),\quad
 h(x^2)\ge(1-x^2)(t-\log(1+x)+x^2)>(1-x^2)(t+0.1).
\]
Here \(U\sqrt\eta>2.06,\ V\sqrt{s\alpha_1/\log2}>0.432\). After division by \(h(x)\) an upper bound is
\[
 \frac{1.18\exp(t/2)}{t+0.9}\left(1.56-0.432\sqrt{t+0.1}\right)_+ .
\]
For \(t\ge14\) it vanishes. On each tenth from \(2.3\) to \(14\) use the left endpoint except for the exponential, bounded by \(1.05132^{i+1}\) on \([i/10,(i+1)/10]\). The rational script checks the resulting comparisons by squaring only positive sides. It uses \(0.693<\log2<0.694\) by the odd atanh series with a geometric tail, and \(\exp(1/20)<1.05132\) by bounding each factorial after the linear term below by two. The 46th power of this upper bound is below ten. All endpoint tests above are included. At \(x=1\) the integrand vanishes. Therefore the loss is at most \(3.7^2e^2\). The script verifies \(2q\alpha_0-3.7^2/10000>D+\epsilon\), proving (2) including zero.

### From \(1/10000\) to \(0.366\)

Use a common continuous, linearly interpolated \(\sigma\). The node tests give \(0\le\sigma(x)\le0.9h(x)+0.1x\) throughout by concavity. Therefore \(m=\int\sigma\,d\mu\in[0,0.39]\). Select a plane containing \(m\), with its own grid refining the common grid, and a fixed \(\lambda\). Write
\[
 P(x,y,a,b)=c_0+c_1(x+y)+c_2xy+c_3(a+b)+c_4(xb+ya)+c_5ab .
\]
Here coefficients are local to the plane. For \(a=h(x),b=h(y),r=\sigma(x),t=\sigma(y)\), set
\[
 B=P+c_6(r+t)+c_7(ry+tx)+c_8(rb+ta)+c_9rt+W(x)(y-q)+W(y)(x-q).
\]
All node functions including \(u,v\) of (3) are linearly interpolated. Independence gives the mean by substituting \(q,q,e,e,m,m\) for \(x,y,a,b,r,t\) and dropping the last two terms. The coefficients \(c_5,c_9\le0\) give separate concavity after subtracting the target. All four endpoints in the two means are checked.

For each closed rectangle of adjacent grid intervals a different fixed positive prior for each experiment is allowed. The coefficient \(c_3+c_4y+c_5h(y)+c_8\sigma(y)\) of \(h(x)\) is convex between nodes and is checked to be at most \(k_0+3/4\). Thus in \(J_0+sC-B\) the coefficient remaining on \(h(x)\) is at least \(k_0-3/4\), and in \(J_1-C\) it is \(2k_1\). The only other nonlinear dependence in (8) on \(x\) is \(-(k_b-3/4)h(xy)\). Since \(h(x)-h(xy)\) is concave in \(x\) by \(y/(1-xy)\le1/(1-x)\), both gaps are separately concave. This includes the other direction by exchange. The four vertex checks on each rectangle suffice for (3).

## 5. The high-entropy calculation

For \(0.366\le e\le0.674\) choose an entropy interval containing \(e\). Jensen and the checked \(h(q)\le0.674\) ensure coverage. The symbols are the \(2^{40}\) equally spaced points in \([0,1)\). In each forecast rectangle take a cut \(b\), with \(2^{40}b\) integral, and an amplitude \(\gamma\in[0,1]\). The conditional densities relative to uniform are
\[
 \ell_0=1,\quad \ell_1=\ell_2=1-\gamma+\gamma\,1_{z<b}/b,\quad
 \ell_3=1-\gamma+\gamma\,1_{z\ge b}/(1-b).
\]
When \(\gamma=0\) all densities are one. Otherwise \(0<b<1\). The table also gives positive weights \(z_j\) for the labels and a real feature \(f\) per rectangle. The letter \(z\) without subscript in the densities denotes a symbol.

For two rectangles take four variables \(p_i\in[0,1]\) indexed by \(\{1,2\}^2\). Put \(\beta=1/(4k)\). A pattern of zeros and ones has factor \(K\) equal to the product of \(p_i^\beta\) at its ones and \((1-p_i)^\beta\) elsewhere. Write \(K_*\) for all ones and \(K_{ab}\) for a singleton at \((a,b)\) or for all zeros if either index is 3. Use the norm
\[
 N=\max_p\left(z_0z'_0K_*+e^{ff'}\sum_{a,b=1}^3z_a z'_b
             \langle\ell_a,\ell'_b\rangle K_{ab}\right),
\]
where the brackets average products on the symbol space. If every norm is at most one, we have \(L+kR\ge E J\) with
\[
 J=2k\left(H(\pi)+\sum\pi_j\log z_j\right). \tag{9}
\]
Indeed, at fixed histories insert the actual \(p_i\). Before symbol averaging, divide each term by the alphabet size and regard it as a weight on \((S,S',M_i)\). Their sum is at most one. Actual outcomes have positive weights almost surely. In the expected negative log score the pattern factors give \(4\beta L\), label weights give \(-2E\sum\pi_j\log z_j\), and densities with the alphabet factor give \(2H(M_i\mid P)-\log D_i\). Finally \(-E[(1-T)ff']\le0\) by the posterior square. Comparing conditional entropy with this score proves (9).

For the entropy interval \([l,r]\), let \(V=V_+-V_-\), \(Q=lV_+-rV_-\) for nonnegative interpolated \(V_\pm\). Set
\[
 B=P+W(x)(y-q)+W(y)(x-q)+V(x)h(y)+V(y)h(x)-Q(x)-Q(y).
\]
Its product mean dominates \(P(q,q,e,e)\), since \(eV-Q=(e-l)V_++(r-e)V_-\ge0\). Check \(c_5\le0\) and the two endpoint means. The coefficient \(c_3+c_4y+c_5h(y)+V(y)\le2k_0\) follows from the node checks by convexity. Hence \(J_0+sC-B\) is separately concave using \(H(\pi_0)=h(x)+h(y)\). The pivot is a grid node, so the four probabilities are separately affine on each rectangle. Entropy is concave on the simplex, proving separate concavity of \(J_1-C\).

Let \(d_{b,I}\) be the exact minimum of the corresponding four corner gaps before rescaling, on rectangle \(I\). Replace its \(z\) vector by \(z\exp[-d_{b,I}/(2k_b)]\). This subtracts the gap minimum, giving (3) by separate concavity. Homogeneity leaves the requirement on original weights
\[
 2k_b\log N(I,I')\le d_{b,I}+d_{b,I'}. \tag{10}
\]
Lower bounds on these minima suffice on the right. The minimum over the entropy intervals in a block uses the same interval on both sides of the rectangle pair.

In both numerical ranges one may choose any incident rectangle on a boundary. A transposed rectangle uses the transposed labels 1 and 2. Within a diagonal square the given order works throughout. In the high range permuting either rectangle's arms only permutes the pattern variables and transposing the pair exchanges the two rectangle roles. Thus the lower triangle of rectangles and all unordered pairs including self-pairs cover every test. One must keep the same trial on all four corners during each test.


## 6. Checking (10) on a continuum

Combine terms of the norm according to their patterns. Denote the all-ones coefficient by \(a_*\), the all-zeros coefficient by \(b_0\) (five terms), and the singleton coefficients in row-major order by \(b_1,\ldots,b_4\). The five \(b\)'s include the exponential. A direct count gives the overlap \(1-\gamma\gamma'+\gamma\gamma' u\), with \(u\) as follows.

* For two lower intervals use \(1/\max(b,b')\).
* For two upper intervals use \(1/(1-\min(b,b'))\).
* For lower against upper use \((b-b')_+/(b(1-b'))\).

If either amplitude vanishes the overlap is one. Increasing any coefficient only increases the norm. We use strictly positive upper bounds, allowing logs even for missing patterns.

Give trial mass \(t\) to all ones, and split the remainder according to a probability vector \(m=(m_0,\ldots,m_4)\). Apply the variational formula in `1. For fixed masses the log factors for variable \(p_i\) are maximized at \(p_i=u_i=t+(1-t)m_i\) by binary divergence. Hence the log norm is bounded above by the maximum of
\[
 \Phi=h(t)+(1-t)H(m)+t\log a_*+(1-t)\sum_jm_j\log b_j-\beta\sum_{i=1}^4h(u_i).
\]
For any positive reference distribution specified by \(t^*,m^*\) with \(0<t^*<1\), write \(o=t^*/(1-t^*)\). First retain only the all-ones indicator and, on its complement, the indicator of singleton \(i\). Then merge the successes. The divergence chain rule and (5) give
\[
 \sum_i d(u_i\|u_i^*)\le 4d(t\|t^*)+(1-t)\sum_{i=1}^4 d(m_i\|m_i^*)
 \le 4d(t\|t^*)+2(1-t)D(m\|m^*).
\]
Write \((a,b)=(382,125)\) or \((17,5)\) in experiments 0 and 1 respectively, so \(k=a/(4b)\), \(\beta=b/a\), \(2b\le a\le4b\). Expand
\(-h(u_i)=u_i\log u_i^*+(1-u_i)\log(1-u_i^*)+d(u_i\|u_i^*)\).
Use \(H(m)+2\beta D(m\|m^*)\le-\sum m_j\log m_j^*\), expand the binary divergence in \(t\), and bound the linear average over \(m\) by its largest coefficient. Since \(u_i^*=(o+m_i^*)/(1+o)\), this gives
\[
\begin{aligned}
 a\Phi&\le tL_A+(1-t)L_B-(4b-a)h(t),\\
 L_A&=a\log a_*+b\sum_{i=1}^4\log((o+m_i^*)/o),\\
 L_B&=b\sum_{i=1}^4\log(1-m_i^*)+
 \max\left\{a\log(b_0/m_0^*),
 \ \max_i\left[a\log(b_i/m_i^*)+b\log\frac{o+m_i^*}{1-m_i^*}\right]\right\}.
\end{aligned}
\]
For each fixed reference the displayed bound is convex in \(t\). Its endpoint values on any subinterval therefore suffice. The required upper threshold is \(2b\min_{\text{planes}}(d_{b',I}+d_{b',I'})\), with \(b'\) denoting the experiment. Start on \([0,1]\). If the test fails, bisect and require both children to pass, possibly with different references. A failed test at depth 31 terminates with failure. This proves (10) for all patterns, including boundary maximizers.

## 7. Data and integer replay

`cert.txt` is whitespace-separated decimal integers. Counts have no scale. Lists are in increasing index order. Define \(G=10^9,\ P=10^{12},\ U=2^{40}\) in this section. Divide raw entries by the indicated scales. Each grid is a strictly increasing list of \(n\) entries at scale \(G\), including zero and one.

1. Read a size, the common grid and the array of \(\sigma\) values at scale \(P\). Read the number of low planes. Each plane gives a size, two endpoints for the mean of \(\sigma\) and \(\lambda\) (these three at scale \(G\)), its grid, ten polynomial coefficients, then the three arrays \(W,u,v\) at its nodes. Coefficients and arrays have scale \(P\). Every fine grid contains the entire common grid. Evaluate \(\sigma\) by exact linear interpolation enclosed by intervals, never by fitting a new function. Check consecutive coverage starting at zero and ending at least at \(0.9(0.366)+0.1q\).
2. Read the number of high blocks. Each gives a size, the rate in thousandths, a plane count and the grid. The pivot must occur. Each plane gives \(l,r\) in thousandths, six polynomial coefficients and five node arrays \(W,V_+,V_-,u,v\), again at scale \(P\). Intervals join consecutively from \(0.366\) past or to \(h(q)\).
3. Within each high block after the planes, read first experiment 0 then experiment 1. For each, enumerate \(i=0,\ldots,n-2\) and inside this loop \(j=0,\ldots,i\). These are the left node indices on the two axes. Each cell gives four \(z\)'s and the cut at scale \(U\), the amplitude at scale 1024 and the feature at scale \(10^8\). Require end of file after the last block. The rates and block endpoints in `2 describe these actual data. The proof permits any checked rate in \([0,1]\).

Arithmetic details for `verify.cpp` follow.

* Intervals are inclusive with denominator \(S=2^{45}\). `fl` corrects truncation toward zero to floor for positive denominators, and `ce` negates floor on the negative. Products take all four endpoint products. Signed right shift in C++20 implements floor division by powers of two. `root` applies integer square root to the scaled endpoints multiplied by \(S\), with one extra upper unit. Each bit is retained precisely when its trial square fits. A lower endpoint may be clipped at zero for a known nonnegative radicand. In `Small`, \(-\log z\ge1-z\) gives another lower bound before taking the square root. Each prior uses positive integer numerators strictly below \(U\) for \(t,s_1\), with \(s_2=1-s_1\). Logarithms of products are split where necessary. The zero cases in binary entropy are exact. For high vertex scores intersect probabilities with \([0,1]\) and drop a nonnegative entropy term if its interval touches either endpoint. Only the resulting lower bound is used.
* `logpt` normalizes the argument to a binary exponent and a mantissa in \([1,2)\). Let \(R=8192\). The base points \(1+j/R\), including two, have log given by \(2\sum_{i\ge1,\ i\ {\rm odd}}v^i/i\), \(v=j/(2R+j)\), by integration of the geometric series. The tail after 39 is at most \(2(1/3)^{41}/(41(1-1/9))<1/S\). Round outwards at each step and add one upper unit. With mantissa \(m\) and lower base point \(y\), scaled alike, the residual uses \(v=(m-y)/(m+y)\le 2^{-14}\). Keep \(\lfloor2Sv\rfloor\) and add seven upper units, since \(2S(2^{-14})^3/[3(1-2^{-28})]<6\). Add the signed exponent times the interval for \(\log2\). Monotonicity then gives `ln` on positive intervals.
* `high_coefficients` evaluates the endpoint polynomial minus \((D+\epsilon)e\) exactly in units \(1/(13\cdot4\cdot10^{24})\). Indeed \(q,e\) have numerators \(1196589,2000j\) over \(2000000\) at endpoint \(j/1000\). Before the last factor 13, \(De\) contributes \(7241\cdot10^{18}j\) units, and after it \(\epsilon e\) contributes \(5\cdot26550632383127709j\). Equality is allowed. Other mean and curvature checks use outward intervals.
* `weights` rounds the six coefficients **before** the common exponential upwards in units \(1/U\). With raw product \(xy\), the constant overlap term is \(\lceil xy/U\rceil\), the pure overlap term \(\lceil xy n/d\rceil\) for overlap \(Un/d\). The mixture is rounded up again with nonnegative integer weights summing to \(2^{20}\). `Norm` adds \(aff'\) rounded up to \(L_B\), so its sign causes no issue. Every log with a minus sign uses a lower bound. `hdown` uses upper logs for a lower bound on endpoint entropy. Both tangent odds and all five reference masses are positive rationals at scale \(U\), the last mass filled by subtraction. The two values in `margin` are lower bounds on the threshold minus the convex bound in units \(1/(US)\). The printed gap divides by \(U\) rounding down.
* The only floating-point searches propose priors and references. Candidate fractions are range checked, and the complete inequalities using them are evaluated with integers. Failure to find sufficient references cannot produce success. Each thread owns its statistics and handles different outer indices via an atomic counter. Results are read after joining and the triangular pair count is checked.
* For magnitude checks, `fit` caps stored scaled interval endpoints and rounded masses in absolute value at \(2^{61}\). Thus signed wide products of interval endpoints fit within \(2^{122}\), and the square root input is at most \(2^{106}\). Normalized mantissas use unsigned 64-bit values in \([2^{62},2^{63})\), so their sum fits. Coefficient inputs are bounded by \(500P\), keeping exact polynomial sums with the factor 13 below \(2^{100}\). Weight products with a cross numerator are at most \((4U)(2U)U=2^{123}\). Amplitude averaging uses at most \(2^{20}\) times a capped mass. Feature multiplication \(aS10^{16}\) is below \(2^{109}\). Odds are capped at \(2^{61}-U\). Even using the stored cap for all logs, the tangent sums have magnitude below \(2^{76}\) and endpoint multiplications and differences below \(2^{119}\). All these operations widen before large products. There are at most 800 nodes in a low grid and 250 in a high grid. Even a complete depth-31 tree for every unordered pair of at most 31125 cells would give fewer than \(2^{61}\) visits per block and experiment. Narrow operations such as doubling the root lower estimate input \(S-\text{arg.r}\) are within signed range. The verifier rejects bad denominators, invalid logs, unproved comparisons and out-of-range inputs.

The finite tests thus establish (2) on the full range, including for arbitrary forecast laws arising from the common input. Adding over coordinates gives
\[
 \bar H(U_0)+k_0H(G_0)+s[\bar H(U_1)+k_1H(G_1)]
 \ge (D+\epsilon)H(X). \tag{11}
\]


## 8. From arbitrary input words to all family sizes

Adjoin the empty set if necessary. This preserves union closure and can only decrease frequencies. Write \(N\ge2\) for the resulting number of rows, \(n\) for the size of their union, \(p_i\) for the column frequencies and \(h_*=\log N\). Set
\[
 \delta=\epsilon/A,\qquad r=1-\delta.
\]
Suppose \(p_i\le c/r\) for every \(i\). We construct inputs depending on two positive integers \(m,k\) (here \(k\) counts masks).

Choose one type for a whole word. With probability \(r\) it is normal and consists of \(m\) independent uniform rows. With probability \(\delta\) it is fixed and consists of \(m\) empty rows. Add two groups of 11 tag bits once for the whole word. For the fixed type make the first group all ones and the second all zeros. For the normal type independently in each group choose a uniform subset of size four or five for the ones. If the corresponding fixed bit is \(b\), choose size five with probability \(11(c-b\delta)/r-4\), strictly between zero and one. Thus every tag bit has probability \(c\) of being one. In a two-word union the first group is full exactly when at least one type is fixed, since \(5+5<11\). The second group is empty exactly when both are fixed. Hence the union determines the fixed count \(C\).

Independently of rows and types draw independent masks \(B_{ij}\), \(1\le i\le n,\ 1\le j\le k\), with
\[
 \Pr(B_{ij}=0)=q/(1-rp_i)\in[q,1].
\]
Replace the bit \(R_{\ell i}\) by the \(k\) bits \(R_{\ell i}\lor B_{ij}\) using the same masks for all \(m\) rows. The resulting word \(X\) with tags has omission probability \(q\) everywhere. Condition on the type and masks. Except on an event of probability at most \(nc^k\), each point has a zero mask somewhere, so all underlying rows are recoverable with this information. Thus
\[
 H(X)\ge r(1-nc^k)m h_* .
\]

For experiment \(b\), let \(d_b\) denote the probability both original words have fixed type. Type is determined by the tags. PSD on the completed words applied to the centered type indicator gives \(d_b\ge\delta^2\), and \(d_0=\delta^2\) by independence. The repeated pair has the same \(C\) since it has the same union. For each realization, \(C^2\) out of four cross choices have both types fixed. The average probability is therefore
\[
 E(C^2/4)=(\delta+d_b)/2
\]
since \(E C=2\delta\) and \(\Pr(C=2)=d_b\).

Augment each sampled word by a draw of its latent variables from the original conditional law given that word, independently given all the words. This preserves the one-word generation law and independence of the two augmented original words in experiment 0. To upper bound output entropy, disclose the two types, tags and masks at cost at most \((2nk+46)\log2\). Given this information the output is determined by the sequence of unmasked original unions, one per row. There are at most \(N^m\) sequences by closure, and just one if both types are fixed. No closure of the tagged words is needed. Hence
\[
 \begin{aligned}
 H(G_b)&\le(1-d_b)mh_*+O(nk+1),\\
 \bar H(U_b)&\le(1-(\delta+d_b)/2)mh_*+O(nk+1).
 \end{aligned}
\]
In experiment 0 conditional on two normal original words and the disclosed information, the original rows are still independent uniform rows. Write \(h_0\) for the entropy of the union of two such rows. There is a point with \(0<p_i<1\), since the union is nonempty and the empty row is present. Its union frequency \(2p_i-p_i^2\) exceeds \(p_i\). The union law thus differs from uniform on the family, so \(h_0<h_*\). Subtract \(r^2m(h_*-h_0)\) from the upper bound for \(H(G_0)\).

Use these estimates in (11), divide by \(m\), let \(m\) tend to infinity at fixed \(k\), then let \(k\) tend to infinity for this fixed family. With \(1-\delta^2=r(1+\delta)\) and \(1-(\delta+\delta^2)/2=r(1+\delta/2)\) we obtain
\[
 (D+\epsilon)rh_*\le r(D+A\delta)h_*-k_0r^2(h_*-h_0).
\]
This contradicts \(A\delta=\epsilon\). The rational checks in `lift_verify.py` include the tag parameters, coefficients and simplification of \(c/r\) to the fraction in `1. Strictness follows for every finite family in the statement. \(\square\)

