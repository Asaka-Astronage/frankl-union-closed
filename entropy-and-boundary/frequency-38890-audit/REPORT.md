# Phase 17 hostile audit of the Phase 16A lower bound

**AUDIT_PASS_NO_GAPS_FOUND**

I found no counterexample or missing implication in the argument for a frequency **strictly greater than .38890**. My decision concerns the fixed lower certificate in Phase 16A sections 1–6. It carries no priority claim, no endorsement of a claimed optimum for the comparison games, and no claim of formal verification. The inputs to this decision are the mathematical analysis below and a separate, exhaustive check of the numerical certificates. Sampling is useful for finding errors and cannot establish the universal inequalities.

**Public edition.** The original manifest was checked before editing. The published checker verifies the separately pinned [public manifest](../frequency-38890/SHA256SUMS), including the proposal sources. The mathematical verifier sources and numerical inputs listed in the original manifest are byte-identical. The public report and shell entry point have updated literature, links and interpreter selection. The original summary is omitted. References to the 26 top-level files and to the original manifest below describe the archived audit.

## What was tested

I read `REPORT.md` and `TLDR.md` and inspected the requested source files including the optional comparison and census programs. All source line references below point into the sibling [candidate package](../frequency-38890/REPORT.md). The independent checker and the log are in Phase 17. The source manifest is pinned by SHA-256 `8af2be609b1d3e97f487b1a0b376a264663fabf50f78aa5f946ebe32e9923c91`. The script checks the 26 top-level entries before and after the run. It never invokes the source shell script, which would write into Phase 16A.

| Attempt to falsify the proof | Result |
|---|---|
| Lose the deletion prefix or exhaust every coordinate | Both fail by the reverse order, the positive-entropy chain and the product fit |
| Leak future mask information or lose a cross-entropy term | The two orders serve different chains. The rank channel uses the conditional mixture |
| Break the count reserve or a rounded-law dual | 4 × 345,696 pairs and 260,103 leaf-node inequalities passed |
| Double-spend the receipt, mark a dependent triple or miss an exterior rate | One charge survives the accounting. All 189 exterior leaves passed |
| Exploit a shared directed-rounding error | Integer intervals, independent log series and exact chord cross-products give a second proof of the signs |
| Obtain negative slack by singular laws, posterior disclosures or actual families | No reproducible failure. See §6 for sample sizes, tolerances and scope |

