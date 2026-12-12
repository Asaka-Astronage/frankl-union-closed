# Phase 16B · Entropy of pairs and dilution of pivot slices

**Literature update, 13 December 2026.** Yang and Zhang report a strict bound of 0.38880. Later public drafts report strictly higher constants, including Correia’s 0.40111 and Long’s 0.4016611. The 0.38890 figure is a separate certificate for the deletion method. [Yang–Zhang](https://hexagonmath.org/2612.01098v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long, dated draft](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

## 1. Results

Use the uniform law on the distinct rows of a finite union-closed (UC) family, with the union of the rows as ground. An ordinary family has a nonempty row. Eligibility also requires that each point miss a nonempty row. Write $p_i=\Pr(i\in X)$, $s=\max_i p_i$, $q_{ij}=\Pr(i,j\notin X)$ and $D_{ij}=q_{ij}+|p_i-p_j|/2$. For distinct points take $Q=\min q_{ij}$, $E=\min D_{ij}$ and $D_x=\min_{y\ne x}D_{xy}$ for a specified maximum. Write $\rho=\inf s$ over ordinary families. The one-bit cube gives $\rho\le1/2$. All logs are natural.

**Under Frankl** ($\rho=1/2$), every eligible family satisfies
\[
                     Q\le E\le D_x<297/1000
\]
for **every** maximum. This eliminates the entire 2,304-row remainder. Section 3 uses a top symbol shared by both slices, then splits the few small cases by a trace. It needs no classification of small lattices. A weaker hypothetical bound $\rho\ge.454$ already implies $D_x<1/3$ on every eligible family (§3.4).

**Zero external one-point input.** Every maximum with $s\ge9/10$ has $D_x<1/3$. The strict third for all majority families remains open. A weighted third even just for *fair* maxima would imply $\rho\ge .38862$.

**Zero-input existential converse.** For each row below, a universal $Q\le B$ or a universal $E\le B$ implies $\rho\ge P$. For $B>1/4$ any ordinary seed with $s\le P$ would give a finite eligible family with **all** $q_{ij}>B$. At the quarter use $s<1/2$. The last column gives a separate obstruction proved in §8.

| $B$ | Certified $P$ | Cap where the initial uniform edge gain fails |
|---|---:|---:|
| $1/4$ | $1/2$ | — |
| $.30$ | $.42000$ | $.420780$ |
| $1/3$ | **$.39135$** | **$.392151$** |
| $.3376$ | $.38881$ | $.390283$ |
| $.35$ | $.38377$ | $.385468$ |
| $.36$ | $.38238$ | $.383379$ |
| $.37356$ | $.38198$ | $.382132$ |

These are certified implications. I do not know the sharp converse curve beyond the quarter. In particular, the computation does not decide whether a universal $.35$ implies $\rho>.38880$. The obstruction applies to a specific proof strategy and gives no UC counterexample. The $.3376$ implication does exceed $.38880$. Neither the supplied Lean bound $.3850905$ nor the supplied YZ bound $.38880$ is used in any certificate. If separately assumed, either can be combined by taking the maximum with $P$. No new unconditional lower bound on $\rho$ above those inputs is claimed.

The starting points were [Phase 15 Track 2](../matching-entropy/REPORT.md), especially its entropy and rotation arguments, and the Phase 13 frontal (earlier working note) and structural (earlier working note) analyses. Proofs of the ingredients used here follow.

## 2. Rotation with finite supports

A site has finitely many labels in a finite join semilattice. Each has a nonempty support of rows on a common ground. Unions from two supports must belong to the support at their join. Take a probability law on labels, possibly with zeros. Let $h_j$ be the expected log support size of the join of $j$ independent labels. Suppose $h_1>0$, $h_j<h_1$ for $j\ge2$, and $h_\infty<h_1$, where infinity uses the join of all positive labels.

Then ordinary UC families exist whose site marginals converge uniformly to the mixture of the uniform support laws. Within-site pair laws converge to those of the mixture, and distinct-site pair laws converge uniformly to products. Retain coordinates active in the mixture. When every retained incidence is below one the large families can be taken eligible.

Here is a proof that accounts for row collisions. Choose a length-$m$ iid label word and all its cyclic shifts as primary words. Take the set union of the product supports of all nonempty joins of these words. The absorption assumption proves UC. For any fixed arity $j$ and any $j$ distinct offsets, empirical pattern counts along the cycle are simultaneously $m$ times their iid probabilities up to $o(m)$. Indeed two summands are independent if their underlying letter sets are disjoint. The overlap graph has degree at most $j^2$, hence admits $j^2+1$ independent color classes. A centered Bernoulli has log moment generating function at most $t^2/8$ by the second derivative bound $1/4$. Applying exponential Markov to each class gives tails at most $2\exp(-2u^2/m)$ at distance $u$. Take $u=m^{3/4}/(j^2+1)$ and union bound over the polynomially many tests. This gives deterministic words simultaneously for any fixed finite list of arities. The same lag counts apply to the symbols at any two distinct site columns across the primary rotations.

The primary volumes coincide. There is a positive gap $\eta=\inf_{j\ge2}(h_1-h_j)$ by convergence to the all-label join. For fixed arities through $j_0$ all nontrivial join volumes are exponentially smaller by at least $\eta m/2$ in log volume for large $m$. For larger joins any $j_0$-subjoin is already all-label at all but at most $(\sum_{p_v>0}(1-p_v)^{j_0}+o(1))m$ sites, with $p_v$ here the label probabilities. Choose $j_0$ so that this fraction is below a small $\epsilon<1/2$. The log-volume error from all-label is bounded by $\epsilon m$ times the finite range of log sizes. The number of such words for $d$ labels is at most $\exp(m[h(\epsilon)+\epsilon\log d])$, where $h$ is binary entropy. This follows by counting exceptional positions using their Bernoulli-$\epsilon$ probabilities. Choose $\epsilon$ so the count exponent is below $\eta/4$ and the volume gap still at least $\eta m/2$. Smaller arities have polynomial counts. Overlaps between distinct primaries are contained in their join products by joining a common row with itself. Thus the uniform distinct-row law approaches the uniform primary mixture in total variation. This proves the assertions by the lag counts and conditional independence between sites. The row count grows exponentially, so a positive limiting omission probability gives a nonempty avoiding row.

**Top dilution.** For a base law with log sizes $h_j$, use its labels with total probability $u$, and a new absorbing singleton top with probability $1-u$. The log sizes become $u^j h_j$. Suppose every base incidence is at most $t<1/2$. Under Frankl one cannot have
\[
                  h_1>u_0^{j-1}h_j\quad(j\ge2),
             \qquad u_0=\frac{1}{2(1-t)}.                \tag{1}
\]
Indeed the inequalities persist for $u$ slightly above $u_0$, since the $h_j$ are bounded and $u_0<1$. Then $1-u(1-t)<1/2$. The top may contain every displayed point, and $h_1>0$ follows from (1). More generally the construction gives $\rho\le1-u(1-t)$ whenever the strict drop conditions hold with $0<u<1$.

## 3. Removing the finite remainder under Frankl

Write $L,H$ for the two slices at $x$ (absent, present) projected off $x$. Let $a=|L|$, $b=|H|$, $N=a+b$, $T=b/a$, $Z=3a+b$, $r=3a/Z$. For a partner with counts $l,j$ in these slices put $P_y=l/a$, $R_y=j/b$. Both slices are UC, $L\vee H\subseteq H$, and $H$ contains the top of the projected ground. Eligibility makes $L$ nontrivial. Directly, by maximality of $x$,
\[
 D_x=\frac{2a+b-J_*}{2N}=\frac14+\frac Z{2N}\left(\frac12-t\right),
 \quad J_*=\max_y(3l+j),\quad t=J_*/Z.                         \tag{2}
\]
Under Frankl, $b\ge a$. We may take $a\ge2$. If $a=1$ it consists of a nonempty row, and $b=1$ is impossible by maximality since that row's points are in the top. Adjoining bottom makes $a=2$, preserves maximality and increases each pair loss below one.

Use $L,H$ as labels ordered $L<H$ with probabilities $r,1-r$. Their base maximum is $t$ and
\[
 h_j=\log a+(1-r^j)\log T,\qquad h=h_1.
\]
Successive increments are nonincreasing. Consequently $h_j/h\le1+(j-1)(h_2/h-1)\le(h_2/h)^{j-1}$. Top dilution works for every $u<h/h_2$ in $(0,1)$. Taking limits gives, **without any one-point input**,
\[
 \rho\le t+(1-t)\frac{r(1-r)\log T}{h+r(1-r)\log T}.
\]
In particular under Frankl,
\[
 \boxed{\displaystyle D_x\le\frac14+
 \frac{3T\log T}{4(1+T)((3+T)\log a+T\log T)}.}              \tag{3}
\]
This shares the cost of fixing sites to top across both labels. At $T=1$ it gives the quarter exactly.

### 3.1 Large slices and integer reduction

For $D_x\ge.297$, (3) requires
\[
          a\le T^{T(703/47-T)/((1+T)(3+T))}.
\]
This is impossible for $T\ge15$. On $[1,15]$ the right side is less than 6. [majority.py](majority.py) uses cells $[x,y]$ of width $.01$, bounding the exponent above by $y[703/47-x]_+/((1+x)(3+x))$ rounded up to a thousandth. The resulting integer power comparisons are strict.

For $2\le a\le5$, $a\le b<15a$, take $J=\lfloor(703a+203b)/500\rfloor$. A failure requires $J_*\le J$, hence $J\ge\max(3\lceil a/2\rceil+1,\lceil b/2\rceil)$ by Frankl in both slices and the upper top. Also $h\le Z h_2/(2(Z-J))$ by (1) and the increment argument. The last comparison is checked with outward logarithms in `survives`. Sixteen pairs remain.

| $a$ | $b$ |
|---|---|
| 2 | 6, 8, 9, 11, 13, 16, 18 |
| 3 | 7, 10, 12, 15, 17, 22 |
| 4 | 11, 16, 21 |

### 3.2 Split a strict lower majority

If $l>a/2$ for some point $y$, split both slices by its value, deleting $y$ along with $x$. The four labels $(x,y)$ join by OR. Sizes are $v=(a-l,l,b-j,j)$, with input weights $w=(3v_0,3v_1,v_2,v_3)$ divided by $Z$. Ignore zero-size labels, which are unreachable by absorption. Every remaining incidence in this mixture is at most $J/Z$.

For each $l>a/2$, $1\le j\le J-3l$, `split` forms the integer OR convolution $W_d$ of $d$ copies of $w$. It checks
\[
 [2(Z-J)]^{d-1}\sum_i w_i\log v_i>\sum_i W_d(i)\log v_i .
\]
This is (1) after clearing denominators. Starting at $d=3$, the right side may be replaced by $Z^d\log\max v_i$ as soon as that comparison succeeds, covering all remaining arities. Thus no such point exists. This exhausts $a=3$ by Frankl.

### 3.3 Equal lower counts and exterior traces

For $a=2,4$ with every $l\le a/2$, all points of $X=\bigcup L$ have $l=a/2$. For two rows this follows from the top. For four, the three rows below top are pairwise disjoint since any common point would have count at least three. Two nonempty ones have union top, leaving the third empty, and at least two are nonempty by distinctness.

Consequently all $X$-counts in $H$ are at most $K=J-3a/2<b/2$. Partition $H$ by its trace **outside** $X$. Each projected fiber on $X$ is UC and contains full $X$ by absorption of the lower top. If the $c$ sizes are $v_1\le\cdots\le v_c=M$, then $c\le K$ and $M\le2(K-c+1)$ by Frankl on a largest fiber, since each other fiber contributes at least one to its witness.

Use the exterior traces as labels with OR join. Discard the $k$ smallest fibers from the primary law only, keeping them as possible join supports. Write $I=\{k+1,\dots,c\}$, $n=\sum_{i\in I}v_i$. Give retained labels probabilities $v_i/n$. Every incidence is at most $(K-k)/n$. Put $A=\prod_{i\in I}v_i^{v_i}$, $R=2(n-K+k)$. Since a label joined with itself retains its size, (1) follows from
\[
 R>n,\qquad A^R>M^{n^2-\sum_{i\in I}v_i^2}\prod_{i\in I}v_i^{v_i^2},
 \qquad A^{R^2}>M^{n^3}.
\]
The last test handles every arity from three. Using outward logs to compare these powers, the routine `fibers` enumerates all sorted positive partitions with the two size constraints and checks that at least one $k$ works for each. This proves the strict $.297$ theorem.

The same fiber idea gives a **conditional quarter criterion**. If the sizes of all exterior fibers are at most $a$ and nonincreasing under inclusion of exterior traces, order $L$ below the fiber labels. Take probabilities $3a/Z$ for $L$ and $v_i/Z$ for each fiber. Joins never increase log size, so any positive top dilution gives strict drops. Under Frankl the undiluted maximum on $X$ is at least half by taking limits. Equation (2) gives $D_x\le1/4$. This allows arbitrary total $b$ and requires $a\ge2$ for positive entropy.

### 3.4 A weaker sufficient one-point hypothesis for the third

In fact **if $\rho\ge c=.454$, then every eligible family has $D_x<1/3$**. This is a separate hypothetical implication. In top dilution replace $u_0$ by $(1-c)/(1-t)$ when $t<c$. Strict drops would allow a slightly larger active fraction, contradicting $\rho\ge c$.

If $a>b$ use the original two labels with no top dilution. The log sizes $h_j$ now decrease strictly to $\log b$, so $t\ge c$ by §2. Thus $D_x\le1/4+3(1/2-c)/2<1/3$. For $b\ge a$ handle $a=1$ as before. For $T\ge9$ apply the zero-input theorem of §5. In the remaining range a failure requires $t\le t_0=(4+T)/(9+3T)<c$ and, by the same binary drop test,
\[
     \log a\le \left(\frac{r(1-r)(1-c)}{c-t_0}-(1-r)\right)\log T .
\]
On thousandth cells $[x,y]$ of $[1,9]$ the routine `weaker` bounds the positive factors and $t_0$ above by their endpoint maxima and subtracts the minimum of $1-r$. It rounds the positive part of the resulting exponent up to a thousandth, and checks by integer powers that the bound for $a$ is below 6.

For $2\le a\le5$ use $J=\lfloor(4a+b)/3\rfloor$, lower and upper maximum counts $\lceil ca\rceil,\lceil cb\rceil$, and $u_0=(1-c)Z/(Z-J)$ in the necessary two-label test. Thirty pairs survive, listed in [verified.log](verified.log). For these lower sizes $\lceil ca\rceil=\lceil a/2\rceil$. Thus the same split and equal-count arguments cover all cases, including the odd size 5. In §3.2 replace $2(Z-J)$ by $(Z-J)/(1-c)$. In §3.3 use $c$ for the one-point bound and write $d$ for the number of fibers, so the largest fiber satisfies $cM\le K-d+1$. Replace $R$ by $(n-K+k)/(1-c)$ and require $R>n$. All comparisons are verified by the same routines. This finishes the weaker implication.

## 4. Entropy tools with zero external input

For the rest of the proof, $h(u)$ denotes binary entropy and $F(u)=h(u)/u$ for $u>0$. Standard finite-law facts used here follow directly from sums. Factoring joint probabilities gives the chain rule. Concavity of $-t\log t$ gives monotonicity under conditioning. Divergence is nonnegative by $-\log t\ge1-t$ and decomposes into projected divergence plus the output-weighted mean of conditional divergences by factoring both laws. Divergence to uniform on $M$ points is $\log M-H$. Binary entropy has second derivative at most $-4$, so the Jensen gap is at least twice the variance. Binary divergence from $v$ to a shifted law, in the order $\mathrm{KL}(v+d\Vert v)$, is bounded below by
\[
 k(v,d)=2d^2+8d^2[(v+d/3-1/2)^2+d^2/18]\ge k_0(d)=2d^2+4d^4/9 .
\]
Integrate the curvature $1/(z(1-z))\ge4+16(z-1/2)^2$ along the segment with weight $1-t$. Endpoint cases follow by limits.

For $\phi=(1+\sqrt5)/2$ use
\[
 F(u^j)\ge C_jF(u),\qquad
 (C_2,\ldots,C_8)=(\phi,2.147,2.629,3.078,3.50,3.91,4.30).       \tag{4}
\]
Here is the binary proof from Phase 15. Let $L(u)=-\log(1-u)$, $g(u)=2L(u^2)-\phi uL(u)$, $k=1/\phi$. The derivative of the difference in (4) is $-g(u)/u^3$. Both $g,g'$ vanish at zero. We have
\[
 (1-u^2)^2g''(u)=4-2\phi-3\phi u+4u^2+\phi u^3.
\]
This strictly convex polynomial has at most two zeros on $[0,1]$, so $g$ has at most two interior zeros by Rolle's theorem. It starts positive, vanishes at $k$ with $g'(k)=4-\phi(2\log\phi+\phi)<0$, and tends to infinity at one. The difference therefore minimizes at $k$ or the limit at one. Both give zero since $k^2=1-k$.

[constants.py](constants.py) checks the other arities by bisecting $[.001,.999]$ until $F(y^j)>C_jF(x)$ on every cell $[x,y]$. This suffices since $F'=-L(u)/u^2$. For $u\le.001$ use $-\log u\le F(u)\le1-\log u$. For $u=1-d\ge.999$ use
\[
 F(u)\le d(1-\log d)/.999,\qquad
 F(u^j)\ge j(.999)^{j-1}d(1-\log d-\log j-j/1000).
\]
These follow from $j(.999)^{j-1}d\le1-u^j\le jd$ and $h(1-z)\ge z(1-z-\log z)$. The endpoint comparisons at $-\log d=6.9$ and the slopes are checked.

The log series gives
\[
 F(u)=1-\log u-\sum_{i\ge1}u^i/[i(i+1)] .
\]
AM–GM gives $F(\prod u_i)\ge\sum_i F(u_i^j)/j$. Multiply by the product and take iid copies of an omission probability $U$ of mean $m$. Then $\mathbb E h(\prod U_i)\ge C_j m^{j-1}\mathbb E h(U)$. Zeros are handled by continuity. Applying this to each bit conditional on its input history, and conditioning the output on all input histories (which determine the output prefix), gives
\[
 H(X_1\vee\cdots\vee X_j)\ge C_j(1-s)^{j-1}H(X).             \tag{5}
\]
Input labels can be included in each history, conditioning the output on their list and replacing $H(X)$ on the right by $H(X\mid\text{label})$ while retaining the unconditional bit cap. For the uniform law of an ordinary UC family (5) implies $s\ge1-1/\phi$ by the support bound.

## 5. A zero-input majority range

**Theorem.** If $s\ge9/10$ then every prescribed maximum satisfies $D_x<1/3$, with no one-point input or finite census. Use the original slices even when bottom is absent. The improvement over the Phase 13 high-frequency range uses a fourth coordinate where needed.

Use $K=.618033989>1/\phi$, $C=1-K$, $Z_0=.195$. For any ordinary family of $n$ rows the maximum count is at least
\[
 g(n)=\left\lceil n\min(1/2,C+K Z_0/\log n)\right\rceil
 \quad(n\ge2),\qquad g(1)=1.
\]
Indeed when the maximum $p$ is below half, the divergence of its iid union from uniform is at least $Z_0$. To see this, choose a second point maximizing incidence $u$ in the first-absent slice, which has at least two rows. Its first-present incidence $v$ satisfies $v\le1-(1-p)u/p$. The first bit shifts by $p(1-p)$. The two conditional shifts of the second bit are $u(1-u)$ and
\[
                  (1-v)(2(1-p)u+pv)/(2-p)
\]
by the two crossed labels and the double-present label. The output weights are $(1-p)^2,p(2-p)$. On $p\in[l,h],u\in[i,j]$ discard $(1-h)i>h$. For the last shift take the smaller endpoint over $v\in[0,1-(1-h)i/h]$ by concavity, replacing $(1-p)u$ by $(1-h)i$ and $p$ by $l$. Take endpoint minima for the other shifts and lower bounds for the weights. The $k_0$ charges certify $Z_0$ in nine boxes covering $[C,1/2]\times[C,1]$ in [zero.py](zero.py). Now apply (5) and the divergence identity.

Failure in (2) requires $J_*\le J=\lfloor(4a+b)/3\rfloor$. Here $T\ge9$, hence $J/b<1/2$, and $T\ge28$ is excluded by $Cb>J$. In particular $H$ has union divergence at least $Z_0$ in any remaining case. Choose iid lower and upper labels with lower probability $r$. The conditional form of (5) gives the following necessary inequality for $t\le t_0$:
\[
 0\ge ((1-t_0)/K-1)h_1-r(1-r)\log T
       +r^2 D_{LL}+2r(1-r)D_{LH}+(1-r)^2D_{HH},              \tag{6}
\]
where $h_1=r\log a+(1-r)\log b$ and the divergences compare the indicated union to uniform on its output slice. This uses the exact output log sizes, $\log a$ only at $LL$ and $\log b$ elsewhere.

### 5.1 Lower and cross terms

Choose a lower maximum with $P=l/a$, upper incidence at most $R=(J-3l)/b$. Reject $J<\max(3g(a)+1,g(b))$. The $LL$ charge is at least $k(P,P(1-P))$, also at least $Z_0$ for $P<1/2$. In $LH$ take $d=P(1-R)$ and charge
\[
 k_0(d)+8d^2[1/2-R-d/3]_+^2 .
\]
Indeed the actual shift is at least $d$ and the actual reference plus one third of the shift is at most $R+d/3$. When $a-l\ge2$, a second maximum in the first-absent part of $L$ has incidence there at least $U=g(a-l)/(a-l)$. Conditional on absence in $H$ its incidence is at most $V=\min(1,(J-3g(a-l))/(b(1-R)))$. The absence output branch in $LH$ therefore adds at least $(1-P)(1-R) k_0(U(1-V))$.

For $a\in[A,B']$, $T\in[x,y]$, put $r_+=3/(3+x)$, $r_-=3/(3+y)$, $P_0=C+K Z_0/\log B'$ (use $C$ for an infinite endpoint). The routine `large` uses $t_0=(4+x)/(9+3x)$, with $(1-t_0)/K-1>0$, $h_1\ge\log A+(1-r_+)\log x$ and the negative term bounded below by $-r_+(1-r_+)\log y$. Use $D_{HH}\ge Z_0$. Split $P\in[P_0,1]$ at $.42,.46,.5$ with half assigned to the last band. On $[l,u]$ bound $R$ above by $1/3+\max_{t=x,y}(4/3-3l)/t$. Use just $k_0(l(1-R))$ with this upper bound. Below half also use $D_{LL}\ge Z_0$ and, if necessary, the extra cross charge with $P\le u$, $U\ge P_0$ and
\[
 V\le\min(1,[1/3+(4/3-3(1-u)P_0)/x]/(1-R)).
\]
The coefficient in this numerator is positive. The script checks the size prerequisite. All positive coefficients use lower endpoints or endpoint minima. Bisection verifies (6) is impossible for $a\ge180$, and for $a\ge60$ when $T\ge12$.

For smaller pairs `need` takes $t_0=J/Z$ and uses the integer count tests, then the first cross term at $l=g(a)$ and the minimum of $P(1-P)$ over the allowed range. If necessary it minimizes the combined $LL,LH$ charges by enumerating $l$ through $\min(a,\lfloor(J-1)/3\rfloor)$. It can stop once the increasing first $k_0(d)$ term with its coefficient beats the current minimum. The returned number is an upper bound for the allowed $HH$ divergence, or zero after a contradiction. Of 76,650 pairs, 5,210 need more than the $Z_0$ test.

### 5.2 The finite upper-slice calculation

[high.cpp](high.cpp) certifies the $HH$ divergence strictly above each requested ceiling, rounded **up** in billionths. Here is the full enumeration rule. Write $n=b$ locally for the upper size, $m$ for its maximum count. Enumerate $g(n)\le m\le J$, then the largest count $B$ on the first-absent branch from $g(n-m)$ to $\min(n-m,m-1)$. The second point has count $d$ on first-present, $1\le d\le m-B$, since the top contains both. In mask order with first point at bit 1 (value 2) and second at bit 0 (value 1), the input counts are
\[
                  (n-m-B,B,m-d,d).
\]
Check divergence on these four cells, then refine failing projections by the most frequent point of the all-absent cell, first at bit 2 and if needed again at bit 3. The all-absent cell must have at least two rows at each refinement, otherwise the verifier fails. The new point count there is at least $g$ of its size and there is at least one occurrence in the all-present cell. The total is at most $m$, the total with first absent is at most $B$, and for the fourth point the total with both first two absent is at most the third point's count on that branch.

For input counts $c_i$, write $W_i=\sum_{u\vee v=i}c_uc_v$. The exact projected divergence times $n^2$ is $\sum_i W_i\log(W_i/(n c_i))$. A positive output at a zero input is impossible. The verifier covers the possible new-point counts $t_i\in[0,c_i]$ by integer boxes, tightening upper counts using the preceding sum constraints. On projection cell $i$ the new output count is
\[
           Z_i=W_i-\sum_{u\vee v=i}(c_u-t_u)(c_v-t_v).
\]
The additional divergence times $n^2$ is at least the sum of
\[
              2[c_i Z_i-t_i W_i]_+^2/(c_i^2 W_i).
\]
Skip empty cells. Inside the positive part the expression is increasing in other counts and concave in $t_i$, so use their lower endpoints and the smaller of the two own endpoints. In the four-cell step the formulas are expanded. In the eight-cell step, moving just $t_i$ up by $t$ increases $Z_i$ by $t(2\sum_{j\subseteq i}(c_j-t_j)-t)$ using the starting counts. Bisect the longest integer range when needed. At singletons recompute projected divergence from OR counts. Thus relaxed boxes only discard cases by rigorous necessary conditions or certified divergence. The run checked 4,239,218,603 two-point tables, 2,686,816 third-point boxes and 31,945 fourth-point boxes. None remained.

The integer log table has scale $10^{10}$. Reduce by $2^k$ to $x\in[1,2]$ and sum $2\sum_{i=1,3,\ldots,31}z^i/i$ at $z=(x-1)/(x+1)$ with downward products. The first $z$ error is at most one unit. The successive odd-power errors are at most three units by $e'\le e/9+2/3+1+1/3$. Thus the sum loses at most $\sum_{i=1,3,\ldots,31}(1+6/i)$ units plus less than one unit of tail. The downward $\log 2$ loses at most one unit per power, $k\le22$. The total error is below 128 units, so subtracting 256 for the two denominator logs is safe. All stored KL sums fit signed 64-bit counts since $n\le2160$, total output mass is $n^2$ and each nonzero log ratio has magnitude below 16. The products of squared count differences use signed 128-bit intermediates. This completes the zero-input high-majority theorem.

## 6. The new conditional edge estimate

In §§6–8 the letters $P,w=1-P$ denote the seed cap and omission floor. Use a certified stage with discordance threshold $n<P$, entropy multiplier $T>1$, and constants $c,\lambda>0$, charge $b_0\ge0$ as specified below. This $T$ is unrelated to the slice ratio. The result for each such stage is
\[
 \boxed{
 H(X\vee X',Y\vee Y'\mid H,H')\ \ge\ T H(X,Y\mid H)
 }\tag{7}
\]
for any pair of bits with both incidence probabilities at most $P$ and joint omission $q\le w-n$. The history $H$ is arbitrary, and primes are an independent copy including the history. The two directed discordances are each at least $n$.

### 6.1 Two scalar estimates

Let $U$ be a conditional omission in $[0,1]$ with mean $m\ge w$. Define
\[
 \begin{aligned}
 L(u)&=wF(u^2)-T F(u), & D(u)&=L(u)-c(1-u),\\
 K(u,v)&=2F(uv)-F(u^2)-F(v^2)
       =\sum_{i\ge1}\frac{(u^i-v^i)^2}{i(i+1)},\\
 R(r,u)&=r\sum_{i=1}^{88}\frac{[(r/P)^i-u^i]_+^2}{i(i+1)} .
 \end{aligned}
\]
Use continuous products at zeros. Set $\mathcal E(U)=\mathbb E h(UU')-T\mathbb E h(U)$. The exact identity is
\[
 \mathcal E(U)=\mathbb E[U(mF(U^2)-T F(U))]
                      +\tfrac12\mathbb E[UU'K(U,U')].          \tag{8}
\]
If $0\le Z\le1$, $\mathbb E Z\le P$ and $\mathbb E ZU\ge r$, then
\[
                 \mathcal E(U)\ge\mathbb E[U(L(U)+R(r,U))].
\]
Indeed exchange the arms to replace half the square by the positive-part square, restrict the high arm by $Z'$, and apply Jensen under weights $Z'U'$. The mean there is at least $r/P$ by Cauchy–Schwarz. Each positive-part square is convex increasing in that arm. The case $r=0$ needs no restriction.

The first scalar certificate is
\[
     L(u)+R(r,u)+(c-b_0)(1-u)+\lambda(n-r)/w\ge0
                          \quad(0\le r\le n).                 \tag{9}
\]
For the second step we need, when $\mathbb E ZU\ge n$,
\[
                       \mathcal E(U)\ge c\mathbb E U(1-U).   \tag{10}
\]
On direct stages we check $D(u)+R(n,u)\ge0$. On the other stages this would lose too much. Instead, for each $v$ the verifier supplies a nonnegative slope $k(v)$ such that
\[
 D(u)+(w-n)K(u,v)+\frac{w-n}{n}D(v)
                 \ge k(v)\left(1-\frac n{Pu}\right)            \tag{11}
\]
for $0<u,v\le1$.

To see the improvement, scale $Z$ down to $\mathbb E ZU=n$. Split the measure with density $U$ into masses $n$ and $m-n$ using $Z,1-Z$. Draw $u,v$ independently from the normalized respective pieces. The first satisfies $\mathbb E(1/u)\le P/n$. Subtract the right side of (10) from (8) and retain only cross terms in the kernel. The result is bounded below by the expectation of
\[
 nD_m(u)+(m-n)D_m(v)+n(m-n)K(u,v),\qquad
 D_m(u)=D(u)+(m-w)F(u^2).
\]
With $u,v$ fixed this expression increases weakly with $m\ge w$. Its derivative is bounded below by $(2w-n)F(v^2)-TF(v)-c(1-v)\ge0$ by (4), $F(v)\ge1-v$, $2w-n\ge.74$, $T\le1.04$ and $c\le.08$. At $m=w$ apply $n$ times (11) and integrate first in $u$. This proves (10). In particular the high arm contributes its own scalar excess, and the full squared difference between the groups remains available.

### 6.2 Both gains from the hidden labels

For (7) put
\[
 U=\Pr(X=0\mid H),\quad V=\Pr(Y=0\mid H),\quad
 \Delta=\Pr(X=Y=0\mid H)-UV,\quad x=-\mathbb E\Delta.
\]
Let $A,S$ be the conditional omissions of $Y$ on $X=0,1$. Then $V=UA+(1-U)S$ and $\Delta=U(1-U)(A-S)$. Null branches can take arbitrary probabilities.

Order the bits $X,Y$. On the first bit use $Z=1-V$, $m=\mathbb E U$. Then $\mathbb E UZ=m-q-x\ge n-x+m-w$. Clip the latter lower bound to $[0,n]$ to obtain $r$. By (9),
\[
 \mathcal E(U)\ge -(c-b_0)v_U-\lambda [x]_+,\qquad
 v_U=\mathbb E[U(1-U)] .
\]
Indeed if $r<n$, $x\ge n-r+m-w\ge(n-r)m/w$ since $n\le w$. This pays for using the smaller denominator $w$ in (9).

For the second bit first reveal both $X,X'$. Use (10) on the random omission $A$ or $S$ according to the label $X$, taking $Z=\mathbf1_{X=1}$, since $\mathbb E(1-U)S\ge n$. The resulting excess is at least
\[
 c(v_V-I_U),\qquad I_U=\mathbb E\frac{\Delta^2}{U(1-U)} .
\]
A zero numerator over zero means zero. This is conditional variance decomposition.

Now return to the actual output history. There are **two** entropy gains from keeping the first labels hidden.

1. Retain $X$ and $X\vee X'$ but hide $X'$. When $X=1$ the second omission becomes $S V'$ in place of $S A'$ or $S S'$. The curvature bound gives a gain at least $2\mathbb E[(1-U)S^2] I_U\ge (2n^2/P) I_U$.
2. Hide $X$ as well. Given the two histories and a present first output, the two omissions $S V'$ and $A S'$ have unnormalized weights $1-U$ and $U(1-U')$. Curvature gives the additional gain
\[
 2\mathbb E\frac{U(1-U)(1-U')}{1-UU'}(S V'-A S')^2
 \ \ge\ \frac{2x^2[n-v_U]_+^2}{P v_U}.                        \tag{12}
\]
For the last inequality, write $W=U(1-U)(1-U')$. Expansion using $V'-S'=U'(A'-S')$ gives
\[
 \mathbb E[W(SV'-AS')]
 =x(\mathbb E[(1-U)V]-\mathbb E[U(1-U)A])
 =x\mathbb E[(1-U)^2S].
\]
The last expectation is at least $n-v_U$ and nonnegative. Apply Cauchy–Schwarz with $\mathbb E[W(1-UU')]\le P v_U$. When $v_U=0$, $x=0$ and the gain can be taken as zero.

Average with the reverse order. Write $v=(v_U+v_V)/2$, $A_0=2n^2/P-c>0$. The $c$ terms cancel except for the contributions included in $A_0$. Since $I_U\ge x^2/v_U$ and $[n-v]_+^2/v$ is convex on $v>0$ (differentiate on each side of $n$), the total excess in (7) is at least
\[
        b_0 v-\lambda[x]_+
        +\left(A_0+\frac2P[n-v]_+^2\right)x^2/v.               \tag{13}
\]
The case $x\le0$ already follows, including zero variances. For $x>0$,
\[
         v\le\min(Pw,\,2Pw-n+x).
\]
Indeed each mean is at least $w>1/2$, and the mean of the two variances of $U,V$ is at least $-\mathrm{Cov}(U,V)\ge w^2-q-x$. Subtract this from the mean of the two Bernoulli variances.

[stages.py](stages.py) bounds the required $b_0$ in (13) by rational operations. For $x\in[l,h]$ put $M(t)=\min(Pw,2Pw-n+t)$ and $A_*=A_0+2[n-M(h)]_+^2/P$. Then $z=x/v\ge l/M(l)$ since $2Pw>n$. Bound $\lambda z-A_* z^2$ at its maximum on this ray, attained at $\max(l/M(l),\lambda/(2A_*))$. Use the maximum over thousandths from 0 to $.1$ and the remaining interval $[.1,1]$, rounded up to $10^{-14}$. This proves (7) once the scalar inequalities have been checked.

### 6.3 Integer verification on the continuum

[edge.cpp](edge.cpp) uses scale $10^{14}$, with 128-bit products, on an endpoint grid of denominator $10^7$. [bands.dat](bands.dat) supplies successive right endpoints and slopes scaled by $10^{14}$ in stage order. These are untrusted witnesses. The checker requires contiguous coverage from zero through one, nonnegative slopes, and verifies each rectangle. The stage tables and slopes were selected with numerical experimentation. The replay uses no floating-point search.

For $\log x$ reduce to $[1,2)$ by powers of two using $.69314718055994<\log 2<.69314718055995$. Enclose the same odd series as in §5 through degree 33 with outward rounding. Its tail is bounded by $2(1/3)^{35}/(35(1-1/9))<10^{-14}$. For $F(x)$ use $-\log x-(1-x)\log(1-x)/x$. Values for $u^2,uv$ at grid points have exact arguments at this scale. For $u\le.001$ use
\[
 L(u)\ge .58(1-10^{-6}-2\log u)-1.04(1-\log u)
\]
from the series, so $D(u)>.2$. For $u\ge .999$ the endpoint bounds of §4 give $L(u)\ge.10(1-u)$. Together with $b_0-c<.10$ these prove (9) and the direct test on the tails. [constants.py](constants.py) checks the constants, and the dual test keeps these endpoint regions in its cover.

On an interior cell $[s,t]$ lower bound $L$ by $wF(t^2)-TF(s)$ or by its smaller endpoint value minus $12(t-s)^2/(8s^2(1-t))$, whichever verified bound is larger. The latter follows from the linear interpolation error and $|L''(u)|\le12/(u^2(1-u))$, by differentiating $F'$ and using $-\log(1-z)\le z/(1-z)$. Linear terms use the worse endpoint. For (9), $R(r,t)$ is convex in $r$ as a sum of products of nonnegative increasing convex factors. For a trial tangent at $a$ the derivative for index $i$ is
\[
 z_i(z_i+2i(a/P)^i)/(i(i+1)),\qquad z_i=[(a/P)^i-t^i]_+ .
\]
Use a downward $\mu\le\lambda/w$ and add to $R(a,t)$ the smaller of $\mu n-aR'(a,t)$ and $(n-a)R'(a,t)$. Integer bisection only selects $a$. This proves the minimum bound for all $r$. In the direct test use $R(n,t)$.

For (11) use separate lower bounds on the two $D$ terms. Bound $K$ by zero on overlapping intervals and by its value at the nearest endpoints on disjoint ones, valid termwise in the series. Use the largest $u$ in the right side. Subdivide the $u$ range for every supplied $v$ interval. The check aborts on any uncovered interval. The full run verifies 20,186 scalar cells and 15,164 slope bands over 122 nonvacuous stages.

## 7. Matching and rotation proof of the converse

Adjoin bottom to the ordinary seed if needed. This preserves UC and can only lower $s$. Write $h_0=\log M$ for log seed size, $w=1-P$ as before, $d=1-1.61803398w>0$. The stage files `stage0` through `stage6` contain $n,f,c,\lambda$ scaled respectively by $10^9,10^5,10^8,10^8$, followed by the direct-test flag. Positive $n$ increases, and the allowed entropy fraction $f$ is nondecreasing. All assertions about these data are checked in [stages.py](stages.py).

| File | $B$ | $P$ | $g$ | Stages |
|---|---:|---:|---:|---:|
| [stage0](stage0) | $.30$ | $.42$ | $.547722558$ | 2 |
| [stage1](stage1) | $1/3$ | $.39135$ | $.577350270$ | 41 |
| [stage2](stage2) | $.35$ | $.38377$ | $.591607979$ | 6 |
| [stage3](stage3) | $.36$ | $.38238$ | $.600000001$ | 3 |
| [stage4](stage4) | $.37356$ | $.38198$ | $.611195550$ | 2 |
| [stage5](stage5) | $1/3$ | $.38862$ | $.583333334$ | 46 |
| [stage6](stage6) | $.3376$ | $.38881$ | $.581033562$ | 23 |

For each stage $i$ put
\[
 \alpha_i=(g-B)/n_i,\qquad \beta_i=g-w\alpha_i,\qquad
 b_i=w-n_i,\qquad t_i=(\alpha_i+2\beta_i-1)/\alpha_i .
\]
We have $g^2>B$, $b_i<w^2$, $t_0<0$, $t_i>0$ thereafter and $\alpha_i,\beta_i,1-\alpha_i-\beta_i>0$. The multiplier $T_i$ for (7) is $1+r_i(1-f_i)/f_i$ rounded up to $10^{-14}$ plus $10^{-12}$, where $r_i=t_{i+1}$ if another stage follows and $r_i=d$ otherwise. In the final stage of `stage0`, $n_i>P$ so no edges qualify and no multiplier is needed.

### 7.1 Entropy of the erased trace

Select disjoint pairs greedily in increasing order of $q_{uv}$, breaking ties consistently. Let $S_i$ consist of endpoints selected through $q_{uv}\le b_i$. The sets are nested decreasing. Each covers all qualifying pairs by maximality. For the endpoints $S$ of any matching qualifying at $i$ let $\pi$ be its trace law and $H_S$ its entropy. Define
\[
 D_j(\pi)=\mathbb E\log\pi(V)-\mathbb E\log\pi(V_1\vee\cdots\vee V_j)
\]
with independent traces. This notation for drift is separate from pair losses. The trace support is UC. By adding and subtracting output entropy, drift equals output entropy minus $H_S$ plus divergence of the output law from $\pi$.

Expose the matching blocks first and condition outputs on all input prefixes as in (5). By (7) the output trace entropy is at least $T_i H_S$. By (5) the remaining conditional entropy is at least $(1-d)(h_0-H_S)$. The full output has entropy at most $h_0$. Thus
\[
 (T_i-1+d)H_S\le d h_0,\qquad
 D_2(\pi)\ge(T_i-1)H_S,\qquad
 D_j(\pi)\ge-(1-C_jw^{j-1})H_S\quad(j\ge3),                  \tag{14}
\]
using $C_j=0$ above eight. In particular the last-stage trace has entropy fraction below $f_{\rm last}$, including the empty case.

### 7.2 Erasure with varying entropy fractions

At a chosen stage use singleton bottom with probability $\beta$, singleton top with probability $1-\alpha-\beta$, and otherwise choose $V\sim\pi$ and use the seed slice of that trace with $S$ deleted. Give trace labels OR join and order the two singleton symbols below and above them. Unions are absorbed. Write $h=h_0-H_S$ and $F_S=H_S/h_0$. Conditional uniformity gives mean log slice size $h$ and after joining $l$ active symbols the mean is $h-D_l$, with $D_1=0$. The drop from one draw to $j$ is
\[
 G_j=[\alpha-(\alpha+\beta)^j+\beta^j]h+
       \sum_{l=2}^j {j\choose l}\alpha^l\beta^{j-l}D_l .
\]
At $F_S\le f_i$ and $D_2\ge0$, all $j\ge3$ pass. Indeed for $3\le j\le17$ the stage script checks
\[
 [\alpha-(\alpha+\beta)^j+\beta^j](1-f_i)>
 f_i\sum_{l=3}^j {j\choose l}\alpha^l\beta^{j-l}(1-C_lw^{l-1}).
\]
Every loss factor is nonnegative. For $j\ge18$ use $\alpha(1-f_i)>(\alpha+\beta)^{18}$ and log size at most $h_0$ unless top occurs, in which case it is zero. At infinity the drop is $\alpha h>0$. For two draws we need just
\[
                        D_2>t_i(h_0-H_S).                    \tag{15}
\]

Choose the **first** $i$ with $F_{S_i}\le f_i$. If $i=0$, (15) holds since $t_0<0$. Otherwise $F_{S_{i-1}}> f_{i-1}$. If $F_{S_i}\ge f_{i-1}$ use $S_i$. Else take a finite Cartesian power of the seed and use $S_i$ on some copies and $S_{i-1}$ on the rest, making $F_S$ arbitrarily close to $f_{i-1}$ from below. This is possible by additivity of independent trace entropies. Cross-copy pairs have $q\ge w^2>b_i$. The matching always qualifies at $i-1$ and covers the required edges at $i$. The left minus right of (15), divided by the new log size, is at least
\[
                 (T_{i-1}-1)F_S-t_i(1-F_S).
\]
It is strictly positive at $f_{i-1}$ by construction and is increasing. Since $f_{i-1}\le f_i$, every required bound holds.

Apply §2 to this fixed finite alphabet. The positive residual entropy ensures a variable remains. Same-site pairs have limiting omission $\beta+\alpha q_{uv}>\beta+\alpha b_i=B$. Distinct-site pairs have limiting omission at least $(\beta+\alpha w)^2=g^2>B$. The family is eligible for large rotation length. This gives the claimed finite examples, with no imbalance needed. The additional `stage5` has $g>7/12$, so every incidence in the finite example can be made below $5/12$. Append an independent fair bit by a Cartesian product. Old pairs keep their costs and the new pair against a point of incidence $v$ has cost $3/4-v>1/3$. Thus a weighted third for fair maxima alone implies $\rho\ge.38862$.

### 7.3 Quarter endpoint

For any sub-half seed use no trace, $\alpha=1/2$, $\beta=1/4-\epsilon$, top probability $1/4+\epsilon$. For sufficiently small positive $\epsilon$, $G_2>0$ since $\alpha+2\beta<1$, and $(\alpha+\beta)^3<\alpha$ suffices thereafter. Every old pair has $q\ge1-2s>0$, so $\beta+\alpha q>1/4$ and $\beta+\alpha(1-s)>1/2$. This produces an eligible example with $Q>1/4$ and maximum below half. Appending a fair bit gives a majority example with $E>1/4$ as above.

Conversely Frankl gives $Q\le1/4$ by taking a maximum and a majority in its nontrivial avoidance slice. For fair maxima (3) gives $D_x\le1/4$. These recover the Phase 15 quarter equivalences. A universal weighted quarter on all majority families would imply Frankl by the fair-bit construction, so would apply to all eligible families. The reverse implication from Frankl to the unrestricted weighted quarter remains open here.

## 8. A limitation of the arbitrary-history estimate

The last column of §1 concerns the particular strategy of starting with a rotation that can handle **zero** trace entropy and proving a uniform multiplier above one on every qualifying pair. Here is why improving just the scalar dual, or evaluating the exact four-cell entropy, cannot suffice for $.395$ at the third.

At cap $P$ put $w=1-P$. To guarantee cross-site omission by this cap alone requires $\beta+\alpha w\ge g_*=\sqrt B$. To allow zero trace in (15) requires $\alpha+2\beta\le1$ even with weak inequalities. Hence
\[
 \alpha\ge(g_*-1/2)/(w-1/2),\qquad
 n=w+(\beta-B)/\alpha\le (g_*-B)(w-1/2)/(g_*-1/2).
\]
For the fair-bit variant require $g_*=7/12$ at $B=1/3$. Thus a qualifying joint omission can be as small as $w-r$ with $r$ rounded **above** this last upper bound. For exact witnesses write $p=P$, $t=r/p$, $b=(w-r)/z$. Consider three history values, on which $Y$ is deterministic. The table gives their masses and the omissions of $X,Y$ conditional on history.

| Mass | $U$ | $V$ |
|---:|---:|---:|
| $p$ | $t$ | 0 |
| $b$ | $z$ | 1 |
| $w-b$ | 0 | 1 |

Both incidences are $p$, the joint omission is $w-r$, and the exact conditional input and output entropies are
\[
          p h(t)+b h(z),\qquad p^2 h(t^2)+2pb h(tz)+b^2 h(z^2).
\]
[obstruction.py](obstruction.py) checks that the **output is strictly smaller** for all seven rational triples there. For example the third uses $(p,r,z)=(.392151,.3402312984,.804532)$. The script bounds the square root from below by integer square root at scale $10^{15}$, valid since $(g-B)/(g-1/2)$ decreases for $B<1/2$. At the fair-bit target the obstruction cap is $.389943$. The histories need not come from uniform UC families. The demonstrated failure is of (7) with multiplier at least one at the initial threshold. It does not exclude using extra UC structure, different couplings, multiple blocks or a different rotation.

## 9. Adversarial majority probe and replay

[probe.py](probe.py) computes all pair scores as integer numerators $4\,\#00+2|d_i-d_j|$ over $4N$, and checks (2) independently for every tied maximum. It checks eligibility, activity, and closure either against every row or against all generators of an explicitly generated family. Closure against generators suffices by iterating their joins. The counts below are evaluations and can include repeated presentations.

| Group | Majority evaluations | Tied pivots tested | Largest $N$ | Largest $E$ | Largest $D_x$ |
|---|---:|---:|---:|---:|---:|
| Difference-set designs, unequal blowups and broken clones | 15 | 99 | 3,643 | $13/176$ | $13/176$ |
| Gated blocks, including unequal control widths | 5 | 5 | 6,180 | $481/2472$ | $883/4150$ |
| Skew stars | 4 | 4 | 131,073 | $32768/131073$ | $32768/131073$ |
| Literal cyclic bottom, active and top products | 18 | 234 | 2,606 | $13/86$ | $13/86$ |
| Seeded generator mutations optimizing either loss | 4,755 | 4,898 | 726 | $13/60$ | $13/60$ |

The design starts with translates of $\{0,1,3,9\}$ modulo 13 and checks one common block per pair. The gated families take $L=\{\varnothing,X\}$ and upper generators $X$, control singletons, and each control block with its associated point of $X$. With widths $d_i$, the upper size is $\prod_i(2^{d_i}+1)+2^{\sum_i d_i}-1$ by conditioning on controls, including the extra full-$X$ option. The mutation search keeps a pivot-free generator of size at least four, tests the actual maxima, and alternates objectives between runs. Cyclic products physically merge all repeated rows before scoring.

For the skew star use bottom, $[k]$, and all $\{x\}\cup S$ with $\varnothing\ne S\subseteq[k]$. Then $N=2^k+1$, $d_x=2^k-1$ and every other degree is $2^{k-1}+1$. Two ordinary points have $2^{k-2}$ common absences. The pivot has just one common absence with any other point, and the imbalance makes every weighted cost $2^{k-2}/N$ for $k\ge2$. This explains the near-quarter examples, including $k=17$. No violation appeared in the probe. It is not an exhaustive quarter test.

**Replay.** Run [run.sh](run.sh) in this directory. It sets the requested environment, builds both C++17 verifiers in a temporary directory and regenerates the certificate inputs there. The stored data consist of rational stage parameters and the integer interval slopes. [arithmetic.py](arithmetic.py) encloses correctly rounded Decimal integer logs by adjacent 40-digit decimals, converts to fractions and performs subsequent comparisons rationally. All replay decisions are integer or outward interval checks. [verified.log](verified.log) records the replay. There is no dependency on upstream census files, a one-point archive or an optimizer.

[audit.py](audit.py) additionally checks 610 conditional pair laws by direct four-cell OR convolution and 1,000 projection refinements against literal OR counts. These consistency checks are separate from the continuum and finite covering proofs.

The remaining gaps are the unconditional weighted third throughout the majority range, the Frankl-to-weighted-quarter direction, and optimality of the converse curve. In particular the proven conditional third cannot be applied just because the given family has a majority. It invokes Frankl on newly constructed ordinary families.
