# Existential pair bounds and the entropy of a matching

**Literature update, 13 December 2026.** Yang and Zhang report a strict bound of 0.38880. Later public drafts report strictly higher constants, including Correia’s 0.40111 and Long’s 0.4016611. The 0.38890 figure is a separate certificate for the deletion method. [Yang–Zhang](https://hexagonmath.org/2612.01098v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long, dated draft](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

## 1. Results and scope

Consider a finite union-closed (UC) family of distinct rows, uniform on its $N$ rows, on the union of the rows. An ordinary family has a nonempty member. An eligible one also has no point meeting every nonempty row. Write $p_i=\Pr(i\in X)$, $s=\max p_i$, $q_{ij}=\Pr(i,j\notin X)$ and $D_{ij}=q_{ij}+|p_i-p_j|/2$. All pairs use distinct points. The three optimizations are
\[
 Q=\min q_{ij},\qquad E=\min D_{ij},\qquad D_x=\min_{y\ne x}D_{xy}\quad(p_x=s).
\]
Thus $Q\le E\le D_x$ for each tied maximum. Let $\rho$ be the infimum of $s$ over ordinary families. All logs are natural. All results below use **zero external one-point input** except the explicit Lean, YZ and hypothetical Frankl substitutions in §7. The proofs include the entropy estimates needed here.

**Main theorem.** If any ordinary family has $s\le 0.3906$, there is a finite eligible family with
\[
                         Q>0.333334.
\]
Consequently a universal $Q\le 1/3$ or a universal $E\le 1/3$ implies $\rho\ge 0.3906$. This also works at the slightly larger target $0.333334$. The previous existential converse at one third was $0.37965438294\ldots$ Phase 13 frontal §1 (earlier working note). The new necessary condition exceeds both supplied one-point inputs. No ordinary family with $s\le0.3906$ is exhibited. This is a converse, with no claim that its constant is optimal.

The proof uses a maximal matching of pairs with **small** joint absence. Revealing a whole edge gains entropy in the union experiment. If the endpoints carry much of the row entropy, this contradicts uniformity. If they carry little, we can erase them in a rotation construction. Varying the amount of erasure and the proportions of bottom and top sites bridges the intermediate cases. The construction delivers the *plain* lower bound on all pairs, so there is no issue with unequal frequencies.

Other results are the three sharp probability-law thresholds in §5, exact conditional trace realizability, and in §6 a cover bound growing linearly in $\log N$ for each fixed cap below $1-1/\sqrt3$, including a uniform four-vertex lower bound through $s=0.415$. The upper bounds and the unresolved quarter implications are in §7. I did **not** improve the general YZ upper bound $0.37356544$ or settle a universal third.

## 2. Entropy facts with their proofs

Write $h(u)=-u\log u-(1-u)\log(1-u)$ with continuous endpoint values, $F(u)=h(u)/u$ for $u>0$, $\phi=(1+\sqrt5)/2$ and $k=1/\phi$. We use Shannon entropy on finite supports. The chain rule follows by expanding logs of conditional probabilities. Conditioning reduces entropy by concavity of $-t\log t$. Divergence $\sum p\log(p/q)$ is nonnegative by $-\log t\ge1-t$ and cannot increase under projection, by expanding it as the divergence of the projection plus an average of conditional divergences. In particular on a support of size $M$ the deficit from $\log M$ is divergence to its uniform law. Binary divergence from $v$ at $v+d$ is at least $2d^2$ by the second derivative $1/[u(1-u)]\ge4$. The same curvature gives $h(\mathbb E Z)-\mathbb E h(Z)\ge2\operatorname{Var}Z$.

### 2.1 Union of independent observations

We need the scalar bounds
\[
 F(u^j)\ge C_j F(u),\qquad
 C_2=\phi,\quad C_3=2.14,\quad C_4=2.61,\quad C_5=3.05.       \tag{1}
\]
For $j=2$, let $L(u)=-\log(1-u)$ and $g(u)=2L(u^2)-\phi u L(u)$. The derivative of $F(u^2)-\phi F(u)$ is $-g(u)/u^3$. We have $g(0)=g'(0)=0$ and
\[
 (1-u^2)^2g''(u)=4-2\phi-3\phi u+4u^2+\phi u^3 .
\]
The right side is strictly convex on $[0,1]$, so has at most two zeros. Rolle's theorem gives at most two interior zeros for $g$. It is positive near zero, vanishes at $k$, has $g'(k)=4-\phi(2\log\phi+\phi)<0$, and tends to $+\infty$ at one. Thus the minimum of the difference is at $k$ or the limit at one, both zero since $k^2=1-k$. This proves the binary case.

For $3\le j\le5$, [bounds.py](bounds.py) covers $[.001,.999]$ by closed intervals $[l,r]$ on which $F(r^j)>C_j F(l)$ with outward logs. This suffices since $F'=-L(u)/u^2$. At $u\le.001$, use $-\log u\le F(u)\le1-\log u$. At $u=1-d\ge.999$, use
\[
 F(u)\le d(1-\log d)/.999,\qquad
 F(u^j)\ge j(.999)^{j-1}d(1-\log d-\log j-.005).
\]
Indeed $jd(.999)^{j-1}\le1-u^j\le jd$, and $h(1-z)\ge z(1-z-\log z)$. The comparisons at $-\log d=6.9$ and the slopes suffice. All decimal bounds in this argument are checked in [bounds.log](bounds.log) and its script.

The power series
\[
 F(u)=1-\log u-\sum_{i\ge1}\frac{u^i}{i(i+1)}
\]
follows from the logarithm series. Thus $F(\prod u_i)\ge j^{-1}\sum F(u_i^j)$ by AM–GM. Multiplying by the product and taking independent identical histories with next-bit omission $U$ of mean $m$ gives
\[
 \mathbb E h(\textstyle\prod U_i)\ge C_j m^{j-1}\mathbb E h(U).
\]
Zero factors follow by continuity. For iid copies of any bit vector $X$ with all marginals at most $s$, expose coordinates in order. In the output chain one may condition on all input prefixes since they determine the output prefix. Hence
\[
 H(X_1\vee\cdots\vee X_j)\ge C_j(1-s)^{j-1}H(X).           \tag{2}
\]
The same lower bound applies with independent iid input labels revealed, replacing the input entropy by entropy conditional on its label and using unconditional bit marginals. Uniform UC support consequently forces $s\ge1-k$. For $0<s<1$ this is strict since the first bit of frequency $s$ shifts by $s(1-s)$ in the union.

### 2.2 A gain from a large conditional omission

The following constants remain fixed through §4:
\[
 P=.3906,\quad w=1-P,\quad C=1.61803398<\phi,\quad
 d_0=1-Cw,\quad B=.333334,\quad g=.577351,\quad f=.54 .
\]
For any random omission probability $U$ and an independent copy $U'$, put $m=\mathbb E U\ge w$. Let $Z\in[0,1]$ be a weight on the history with $\mathbb E Z\le P$ and $\mathbb E ZU\ge r\ge0$. Define
\[
 R(r,t)=r\sum_{i=1}^{36}\frac{[(r/P)^i-t^i]_+^2}{i(i+1)} .
\]
Then
\[
 \mathbb E h(UU')\ \ge\ \mathbb E\{U[w F(U^2)+R(r,U)]\}.       \tag{3}
\]
Terms with prefactor zero have their continuous values. Indeed, the exact excess over $m\mathbb E[U F(U^2)]$ equals
\[
 \sum_{i\ge1}\frac{\mathbb E[UU'((U')^i-U^i)^2]}{2i(i+1)}
 =\sum_{i\ge1}\frac{\mathbb E[UU'((U')^i-U^i)_+^2]}{i(i+1)}.