I use natural logs. \(X,Y\) are independent uniform family members. Presence is the set bit, \(x\) is a conditional **omission** probability, \(m=Ex\), \(e=Eh(x)\). Keep \(p=.38890,\ s=1-p=.61110,\ \gamma=2s-1=.22220,\ T=8.59,\ \theta=.523,\ r=1-\theta,\ a=1/8,\ A=h(a)/\ln2\). Then
\[
 B=T-1+2sa/\gamma,\qquad L=\gamma T=1.908698,\qquad M_e=T+a(1-\gamma)/\gamma.
\]
These are the values in `params.py` 1–10 and `exterior.py` 8–12. I use \(p_c\) or \(p'\) locally for count probabilities. Where a symbol has multiple local meanings I restore its definition.

## 1. Deletion and a nonempty surviving panel

### 1.1 The incidence step

For a family of size \(N\) there are at most \(2^N\) incidence patterns. If arbitrary ground sets are allowed, first represent each nonempty pattern by one element. This preserves distinctness of members, all unions and the frequency of each retained element. A zero pattern can be dropped. This supplies the finite-coordinate convention implicit in the deletion algorithm even for infinitely many identical coordinates.

For a removed coordinate \(j\), some retained maximal representative \(k\) satisfies \(X_j\le X_k\) pointwise. When \(X_k=0\) the bit is forced. Otherwise its entropy is at most \(\ln2\). Thus
\[
 H(X_j\mid\text{others still present})\le H(X_j\mid X_k)
 \le \Pr(X_k=1)\ln2\le .38890\ln2<.295 .
\]
This holds at the cap itself. An identical coordinate costs zero and so does an unused coordinate. The dominator need only remain until this particular deletion. The empty set and the top member cause no exception. A coordinate constant at presence one already contradicts the cap. For \(N=2\) closure forces a chain and an element of its difference occurs in half the family. More generally the projection map commutes with union. Multiplicities after projection give the pushforward law, so replacing it by the uniform law on distinct projected words would be an error. The proof retains multiplicities.

### 1.2 Both passes and both endpoint limits

Writing \(c=.91\), differentiation gives
\[
 \chi'(x)=\ln\frac{1-cx}{1-x},\qquad
 \chi''(x)=\frac{1-c}{(1-cx)(1-x)},\qquad
 (h+\chi)''(x)=-\frac{1}{x(1-cx)}.
\]
The curvature ratio is \(.09x/(1-.91x)\le1\). At zero the limits of \(\chi,\chi',\chi''\) are \(0,0,.09\). At one they are \(-(.09/.91)\ln .09,+\infty,+\infty\), with \(\chi''\sim1/(1-x)\). The derivative of \(h+\chi\) is \(\ln((1-cx)/x)\), tending to \(+\infty\) and \(\ln .09\). Both functions extend continuously, which suffices for Jensen even with atoms at the endpoints.

Coarsening replaces the forecast by its conditional expectation. It fixes \(m\ge s>0\), raises \(e\) and lowers \(\psi=E\chi/m\) weakly. After the .295 pass no remaining entropy can drop back to .295. The last pass stops with \(e>.330\) or \(\psi\le.103\) on every survivor, as well as \(e>.295\). Either disjunct persists under every smaller conditioning set. Equality at .103 stays on the allowed side. If deletion order is \(j_1,\ldots,j_d\), the read \(V,j_d,\ldots,j_1\) precedes \(j_k\) by exactly \(V\cup\{j_{k+1},\ldots,j_d\}\). A later deletion cannot change that prefix. The deleted domains are \(e\le.09\), \(.09\le e\le.295\), or \(.09\le e\le.330,\ \psi\ge.103\). Overlap is harmless.

### 1.3 Product fit, including the covariance sign

Let \(a_0(x)=h(x)/x\) on \((0,1]\). It decreases from infinity to zero since \(a_0'=\ln(1-x)/x^2\). For \(e>0\) there is one \(q\in(0,1)\) with \(a_0(q)=e/m\), and \(e\le h(m)\) gives \(q\ge m\). Under \(d\nu=x\,d\mu/m\) the zero atom disappears. For \(0<y\le1\) the derivative of \(b\mapsto a_0(y a_0^{-1}(b))\) at \(b=a_0(x)\) is
\[
 \frac{\ln(1-xy)}{y\ln(1-x)}
 =\sum_{k\ge1}\frac{x^k/k}{-\ln(1-x)}\,y^{k-1}.
\]
Its derivative in \(x\) is \(\operatorname{Cov}(k,y^{k-1})/x\le0\), by the two-copy covariance identity. The series differentiates absolutely on compact subintervals. As \(b\) decreases in \(x\), the displayed derivative increases in \(b\). Convexity extends to \(b=0\) by continuity, including \(y=1\). First average over \(x\) at fixed \(y\), then over \(y\) at fixed \(q\). This gives
\[
 u=m^2 E_{\nu^2}a_0(xy)\ge m^2 E_\nu a_0(qy)\ge m^2 a_0(q^2).
\]
The expectations are finite by the original bounded entropies or by the first inequality. No call to \(a_0(0)\) is required. If \(e=0\) the support lies in \(\{0,1\}\), hence \(u=0\). The optional fit endpoint is \(q=1\). The case \(m=1\) is included and \(q=0\) is impossible.

### 1.4 The monotonicity estimate

Set \(v=1-x,\ J=-\ln v,\ J_2=J-\ln(1+x),\ K=\ln(1+x)-vJ\). Multiplying \(R'=(a_0(x^2)/a_0(x))'\) by \(x^3a_0(x)^2\) gives
\[
 xJ a_0(x^2)-2J_2 a_0(x)
 =2(-\ln x)K-v^2 JJ_2/x .
\]
On \(x\ge.8\), \(K'=1/(1+x)+J-1>0\), so \(2xK\ge1.6(\ln1.8-\ln5/5)>.42\). Also \(J_2\ge0\) and with \(c=\ln1.8\),
\[
 vJJ_2\le e^{-J}J(J-c)\le e^{-J}(J-c/2)^2
 \le4e^{-2}/\sqrt{1.8}<9/22<.42 .
\]
The last maximum is at \(J=2+c/2\), since \(J\ge\ln5>c/2\). Use \(\sqrt{1.8}>4/3,\ e^2>22/3\) for the strict rational bound. Now \(-\ln x\ge v\) proves the sign. I also checked the derivative after removing \(v\) at 22,001 rates approaching one.

The independent bounds are \(s a_0(.83)>.33565309\) and \(sR(.83)>1.00127642\). Thus \(0<e\le.330\) implies \(q>.83\) and \(u/e\ge mR(q)>1\). If \(V\) were empty, giving both native prefixes in the union chain would yield \(H(X\vee Y)\ge\sum_i u_i>\sum_i e_i=\ln N\). At least one \(e_i\) is positive. Closure bounds that union entropy by \(\ln N\), a contradiction. This argument does not assume that a particular coordinate survives.

## 2. Conservation, visible words and public records

### 2.1 Accounting and equation (2)

Write \(P=\mathcal L(X_V)\), \(H_E=H(X_E\mid X_V)\), \(Z=X\vee Y,\ G=Z_V,\ K=X_V+Y_V\). \(G\) is a function of \(K\). To form \(U\), sample a receipt \((K,Z_E)\), then three independent full pairs conditional on it, then unite their first visible arms. For \(W\), sample the independent mask \(M\), draw the trace from the \(P\)-marginal on the copied sites and draw two independent native completions. The conditioning must use native fibre weights. Each completed word has a full extension. Their unions, including any selected orientation of the returns, have full extensions by repeated union-closure. Hence \(G,U,W\in\operatorname{supp}P\) almost surely.

Every visible word \(v\) in that support has \(NP(v)\) full extensions. Consequently \(C_Q=E_Q\ln(NP(v))\), \({\rm CE}(Q,P)=\ln N-C_Q\), and \(H_E=\ln N-H(P)\). For \({\rm TC}(D\mid R)=\sum H(D_i\mid R)-H(D\mid R)\), set
\[
 K^*=A(2{\rm TC}(X_V)-{\rm TC}(K))-{\rm TC}(U\mid K).
\]
With weights \(w_G=B,w_W=L,w_U=1\), the terms in \(S=\sum w_Q({\rm CE}(Q,P)-H(P))-K^*\) cancel those in \(X_E^*=\sum w_Q(C_Q-H_E)+K^*\) separately. This is an identity without inequalities or a uniformity assumption on \(P\).

At predecessors \(S_0\), write \(D=K_{S_0},Y'=U_i,V'=U_{S_0}\). Native independent omission forecasts \(x,y\) give \(p'=xy,\ b=x+y-2xy\). Given \(D\), the three count probabilities are \((\hat p',\hat b,1-\hat p'-\hat b)\), with hats denoting conditional means. At a split the simultaneous swap of the two arms of any one full pair preserves the receipt. Conditional iid returns therefore give omission probability \(a\) for \(U_i\) even given the entire receipt. At counts 0 and 2 the probabilities are 1 and 0. No site-to-site independence is implied.

The ordered native bit pair has entropy \(2h(m)\), and given its sum the residual is \(2m(1-m)\ln2\). Thus
\[
 O=2m(1-m)\ln2-2e+H(K_i\mid D)=2(h(m)-e)-I(K_i;D).
\]
Data processing on the pair of bits and its two native prefixes gives \(0\le O\le2\ln2\). Summing yields \(2{\rm TC}(X_V)-{\rm TC}(K)\).

The channel just established gives \(H(Y'\mid K)=H(Y'\mid K_i)=H(Y'\mid K_i,D)\). Subtract the expansion of \(H(K,U)-H(K)\) in coordinate pairs from the sum of these single-site entropies. The summand becomes
\[
 H(K_i,Y'\mid D)-H(K_i,Y'\mid D,V')=I(K_i,Y';V'\mid D).
\]
Splitting first at \(Y'\) restores \(H(Y'\mid D)\) from \(H(Y'\mid D,V')\). With \(f\) the native prefix forecast, the other terms in the cross-entropy expansion are exactly
\[
 B E d(\hat p'\Vert f(G_{S_0}))+
 E d(\Pr(Y'=0\mid D,V')\Vert f(V'))+I(K_i;V'\mid D,Y').
\]
They are nonnegative and finite by support. In particular the sign of \({\rm TC}(U\mid K)\) in \(S\) is positive. What remains is \(D_{S_0}=B[Eh(\hat p')-e]+Eh(\hat p'+a\hat b)-e-AO\). This rules out a hidden independence assumption in (2).

### 2.2 What the observer can know in equation (3)

Fix priorities, breaking ties deterministically, and reveal mask bits from high to low. For word entropy read copies in decreasing priority followed by late sites in increasing priority. Just before the focal mask bit, \(A_0\) is the higher-priority copied set. The late predecessor set is the union \(S_1\) of \(A_0\) with **every** lower-priority site, whatever its future mask. The actual copied set away from the focal bit is \(C\), with \(A_0\subseteq C\subseteq S_1\). Thus both possible predecessor sets for (2) are fixed, and the expected read is \(\theta D_{A_0}+rD_{S_1}\). The order is independent of the native, count and returned words.

Use \({\rm CE}(W,P)\ge H(W\mid M)+I(M;W)\). Conditional on the complete mask, copied terms cancel against the native chain. At late sites the two histories given the trace are conditionally independent. Giving them to the observer produces \(r(u_C-e_S)\), where \(u_C\) uses two independent forecasts at \(S_1\) in the same trace cell.

For the separate mask-information chain, priorities are independent of \((M,W)\). At a fixed record project \(W\) to its earlier copied values and focal bit. The earlier values have the native marginal independent of the focal mask and of future masks. Given them, a copy has omission probability \(Q_A\). In the late case first integrate over both the additional trace and its random set, giving \(E[Q_C^2\mid X_{A_0}]\). Binary mutual information gives exactly the expected \(J_\theta\) in (3). Conditioning additionally on \(C\) in this channel would give an unjustified gain. There is no such conditioning in the proof. The independent finite test also computes this channel from the full joint law of \((M,W)\) and compares it to the forecast mixture.

### 2.3 Rebuilding the stopped step

Let \(t\in[.523,.523001]\), \(r_t=1-t,\ y_*=EQ_C^2,\ d=r_t(m-y_*)\). For \(w=x(1-x)\), \(h(x)\) as a function of \(w\) has derivative \(2\operatorname{atanh}(u)/u,\ u=|1-2x|\). Its power series in \(u^2\) has positive coefficients and \(u^2=1-4w\). Thus the function is increasing concave, including the central derivative limit 2. Jensen and (1) give
\[
 m-y_*=EQ_C(1-Q_C)\ge .08676(1-.08676),\quad
 m-y_*\le m(1-m),
\]
because \(h(.08676)<.295\). Also \(s\le m<.91324<.914\) by symmetry of entropy. These bounds are for the entire record average even if individual copied values have zero entropy.

Let \(R_0\) denote earlier values and \(Y\) the focal omission. The gain over \(J_t(m,y_*)\) equals \(I(M_i;R_0\mid Y)\) since \(M_i\) and \(R_0\) are independent. The unconditional output omission probability is \(m-d\). Bayes gives copy probabilities \(a'=tm/(m-d)\), \(b'=t(1-m)/(1-m+d)\) at the two outputs. For fixed earlier values let \(q=Q_A,\ \xi=\Pr(Y=1\mid R_0)\). Write the conditional divergence against the product of the output law given \(R_0\) and this public posterior, then merge the two late outcomes by log-sum. The resulting objective is
\[
 f(q,\xi)=r_t\ln\frac{r_t}{(a'-b')(a_*-\xi)}
 +tq\ln\frac{tq}{a'\xi}
 +t(1-q)\ln\frac{t(1-q)}{b'(1-\xi)},\quad
 a_*=\frac{1-b'}{a'-b'},\quad b_*=\frac{r_t}{t}.
\]
Here \(a'-b'=td/[(m-d)(1-m+d)]>0\). The inequality \(a_*>1+b_*=1/t\) reduces to \([r_t(1-m)+d](m-d)-d>0\). The derivative in \(d\) is \(-(1+r_t)(1-m)-2d<0\). At maximum \(d\) the expression is \(r_t m(1-m)[m-r_t(1-m^2)]>0\), checked at the worst \(m=s,t=.523\).

The objective is strictly convex in \(\xi\) in the interior. The equation \(f_\xi/t=b_* /(a_*-\xi)-q/\xi+(1-q)/(1-\xi)=0\) gives
\[
 q=g(\xi)=\xi+\frac{b_*\xi(1-\xi)}{a_*-\xi},\qquad
 g'=1+b_*-\frac{b_*a_*(a_*-1)}{(a_*-\xi)^2}
 \ge1-\frac{b_*}{a_*-1}>0 .
\]
This maps the closed unit interval onto itself. Use the continuous endpoint minima. Write \(F(q)=f(q,g^{-1}(q))\). At \(q=m,\xi=m-d\) all probabilities match, so \(F(m)=F'(m)=0\). Differentiating the minimized objective gives
\[
 F'/t=\ln\frac{q b'(1-\xi)}{(1-q)a'\xi},\quad
 \frac{q(1-q)F''}t
 =1-\frac{q(1-q)}{g'(\xi)\xi(1-\xi)}
 =\frac{b_*\xi(1-\xi)}{(a_*-\xi)^2-r_ta_*(a_*-1)}.
\]
Indeed \(g'-q(1-q)/[\xi(1-\xi)]=b_*(1+b_*)\xi(1-\xi)/(a_*-\xi)^2\). The denominator is positive by \(g'>0\). With \(C_*=a_*^2-r_t a_*(a_*-1)\), \(C_*-(2a_*-1)=(a_*-1)[t a_*-1]>0\). The sign polynomial of the derivative is \(C_*(1-2\xi)+(2a_*-1)\xi^2\), strictly decreasing from positive to negative on \([0,1]\). There is one peak.

Compare \(F\) to \(t\rho d_{\rm bin}(q\Vert m)/L\), \(\rho=.016\). The difference and derivative vanish at \(m\). If its curvature were negative there, it would be negative to at least one endpoint, forcing a negative value there. Otherwise convexity on the middle superlevel interval and concavity on the tails reduce the check to the endpoints. At zero and one the minimized divergences are \(d(t\Vert b')\) and \(d(t\Vert a')\). Binary divergence as a function of its first argument has second derivative at least 4 and vanishes to first order at equality. Hence the factor 2 in the squared-distance bound. Both absolute distances increase with \(d\).

For \(d_0=r_t(.08676)(.91324)\) I bounded the two quotients \(2Lt d_0^2\) divided respectively by \((1-m+d_0)^2[-\ln(1-m)]\) and \((m-d_0)^2[-\ln m]\). All 303 closed thousandths from .611 to .914 and the full \(t\) interval give a lower bound \(>.01653639\), matching `local.py` 7–18. Averaging uses \(E d(Q_A\Vert m)=h(m)-e_A\). This proves (4). The separate 145-digit differentiation used the smaller root of the quadratic for \(\xi\), with maximum relative error below \(5.4\cdot10^{-66}\) over 1,680 interior evaluations.

### 2.4 Combining the reads

Let \(D_0=B(h(s^2)-h(s))+h(s^2+2as(1-s))-h(s)\), and \(\Phi(x)=.5(.09-x)_+\). The paid comparison after (4) is
\[
 \theta D_{A_0}+rD_{S_1}+LJ_\theta(m,y_*)+rL(u_C-e_S)+\theta\rho(h(m)-e_A).
\]
In \(\theta E_*+rY_*\) the two \(D_0\) terms cancel. The only additional term is \(\theta(E\Phi(Q_A)-E\Phi(Q_C))\le0\) by the tower property and convexity. The \(L/r\) and \(-\theta/r\) multipliers in \(Y_*\) are required.

## 3. Count envelope, common cells, rounding and the local cover

### 3.1 Deriving (5) and attacking its domain

In this subsection \(p\) denotes the count-zero probability. The ternary entropy is \(h(p)+(1-p)h(b/(1-p))\). Substitution into (2) gives the expected value of
\[
 (B-A)h(p)+K_0(p,b),\quad K_0=h(p+ab)-A(1-p)h(b/(1-p))
\]
less \(\beta e+2Am(1-m)\ln2,\ \beta=B+1-2A\). For the fine pair \(2\sqrt p(1-\sqrt p)\le b\le1-p\) by AM–GM and \((1-x)(1-y)\ge0\). Put \(v=b/(1-p),\ z=p+ab,\ D_a=A-a,\ M_h=B-A\). At fixed \(p\), the second derivative in \(b\) is
\[
 -a^2/[z(1-z)]+A/[(1-p)v(1-v)]\ge 4D_a/(1-p).
\]
Indeed \(z\ge av,\ 1-z=(1-p)(1-av)\ge(1-p)(1-v)\). This bound holds throughout the open physical interval, even below the fine edge.

Minimize \(K_0-\ell b\) on the fine interval to define \(\phi_\ell\). At \(p=u^2,\ b=2u(1-u)\), \(v=2u/(1+u)\). Substituting into \(a h'(z)-A h'(v)\) gives
\[
 d_e(u)=D_a\ln\frac u{1-u}+A\ln2+a\ln\frac{1+(1-2a)u}{2a+(1-2a)u}.
\]
The derivative of the last term is greater than \(-a/u\) by discarding the positive first fraction. Since \(A>2a\), the edge derivative strictly increases. The signs at .55 and .7 bracket all four slopes. At the upper edge the derivative tends to \(+\infty\) for \(p<1\). At \(p=0,b\downarrow0\) it tends to \(-\infty\).

The Hessian of the perspective in direction \((1,b')\), combined with the output entropy, gives
\[
 -\frac{(1+ab')^2}{z(1-z)}+\frac{A(b'+v)^2}{(1-p)v(1-v)}.
\]
In the interior an affine trial path through the minimizer with \(b'=-v\) majorizes the value function with equality at that point. Its curvature is negative. Along the active edge \(b'=1/u-2,\ b''=-1/(2u^3)\). After multiplying by \(p(1-p)\), the positive term is \(A(1-u)/(2u)\). The negative magnitude is at least \((3/4)^2\,2u/(1+u)\) since \(1+ab'\ge3/4,\ p/z\ge2u/(1+u),\ (1-p)/(1-z)\ge1\). The comparison is strict at .55 and improves. Add the nonpositive unscaled term \((d_e-\ell)b''\). At the join the edge derivative in the minimized variable vanishes, giving matching first derivatives. Continuity at 0 follows by minimizing a continuous function over continuously varying compact intervals, and both entropy terms and the tilt vanish at 1. This proves concavity of \(\phi_\ell\) and \(K_\ell=M_h h+\phi_\ell\).

**The coarse edge is genuinely unsafe.** In the randomized check 10,208 of 16,000 cells lay below it. When \(p=E[p'\mid D]\), the shortfall in \(b\) is at most \(2(\sqrt p-E[\sqrt{p'}\mid D])\). Compare the tangent remainders of \(-2\sqrt z\) and \(-h(z)\) about \(p\). Their second-derivative ratio is \((1-z)/(2\sqrt z)\), decreasing. On either side of \(p\) the ratio of first derivative increments is the weighted average of that ratio over the interval between \(p,z\), with positive weight \(-h''\). It decreases as \(z\) increases. Repeat with the absolute first increments as weights for the tangent remainders. The maximal ratio at zero is \(\sqrt p/[-\ln(1-p)]\), giving exactly
\[
 2(\sqrt p+(z-p)/(2\sqrt p)-\sqrt z)
 \le \frac{\sqrt p}{-\ln(1-p)}d(z\Vert p).
\]
The linear part disappears on averaging. For \(p=0,1\) the fine probability is constant and no correction is due.

If the optimum is interior, it also minimizes on the full interval. Otherwise the possible loss at the coarse point is bounded by its shortfall times \(d_e-\ell\) by convex support. Since \(A\ln2+a\ln4<.57\), \(d_e-\ell\le D_a[-\ln(1-u)]\). All 350 closed tiles on \([.55,.9]\) give \(u[-\ln(1-u)]/[-\ln(1-u^2)]<1.5\). Above .9 use \(J=-\ln(1-u)\ge\ln10>3\ln2\) and \(J-\ln(1+u)\ge2J/3\). The Jensen gap in \(M_h h\) equals \(M_h E[d(p'\Vert p)\mid D]\), which covers the loss as \(M_h>1.5D_a\). Concavity of \(\phi_\ell\) and \(E\hat b=2m(1-m)\) now give
\[
 D_{S_0}\ge E K_\ell(xy)+2m(1-m)(\ell-A\ln2)-\beta e.
\]

### 3.2 Source kernel and independent pair verification

In `kernel.py` 11–37 the dimensions, signs and edge tests match the preceding hypotheses. Lines 27–30 are extra scalar checks. The direct 350-tile reserve test already suffices. Lines 38–54 use .3025 because \(.55^2=.3025\). Above it the code still requires a proved nonnegative derivative at the lower edge. At one it returns the exact limit. Otherwise a binary search proposes \(v\in(0,1)\). For a trial \(b=(1-p)v\), the global lower parabola with curvature \(4D_a/(1-p)\) has minimum
\[
 (K_0-\ell b)_{\rm trial}
 -\frac{1-p}{8D_a}(a h'(z)-A h'(v)-\ell)^2 .
\]
It bounds the constrained minimum from below even when the trial is outside the constraint. Binary rounding in the proposal cannot certify a sign. No closeness assumption is used.

Lines 55–74 verify \(c_\ell<\phi_\ell(0)\) and minorize \(\phi_\ell-c_\ell\) by the chord to \(10^{-8}\) on the small interval. The subsequent chords minorize \(K_\ell-c_\ell\), including negative slopes. Lines 76–95 bracket the exact product, select the last segment at 1, round the slope down and use an upper horizontal displacement for a negative lower slope. A nonnegative lower slope uses a lower displacement. Division is by a positive exact decimal. All three weighted squares and the diagonal sum are bounded above.

I used 19,598 different product knots, evaluated the strong-convexity bound directly down to the minimum positive product, and used exact integer barycentric cross-products for each chord. Both slack columns below give conservative lower bounds for the minimum in (7). Differences between the two columns arise from the meshes.

| \(\ell\) | P16 replay | Independent | Pairs |
|---|---:|---:|---:|
| .570 | .000002712 | .000004658 | 345,696 |
| .605 | .000002729 | .000004672 | 345,696 |
| .680 | .000002764 | .000004701 | 345,696 |
| .780 | .000002647 | .000004963 | 345,696 |

### 3.3 Joint information tangent and the common-cell inequality (6)

The fixed-input channel information \(J_\theta(x,y)=h(\theta x+ry)-\theta h(x)-r h(y)\) is convex in the pair by joint convexity of divergence, since both joint and product-reference laws vary affinely. Its gradient at \((s,y_0)\) is \((\alpha,-rk)\), where \(k=h'(y_0)-h'(z_0)>0,\ \alpha=\theta(h'(z_0)-h'(s)),\ z_0=\theta s+ry_0\). The constant is \(c_J=J_\theta(s,y_0)-\alpha s+rk y_0\). This tangent uses the record mean of \(Q_C^2\).

For each of 59 distinct calibrations the independent checker verifies \(0<y_0<s,\ t>0,\ \delta=.5\theta/(rL),\ v^2=t^2-.09\delta>0\) and \(F(.37)>t^2\) for \(F(z)=h(z)-kz\). For \(q=t\) or \(v\), let \(z_q\) be the larger crossing in \(x\) of \(F(x^2)=q^2\). Up to that crossing \(F(x^2)\ge0\) by concavity from zero. Set \(r_q(x)=|\sqrt{F(x^2)}-q|\) there and zero above. Thus \(A_q(x)-q^2=F(x^2)-r_q(x)^2\).

For \(w>0\),
\[
 e^w F(e^{-w})=1-k+w-\sum_{n\ge1}\frac{e^{-nw}}{n(n+1)}
\]
is concave by the second derivatives of the terms and is log-concave where positive. Removing the linear contribution \(w\) in the logarithm proves \(F(xy)\ge\sqrt{F(x^2)F(y^2)}\) below the crossings, with zero treated by continuity. Hence the defect \(F(x^2)+F(y^2)-2F(xy)\) is at most \((r_q(x)+r_q(y))^2\). For \(x\le y\) and \(y\ge z_q\) the defect derivative in \(y\) is \(2[y^2 F'(y^2)-xy F'(xy)]/y\). The function \(zF'(z)\) starts at zero, is nonnegative up to the maximum of \(F\) and decreases thereafter since \(F'+zF''<0\) there. Therefore this derivative is nonpositive. Compare to \(y=z_q\) if \(x\le z_q\), and to \(y=x\) otherwise. This handles also negative values of \(F\) beyond the crossing.

At fixed \(m_c=Ex\), expand the iid product expectation as
\[
 (1-k)m_c^2-2m_c E(x\ln x)-\sum_{n\ge2}(E x^n)^2/[n(n-1)] .
\]
The series converges uniformly and the functional is concave in the law at fixed mean. Subtracting \(E[A_q-q^2]\) preserves this. On a finite support a minimum occurs at an extreme law, with at most two atoms since any three positive masses admit a two-sided perturbation preserving total and mean. For weights \(b,1-b\) the gap is at least
\[
 b r_q(x)^2+(1-b)r_q(y)^2-b(1-b)(r_q(x)+r_q(y))^2
 =(b r_q(x)-(1-b)r_q(y))^2 .
\]
The finite result suffices after rounding. Arbitrary-law extension follows also from continuity and successively finer mean-preserving meshes.

For \(m_c\ge.09\) use \(q=t\). Below .09 take \(q=v\), so \(-v^2-\delta(.09-m_c)=-t^2+\delta m_c\). Take the smaller of \(A_t(x)\) and \(A_v(x)+\delta x\) pointwise to obtain \(H(x)\). Average over cells, using \(E[xy\mid\text{cell}]=m_c^2\), to get (6). In `local.py` 32–56, \(.708^2=.501264>1/2\) places a point strictly beyond the maximum in the squared argument. A proved \(F(x^2)<q^2\) then selects the upper crossing branch. At 1 the sign is automatic since \(F(1)=-k\). Else the code requires nonnegativity before taking the root, and \(2q\sqrt F\le F+q^2\) is always safe there. A negative lower endpoint cannot silently authorize a square root. My implementation also checks positivity of all supplied \(t\) explicitly.

### 3.4 Rounding the law and deriving (8)–(9)

Between adjacent nodes \(l,u\) choose \(u\) with probability \((x-l)/(u-l)\), and \(l\) otherwise. This works on the first and last intervals including the adjoined zero and the stored one. Use independent rounding in each arm conditional on the original rates. The common trace cell mean \(Q_C\), its square and the overall mean stay fixed. Since \(K_\ell\) is concave, \(K_\ell(xy)\) is separately concave. Also \(\partial_x^2 h(xy)=-y^2/[xy(1-xy)]\) in the interior for \(y>0\), with constant zero for \(y=0\) and continuous endpoint extension. Thus both product expectations decrease weakly. Crucially, apply (6) to the rounded conditional law. No concavity of \(H(x)\) is required. The early hinge is affine within every rounding interval since .09 is a node.

On an interior interval the entropy chord loss is at most \((u-l)^2/[8\min\{l(1-l),u(1-u)\}]\) by the interpolation remainder. At the first endpoint the chord loss is the mutual information between the selected node and its Bernoulli output. Implement the channel by an independent flag of probability \(u\) revealing the node index, otherwise output zero. Showing the flag raises information and gives the upper bound \(u\ln2\). Complement at the other end. `local.py` 19–31 covers every interval. I obtained a maximum below .000002107 versus \(\epsilon=.0000025\). Concavity of \(h+\chi\) pays for the entire increase in the feature numerator out of the entropy loss.

Define \(\nu_i=x_i\mu_i^{\rm round}/m\) on the 831 positive nodes. Its mass is one. \(1-mE_\nu(1/x)\) is the zero atom, and \(mU_h=mE_\nu h(x)/x\) is the rounded entropy. Thus \(c_e-\epsilon\le mU_h\le e\le mU_h+\epsilon\), with \(c_e=.33\) or \(.295\). On the second branch \(E_\nu\chi(x)/x\le.103+\epsilon/s\). Both domains are closed enlargements. In (7) multiply by \(x_ix_k/2\) and average, retaining \(c_\ell\) on zero pairs. Half the iid squared difference becomes a variance. For each axis with mean in \([l_j,u_j]\),
\[
 E_\nu(f_j-l_j)(f_j-u_j)=\operatorname{Var}_\nu(f_j)+(E_\nu f_j-l_j)(E_\nu f_j-u_j)\le\operatorname{Var}_\nu(f_j).
\]
The coefficients are nonnegative. This proves (8) without any eigenvalue claim.

Normalize the four kernel weights and, independently, the late channel weights. Let \(b_*\) denote the mixed bracket of (8), \(D_*=2(\bar\ell-A\ln2)\), \(z=1/m\), and let \(H_*\) be the target floor. Put \(\beta'=\beta+\rho\) early or \(\beta+L\) late. Dividing the excess by \(m^2\) turns the tilt into \(D_*(z-1)\), the entropy cost into at worst \(-\beta'(zU_h+\epsilon z^2)\). Add \(v_0 z[(c_e-\epsilon)z-U_h]\le0\) at the actual \(z\). With \(C_0=\bar c-H_*-\beta'\epsilon+v_0(c_e-\epsilon)\), the expression is
\[
 Cz^2+P_0z-D_*+E_\nu b_*-(\beta'+v_0)zU_h+zE_\nu V_0+
 {\bf1}_{\rm early}\rho z^2 h(1/z).
\]
The early hinge is \(.045-.5m E_\nu\min(1,.09/x)\) including the mass at zero. In the late calculation the term \(-Lk y_*\) from the information tangent and the subtracted hinge combine with \(Lu_C\) exactly as in (6), with \(H(0)=0\). These substitutions give the following coefficients.

| Case | \(C\) | \(P_0\) | \(V_0(x)\) |
|---|---|---|---|
| early | \(C_0+.045-D_0\) | \(D_*\) | \(-.5\min(1,.09/x)\) |
| late | \(C_0+\theta D_0/r+L\overline{(c_J/r-t^2)}\) | \(D_*+L\bar\alpha/r\) | \(L\bar H(x)/x\) |

### 3.5 The derivative and leaf checks

In `local.py` 59–91 all multipliers are nonnegative integers before scaling and all normalized combinations have positive total. A zero weight skipped at line 79 is checked by counting positive entries. The channel lower ordinate is frozen once. The differentiated function is the same lower function used at the endpoint. Holding \(\nu\) fixed, the derivative contains \(2Cz+P_0\), bounded on \([1,1/s]\). The original \(U_h\ge(.295-\epsilon)/m\ge.295-\epsilon\) remains fixed.

* Early, \(V_0\le0\) and \((z^2h(1/z))'=2zh(1/z)-h'(1/z)\le2\ln2/s-h'(.914)\) on the actual segment. The .914 bound need only hold from the original \(z\) to \(1/s\).
* Late, split off \(-4U_h\), paying the rest using \(\max_i[V_0(x_i)-(\beta'+v_0-4)h(x_i)/x_i]\). Omitting the positive channel term would invalidate this step. Lines 94–101 include it.

The derivative is negative, so evaluate at \(1/s\) even if that endpoint is infeasible. After multiplying by \(s^2\) the constant is \(C+sP_0-s^2D_*+{\bf1}_{\rm early}\rho h(s)\). Lines 103–115 add \(s^2 b_*(x)+sV_0(x)-s(\beta'+v_0)h(x)/x\) and dual multiples of \(s/x-1,\ \chi(x)/x-.103-\epsilon/s\) when enabled, and each \(l_j-f_j,f_j-u_j\). The expectations are nonpositive for the original law, including \(sE_\nu(1/x)\le mE_\nu(1/x)\le1\). No endpoint feasibility was assumed. The early slope uses an upper bound inside the negative multiple.

Lines 116–132 split one coordinate at an interior midpoint, visit both closed children, and check every node in every leaf. The root \([-1.3,1.9]\times[-.4,.6]\times[-1.5,.3]\) contains every axis value. The independent implementation mixed the axis prices before accumulating the diagonal and cross terms.

| File | Leaves | Positive-node tests | Excess greater than | Derivative below |
|---|---:|---:|---:|---:|
| tree10 | 70 | 58,170 | .0000101154 | −1.93102 |
| tree11 | 73 | 60,663 | .0000101154 | −2.10285 |
| tree00 | 91 | 75,621 | .0000013424 | −.91199 |
| tree01 | 79 | 65,649 | .0000013424 | −1.22194 |

The weighted **targets** equal \(.523(-.000276)+.477(.000356)=.000025464\) exactly. The strict leaf inequalities put the paid read strictly above this number, hence above .0000254. This distinction matters for the wording in §2.4. Nonemptiness now gives \(S>0\).

For the optional shifted cut the three nested subsets have probabilities \(tv,t,1-(1-t)v\) conditional on the priority fraction \(v\). Differences give the stated four regions. The marginal integral identity follows by the substitutions \(tv=\alpha\) and \(1-(1-t)v=\alpha\). At fixed record laws, \(D\) ranges from \(-(B+1+2A)\ln2\) to \((B+1)\ln2\). The information derivative in the cut is bounded by \(3+\ln2\) since the output argument is in \([s^2,.914]\). The late entropy difference costs at most \(\ln2\), and the rank bonus is nondecreasing. The coefficient of the cut shift is at most \(2(B+1+A)\ln2+L(3+2\ln2)<21.988\). Half the loss at \(10^{-6}\) leaves \(>.0000144\). The main theorem uses only the first cut.

## 4. Exterior chains, fibres and the continuous covers

### 4.1 Three chains, including (10)

For each deleted site the native pair histories have independent forecasts \(x,y\). Write \(u=Eh(xy),\ D_e=2me-u,\ Q^m=2(m-s)e\). Let \(R=(K,Z_E)\) be the receipt. Conditional divergence of the original full union \(Z\) relative to uniform \(X\) inside a visible fibre is its log size minus conditional entropy. Thus
\[
 \Xi=D_{\rm KL}(Z\Vert X)-D_{\rm KL}(G\Vert P)=C_G-H(Z_E\mid G)\ge0.
\]
Since \(G\) is determined by \(K\), \(H(Z_E\mid G)=H(Z_E\mid K)+I_0\), \(I_0=I(K;Z_E\mid G)\). Set \(\lambda=H(Z_E\mid K)-\sum u,\ \iota=I(X_V,Y_V;Z_E\mid K)\). Supplying the two full preceding histories in the union chain gives \(H(Z_E\mid X_V,Y_V)\ge\sum u\). Hence \(\lambda\ge\iota\ge0\) and \(C_G=\sum u+\lambda+I_0+\Xi\).

Every returned pair has the original independent-pair **marginal**. Let \(C_b\) be its two histories, \(B_b\) its current two bits, \(C^*=(C_1,C_2,C_3)\) and \(T_i\) the common union bit. Then \(H(T_i\mid C_b)=u,\ H(B_b\mid C_b)=2e\). In particular
\[
 z_i=I(T_i;C^*\mid C_b)\ge0,\quad
 d_i=\tfrac13\sum_b I(B_b;C^*\mid C_b)\ge z_i,\quad
 \nu_i=I(B_1;R\mid C_1,T_i)\ge0 .
\]
These are averaged informations. No pointwise entropy decrease for each realized history is asserted. Expanding the information of the complete exterior pair with \(R\) given its two visible words gives \(H(Z_E\mid X_V,Y_V)\). At each step \(I(B_1;R\mid C_1)=u+\nu_i\) since \(T_i\) is determined by either \(B_1\) or \(R\). Thus \(\sum\nu_i=\lambda-\iota\).

For ordered visible pairs \(H_b\), \(\Gamma=\sum H(H_b\mid K)-H((H_b)_b\mid K)\ge0\). The receipt is determined by each full pair. Conditional iid sampling gives joint full entropy \(H(R)+3(2H(X)-H(R))\). The visible joint entropy is \(H(K)+3(2H(P)-H(K))-\Gamma\). Their difference is
\[
 6H_E-2H(Z_E\mid K)+\Gamma
 =\sum_i H((B_b)_b\mid C^*)\le \sum_i[6e-3d_i-2(u-z_i)].
\]
To get the upper bound first give the common bit once, then use conditional subadditivity for the three pairs. Each pair term has lost one copy of \(H(T_i\mid C^*)\). Rearrangement gives
\(0\le\sum z_i\le\sum d_i\le3\sum d_i-2\sum z_i\le2\lambda-\Gamma\).
The signs of both \(\Gamma\) and the factor 2 are material.

### 4.2 Held term

For \(b_0=8h(1/8)/\ln8=1.44950518\ldots\), subtract \(\sum_j d(x_j\Vert1/8)\) from \(b_0D(x\Vert u_8)\). The constant cancels, leaving \(\sum f(x_j)\) with \(f(v)=(b_0-1)v\ln v-(1-v)\ln(1-v)\). Vertices and the uniform vector give equality. Any other boundary candidate has a positive coordinate strictly below one, and transferring infinitesimal mass to a zero decreases the sum since \(f'(0+)=-\infty\). At an interior minimum
\[
 f''(v)=(b_0-1)/v-1/(1-v).
\]
Two coordinates above \((b_0-1)/b_0\) would give a strictly negative two-coordinate direction. The remaining coordinates agree by stationarity and strict increase of \(f'\) up to this threshold. The threshold itself cannot coexist with another distinct stationary value. If all are on the lower branch they are uniform. On \((t,v,\ldots,v),\ v=(1-t)/7,\ t\ge1/8\), the derivative in \(t\) is
\[
 (b_0-1)\ln z+\ln(7/(z+6)),\quad z=t/v .
\]
Its derivative in \(z\) has numerator \((b_0-2)z+6(b_0-1)\) over \(z(z+6)\). Since \(8/7<b_0<2\), the original derivative starts at zero, rises and then falls to minus infinity. The minimum is at an endpoint. This proves the eight-point inequality, including the singular cases.

Conditional on \(K\), at each split the unique omitting orientation is uniform on eight choices by the three pair swaps. For each fixed orientation the divergence of its output from its product reference is conditional total correlation. Reveal the whole past orientation sequence in each chain term, increasing expected binary divergence by convexity. The eight-point bound now applies conditionally at each split. Nonsplits are deterministic. The orientation sequence together with \(K\) determines all three high pairs and conversely. Its product-reference entropy is \(3\sum_i2m_i(1-m_i)\ln2\), averaged over \(K\). Its conditional entropy is \(3[2H(P)-H(K)]-\Gamma\). Their difference is
\[
 3[2{\rm TC}(X_V)-{\rm TC}(K)]+\Gamma .
\]
All eight output divergences agree under full arm swaps, so divide by eight. Since \(b_0/8=A/3\), this proves \(K^*\ge-A\Gamma/3\).

### 4.3 Common fibre

The full common union lies in the native fibre over \(W\), so its exterior conditional entropy given \(W\) is bounded by \(C_W\). Give the mask, trace and both histories at each step. For a fixed trace the forecasts are iid from one law. Write \(g(x)=\sqrt{h(x^2)}\), let \(H\) be the high band and \(w\) the mass of its complement. On same-band pairs use \(h(xy)\ge g(x)g(y)\) from the log argument at \(k=0\). On cross pairs concavity from zero gives \(h(xy)\ge xh(y)\) for \(x\in H\). Put \(a_H=\int_H x,\ G_+=\int_H g,\ G_-=\int_{H^c}g\). The sum is at least
\[
 G_+^2+G_-^2+2a_H\int_{H^c}h.
\]
Cauchy and the entropy of the AND of independent bits give \(G_-^2\le w\int_{H^c}h(x^2)\le2w\int_{H^c}h\). Since \(w\le1-a_H\), the bound is at least \(G_+^2+G_-^2/(1-a_H)\). If \(a_H=1\), all mass is at one in \(H\), so the perspective has the closed value zero. For a fixed threshold, average the square and the convex quadratic perspective over traces, then take the supremum over thresholds. The averaged forecast law is native. Taking the high set empty includes the whole square. This proves \(C_W\ge\sum P_i^+\).

### 4.4 Returned fibre and the posterior term (11)

For any fixed choice of one arm per pair the full union is an extension of a visible word with law \(U\). Giving \(C^*\) includes this word and all preceding output bits. At a fixed history, let \(v_0=\Pr(T_i=0\mid C^*)\) and fix the designated pair. If \(T_i=1\), each pair has at least one presence. For the chosen union to omit, every pair must split and there is exactly one successful choice of arms. Thus the four extra events with designated arm \(\ell\) are disjoint, with masses summing to \(v_\ell\le w_\ell\), where \(w_\ell\) is that arm's sole-omission probability. The common \(v_0\) is added to every orientation.

For \(f(u)=h(v_0+u)-h(v_0)\), concavity gives \(f(m_j)\ge(m_j/M)f(M)\) when \(M=\sum m_j>0\). This is valid also for negative increments and across \(1/2\). At \(M=0\) equality holds. The two groups therefore contribute at least \(6h(v_0)+\sum_\ell h(v_0+v_\ell)\). Splitting off the two minima leaves
\[
 L_\ell=h(v_0+v_\ell)-\min\{h(v_0),h(v_0+w_\ell)\}\ge0
\]
by concavity on the segment. Denote the expected sum averaged over designated pairs by \(\mathcal L_i\).

Given \(C_b\) the pair law \(Q\) is product. Given \(C^*\) its posterior \(P'\) satisfies \(E[P'\mid C_b]=Q\). If a step weight vanishes or a rate is deterministic, each minimum dominates the posterior entropy of the union given the opposite arm. Indeed this conditional union is constant or equals the designated arm. Averaging loses at most one pair divergence per minimum by the information chain rule, leaving the required \(xh(y)+yh(x)\) with cost at most 2. In these cases \(j(x)j(y)=0\).

Otherwise let \(V_\ell\) be whichever of the arm or union realizes the minimum for the posterior. The sum of their entropies is the pair cross entropy under \(Q\) minus \(E_{P'}\ln f\) and two projected divergences, with \(f=Q(V_1)Q(V_2)/Q(B_b)\). Projection costs at most \(2D(P'\Vert Q)\). Jensen applied to \(fQ/P'\) gives \(E_{P'}\ln f\le D(P'\Vert Q)+\ln E_Q f\). For each choice the four-state sum cancels the denominator. The moments are
\[
 1,\qquad 1+(1-x)(1-2xy)\ \text{or its exchange},\qquad
 (xy)^2+3(1-xy)^2=1+2(1-xy)(1-2xy).
\]
The maximum is 1 for \(xy\ge1/2\), otherwise the last expression wins since \(2(1-xy)\ge1-x,1-y\). This uniform bound permits posterior-dependent choices.

Write \(V=(1-x)h(y)+(1-y)h(x)\), \(j(x)=w(x)\sqrt{(1-x)h(x)}\). On the seven step bands through .99, `scalar.py` 37–54 uses the lower product endpoint for the maximum log penalty below \(1/2\). Above that point the log penalty can be replaced by zero. Closed rectangles with the weight for that side are valid up to each break, with the next weight checked separately. I checked both orders, giving 76 nontrivial rectangles and least excess \(>.00560248\). In the remaining tail \(y\ge.99,\ .5\le x<.5/.99\), \(1-2xy\le1-y,\ 2(1-xy)\le1.01\). The log is therefore at most \(1.01(1-y)\). Meanwhile
\[
 (1-w(x)w(y))V\ge .8(1-.5/.99)(1-y)\ln100>1.01(1-y)
\]
for \(y<1\), with deterministic endpoints already handled. Thus the log costs at most \((1-w(x)w(y))V\). Averaging the pair cross entropy gives \(h(x)+h(y)\), and AM–GM gives \(w(x)w(y)V\ge2j(x)j(y)\). This proves (11) with exactly three divergences.

### 4.5 Receipt charge (12)

Averaging the two minima gives \(2me+J_i^+-3d_i\), \(J_i^+=2(\int j)^2\). Multiplication by \(a\) changes the six common entropies into \((1-2a)(u-z_i)\). Substituting \(2me=u+D_e\) gives a positive part \((1-a)u+aD_e+aJ_i^++a\mathcal L_i\) and losses \((1-2a)z_i+3a d_i\). Equation (10) pays these with \((1+a)(2\lambda-\Gamma)\). Replacing \(1+a\) by \(1+2a\) costs extra because \(2\lambda-\Gamma\ge0\). After the held term, \(1+2a-A/3>0\) remains on \(\Gamma\).

Direct substitution gives \(B+1-a=M_e+a,\ B+1+L=2s(M_e+a)\). Combining the three fibres and writing \(u=2me-D_e\) now yields
\[
 X_E^*\ge B(\Xi+I_0)+(B-2.5)\lambda+
 \sum_i[(M_e+a)Q^m+LP_i^+-M_eD_e+aJ_i^++a\mathcal L_i].
\]
Allocate \(\tau\nu_i\) once to the sites. The unallocated receipt is \(B(\Xi+I_0)+(B-2.5-\tau)\lambda+\tau\iota\), with \(B-2.5-\tau=.17755625562556\ldots\). The posterior penalty in (11) used \(d_i\) through (10). The charge for the marks below uses only the residual identity for \(\nu_i\). Both deductions are present simultaneously in the displayed accounting.

### 4.6 Marking and the high posterior tariff (13)–(15)

Integration of \(h'(z)=\ln((1-z)/z)\) around \(1/2\) with the constant fixed at 0 gives
\[
 h(z)=\sum_{k\ge1}\frac{1-(1-2z)^{2k}}{2k(2k-1)} .
\]
The series converges uniformly by summable coefficients. Each term is symmetric, concave and vanishes at the endpoints. For the first \(n\) terms, \(H_n'(0)=d_n=\sum_{k=1}^n2/(2k-1)\). The first term already gives strict concavity. In particular \(H_n(z)/z\) is strictly decreasing on \((0,1)\).

If \(v_0+v_\ell\le1-v_0\), every omitted term has nonnegative increment from \(v_0\) by symmetry and concavity. Thus \(L_\ell\ge H_n(v_0+v_\ell)-H_n(v_0)\). Express the first argument as \(v_0\cdot1+(1-v_0)v_\ell/(1-v_0)\) and use the tangent \(H_n(v_0)\le d_n v_0\). If \(v_0+v_\ell>1-v_0\) and \(v_0<1\), the tangent at one yields
\[
 (1-v_0)H_n(v_\ell/(1-v_0))\le d_n(1-v_0-v_\ell)< d_n v_0 .
\]
Here \(L_\ell\ge0\) suffices. At \(v_0=1\) the perspective is zero, \(v_\ell=0\), and the claimed lower bound is \(-d_n\). These cases exhaust (13), including \(v_0=0\).

At a marked history write the high rate as \(x\in(\eta,.9]\), low as \(y\in[0,\eta]\). Given union presence, the high sole probability is \(x(1-y)/(1-xy)\le x\), and the split probability is \((x+y-2xy)/(1-xy)\). The two partial derivatives of the latter are \((1-y)^2/(1-xy)^2\) and its exchange. Its maximum is \((.9-.8\eta)/(1-.9\eta)\), at most \(.868/.964<.901\) for the four menus. The strict lower/high split at \(\eta\) prevents duplicate events.

Condition on the receipt and the **separate** histories. Since each history is a function of its own return, conditional independence persists and each posterior depends only on the receipt and its own history. Given \(C^*\) and union presence, \(v_\ell/(1-v_0)\) on the all-marked event is therefore the conditional expectation of the product of one designated high sole and two split posterior probabilities \(t_b\). This expectation is over receipts. Jensen gives a lower bound by the mean \(H_n(\prod t_b)\), with \(1-v_0\) supplying the presence mass.

Write \(q=(\prod t_b)^{1/3}\). Below .901 use the ratio bound at \(.901^3\), discarding all divergence. Above .901, with native event probabilities \(r_b\),
\[
 \tfrac13\sum_b d(t_b\Vert r_b)\ge d(\bar t\Vert\bar r)\ge d(q\Vert.901).
\]
The first inequality is log-sum. The second uses \(\bar t\ge q\ge.901\ge\bar r\). The first-argument derivative is the log odds difference and the second-argument derivative is \((r-q)/(r(1-r))\) at \((q,r)\). Replacing a smaller native reference by .901 is safe only on this side, exactly where it is used. Zero-probability events follow by support or limits.

For (14) my checker uses the left endpoint for increasing KL and the right endpoint for \(H_n(q^3)-bq^3\), decreasing here. It checks the lower region separately. `exterior.py` 13–31 instead evaluates the entropy polynomial on the interval.

| \(\eta\) | \(n\) | \(b\) | Intervals | Minimum above |
|---|---:|---:|---:|---:|
| .005 | 16 | .740 | 17 | .0003072 |
| .010 | 8 | .724 | 23 | .0001489 |
| .020 | 4 | .687 | 25 | .0001361 |
| .040 | 2 | .620 | 23 | .0003201 |

Multiplying (14) by \(a\) gives coefficient \(a\,8\tau=\tau\) on the **average** of three divergences. Each is bounded by the divergence of the corresponding full pair posterior given its history, receipt and union bit, compared with the native law given its history and union bit. The projected event is chosen from that pair's own history for each fixed designation. Drop all other marking restrictions on the nonnegative cost. Integrating gives at most \(\nu_i\) per return before averaging. Averaging designation indices leaves the same bill.

Let \(A_\eta,D_\eta\) integrate \(1-x,x\) respectively on \([0,\eta]\), and \(C_\eta\) integrate \(x\) on \((\eta,.9]\). On the union-present receipt submeasure of mass \(1-m^2\), let \(t,z\) be the one-return probabilities of marked high sole and marked split, including the history event. Then \(z\ge t,\ \int t=2A_\eta C_\eta\) by the independent native marginal and both possible arm orderings. Conditional iid sampling gives
\[
 \int tz^2\ge\int t^3\ge (2A_\eta C_\eta)^3/(1-m^2)^2 .
\]
For \(m=1\) every selected mass vanishes, so take zero directly. For \(m<1\) weakening the denominator to \((1-s^2)^2\) is safe. The negative term in (13) costs at most the absence mass of a single marked pair \(2D_\eta C_\eta\). Since \(8a=1,\ 2a=1/4\), the result is
\[
 a\mathcal L_i+\tau\nu_i\ge
 b(A_\eta C_\eta)^3/(1-s^2)^2-(d_n/4)D_\eta C_\eta .
\]
Each support bounds the same nonnegative budget. Only a mixture of total weight at most one may be spent, as enforced by the checker.

### 4.7 Low tier, including the analytic tails

Expand \(h(x)=x-x\ln x-\sum_{k\ge2}x^k/[k(k-1)]\). The logarithmic terms cancel in
\[
 d_0(x,y)=xh(y)+yh(x)-h(xy)=\sum_{k\ge2}\frac{(x-x^k)(y-y^k)}{k(k-1)}.
\]
Thus with the corresponding vector \(v_x\), \(f=\|v_x\|\le x\), \(D_e=\|E v_x\|^2\le(Ef)^2\). The diagonal identity reduces to
\(f^2=(1-x)[(1+x)\ln(1+x)+(1-x)\ln(1-x)]\).
The bracket increases from 0 to \(2\ln2\), its derivative being \(\ln((1+x)/(1-x))\).

Use \(f_0=f/\sqrt{.192}\), \(s_0=.61,\ r_0=.09/s_0,\ u=.999,\ c=.18,\ \varepsilon=.109,\ b=.706,\ d=.1203,\ j_0=.331,\ k=6\). Below .05,
\(g^2\ge2x^2\ln20,\ h(x)\ge x\ln20\).
The scalar signs \(2(.192)\ln20>1,\ 2\ln20>j_0^2,\ \ln20>r_0\) imply \(f_0-g\le0,\ g\ge j_0 x,\ h-r_0x\ge0\). These imply all three required bounds even at zero. Above .9999, \(f^2\le2(1-x)\ln2\). With \(z=x^2\), \(-\ln z\ge1-z\) yields \(g^2\ge(1-z)[-\ln(1-z)+z]\). Cancel \(1-x\) before comparing. The sufficient inequality
\[
 b^2(.192)(1+x)[-\ln(1-x^2)+x^2]>2\ln2
\]
holds at .9999 and the left side increases. At 1 both functions vanish. Also \(g^2/x^2=a_0(x^2)\) decreases, giving \(g\le dx\) on the high band by the check at \(u\).

On the compact ranges `scalar.py` 12–23 bounds \(f_0\) from above using the left endpoint in \(1-x\) and right endpoint in the bracket. Independent retiling verified \((1+\varepsilon)g-f_0,\ c(h-r_0x)+g-f_0,\ (1+k)g-j_0x-kf_0\) positive on 1,163 low tiles and \(bg-f_0>0\) on 54 high tiles. The least lower bounds exceed \(7.78\cdot10^{-7}\) and \(1.16\cdot10^{-6}\) respectively.

Let \(a_0\) now denote the integrated high \(x\)-mass on \([u,1]\), and \(\Delta=\int_{x<u}(f_0-g)\). The inclusive threshold follows by approaching \(u\) from below. The zero-denominator case has already been handled. If \(\Delta\le(1-b)G_+\), then \(Ef_0\le G_-+G_+\). Otherwise \(\Delta>0,\ \Delta\le c r_0 a_0\) since \(e\le r_0m\), and \(\Delta\le\varepsilon G_-\), hence \(0<a_0<1\). Put \(y=G_+/G_-<\varepsilon/(1-b)\). The maximum \(M_0\) of \((1+\varepsilon+by)^2-y^2\) is at the right endpoint, because its vertex is farther right. If \(a_0\ge a_*=1-1/M_0=.42578125\), then
\((Ef_0)^2\le G_+^2+G_-^2/(1-a_0)\).

Otherwise \(z=\Delta/a_0\le cr_0<(1-b)d,\ G_+/a_0<z/(1-b),\ G_-\ge j_0(s_0-a_0)+ka_0z\). The 512 intervals times the two endpoints of \(z\) give
\[
 \frac{j_0(s_0-a_0)+ka_0z}{\sqrt{1-a_0}(1+\sqrt{1-a_0})}-\frac z{1-b}>.00618 .
\]
The expression is affine in \(z\) at fixed \(a_0\). Therefore
\(Ef_0\le G_-+\Delta+bG_+<G_-+a_0 z/(1-b)\le G_-/\sqrt{1-a_0}\).
This supplies the final step of `scalar.py` 24–36. Consequently \(D_e\le.192P^+\), and \(L-.192M_e>.17540719\). The low tier in (12) needs neither a mark nor an endpoint gain.

### 4.8 The projection bound and all nine derivatives

Put \(F=Ef,\ Q=\int_{(.02,.9]}x\). For \(F>0\), under the probability \(f\,d\mu/F\) the vector \(u_x=v_x/f(x)\) is unit length almost surely. The difference of \(u_{.94},u_{.76}\) has positive norm \(n_w=\sqrt{2-2d_0(.94,.76)/(f(.94)f(.76))}\), checked independently. Normalize that difference to \(w\). The scalar \(.055+\langle u_x,w\rangle=z(x)/f(x)\) has variance at most \(1-\|Ev_x/F\|^2\), by projection of the centered vectors. Multiplying by \(F^2\) yields
\[
 D_e\le F^2-F E R+Z_1^2,\qquad R=z^2/f,\quad Z_1=Ez .
\]
At zero \(f\) define \(z=R=0\). The case \(F=0\) is then equality. Also \(|z|\le1.055 f,\ 0\le R\le1.055^2 f\). Both roots \(F,Q\in[0,1]\) and a later \(Z_1\in[-2,2]\) are safe.

For the derivative audit of `exterior.py` 32–49 let \(j_b(x)=\sqrt{(1-x)h(x)}\) denote the unweighted basis function. Write \(\Pi(d)=[d(.94)/f(.94)-d(.76)/f(.76)]/n_w\). The nine derivatives in basis order are
\[
 \begin{array}{c|l}
 1&0\\
 x&1\\
 h&\ln((1-x)/x)\\
 f&[h(x)+x\ln(x/(1+x))]/f\\
 g&xh'(x^2)/g\\
 j_b&[(1-x)h'(x)-h(x)]/(2j_b)\\
 z&.055 f'+\Pi(y\mapsto h(y)+y h'(x)-y h'(xy))\\
 R&2zz'/f-(z/f)^2 f'\\
 \chi&\ln((1-.91x)/(1-x)).
 \end{array}
\]
For \(f\) differentiate \(2xh(x)-h(x^2)\) and use \(h'(x)-h'(x^2)=\ln(x/(1+x))\). The other roots follow by the chain rule. For \(z\) differentiate the deficit at fixed \(y\), then for \(R\) differentiate the quotient. The independent cover computes \(f'\) from the increasing bracket above and the deficit derivative from \(y\ln((1-x)/(1-xy))-(1-y)\ln(1-y)\), avoiding cancellation of \(x\ln x\).

The checker evaluated the source formulas against independent interval derivatives and 145-digit centered five-point differences of the defining values at 2,097 interior points. Maximum absolute error divided by \(\max(1,|{\rm estimate}|,|{\rm formula}|)\) was below \(7.6\cdot10^{-53}\) across all columns. At zero, the right derivatives in extended-real notation are \(0,1,+\infty,1,+\infty,+\infty,c_z,c_z^2,0\), where \(c_z=.055+\Pi(y\mapsto-(1-y)\ln(1-y))\). Here \(f\sim x,\ d_0(x,y)=-(1-y)\ln(1-y)x+O(x^2)\). At one the slopes are \(0,1,-\infty,-\infty,-\infty,-\infty,-\infty,-\infty,+\infty\). Indeed \(f\sim\sqrt{2\ln2(1-x)}\), \(d_0(x,y)=O((1-x)|\ln(1-x)|)\) at fixed interior \(y\), and \(j_b\sim(1-x)\sqrt{-\ln(1-x)}\). One-sided differences through distance \(10^{-32}\) checked these limits or the growth signs. The actual cover never differentiates across a singular endpoint.

### 4.9 Exterior duals and cell completeness

The exterior root uses \(F,Q\) above. `exterior.py` 51–84 decodes nonnegative integer multipliers at scale \(10^{-12}\), shrinks support weights by .9999999 and checks expenditures against \(L,a,1\) separately. The deleted-site lower bound is the expectation of one piecewise linear combination of the nine basis functions. My reconstruction used the following contributions, with all multipliers held fixed per leaf.

* Replace \(2(M_e+a)(m-s)e\) by \(.18(M_e+a)(m-s)\), using \(m\ge s,\ e\ge.09\). For each negative square \(-M_e x^2\) use \(M_e lu-M_e(l+u)x\) on its box, valid also for a signed \(Z_1\). Without a \(Z_1\) box use \(D_e\le F^2\). With the box add \(M_e F_{\rm lo}E R\).
* A lower and upper dual pair \(u,v\) for \(l\le E X\le h\) adds \(ul-vh+(v-u)X\), of nonpositive expectation. This reproduces lines 86–96 for \(m,e,F,Q,Z_1\). Use \(X=x\,{\bf1}_{.02<x\le.9}\) for the \(Q\) pair. The last feature multiplier in tree 1 contributes \(+\lambda_\psi(.103x-\chi(x))\), with the correct direction. The source appends two zeros, so `lm[-3]` selects the final actual entry both with and without \(Z_1\).
* The gate support at threshold \(t\) is \(2bG_+-b^2+2dG_--d^2(1-a_H)\), obtained by two square completions including the perspective. Switching a point from low to high adds \(2(b-d)g(x)+d^2x\) to the integrand. For \(b\ge d\), taking \(t=0\) is valid, with zero indifferent. Otherwise \(g(x)/x=\sqrt{a_0(x^2)}\) decreases to zero, so an interior crossing exists. A finite binary search need not locate it rigorously. **Every** fixed threshold gives a valid support, and the checker retests the final function including that threshold. My replay used a different 60-step selection. Endpoint tangents to \(2(Ej)^2\) are \(4r'Ej-2(r')^2\), with the step weight applied only to \(j_b\).
* For \(\eta\le.02\), \(C_\eta\ge Q_{\rm lo}\). For \(\eta>.02\) the lost integral is at most \(\eta\), and zero is a lower bound. For leakage use \(Q_{\rm hi}\) if \(\eta\ge.02\), else \(\min(1,Q_{\rm hi}+.02)\). With these bounds \(C_l,C_u\), put \(k=w b C_l^3/(1-s^2)^2\). A mark at tangent \(v\) contributes
\[
 -2kv^3+{\bf1}_{x\le\eta}[3kv^2(1-x)-w(d_n/4)C_u x].
\]
This follows from \(A_\eta^3\ge3v^2 A_\eta-2v^3\). It matches lines 108–115 with `jret=3` exactly. No extra factor of three is due.

Lines 116–141 test 0, 1, .02, .9, all band and menu endpoints and every selected threshold. On each intervening open interval the midpoint chooses the unique coefficient vector, also used on its closure to check the one-sided limits. A discontinuity's actual value has its own test. A valid derivative enclosure \(r_d\) gives the endpoint minimum if sign definite, or a lower bound from \(f_{\rm line}(m)+r_d([l,u]-m)\) by the mean-value theorem. Here \(m\) is the interval midpoint. Direct evaluation is always available. Failed derivative assertions only trigger further subdivision. Depth guards fail closed. Lines 142–152 introduce \(Z_1\) only once per path and put every split strictly inside its box. Setting the left upper and right lower endpoints to the same number covers both closed children. Independent traversal checked arity, active dimension, midpoint membership and both subtrees.

| Tree | Leaves | With projection | Point tests | Direct intervals | Centered intervals | Monotone intervals | Independent floor above |
|---|---:|---:|---:|---:|---:|---:|---:|
| ext0 | 45 | 37 | 697 | 598 | 2,998 | 59 | .00000231980 |
| ext1 | 144 | 136 | 2,406 | 1,442 | 22,079 | 976 | .00000105046 |

The source replay checked 11,401 and 65,242 points plus intervals, with minima above .00000111841 and .00000111852. The independent subdivision counts differ because the expressions, thresholds and enclosures differ. Both check the strict \(10^{-6}\) test everywhere. Lines 153–174 check prices and product-fit constants. The extra two-rate prints are diagnostic. Together with §4.7 and the unspent receipt this gives \(X_E^*\ge0\), contradicting \(S+X_E^*=0\) since \(S>0\). The hypothesis refuted was **all frequencies at most .38890**, which yields the strict conclusion.

## 5. Arithmetic, implementation and provenance

### 5.1 Directed Decimal operations

I traced `directed.py` 1–58 with its 50-digit, nearest-even context. The following conclusions apply to finite arguments in the certified domains with normal Decimal execution. An interval library cannot promise strict containment for every real input, exponent range or intentional exact endpoint.

| Operations | Audit |
|---|---|
| Initialization, conversion, negation | `D(str)` and integer conversion preserve the supplied finite decimals independently of context precision. The constructor rejects binary floats and reversed endpoints. `copy_negate` swaps endpoints without rounding. An interval is allowed to be a point. |
| Addition, subtraction, reversed forms | Endpoint addition is monotone. Moving each nearest result out one representable step encloses the exact sum, including cancellation to zero. Subtraction is addition after exact endpoint reversal and negation. |
| Multiplication | All four nearest corner products are considered, so either sign and straddling intervals are allowed. Expanding the extrema handles ties and rounded corner order. |
| `inv` and division | The lower endpoint must be strictly positive. Reciprocal reverses the endpoints, divides with the active precision and expands. There is no inverse of a zero-containing or negative interval in this implementation. All proof calls require positive divisors. |
| `sq` and `__pow__` | If the interval crosses zero, the lower square is exactly zero. Otherwise use the smaller endpoint square rounded outward. The upper square uses the larger. Nonnegative integer powers follow by repeated squaring and multiplication, with exact 0th power one. Dependency inflation cannot raise the lower enclosure. |
| `log` and `root` | Positive-argument Decimal ln and nonnegative square root use correctly rounded nearest results in this context. Both are monotone. A negative lower radicand can be clipped only with independent knowledge that the real quantity is nonnegative. Here the quantities are entropies, squared norms, positive calibration differences or known nonnegative products. A negative upper endpoint raises. |
| `hp`, `h` and `dh` | The source name `hp` means entropy at a point. It treats 0 and 1 exactly, otherwise encloses both log products, including the subtraction in \(1-x\). The range method intersects a known probability with \([0,1]\), takes the smaller endpoint lower bound, and includes the maximum at .5 when present. The derivative uses the log of a positive interval quotient, on interior arguments only. |
| `absmax`, cache and context | The census residuals have context-sized endpoints, so absolute values do not discard significant input digits there. The cached functions see the same precision throughout each verifier. The source wrapper unsets optimized execution and `params.py` rejects disabled assertions. |

For a nearest rounded nonzero scalar operation with finite adjacent representable values, the exact result lies between those neighbors. At zero the neighbors have opposite signs, including very small subnormals. The enclosure step still requires valid domains. Exact zero lower bounds, clipped ranges, powers 0 and 1 and exact input points need only weak inclusion. Arbitrarily close-to-one input beyond exponent capacity could make a subsequent positive logarithm fail its precondition. No such failure occurs here. A diagnostic exercised 39,996 containment comparisons and five rejected inputs, including signs, zero, \(10^{-1000}\), a 75-nine decimal below one, intervals crossing .5 and 0, and precision boundaries.

### 5.2 Exactness of noninterval computations

* The grid strings for rates and axes have maximum length 17 including signs and decimal points. Maximum coefficient length is 15 significant digits and all exponents are at least \(-14\). I checked the data themselves and the root ranges. At scale \(10^{28}\) the largest exact rate product has 29 digits. At scale \(10^{14}\) the largest absolute axis difference has 15. Thus `kernel.py` 83 and 90 are exact at precision 50.
* **Hardening opportunity.** The exponent check in `kernel.readcheck` alone would allow an axis with an arbitrarily long integer part. `local.gridcheck` supplies the required range bound in the combined run. The independent checker requires those ranges before checking any pair. There is no oversized entry in this certificate.
* **Hardening opportunity.** `local.channel` tests \(t^2-.09\delta>0\) without an explicit \(t>0\) guard. The proof uses \(t>0\). I checked all 59 calibrations, including the mixed rows. All have positive \(t\). The independent checker rejects nonpositive values.
* Midpoints and knots are selectable partition points, provided they are ordered and both sides are covered. Exact dyadic midpoints are used in the local trees. Exterior breakpoints additionally require an interior representative for each coefficient cell. The source gate search uses at most 55 binary halves, with endpoints near 1 sometimes rounded at precision 50. Distinct dyadic grid positions are separated by \(2^{-55}\), far above the rounding scale. The non-dyadic fixed cuts are short decimals and are also separated from unequal grid positions by at least \(2^{-55}/1000\) before rounding. Identical cuts are merged. The only dyadic fixed band among those in the search interior is .5, exact when generated. My independent checker asserts the strict interior property in its own partition. An approximate threshold need not equal the crossing.
* Entropy coarsening and dual coefficients are never decided by an optimizer. `scalar.extra` asserts a weaker cost check than the printed 21.988, and `exterior.prices` checks some signs against zero rather than the tighter printed slack. The tighter constants were independently verified. These are distinctions between printed diagnostics and enforced thresholds.

### 5.3 Independent engine and reproducibility

Run `./run.sh` here. It invokes the specified Python with bytecode off and both thread variables set to one. The completed run recorded in `audit.log` used Python 3.15.2, exited 0 in 127.24 seconds, and verified unchanged input hashes. The script accepts stage names, for example `./run.sh scalars kernel local exterior` for the independent numerical certificate. The standard library suffices for those stages. The full attack suite uses NumPy and SciPy in the specified environment. Inputs are read from the sibling Phase 16A directory. No search proposals, external papers, network services, solver output or preexisting logs are needed.

The independent arithmetic stores integer endpoints scaled by \(S=10^{72}\). Signed floor division and negated floor division implement the two directions. Power bounds use integer powers before division. For a square root of \(n/S\), integer square root of \(nS\) gives the lower endpoint, with the upper incremented precisely when the square is inexact.

Logarithms are independent of Decimal ln. Reduce the argument to \(2^k a/b\) with \(1\le a/b<2\), then factor \(a/b=(j/256)(256a/(jb))\), \(j=\lfloor256a/b\rfloor\). Evaluate \(\ln(A/B)=2\sum_{i\ge0}r^{2i+1}/(2i+1)\), \(r=(A-B)/(A+B)\). The table including \(\ln2\) uses 90 terms at \(r\le1/3\), residuals 16 at \(r\le1/512\). At guard scale \(10^{82}\) the omitted tail is below one unit by the checked geometric bound. A downward-rounded power recurrence loses at most \(\sum_{k\ge0}r^{2k}<2\) units, followed by less than one more per integer division. Including the factor 2 gives the conservative upper increment \(6n+1\). Negative exponents reverse the log-two endpoints. A separate 3,005-point test checked the enclosures against high-precision Decimal. The signs in the certificate do not use float formatting of the reported minima.

The independent proofs depend on the seven JSON files for the lower bound. The separate `directed_probe` executes the source interval class as a test subject. The last stage copies top-level JSON and Python files to a temporary subdirectory of Phase 17 and runs seven original programs there. Source results are cross-checks. No Phase 16A verifier supplies functions or acceptance decisions to the independent cover.

### 5.4 Ancillary source review

* `finite.py` 7–40 enumerates nonempty families by bitmask and panels by submask, and only identifies simultaneous permutations. Lines 41–69 key the receipt by visible OR and AND plus exterior OR, equivalent to counts and exterior union. If the receipt has size \(k\), triple-convolution counts must be weighted by \(1/k^2\), as implemented using the lcm. The split channel check compares integer counts exactly. Lines 70–87 expand the joint entropies to recover \(H(Y'\mid D),H(Y'\mid D,V')\) and \(I(K_i;V'\mid D,Y')\). Lines 88–111 weight each common trace by native multiplicity, cancel one cell denominator, test both cut probabilities and demand enclosures of zero. The replay reproduced 121 and 4,959 labelled families, 224 and 4,427 representatives, and absolute residuals below \(5.11\cdot10^{-46}\). These checks alone would not establish the exterior inequalities.
* `attacks.py` 4–20 selects the three-return entry, computes the jump contribution and prints literal-support and stock diagnostics. Lines 21–36 use the historical mixed prices and check the eligible positive row. The old hostile row's sign is printed, so my replay checks that negative prefix explicitly. It gives \(-.00120084562\ldots,\ e=.29516834388\ldots,\ \psi=.11278677479\ldots\). It defeats the old visible comparison but is deleted by pass 2. The eligible row gives \(+.00064852931\ldots\). For the extra support calculation in §7, projecting onto the event of positive coarse omission gives the lower bound \(v d(m^2/v\Vert x)\) when \(m^2/v<x\). Its derivative is \(\ln[(1-m^2/v)/(1-x)]>0\), so \(v\ge w^2\) suffices. It requires literal support. The stock argument uses the atom cap from uniformity and cannot be charged again in (12).
* `ceiling.py` 5–24 constructs the zero/live and partial rows, pooling zero-touching pairs with mass \(o(2-o)\) and conditional split mean \(2m/(2-o)\). The equality test on the lower endpoints of \(d,m\) is used for the supplied zero/live calls where the arguments coincide. Lines 25–78 form tangents in cut position, reduce \(t/u\) to the lower box ratio using channel convexity, and form columns including zero common price. At the listed endpoints the common-price coefficients of the upper tests are nonnegative. The high-price intersections interpolate the two edges out of the fourth ray. Lines 79–133 check the menus, all cut-box corners, integer mixture signs and the empty trace restriction. Only boxes strictly outside the triangle are skipped. Replay yielded 44, 628, 105, 48 and 50 leaves with negative upper bounds. The LP creation mode was not run. The projected jumps are abstract tests with discarded costs. Neither their realizability by actual union-closed families nor a global physical ceiling is needed or established here.
* The source `run.sh` 1–38 changes into Phase 16A, sets the interpreter and environment, launches each verifier, and collects every exit status. Its grep only summarizes successful runs. The two optimization jobs are diagnostics. I did not invoke that wrapper or reproduce the unrelated numerical optimizer sweeps. My own wrapper exits on a failed stage and the log lists each check.

## 6. Counterexample hunt and final decision

### 6.1 Attacks distinct from the interval certificates

All randomized runs are seeded. The floating diagnostics reject nonfinite results and negative margins below \(-3\cdot10^{-12}\) in the main inequality searches. This tolerance applies **only** to numerical probes. The interval checks require strict signs with no floating tolerance. The worst small negative floating result in the main searches was approximately \(-4.61\cdot10^{-15}\) in the fitted product test. Its scale is consistent with cancellation near equality. The analytic fit proof and the integer checks stand independently of that classification.

| Surface attacked | Test and outcome |
|---|---|
| Deletion boundaries | 358 targeted laws include 0, 1, \(10^{-12}\), .02, .09, .9, .99999, all band endpoints with nearby perturbations, the three entropy levels on zero/live laws and both sides of \(\psi=.103\) for \((.78,.92)\) with \(bx\approx.339775708564392\). Additional six-atom samples gave 35,083 laws in total. Both Jensen signs and the product fit survived. |
| Rank and coarse conditioning | 5,076 admissible stopped forecasts and 16,000 mixed cells per slope, including conditional dependence between fine rates. The scaled tangent displacement survived 1,510,440 grid pairs, including \(z'=0,1\). At \(p=0,1\) the only feasible conditional fine law is checked analytically. |
| Common cell | 953,735 evaluations of (6) over the 59 actual calibrations, random two- and three-atom laws, upper crossings perturbed by \(10^{-12}\), hinge mixtures and continuous bands by quadrature. Smallest numerical residue about \(-2.22\cdot10^{-16}\). |
| Held and returned information | 95,995 eight-point laws included vertices, uniform, one-heavy curves and sparse Dirichlet samples. The orientation sum survived 15,000 separate tests. Equation (11) survived 100,000 random observation channels and 82,944 deterministic-channel cases. Posteriors were formed by Bayes from the prior, enforcing the required mean. |
| Mark | For each \(n=2,4,8,16\), 1,512,900 tests of (13) used \(v_\ell=(1-v_0)z\) including both endpoints. Taking \(w_\ell=v_\ell\) maximizes the subtracted minimum and minimizes the slack. The direct joint KL comparison survived 30,000 triples per menu, including native probabilities just below .901. |
| Exterior laws | 35,083 projection and common-gate comparisons, 210,498 pointwise projection bounds, 1,692 low-tier cases and 4,388 eligible positive-tier scores with sampled gates. No failing law. The sampled gate score applies only to the tested laws. |
| Actual finite probability spaces | Independent enumeration of all nonempty families on three and four bits reproduced the counts. All 968 three-bit panels were used without permutation reduction for 608,810 complete ordered triples and 3,081 public records, including trivial panels. Maximum equality residual \(3.24\cdot10^{-15}\) or less. |

The finite test enumerates actual receipts and uses integer weights for the full triples. It measures the conditional union and pair entropies, the receipt residual, the visible correlation penalty, the held inequality and the complete visible/exterior cancellation. It separately constructs the joint law of mask and common output at .523 and checks the reduced observation directly against the conditional squared-forecast mixture. No nonsingleton small family satisfies the cap, so passing the census gives no estimate of the sharp threshold.

### 6.2 Verdict and remaining trust

The hostile partial-disclosure example is real. Its feature puts it strictly inside the deletion extension. The proof would be exposed if it used only the .295 pass at these prices. With both passes I found no uncovered law, conditionally invalid Jensen step, future-mask disclosure, sign reversal, duplicate receipt charge, or invalid use of interval rounding. The exact weighted target, the positivity of the supplied calibrations, and the range of the grid axes should be made explicit in any archival version. These are clarifications and verifier hardening for this fixed input.

The argument surviving this audit is a computer-assisted lower bound. Its trust boundary still includes the pen-and-paper entropy reasoning, the translation into the inequalities implemented here, integrity of the input bytes, Python integer arithmetic, control flow and execution on this machine. The two interval implementations differ in arithmetic and major evaluation choices but share the mathematical certificate and the same interpreter environment. A specification error shared by both is possible. An external referee can reduce that risk by checking the information identities and dual derivations independently. Formal certification would require encoding the probabilistic and analytic lemmas and verifying the finite certificates in a proof assistant or through proved checkers. I have not done that, assessed research priority, or certified the optimality of the parameters.