\]
This uses the series and exchange of the two arms. Keep 36 terms and multiply inside by $Z'$ on the second arm only. Under weights $Z'U'$ its normalized mean of $U'$ is at least $\mathbb E[Z'U']/\mathbb E Z'\ge r/P$ by Cauchy–Schwarz. Applying Jensen to $t\mapsto[(t^i-U^i)_+]^2$ under these weights proves (3), with $r=0$ immediate. Keeping the positive part before restricting one arm avoids losing a factor two.

## 3. Pair entropy for an arbitrary history

### 3.1 Certified scalar inequalities

For stage $i=0,\ldots,38$ put
\[
 \alpha_i=.7071-.001i,\quad \beta_i=g-\alpha_i w,\quad
 b_i=(B-\beta_i)/\alpha_i,\quad
 n_i=10^{-12}\lfloor10^{12}(w-b_i)\rfloor,\quad
 t_i=(\alpha_i+2\beta_i-1)/\alpha_i .
\]
The $b_i$ decrease from about $.26430453$ to $.24470563$. Use
\[
 e_i=10^{-6}\left(10+\left\lceil 10^6
 \begin{cases}
 d_0+t_{i+1}(1-f)/f&i<38,\\
 d_0/f&i=38
 \end{cases}\right\rceil\right).
\]
Write $n,e$ for the stage values. Positive $c,\lambda$ are the last two columns of [stages.log](stages.log) in the indicated units. With $A=2n^2/P-c>0$, set
\[
 L_e(u)=w F(u^2)-(\phi w+e)F(u).
\]
The two certified inequalities, for $0<u\le1$ and $0\le r\le n$, are
\[
\begin{aligned}
 L_e(u)+R(n,u)&\ge c(1-u),\\
 L_e(u)+R(r,u)+\left(c-\frac{\lambda^2}{4A}\right)(1-u)
       +\frac{\lambda}{1-n}(n-r)&\ge0.
\end{aligned} \tag{4}
\]
Here are the details of the finite proof. [stages.py](stages.py) generates [edge.in](edge.in) using rationals. [edge.cpp](edge.cpp) uses integer intervals with unit $10^{-12}$, rounding each product or quotient outwards via 128-bit intermediates. It rounds $\phi$ up to $1.61803399$. Logs are range reduced to $[1,2]$ by powers of two, using $0.693147180559<\log2<0.693147180560$. With $z=(x-1)/(x+1)\le1/3$ the positive odd series for $2\operatorname{atanh} z$ is summed through degree 29. Its tail is at most $2(1/3)^{31}/(31(1-1/9))<10^{-12}$. For $F(u^2)$ use $\log(1-u^2)=\log(1-u)+\log(1+u)$.

On a closed interval $[s,t]$ the base lower bound uses $F(t^2)$ and $F(s)$, and $R$ uses $t$. The two linear terms in $1-u$ use their unfavorable endpoints separately. For the minimum in $r$, $R(r,t)$ is convex in $r\ge0$ by the product of nonnegative increasing convex factors. For a proposed tangent point $v\in[0,n]$, lower bound $R(r,t)+\mu(n-r)$ by the smaller endpoint of its tangent line, where $\mu$ rounds $\lambda/(1-n)$ down. The derivative contribution for index $i$ is
\[
 \frac{z_i(z_i+2i(v/P)^i)}{i(i+1)},\qquad z_i=[(v/P)^i-t^i]_+ .
\]
The floating bisection proposes $v$ only. Integer verification takes the minimum of $\mu n-vR'(v,t)$ and $(n-v)R'(v,t)$ plus $R(v,t)$ with outward rounding. A failing interval is bisected on the millionth grid, and any unproved atomic interval aborts. [edge.log](edge.log) records the covers of $[.001,.999]$.

For $u\le.001$ the log bounds of §2 give $L_e(u)\ge(2w-1.013)(-\log u)-1.013>.3$. For $u=1-d\ge.999$ the endpoint bounds of §2 at $j=2$ give $L_e(u)>.1d$ when $d>0$. The code checks $e\le.026$, $c<1/30$, $\lambda^2/(4A)<1/20$ and [bounds.py](bounds.py) checks the endpoint arithmetic. At one the assertions follow directly.

### 3.2 The pair estimate

**Lemma.** Let $(X,Y)$ be two bits with marginals at most $P$, joint absence $q\le b_i$ and arbitrary finite history $H$. Take a second independent copy, including its history. Then
\[
 H(X\vee X',Y\vee Y'\mid H,H')\ge (\phi w+e_i) H(X,Y\mid H).        \tag{5}
\]
No assumption of union closure or independence of $X,Y$ is needed.

**Proof.** Use $U=\Pr(X=0\mid H)$, $V=\Pr(Y=0\mid H)$, $a=\Pr(X=Y=0\mid H)$ and $\Delta=a-UV$. Define $T,S$ to be the omissions of $Y$ given $H$ and $X=0,1$ respectively, arbitrary on null branches. Then $V=UT+(1-U)S$ and $\Delta=U(1-U)(T-S)$. Define
\[
 x=\mathbb E(UV-a),\qquad y=\min(n,\max(0,x)),\qquad r=n-y .
\]
Each directed discordance has probability at least $w-b_i\ge n$. In particular $\mathbb E U,\mathbb E V\le 1-n$. For the first step in order $X,Y$, apply (3) with $Z=1-V$ since
\[
 \mathbb E[U(1-V)]=\mathbb E U-q-x\ge n-x
\]
and the left side is nonnegative. For the second step, if both first labels are revealed, the omission random variable is $T$ or $S$ according to $X$. Use $Z=\mathbf1_{X=1}$ in (3), with the argument of $R$ there equal to $n$ since $\Pr(X=1,Y=0)\ge n$.

There is a further gain from revealing fewer labels. Given the histories and $X\vee X'$, additionally reveal $X$. If it is zero, $X'$ is known. If it is one, $X'$ is still unconditioned given $H'$. In this case the omission of the second output is $S V'$ in place of the random $S T'$ or $S S'$ under the finer conditioning. By the curvature bound the averaged gain over revealing both labels is at least
\[
 2\mathbb E[(1-U)S^2]\ \mathbb E\frac{\Delta^2}{U(1-U)}
 \ \ge\ \frac{2n^2}{P}\mathbb E\frac{\Delta^2}{U(1-U)} .
\]
The second inequality is Cauchy–Schwarz. All ratios here with zero denominator and zero numerator are assigned zero.

Subtract $(\phi w+e)H(X,Y\mid H)$ in this order. The first step leaves at least $\mathbb E[U(L_e(U)+R(r,U))]$ by (3). By the first line of (4) the second step contributes, before the further gain, at least
\[
 c\,\mathbb E[UT(1-T)+(1-U)S(1-S)]
 =c\,\mathbb E\left[V(1-V)-\frac{\Delta^2}{U(1-U)}\right].
\]
Average this bound and the bound in the opposite order. The resulting lower bound for the excess is the average over $W=U,V$ of
\[
 \mathbb E\left[W\{L_e(W)+R(r,W)+c(1-W)\}
           + A\frac{\Delta^2}{W(1-W)}\right].
\]
If $x\le0$, use (4) with $r=n$ directly. Otherwise complete the square to bound the last term below by $-\lambda\Delta-\lambda^2 W(1-W)/(4A)$. The second inequality of (4) leaves at least $\lambda x-\lambda y\,\mathbb E W/(1-n)\ge0$. This proves (5).

### 3.3 Matching entropy

Let $K$ be any ordinary UC alphabet with maximum incidence at most $P$, size $M$, and $h_0=\log M$. For a matching of the graph on pairs $u,v$ with $q_{uv}\le b_i$ at stage $i$, let $S$ be its endpoint set and $\pi$ the law of the trace on $S$. Write $H_S=H(\pi)$, $F_S=H_S/h_0$. Then
\[
 e_i F_S\le d_0,\qquad
 D_2(\pi)\ge(e_i-d_0)H_S,                                      \tag{6}
\]
where $D_j(\pi)=\mathbb E\log\pi(T)-\mathbb E\log\pi(T_1\vee\cdots\vee T_j)$ for independent traces, and $D_\infty(\pi)$ uses their top. These drifts are distinct from pair scores.

Indeed, expose all matching edges first, conditioning each output on both input prefixes. Equation (5) applied block by block gives the entropy lower bound $(Cw+e_i)H_S$ on the output trace. The remainder contributes at least $Cw(h_0-H_S)$ by §2. Uniform UC support gives an upper bound $h_0$ on the entire output entropy, proving the first inequality. The identity
\[
 D_j(\pi)=H(T_1\vee\cdots\vee T_j)-H_S+
            D_{\rm KL}(\mathcal L(T_1\vee\cdots\vee T_j)\Vert\pi)
\]
proves the second. The trace support is UC. For $j=3,4,5$ we also have $D_j\ge-(1-C_j w^{j-1})H_S$ by (2), and $D_j\ge-H_S$ always.

## 4. Erasure with bottom and top sites

### 4.1 Rotation lemma

Suppose $K$ has bottom and active ground, $S$ is any control set (possibly empty), and $h=h_0-H_S>0$. For probabilities $\alpha>0,\beta\ge0,\gamma=1-\alpha-\beta\ge0$, label a site as follows.

* With probability $\beta$ allow only the empty row.
* With probability $\alpha$ sample a trace $t\sim\pi$ and allow the projected slice of that trace, with $S$ erased.
* With probability $\gamma$ allow only the residual top.

Order the two fixed symbols below and above all trace symbols, with trace join given by OR. Supports absorb joins into the indicated join support. The mean log size of a primary support per site is $\alpha h$. For $j$ independent symbols the drop in mean log size under join is
\[
 G_j=(\alpha-P_j)h+\sum_{l=2}^j {j\choose l}\alpha^l\beta^{j-l}D_l(\pi),
 \qquad P_j=(\alpha+\beta)^j-\beta^j .                         \tag{7}
\]
Indeed, with no top and $l\ge1$ active symbols the expected log size is $h-D_l$, setting $D_1=0$. Include $G_\infty$ by convergence. If $\gamma>0$ it equals $\alpha h$.

**Lemma.** If all $G_j>0$ for $2\le j\le\infty$, eligible families have $J=Q$ or $E$ tending to
\[
 \min\left\{\beta+\alpha\min_{u\ne v,\ u,v\notin S}J_{uv}(K),\
             [\beta+\alpha(1-s')]^2\right\},                   \tag{8}
\]
where $s'$ is the largest residual incidence, $J_{uv}=q_{uv}$ or $D_{uv}$ respectively, and an empty inner minimum is infinite. We use the lemma with $s'<1$.

**Proof.** The following details justify working with uniform distinct rows. For an iid word of length $m$ on the positive symbols use all its rotations as primary words. Include products of site supports for all nonempty joins of rotations, taking the set union of these products. The result is UC by absorption. The log volume of each primary is identical.

For any fixed number $j$ and distinct offsets, the empirical pattern frequencies converge uniformly to iid probabilities along suitable words. Each count is a sum of $m$ indicators. Two summands can share a letter only for at most $j^2$ differences of starting indices. Color this graph greedily with $j^2+1$ colors, obtaining independent classes. For a Bernoulli variable the log moment generating function after centering is at most $t^2/8$ by its second derivative bound $1/4$. Exponential Markov then bounds deviations of a class by $2\exp(-2u^2/m)$ at distance $u$. Taking $u=m^{3/4}/(j^2+1)$ beats the polynomial number of tests for every fixed finite list of arities. Choose words satisfying them. In particular this works for both rows of the rotation array and pairs of distinct site columns at every lag, by the same cyclic offset counts.

Put $\eta=\inf_{j\ge2}G_j>0$, using convergence. For each fixed arity from 2 through a chosen $j_0$, the join products lose at least $\eta m/2$ in log volume for large $m$. For higher joins, a $j_0$-subjoin is already at the largest possible symbol except at a fraction $\epsilon$ of sites tending to zero as $j_0$ increases. With $\gamma>0$ use $(1-\gamma)^{j_0}+o(1)$. Otherwise use $\beta^{j_0}+\sum_{v\in S}(1-\alpha p_v)^{j_0}+o(1)$. Bound the log-volume error relative to all-largest by this fraction times $m$ times the finite log-size range. The number of such distinct words is at most $\exp[m(h(\epsilon)+\epsilon\log L)]$ for $\epsilon<1/2$, where $L$ is the alphabet size and here $h(\epsilon)$ means binary entropy. This follows by summing binomial coefficients through $\epsilon m$, using that each such pattern has Bernoulli-$\epsilon$ probability at least $\exp[-m h(\epsilon)]$. Choose $j_0$ so the log-volume loss is at least $\eta m/2$ and the count exponent below $\eta m/4$. Lower arities have polynomial count. Distinct primary overlaps lie in their join products by joining a shared row with itself. Thus all extra volume and overlap errors are negligible versus total primary volume. The uniform row law approaches in total variation the uniform rotation followed by independent uniform sampling within the indicated sites. No multiplicity of a row is retained.

At one site the limiting law is the mixture just specified, giving the first entry of (8), including the scaling of the imbalance. At different sites the two symbols have asymptotically product frequencies uniformly and row choices are independent given the symbols. Their omission product is at least the second entry, attained by repeating a maximum residual type on distinct sites. The gap penalty is nonnegative and vanishes in this limit for those two copies. Since $h>0$, some residual slice varies, primary sizes grow exponentially, and at least one bit remains. Each residual bit is active and has limiting incidence less than one, so some nonempty row misses it for large $m$. This proves eligibility and (8). This proof extends [Phase 14 Appendix C](../../entropy-and-boundary/coupled-record-audit/CONTROLS.md) by allowing both extra symbols.

### 4.2 Proof of the main theorem

Adjoin bottom if necessary, which can only lower the maximum. In this fixed $K$ greedily choose disjoint edges in increasing order of $q$, breaking ties consistently. Let $S_i$ be the endpoints selected through threshold $b_i$. Then $S_{38}\subseteq\cdots\subseteq S_0$, each $S_i$ covers all pairs at its threshold by maximality, and (6) applies. Write $F_i=H_{S_i}/h_0$. By $e_{38}f>d_0$ we have $F_{38}<f$.

For each stage use its own $\alpha_i,\beta_i$ in (7). For $F_S\le f$ and $D_2\ge0$, every $j\ge3$ passes whenever the higher drift bounds of §3.3 apply. In fact, for $3\le j\le8$ the verified lower margins after division by $h_0$ are
\[
 (\alpha_i-P_j)(1-f)-f\sum_{l=3}^j {j\choose l}\alpha_i^l\beta_i^{j-l}
                 (1-C_l w^{l-1})>0
\]
with $C_l=0$ for $l>5$. Each loss factor is nonnegative, so the displayed positive margin also implies $\alpha_i>P_j$ and justifies taking the largest allowed entropy fraction. Their floors in millionths across stages are $1475,3111,12734,11069,24914,53832$. For $j\ge9$ the drop divided by $h_0$ is at least $\alpha_i(1-f)-(\alpha_i+\beta_i)^9>0$. These exact checks in [stages.py](stages.py) also verify positive probabilities and $t_0<0<t_1$. The remaining condition is
\[
                    G_2/\alpha_i^2=D_2-t_i(h_0-H_S)>0.       \tag{9}
\]

If $F_0\le f$, use $S_0$ at stage 0. Otherwise choose $i<38$ with $F_i> f\ge F_{i+1}$. Use **stage $i+1$** with a matching containing the smaller matching and contained in the larger one, with entropy fraction arbitrarily close to $f$ from below. To justify this interpolation, first replace $K$ by $K^m$. Cross-copy pairs have $q\ge w^2>b_0$. Start with $m$ copies of the smaller matching and switch whole copies one at a time to the larger. The fraction changes by $(F_i-F_{i+1})/m$ because traces in different copies are independent. The chosen set covers the threshold $b_{i+1}$, and its matching edges qualify at $b_i$. By (6) the right side of (9) divided by the new log size is at least
\[
                (e_i-d_0)F_S-t_{i+1}(1-F_S),
\]
strictly positive at $f$ by the definition of $e_i$. Fix a sufficiently large finite power. Its residual log size is positive.

We have now chosen a cover and proved all drops positive. Every residual pair has $q>b_{\rm stage}$, so its entry in (8) exceeds $B$. The cross-site term is at least $g^2>B$. Since the alphabet is fixed before the rotation limit, some finite eligible family has $Q>B$, proving the theorem. The argument supplies no converse at the prescribed constant $1-1/\sqrt3$.

## 5. Three controls

Here $p$ is a cap on the three selected bits. Other bits are irrelevant to this section. The trace law has UC support and three active bits, hence positive mass at $111$. We include infinity in the drift test. Each threshold below is a **supremal cap**. All the drifts are strictly positive below it. At the cap itself the all-top drift can vanish. Thus a statement using both a closed marginal cap and strict drifts has no largest admissible real cap.

| Additional condition on every pair of the triple | Strict bracket for the threshold |
|---|---|
| None | $(.337086889490,.337086889491)$ |
| Nonpositive covariance | $(.435391522156,.435391522157)$ |
| $q_{ij}\le1/3$ | $(.427106964965,.427106964966)$ |

In particular both restricted cases work throughout $p\le1-1/\sqrt3$. The tests concern **all three** pairs. A single internal edge is insufficient to infer the other two pair inequalities.

### 5.1 Exact specification and the extremizing tables

In the symmetric table denote the individual cell probabilities at weights $0,1,2,3$ by $a,b,c,d$ respectively. Thus the multiplicities are $1,3,3,1$. The following equations and brackets specify the thresholds and sharp tables exactly. In each case solve
\[
 \log(d/a)+3\log(b/c)-1/d=0,\qquad
 a\log(a/d)+3b\log(b/d)+3c\log(c/d)=0.                    \tag{10}
\]
For the unrestricted case take $z\in(.16,.19)$ and set
\[
 a=(1-p)/(1+z)^2,\quad b=az,\quad c=az^2,\quad d=p-b-2c.
\]
For the other two take $d\in(.158,.160)$ and use, respectively, $q=(1-p)^2$ or $q=1/3$ in
\[
 a=3q-2+3p-d,\qquad b=2-3p-2q+d,\qquad c=q-1+2p-d .
\]
For orientation the unrestricted solution has cells approximately $(.480324288,.083956908,.014675007,.223779967)$.

Here is a proof of uniqueness and sharpness. On the probability simplex the all-top drift
\[
 \Psi(\pi)=\sum_z\pi_z\log\pi_z-\log\pi_{111}
\]
is strictly convex, with $0\log0=0$. At a positive solution of the first equation in (10), the gradient modulo an additive constant has the value $-L j-M{j\choose 2}$ in rank $j$, where $L=\log(a/b)$ and $M=\log(b^2/(ac))$. Indeed the derivative at the top includes $-1/d$. Write $m_i$ for incidences and $v_{ij}$ for joint presences. The supporting-plane bound from this table gives a unique minimizer if it maximizes
\[
                       L\sum m_i+M\sum_{i<j}v_{ij}
\]
over the relevant domain. The unrestricted case has $M=0,L>0$. In the nonpositive covariance case $M>0$ and $v_{ij}\le m_i m_j\le p(m_i+m_j)/2$, so the upper bound uses $L+pM>0$. In the last case $v_{ij}\le m_i+m_j-2/3$ and $M>0,L+2M>0$. All equalities needed for the maximum hold at the stated table. This argument also works on the boundary by continuity away from $d=0$.

For every $p$ in its bracket the first equation has a solution in the given parameter interval by opposite endpoint signs. In the first case $d$ decreases strictly with $z$ since $(z+2z^2)/(1+z)^2$ increases. The multiplier signs and positivity hold throughout the boxes. The supporting-plane argument gives uniqueness, hence continuity by compactness. [thresholds.py](thresholds.py) checks the signs by rational intervals with outward Decimal logs and bisects at both ends of each $p$ bracket. The values of $\Psi$ have opposite strict signs, positive at the smaller cap. The minimum decreases strictly in the bracket because the domains are nested and the unique minimizer changes its marginal. This proves (10) specifies one solution per case. For any smaller cap equality is impossible at that minimizer, and for any larger cap one can use a slightly larger value still in the bracket to get negative drift. The sharpness assertions persist as supremal cutoffs for rational laws by taking rational parameters arbitrarily close on the negative side.

An explicit rational failure already at $.338$ has counts
\[
              (480,84,84,14,84,14,14,226)/1000
\]
in binary mask order from $000$ to $111$. Its $D_2$ lies in $(.352956949,.352956950)$ while $D_{24}$ lies in $(-.004266358,-.004266357)$ and $D_\infty$ in $(-.004670519,-.004670518)$. See [thresholds.log](thresholds.log) for two more examples and finite powers.

### 5.2 Finite joins and a quantitative estimate at .415

[drift.cpp](drift.cpp) with [logs.py](logs.py) certifies the following assertions on the real simplex. In the first three cases at the respective cap, each finite join gives either $D_j>0$ or $D_j\ge D_\infty$. This completes the sharp-threshold proof since $D_\infty>0$ below the threshold. A fourth run, independent of (10), certifies at marginal cap $.415$ with no correlation hypothesis
\[
 D_j+\left(\frac{\alpha}{(\alpha+\beta)^j}-1\right)(4-H_S)>0
 \quad (j\ge2),\qquad \alpha=.9697,\quad\beta=.0101 .           \tag{11}
\]
Here $H_S=H(\pi)$. Details of the covering proof follow so the numerical certificates can be checked against the exact predicates.

1. Boxes enclose the eight cell probabilities in units of $1/N_0$ with $N_0=32768$. Permute bits to sort the three singleton cells in descending order. Start each nonempty cell at $[0,p_{\rm up}]$ and the empty cell at $[0,1]$. The four upper numerators are $11046,14267,13996,13600$, rounded up. Tightening intersects with the order, the sum, upper marginal bounds and lower complementary sums. In the second case bound a joint presence by the cap times the smaller marginal upper bound. In the third cap each pair absence at $1/3$ and joint presence at $2p_{\rm up}-2/3$. Each update just subtracts lower bounds for the other summands from an upper bound on the sum, or the dual operation, outwardly. Discard inconsistent boxes. Closed bisections cover the parent even on splitting faces.
2. For $a=\pi_0\ge.9$, all nonempty cells are at most $1-a$. Bounding the input entropy off zero by the uniform distribution on seven outcomes gives $D_j\ge (a-a^j)\log(a/(1-a))-(1-a)\log7>0$, since $.9\log9>\log7$. Activity excludes $a=1$.
3. For the optional comparison with infinity denote singleton masses by $b_i$ and top by $d$. If $d$ dominates all six intermediate masses, only zero can hurt. For $a>d$, the singleton outputs are $(a+b_i)^j-a^j\ge j a^{j-1}b_i$. Thus $j\sum b_i\log(d/b_i)\ge a\log(a/d)$ suffices, checked by separate lower factors on the left and upper factors on the right. If $a\le d$ it is automatic. A second test for $j\ge6$ uses $a\le d$, singletons at most $2d$, doubletons at most $d/2$, and $a+\max b_i\le 3(1-p_{\rm up})/4$. Each doubleton downset has probability $y\ge1-p_{\rm up}$. The mass at that exact doubleton in the output is at least $y^j[1-2(3/4)^j]$ by subtracting two singleton downsets. This dominates any one singleton output, at most $y^j(3/4)^j$. Pair the three possible costs with the three gains using $\log2$. Both tests imply $D_j\ge D_\infty$ for the whole certified range. Neither is used in (11).
4. Otherwise bound output masses on an arity interval. For each mask $v$ the output downset probability is $(\sum_{u\subseteq v}\pi_u)^j$. The sum is bounded directly and using its complement. Powers are bounded by repeated integer multiplication and outward division by $N_0$. For a range use its smallest arity for upper powers and largest for lower powers, using zero lower powers for the infinite tail. Subtract previously bounded proper cells in increasing rank. For a single arity also use that $(a+b)^j-a^j$ increases in both variables. For the top subtract the seven other masses from one. Thus the output vector lies in the calculated box with sum one.
5. The input lower bound for $\sum\pi_z\log\pi_z$ uses tangents to $x\log x$ at the rounded-down box midpoints (at least one grid unit). Minimize their sum by starting at the lower endpoints and filling the cheapest slopes first. The upper bound on $\sum \Pr(\vee=z)\log\pi_z$ uses upper cell logs and fills the output box at the largest upper logs first. The two greedy bounds are exact for their linear problems by exchanging mass. For zero upper probability, UC support forces zero output there, so replacing the log by the log of one grid unit is harmless. The slope and log enclosures use $\lfloor10^7\log i\rfloor$ for $1\le i\le N_0$, certified by [logs.py](logs.py) from adjacent Decimal numbers around correctly rounded logs. Ratio logs use differences with error at most one final unit. The input calculation also subtracts the two-unit width times any possible negative displacement from the tangent point. In (11) add the positive part of the lower bound on $4-H_S$ times the coefficient rounded down at the smallest arity to five decimal places. This is safe since $H_S\le\log 8<4$ and the coefficient is positive and increasing.
6. Split arities down to singletons through 31 and $[32,\infty)$ as needed, and otherwise split the widest cell. A terminal box without proof aborts. The four runs visited $1\,531\,595$, $3\,571\,701$, $56\,093$, $55\,119\,849$ nodes respectively [drift.log](drift.log). The last range covers arbitrarily large finite joins, with no extrapolation from sampling.

### 5.3 Realizability

**Claim.** The $.338$ failure is realizable exactly as a trace in a UC family of global maximum below $1/2$ if and only if Frankl is false. More generally the reverse construction works for any rational positive-on-its-support law of sub-half marginals whose support is UC and contains zero. It can keep auxiliary incidences within any positive tolerance above the maximum of a given sub-half seed.

Necessity for a global sub-half realization is immediate. For sufficiency start with an ordinary sub-half seed with bottom, take a large power as a block of size $m$, and write $D$ for the number of blocks. A pin means that a block equals its top. For every array with at least two pins append every supported label as extra bits. For exactly one pin, at slot $i$, allow just its assigned label, on an upset in the product of the other $D-1$ blocks with their individual tops removed. Also include the empty row. This is UC. Distinct pin slots give multiple pins. With one common pin the union either adds pins or remains in the upset with identical label. Upsets of any desired integer size exist by taking an initial segment of decreasing total cardinality.

To see exact counts, let $L$ be the number of labels, $C_m=(m-1)^{D-1}$ and $U_m=m^D-(m-1)^D-D C_m$. The compulsory count for label $v$ is $U_m+\mathbf1_{v=0}$. Choose $D$ large, a multiple of the denominator of $\pi$, and assign $D\pi_v$ slots to each label. Choose a total $T$ that is a multiple of the denominator, just below $(D-1)C_m$ (within one denominator). For fixed $D$ and large $m$, $U_m=O_D(m^{D-2})$, hence each $T\pi_v-U_m-\mathbf1_{v=0}$ is nonnegative and at most $D\pi_v C_m$. Distribute these integers among the assigned slots, with the specified upset sizes. This gives exactly $T\pi_v$ distinct rows of each label. Relative to all single-pin arrays, at most $1/D+o_m(1)$ of them are removed and $o_m(1)$ extra relative mass added. A uniform full single-pin array has each auxiliary marginal at most the seed maximum plus $1/D+o_m(1)$ by conditioning the other blocks off their tops. First take $D$ large, then $m$ large. All auxiliary marginals are strictly sub-half, as are the labels. This answers feasibility conditionally without assuming the existence of a sub-half seed. The construction extends the slot idea in the [audit](../../entropy-and-boundary/coupled-record-audit/README.md) by exact trimming.

## 6. What a universal third would force on escape graphs

Use $J=Q$ with edge cost $q_{uv}$, or $J=E$ with edge cost $D_{uv}$. In this section assume **the corresponding universal assertion** $J\le1/3$. Let $K$ have $M$ rows, nonempty top, bottom and maximum incidence $s<r_*=1-1/\sqrt3$. Write $G$ for the graph of pairs with the indicated cost at most $1/3$. Adding bottom to a family lacking it can increase the pair costs and decrease the incidences, so the cover **cardinality** lower bounds on the augmented family transfer back. The entropy statement below is for the family with bottom.

### 6.1 Every cover has large entropy

For any vertex cover $S$ of $G$ we have
\[
 \boxed{\quad H_S\ \ge\
 \left[1-\frac{(2a_*+1)^2}{9a_*}\right]\log M,\qquad
 a_*=\frac{1/\sqrt3-1/3}{2/3-s}.\quad}                         \tag{12}
\]
Indeed choose $\alpha=a_*+\epsilon<1$, $\beta=(1-\alpha)/3$, $\gamma=2\beta$. Then $\beta+\alpha(1-s)>1/\sqrt3$, and a residual cost above $1/3$ stays above $1/3$ under $\beta+\alpha J_{uv}$. The only issue is the drop. For each $j\ge2$ the mean join log volume is at most $(\alpha+\beta)^2\log M$, since the first two symbols must avoid top to contribute and no support exceeds $M$. If $\alpha(\log M-H_S)$ exceeded this value, (8) would contradict universality. Taking $\epsilon\downarrow0$ gives (12). The bracket is positive since $1/4<a_*<1$ (equivalently $(4a_*-1)(1-a_*)>0$).

Thus the cover number is at least the right side divided by $h(s)$ by entropy subadditivity, and the independence number is at most the ground size minus this lower bound. A maximal matching has at least half this many edges because its endpoints cover the graph. In particular the cover number diverges with $M$ at any fixed cap strictly below $r_*$. The main theorem already excludes any such alphabet through $.3906$ under the universal hypothesis. Formula (12) also restricts larger caps. No minimum-degree claim follows from the cover argument alone.

### 6.2 At least four vertices through .415

We give all constants without an external one-point input. For $s\le.415$, first prove $\log M>4$. Choose a bit of frequency $p=s$, write $w_1=1-p$, and take a bit of maximum frequency $u$ in its avoidance family. This family has at least two rows as $w_1>1/2$, so $u\ge1-k$. Write $v$ for the latter bit's conditional incidence when the first is present. Then $0\le v\le z=1-w_1u/p$. In a union of two samples the first shift in frequency is $pw_1$, the conditional second shift when the first is absent is $u(1-u)$ and when present it is
\[
                  (1-v)(2w_1u+pv)/(1+w_1).
\]
For the last expression the two crossed input labels have combined conditional weight $2w_1/(1+w_1)$ and both present have weight $p/(1+w_1)$. Concavity in $v$ gives the smaller endpoint as a lower bound. Divergence from the original uniform law is at least
\[
 2\left[(pw_1)^2+w_1^2 u^2(1-u)^2+
 p(2-p)\left(\frac{\min(2w_1u,(1-z)(2w_1u+pz))}{2-p}\right)^2\right]\ge .215 .
\]
The last comparison in [bounds.py](bounds.py) covers $p\in[1-.618033989,.415]$, $u\in[1-.618033989,1]$ with 11 rectangles. On $p\in[l,h],u\in[i,j]$ reject $(1-h)i>h$. Use $z_0=1-(1-h)i/h$ as an enlarged endpoint, replace $w_1u,p$ in the numerator by $(1-h)i,l$ before minimizing over $[0,z_0]$, and take the larger denominator $2-l$. Other factors use endpoint minima. By (2), $.215\le(1-C\cdot .585)\log M$, proving the claim.

Suppose there is a cover of at most three vertices. Enlarge to three if necessary, possible since $M>\exp(4)>8$. For this triple use (11), with $h=\log M-H_S>4-H_S>0$. Then
\[
          D_l>-\left(\alpha/(\alpha+\beta)^l-1\right)h
          \quad(l\ge2).
\]
The coefficient is positive and increasing, so we may bound each coefficient for $l\le j$ by the one at $j$. Therefore (7) is at least
\[
 [\alpha-P_j-(\alpha/(\alpha+\beta)^j-1)P_j]h
      =\frac{\alpha\beta^j}{(\alpha+\beta)^j}h>0 .
\]
At infinity the drop is $\alpha h$. The residual costs stay above $1/3$ and $\beta+.585\alpha>1/\sqrt3$. This contradicts (8), so **$\tau(G)\ge4$ for $s\le .415$**.

For the entire range $s<r_*$ no triangle can cover $G$. Every edge, also in the weighted graph, has $q\le1/3$. A covering triangle would satisfy §5 and we could use $\alpha=1$. To justify positive residual entropy, if every slice had size one all drifts would vanish. The same argument excludes a triple cover of nonpositively correlated bits. We have not excluded all three-covers above $.415$ at arbitrary size.

## 7. Upper bounds and the Frankl question

### 7.1 One-point transfers

For $c\le \rho$, choose a maximum $x$ of frequency $p$. Its avoidance family contains a nonempty row by eligibility, so a frequent bit in it gives $Q\le(1-p)(1-c)$. In particular $Q<1/3$ whenever $p>1-1/[3(1-c)]$, including **every majority family with zero external input**. No analogous imbalance estimate is implicit here.

For a prescribed maximum write $L,H$ for the projected lower and upper slices, $a,b$ their sizes, $T=b/a$, $Z=3a+b$, $r=3a/Z$ and $P_y,R_y$ for the two incidences of partner $y$. Let $t=\max_{y\ne x}(rP_y+(1-r)R_y)$. Directly
\[
 D_x=\frac14+\frac{Z}{2N}\left(\frac12-t\right),\quad
 D_x\le\frac{a+(1-c)b/2}{a+b}.                               \tag{13}
\]
The second inequality uses a frequent bit in the nontrivial projected $H$, whose top contains the top of $L$. The slices are UC and $L\vee H\subseteq H$.

For $a>b$, the maximum of **any** convex mixture of the two incidences is at least $c$. Here is the Phase 12 transfer. For a rational mixture use rotations of a word with the specified fractions of $L,H$ as labels. Repeat each site as a block of $d$ independent copies of its slice. Include all label joins in the order $L<H$. Distinct rotations have a join with at least one fewer $L$, costing a volume factor at most $(b/a)^d$. This also bounds their overlap, as in §4. The uniform law thus gives the proposed mixture at every copy in the limit, by cyclic symmetry. These are ordinary families to which the one-point input applies. Take limits of rational mixtures. For $p<1/2$, this proves
\[
 D_x\le(1-c)^2-(p-c)(1/2-c).                               \tag{14}
\]

We also give the majority version used below, from Phase 13 §2 (earlier working note). If $b\ge a\ge2$, set $\delta=\log T/\log b$. Take lower support $L^m$ and upper support the union of cyclic block shifts of $H^m$ pinning a rational fraction $\delta'>\delta$ to top. For fixed denominator and growing block size the upper support has size at most the denominator times $b^{m(1-\delta')}<a^m$. The supports have the two required absorption properties. Distinct cylinders overlap in a fraction tending to zero by at least one extra pinned block. The previous transfer gives, for any $v\in[0,1]$, $\max_y[vP_y+(1-v)(\delta+(1-\delta)R_y)]\ge c$ on taking the limit. Substitute $v=r(1-\delta)/(1-r\delta)$ and rearrange to get
\[
 D_x\le \frac14+\frac{3-2p}{2}(1/2-c)
                 +\frac{p(1-c)\log T}{2\log a}.               \tag{15}
\]
For equal sizes this gives the exact fair-pivot upper bound $3/4-c$ with no error.

### 7.2 A zero-external majority certificate

For every majority maximum, $D_x\le .368034$ follows without a small-family theorem. Use $K=.618033989>k$. If bottom is missing and $b>a$, adjoining it leaves $b\ge a$, preserves the order and increases each cost below one. Equal-size slices without bottom work directly since $a=b=1$ is ineligible. We can thus take $a\ge2$. For $T\ge12$ use (13) with $c=1-K$.

Otherwise choose iid lower and upper labels with lower probability $r$, independently sample uniform slice rows and project off the pivot. Write $h_1=r\log a+(1-r)\log b$. The labeled form of (2) and the output supports give
\[
 0\ge ((1-t)/K-1)h_1-r(1-r)\log T+
 r^2 C_{LL}+2r(1-r)C_{LH}+(1-r)^2 C_{HH},                   \tag{16}
\]
where each $C$ is the divergence of that union from the uniform law on its output slice. Inserting the bound without charges into (13) gives
\[
 D_x\le K-\tfrac14-(p-\tfrac12)
 \left[K-\tfrac12-\frac{3KT\log T}{(3+T)(T-1)h_1}\right].
\]
Use the continuous value at one. Since $\log T\le (T-1)/\sqrt T$ (integrate or use $\sinh u\ge u$ for $u\ge0$), and $\sqrt T/(3+T)\le1/(2\sqrt3)$, the bracket is positive for $a\ge128$.

For $2\le a<128$, $a\le b<12a$, a violation requires every tilted count $3l+j$ to be at most
\[
 J=\lceil 2a+b-2(.368034)(a+b)\rceil-1.
\]
In a nontrivial UC slice of size $n\ge2$ the maximum count is at least
\[
 g(n)=\left\lceil n\min(1/2,1-K+ .11K/\log n)\right\rceil .
\]
Indeed if the maximum is below half its union divergence is at least $2[(1-K)K]^2>.11$ by the first bit, and (2) applies. Reject if $J<\max(3g(a)+1,g(b))$, using the top row in $H$. Next use (16) with $t\le J/Z$. For $LL$ take a frequent lower bit with incidence in $[g(a)/a,\min(1,\lfloor(J-1)/3\rfloor/a)]$. Its conditional shift is $P(1-P)$, minimized at an endpoint. In $LH$ its shift is at least $(g(a)/a)[1-\min(1,(J-3g(a))/b)]$. In $HH$ take a frequent upper bit with incidence in $[g(b)/b,\min(1,J/b)]$ and use the analogous endpoint minimum. Twice the squared shifts suffice. [bounds.log](bounds.log) gives 17,961 count eliminations, 69,646 from entropy alone and 1,790 with divergences. No external input is needed for this part.

### 7.3 Comparison of inputs

The table separates the global constants by one-point input. Each global bound holds for **both** existential objectives by $Q\le E\le D_x$. The extra column is just the direct plain bound for $p\ge1/2$.

| One-point input | Global $Q,E$ | Majority $Q$ |
|---|---|---|
| Zero, §2 | $<(3-\sqrt5)/2=0.38196601125\ldots$ | $\le k/2$ |
| Lean-verified $\rho\ge .3850905$ | $\le .37811369319025$ | $\le .30745475$ |
| YZ-audited $\rho\ge .38880$ | $\le .37356544$ | $\le .3056$ |

The strict zero-input result uses family-wise strictness in (14). The archived *strict* Lean statement described by Phase 12 (earlier working note) would give strictness in its row as well. The table only uses the stated weak hypotheses. Neither external proof was rebuilt. The earlier Phase 13 §§3–4 (earlier working note) majority lines under their archived inputs ($.3649095$ Lean or $.36120$ YZ, minus $.02(p-.5)$) and their strict third for $p\ge10/11$ remain stronger majority results in those regimes. Our zero-input (13) gives the strict weighted third at $p\ge28/29$. These weighted majority results are prescribed-pivot bounds. I have no proof at all majority frequencies for $E$.

The all-pairs assumption does have a limitation as an entropy or covariance hypothesis. For independent coordinates of common frequency $.3888$, every joint omission is $.37356544$ and every imbalance is zero. Even negative covariance is allowed at the third. For example the two-bit law $(.35,.2612,.2612,.1276)$ has the same marginals and $q=.35$. For a common frequency $s$ on $n$ bits,
\[
 \operatorname{Var}|X|=ns(1-s)+2\sum_{i<j}(q_{ij}-(1-s)^2).
\]
An all-pairs lower bound below the square does not contradict this identity, positive semidefiniteness, or pair entropy subadditivity. The independent law even has full UC support but lacks uniformity. Its two-copy union has lower entropy since $(1-.3888)^2<.3888<1/2$.

For the same independent example the three-copy omission is even smaller. Thus simple entropy nonincrease of these unions, combined only with the pair marginals, would allow the example. A variance or graph-density contradiction based solely on those statistics needs another UC constraint. Equation (5) instead uses **low** $q$ to extract an entropy gain, which is why its application here is a converse.

### 7.4 Weighted quarter and the majority test

The following deductions distinguish the hypothesis of Frankl for all UC families from one majority point in the family under study.

* **Plain quarter.** Frankl gives $Q\le1/4$ by successive avoidance. Conversely if there is a sub-half ordinary alphabet, adjoin bottom and take §4.1 with empty controls, $\alpha=1/2$, $\beta=1/4-\epsilon$, $\gamma=1/4+\epsilon$ for small positive $\epsilon$. Here $G_j=(\alpha-P_j)\log M$ is positive since $P_2<\alpha$ and $(\alpha+\beta)^3<\alpha$. Every old pair has $q\ge1-2s>0$, so the first term of (8) is strictly above $1/4$ for small $\epsilon$, and $\beta+\alpha(1-s)>1/2$. Thus a finite eligible example has $Q>1/4$ and still has maximum $s'<1/2$. This proves the plain equivalence and $E\le1/4$ universally implies Frankl.
* **Even the weighted quarter restricted to families with a fair maximum implies Frankl.** Append an independent fair bit to the last finite example, taking a direct product with the two-row one-bit cube. Old pair laws are unchanged. With the new maximum, the weighted cost against any old bit of frequency $v$ is $(1-v)/2+(1/2-v)/2=3/4-v>1/4$. The product is eligible. Thus the majority restriction does not remove the one-point obstruction for the weighted quarter. Conversely if Frankl holds, (15) gives $D_x\le1/4$ at $p=1/2$ for $a\ge2$, as required by eligibility. In particular the weighted quarter for *exactly fair* maxima is equivalent to Frankl, and the universal weighted quarter is equivalent to the version restricted to **all** majority families. The latter equivalence follows because that restricted assertion already implies Frankl, which puts every eligible family in its domain.
* **A finite reduction under Frankl.** Equation (15) gives $D_x\le1/4+p\log T/(4\log a)$, and (13) gives $D_x\le (a+b/4)/(a+b)$. A failure of the strict third at a majority maximum has $T\le8$ and, when $a\ge2$, $a\le T^{3p}\le8^{8/3}=256$. With $a=1$ the first size restriction still applies. Thus under Frankl every failure for either weighted quantifier has at most **2,304 rows**, and the quarter holds in the limit superior as size grows. For the last assertion, if $T$ is large use the second bound, while for bounded $T$ one has $a\to\infty$ and the first bound applies. At finite sizes the denominators do not permit simply discarding this error. A finite test could keep one copy of each of at most $2^N$ incidence columns, preserving eligibility and retaining a designated maximum without decreasing the best-pair loss. The 2,304-row remainder has not been exhausted.

These arguments leave Frankl $\Rightarrow E\le1/4$ and Frankl $\Rightarrow E<1/3$ unsettled here. The only unconditional majority conclusion below a third for every such family in this report is the plain one.

## 8. Verification and limitations

Run `./run.sh` from this directory with the supplied interpreter and compiler. The script sets the requested environment, compiles in a temporary local directory, recreates the input table and all verification logs, and exits nonzero on assertion failure. It reads the prior catalogs and their underlying six-point orbit data without modifying them. Python logarithms in the certificates use correctly rounded Decimal values enclosed by adjacent Decimal numbers before rational operations. The C++ proofs use integer bounds. The only floating search in the proof scripts selects a tangent point which is then certified independently of its quality.

[stress.py](stress.py) and [stress.log](stress.log) independently accumulate absolute-gap losses and check the tilt identity. All prior pointed records are reconstructed as physical set systems, with the seven-generator records also checked after removing bottom.

| Input records | Count | Pointed equality | $E=1/4$ | $Q=1/4$ | $E<\max_xD_x$ |
|---|---:|---:|---:|---:|---:|
| Reduced seven-generator catalog | 481 | 455 | 250 | 6 | 207 |
| Phase 12 raw near/equal | 3,575 | 692 | 528 | 114 | 2,511 |
| Phase 12 cores | 2,847 | 312 | 168 | 5 | 2,300 |

[census.cpp](census.cpp) also streams all six archived exact-support files in the Phase 12 data source. It reads the little-endian XOR deltas, checks reported maximum degrees, excludes transversals, and computes both global minima and every tied maximum's minimum with integer numerators over $4N$. Deleting bottom reduces every numerator by four and the denominator by four. The [replay](census.log) covers 108,281,182 six-point representatives, 108,252,222 eligible before the bottom choice. Across one through six points there are 276,210,650 maximum-pivot evaluations in the two conventions. All three objectives pass the quarter there. At six points, with bottom, 23,655,464 eligible representatives have $E<\max_x D_x$ and 82,756,581 have $Q<E$. This checks the supplied data, with completeness of the orbit list inherited from its source.

The other physical tests include Fano, STS(15), Kneser neighborhoods, fourfold cloning, a 50,653-row product, a 65,537-row skew star, the rare triple, three literal mixed rotations and an exact pin-and-trim example. For instance the rare triple gives $(Q,E,\max D_x)=(1/27,2/9,13/54)$ and the skew star gives $(1,16384,16384)/65537$. Closure is checked by all joins, by closure against the generating list, or for the largest rotation by label closure and all local absorptions. None furnishes a sub-half seed.

For independent checks of the analytic parts the script uses direct OR convolution through arity 14 on the relevant positive tables of denominators 16 and 24, the latter including 93 in the restricted avoidance regime. It also evaluates the four-cell conditional union entropy directly on 546 partitioned history laws, including asymmetric, highly dependent and partly deterministic histories, and recomputes stage budgets by recursive probability convolution through arity 40. Another 2,730 tests evaluate (4) directly by rational powers and outward logs without using tangents. Separate checks cover fair-bit products, the cover coefficient, and conditional size arithmetic. These checks exercise the formulas separately from the covering proofs. The sharpness examples use yet another evaluation via downset inversion in [thresholds.py](thresholds.py).

The main open problem is a new **upper** estimate on the minimum over all pairs. The result in §4 raises the one-point consequence of such an estimate. It does not prove the one-point consequence unconditionally, exhibit a Frankl counterexample, or identify the supremum of either existential objective. No correspondence between all-pairs and the prescribed-pivot converse is assumed.
