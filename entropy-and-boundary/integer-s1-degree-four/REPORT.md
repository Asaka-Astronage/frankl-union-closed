# Phase 16C · Integer S1 on line 1

## 1. Results

Let \(F\subseteq 2^{[n]}\) be union-closed, \(N=|F|\), \(V=2^n\), and \(e\) the number of upward edges from \(F\) to its complement. Put \(J=e-N\). All the results below concern **every size** \(N\). Unused points are allowed. We first include the empty union.

| Hypotheses on the nonempty generators or rows | Result |
|---|---|
| Minimum size three and maximum point degree **four** | \(J\le V/4\) for every \(n\ge1\), without linearity |
| Linear, minimum size three, any generator ranks | \(J\le V/4\) through **15** points |
| Linear triples, maximum degree **five** | \(J\le V/4\) for every \(n\) |
| Steiner triple systems | \(J\le V/4\) at every order |
| Ten points, no singleton, **no pair** | \(J\le253\) |
| Ten points, no singleton, **one pair** | \(J\le256\) |
| Ten points with a singleton, or with **at least 13 pairs** | \(J\le256\) |
| Ten points with a five-clique of pairs or a point in at least seven pairs | \(J\le256\) |

All statements hold upon deleting bottom. More precise transfers appear below. The two numerical upper bounds from the local six-point calculations before integrality are **253.200234654** and **256.534480895**. They need no result through nine. These are upper bounds, with no claim of sharpness.

The first theorem subsumes the degree-three request. A different use of the link and charge bounds proves the two linear results. **Arbitrary linear systems in all dimensions and unrestricted dimension ten remain open here.** This does not establish the higher supporting lines in dimension ten or change the unrestricted terminal and gluing threshold.

The prior all-size theorem through nine is an input as given in [Phase 12 §8](../integer-s1-nine/CERTIFICATE.md). The component reduction and antecedents of the charges, projection and tail bound are in [Track 3 §§3–6 and 8](../integer-s1-first-band/REPORT.md). The historical UC enumeration through nine was not rerun. The finite price, stabilizer and graph certificates have two integer checks in this directory. No price generator, numerical optimizer or random search is needed for verification.

### Conventions and elementary facts

With bottom, the core \(a(X)\) is the union of all contained generators, or equivalently the largest row contained in \(X\). Put \(R(X)=X\setminus a(X)\) and \(T=|R(X)|\). A missing vertex cannot have two immediate predecessors in \(F\), since they would have that vertex as their union. Thus \(N=\#\{T=0\}\) and \(e=\#\{T=1\}\). In the second identity the predecessor is obtained by deleting the unique root. We use
\[
 h_{rt}=\#\{X:|a(X)|=r,\ T=t\},\qquad \sum_{r+t=s}h_{rt}=\binom ns .
\]
For a row \(A\) let \(M_A\) be its missing upward directions and \(c_A=|M_A|\). Then \(J=\sum_{A\in F}(c_A-1)\). When singletons are absent, pair rows are precisely the two-point generators. Any rank or degree condition may be imposed on a generating list, since redundant generators can be removed.

We use \(e\le V/2\) in either convention. Here is a short proof for \(n>0\). Color each outside head by its missing predecessor direction. Adjacent heads have the same color. The larger head cannot be rooted at the changed bit, and the lower head cannot have a predecessor covering the larger head's root, by union closure. Thus each component of heads fixes its color bit. On the cube let \(D_i\) toggle bit \(i\) with sign \((-1)^{\#\text{ earlier present bits}}\). These symmetric involutions anticommute, so \(D=\sum D_i\) multiplies norms by \(\sqrt n\). Its compression to heads has norm at most \(\sqrt{n-1}\), by dropping the fixed direction separately on each component. Projection of \(D\) from heads to nonheads is injective. The zero-dimensional assertion is immediate. In particular \(N\ge V/4\) suffices for line 1.

If \(s\) singleton rows are present, deleting bottom gives
\[
 N'=N-1,\qquad e'=e-n+s,\qquad J'=J-(n-1-s).
\]
This counts precisely the lost edges from bottom. The bound transfers for \(s\le n-1\), and \(s=n\) gives the full cube before deletion and \(e'=0\). The empty family also passes. With no singletons, the two ten-point local results become \(244\) and \(247\) without bottom. Root calculations always use the normalized system.

## 2. Charging entire minimal extensions

For each row \(A\), call a nonempty set \(D\) outside \(A\) a minimal extension if \(A\cup D\) is a row and \(A\cup D'\) is absent for every nonempty proper \(D'\subset D\). Write \(b_j(A)\) for their numbers at size \(j\). Put \(u=n-|A|\) and \(c=c_A\). Then \(b_1=u-c\). All larger minimal extensions are subsets of \(M_A\).

Two facts allow prices depending on **both** the rank and the number of missing directions.

* At a fixed target \(B=A\cup D\), every row inside \(B\) that meets \(D\) must contain all of \(D\). Otherwise adjoining \(A\) contradicts minimality. Distinct incoming extensions are disjoint. Indeed the row \(B\setminus D'\) would split \(D\) for overlapping incomparable extensions, and one of the two rows splits the larger extension in the nested case. The total incoming size is at most \(|B|\).
* An allowed extension by one point persists under union with \(B\). Thus \(M_B\subseteq M_A\setminus D\). In particular \(c_B\le c\) for a singleton extension and \(c_B\le c-j\) for a larger extension of size \(j\).

Let \(p_{r,c}\ge0\) be nonincreasing in \(c\) at each rank. Summed over rows of positive rank, the following expression is nonnegative, with absent terms understood as zero.
\[
 r p_{r,c}-(u-c)p_{r+1,c}
 -2 b_2(A)p_{r+2,c-2}-3 b_3(A)p_{r+3,c-3}.                 \tag{1}
\]
Each outgoing payment fits inside the incoming budget by the two facts. We ignore extensions out of bottom and those of size greater than three. This strengthens the unweighted two-direction charge.

Let \(H_t(A)\) count selections of core \(A\) and \(t\) roots. The selected extra points must contain no minimal extension, and that condition suffices by taking a minimal nonempty row difference. Hence
\[
 H_0=1,\quad H_1=c,\quad H_2=\binom c2-b_2,\qquad
 H_3+b_3\ge \binom c3-(c-2)b_2.                            \tag{2}
\]
The last inequality is a union bound over the blocked pairs. It permits overlaps. In particular a blocked triple with all proper nonempty differences absent pays with three distinct incidences at its target.

## 3. Two estimates for bounded degree

### Rankwise link lower bound

Assume minimum generator size three, maximum degree \(d\), and \(n\ge 2d+1\). Shorten each link set at \(i\) to any pair. Avoiding all the shortened pairs suffices for an included \(i\) to be a root. At each fixed selection size the fewest avoiding sets for at most \(d\) pairs occur at a matching of size \(d\). To see this, pad to \(d\) with arbitrary pairs, allowing repetitions. Split a reused endpoint by moving one incidence to an unused vertex. For fixed choices off these two vertices, the old constraints forbid either neither of them or only the old endpoint. If the old endpoint was forbidden, at least one endpoint is forbidden after splitting. Therefore the number of choices at every cardinality cannot increase. Each split increases the used support, so a matching is reached. Consequently
\[
 \sum_{r+t=s} t h_{rt}\ge n[x^{s-1}]\,(1+2x)^d(1+x)^{n-1-2d}.              \tag{3}
\]
No independence of different vertices' root indicators is asserted.

### A variance estimate that retains the mass term

In each generator choose a cyclic order and let each point use its next two points as its test pair. Let \(A_i\) indicate avoidance of all test pairs at \(i\), \(q_i=\mathbb E A_i\), \(q=(3/4)^d\). Fair independent bits are denoted by \(X_i\). Decreasing events are positively associated, so \(q_i\ge q\). For completeness, conditioning on the last bit reduces this association to the smaller cube plus the covariance of two similarly ordered conditional means, which is nonnegative. Iterate for products of indicators.

Use the weighted count
\[
 Y=\sum_i (q/q_i)X_i A_i\le T,\qquad \mathbb EY=nq/2.
\]
For its second moment one may replace every own bit \(X_i\) in the displayed product \(X_i A_i\) by an independent fair copy, keeping it unchanged in the other tests. Each replacement preserves the mean and can only increase the second moment. Conditional on the other bits the own summand increases and the sum of the others decreases, so their cross product increases upon decoupling. This remains true after any earlier replacements.

After replacement the expected conditional variance is at most \(nq/4\), using \((q/q_i)^2 q_i\le q\). The conditional mean is \(\tfrac12\sum_i(q/q_i)A_i\). Each original bit appears in at most \(2d\) tests. For functions of independent bits with this read bound, the variance of their sum is at most \(2d\) times the sum of variances. Expand in orthonormal products of centered signs. Each nonconstant coefficient involves at most \(2d\) summands, since any one bit in its support already limits this number. Apply Cauchy–Schwarz and sum. Here \((q/q_i)^2q_i(1-q_i)\le q(1-q)\). We obtain
\[
 \operatorname{Var}Y\le n v_d,\qquad v_d=\tfrac14(q+2d q(1-q)).
\]
In particular, writing \(p=q/2\), for every \(a\ge0\)
\[
 \sum_{r,t}(a-t)_+^2 h_{rt}\le V\{n v_d+(a-np)^2\}.                  \tag{4}
\]
This follows pointwise from \((a-T)_+^2\le(a-Y)^2\). It controls the low tail while allowing the coefficient of \(N\) to remain negative in the objective.

### Exponential tail and the all-dimension conclusion

For \(0<x<1\), put \(B_d(x)=1-q[1-((1+x)/2)^{2d}]\). With unweighted tests, \(x^T\le\prod_i x^{X_i A_i}\). Decoupling the own bits again increases the expectation, by opposite monotonicities of the own factor and the other factors at each bit. The resulting factors after averaging the copies are \(((1+x)/2)^{A_i}\). Apply Hölder with exponent \(2d\) to the factors involving each bit, padding with ones and successively replacing each affected function by its conditional norm. This gives
\[
 (N+xe)/V\le B_d(x)^{n/(2d)}.                                      \tag{5}
\]
Thus every fixed positive \(d\) admits, for example, threshold
\(\lceil 2d\log(1/8)/\log B_d(1/2)\rceil\) by dropping \(N\). At \(d=4\), \(B_4(1/2)^{50}<8^{-8}\), checked by integer powers. This covers \(n\ge50\).

For \(9\le n\le49\), (1)–(4) at degree four give \(J<V/4\) by the exact prices in §5. The largest certified ratio in that range is at most \(249445/10^6\) at \(n=19\). Smaller dimensions follow from the supplied theorem. This completes the **all-\(n\) degree-four theorem** without any linearity, minimum-degree or connectivity assumption. The improvement at moderate \(n\) comes from (1)–(4).

## 4. Linear systems

Here linear means distinct generators meet in at most one vertex. In this section every generator has size at least three. The statements about triples impose no condition on unused points.

### Exact link and low-rank identities

At a point \(i\), list the sizes of the incident generators minus one as \(P_i=(b_1,\ldots,b_k)\). The link sets are disjoint. The number of rank-\(s\) selections having \(i\) as a root is exactly
\[
 L_s(P_i)=[x^{s-1}]\,(1+x)^{n-1-\sum b_j}
                  \prod_j ((1+x)^{b_j}-x^{b_j}).
\]
Summing over \(i\) gives \(\sum_{r+t=s}t h_{rt}\). In particular, conditional on \(i\) being present the root probability is \(\prod_j(1-2^{-b_j})\), equal to \((3/4)^{d_i}\) for triples. This independence holds before revealing the other bits.

Let \(a_j(P)\) count parts of size \(j\). Three further quantities are sums over vertices of the following local terms.
\[
\begin{array}{c|c}
 h_{3,1}&(n-3)a_2/3\\
 h_{4,0}&a_3/4\\
 h_{5,0}&a_4/5+\binom{a_2}2
\end{array}                                                       \tag{6}
\]
Every four-set containing a triple has that triple as core. The only other nonempty core of size four is a four-generator. A five-row is a generator or the union of two triples meeting at their unique common point. Three distinct linear triples have union of size at least six by inclusion–exclusion, so no such union is counted twice. These facts prove (6).

For \(11\le n\le15\), the prices use all partitions into parts \(b_j\ge2\) of every total up to \(n-1\), including the empty partition. The largest resulting upper ratio is at most \(249667/10^6\) at \(n=15\). Together with §6 and the given small dimensions this proves the mixed-rank linear theorem.

One consequence is **every Steiner triple system**. A nontrivial order must be odd and \(n(n-1)\) divisible by six, so the next possible order after 15 is 19. There
\[
 \mathbb ET=\tfrac n2(3/4)^{(n-1)/2}<3/4
\]
and the value decreases in odd steps thereafter. The union bound gives \(N/V\ge1-\mathbb ET>1/4\). Apply the half-cube bound. For arbitrary linear mixed ranks the same argument works whenever \(\sum_i\prod_j(1-2^{-b_j})\le3/2\).

### A sharper second moment for linear triples of degree at most five

Let \(d_i\le5\), \(p=(3/4)^5/2=243/2048\), \(\rho_i=(3/4)^{d_i}/2\). Set
\[
 Y_i=(p/\rho_i){\bf1}_{i\in R},\qquad Y=\sum_iY_i.
\]
Then \(Y\le T\), \(\mathbb EY=np\), and each variance is at most \(p(1-p)\).

Join vertices in a graph if they share a triple. The degrees are \(2d_i\). For ordered distinct \(i,j\), write \(\epsilon_{ij}\) for adjacency and let \(h\) be the number of common neighbors minus \(\epsilon_{ij}\). We claim
\[
 \mathbb E Y_iY_j/p^2\le (8/9)^{\epsilon_{ij}}(4/3)^{h/2}.             \tag{7}
\]
Condition on both points being selected. For adjacent points the third vertex on their triple must be absent, replacing two factors \(3/4\) by a single \(1/2\). It occurs in neither remaining matching by linearity. The remaining two matchings share \(h\) input bits. Given those bits the two avoidance tests are independent. For each test divide its conditional pass probability by its unconditional pass probability on the remaining matching. The expected square of this ratio factors over the matching edges. The factors for retaining zero, one and two endpoints are \(1,10/9,4/3\), respectively. Indeed with one endpoint exposed the two pass probabilities are \(1,1/2\). Since \(10/9\le\sqrt{4/3}\), each expected square is at most \((4/3)^{h/2}\). Cauchy–Schwarz proves (7).

For \(0\le h\le10\) convexity bounds \((4/3)^{h/2}\) above by \(1+53h/500\), since \((4/3)^5<(103/50)^2\). The ratio in (7) minus one is at most \(53h/500-\epsilon_{ij}/9\). Counting ordered two-edge walks with distinct endpoints gives
\[
 \sum_{i\ne j} h=\sum_i2d_i(2d_i-2),\qquad
 \sum_{i\ne j}\epsilon_{ij}=\sum_i2d_i .
\]
The convex quadratic \(2d[53(2d-2)/500-1/9]\) on \(0\le d\le5\) is maximized at five. Thus
\[
 \operatorname{Var}Y/n\le p(1-p)+p^2(8\cdot53/50-10/9)<27/128.
\]
We may use (4) with this \(p\) and \(v=27/128\).

For \(16\le n\le20\) we use the exact link counts for degrees two through five together with this variance estimate. Here is why the minimum of two is legitimate **within the class**. Choose the least violating dimension in the class of linear triples of maximum degree five. An unused coordinate gives \(J=e(L)\le V/4\) for its lower slice \(L\). At a point in just one triple the lower slice remains in the class. Write \(H\) for the projected upper slice and \(a,b,c\) for \(|L|,|H|,|L\cap H|\). The split gives \(J=e(L)+e(H)-b-c\). Each upper row contains the two partners, so \(e(H)\le V/16\) by stripping them. Moreover \(a\le2(b+c)\). Every lower trace off the two partners occurs upstairs with both partners. It has at most two lower choices if the full partner trace is absent, by union closure, and at most four otherwise. If \(b+c\ge V/16\), use the half-cube bound on \(L\). Otherwise \(a+V/16-b-c\le V/8\), and \(e(L)\le a+V/8\) by minimality. This proves the reduction. For \(21\le n\le42\) we only need the variance and (1)–(2), without the minimum-degree reduction.

### Analytic finish for \(n\ge43\)

By incoming disjointness \(2\sum_A b_2(A)\le\sum_A|A|\le\sum_A(n-c_A)\). Therefore \(2\sum_A H_2(A)\ge\sum_A(c_A^2-n)\). Put \(w=4(nv+(a-np)^2)\) for the last variance parameters. From (4), for \(a=7,8\),
\[
 Vw/4\ge\sum_A\big[a^2+c_A(a-1)^2+c_A^2-n\big],
\]
using just two units of the available \((a-2)^2\) on two-root selections. Each summand is at least \(w(c_A-1)\) for \(43\le n\le45\) with \(a=7\), and \(45\le n\le61\) with \(a=8\). For \(c\ge1\) the difference is concave in \(n\), so check the two endpoints in each interval. At all four, \(4(a^2-n+w)>((a-1)^2-w)^2\), making the quadratic positive for every real \(c\). For \(c=0\) use \(a^2\ge n\). The exact endpoint checks are in verify.py. This proves the required estimate since \(w>0\).

For \(n\ge61\), \((np-1)^2>3nv\) at 61 and the left side divided by \(n\) increases thereafter. The one-sided variance inequality gives \(\Pr(T=1)\le\Pr(Y\le1)\le nv/(nv+(np-1)^2)<1/4\). It follows by applying the second moment bound to \((np-Y+nv/(np-1))^2\). This finishes the all-dimension result for linear triples of degree at most five.

## 5. Exact price verification

Here are full instructions for reconstructing the finite proofs. The multiplier files contain integers at scale \(S=10^9\). Their entries may simply be taken as witnesses. Numerical linear optimization suggested them. No optimality or solver status is used.

* [prices.txt](prices.txt) has the mixed ten-point calculation, mode 0, then the degree-four calculations, mode 4.
* [linear.txt](linear.txt) has mode 1 for mixed linear systems through 15, mode 2 for linear triples of degrees two through five from 16 to 20, and mode 3 for the variance-only range 21–42.
* [one.txt](one.txt) has the single-pair calculation, mode 5.

Every record starts with \(n\) and the mode. The next three lines are \(w_s,l_s,m_a\), each indexed from 0 through \(n\). The next line lists nonnegative differences \(p_{r,i}-p_{r,i+1}\) from (1) in increasing \(r\), then increasing \(0\le i\le n-r\), with a zero sentinel beyond the last index of each rank. Start at rank 2 in mode 5, otherwise at 3. The remaining local entries are specified below. All prices are kept in scaled units.

Begin with budget \(B=\sum_s w_s\binom ns\) and residual
\[
 z_{rt}=S({\bf1}_{t=1}-{\bf1}_{t=0})-w_{r+t}.
\]
The invariant is \(SJ\le B+\sum z_{rt}h_{rt}\), allowing extra row terms below. Each operation substitutes a proved upper bound for a piece of the residual.

1. In mode 4 add \(t l_{r+t}\) to \(z_{rt}\) and subtract from \(B\) the lower bound (3) multiplied by \(l_s\ge0\) at each \(s\).
2. In the linear modes subtract \(t l_{r+t}\) from \(z_{rt}\). The last three entries of a linear record are prices on (6), subtracted from the corresponding residuals. Add to \(B\) **\(n\) times the maximum** over allowed one-point profiles \(P\) of \(\sum_s l_s L_s(P)\) plus the three local terms of (6) times their prices. These prices are signed. Mode 2 has zero low-rank prices. Mode 3 has zero link and low-rank prices.
3. For each \(m_a\ge0\) subtract \(m_a(a-t)_+^2\) from \(z_{rt}\) and add \(V m_a[nv+(a-np)^2]\) to \(B\). Only modes 2, 3 and 4 use this step. Modes 0 and 5 use the local substitutions of §6.

To finish, for bottom add \(\sum_{t=0}^2 z_{0t}h_{0t}\) exactly, using \(1,n,\binom n2\) except that the last count is one less in mode 5. Pay positive \(z_{rt}\) at \(t\ge3\) separately by \(\binom n{r+t}\max(z_{rt},0)\) for each possible \(r,t\), including \(r=0\).

For every positive possible rank \(r\) and \(0\le c\le u=n-r\), put \(P=\binom c2\), \(D=\binom c3\). Compute the maximum over integers \(0\le b\le P\) of
\[
\begin{split}
 z_{r0}+c z_{r1}+r p_{r,c}-(u-c)p_{r+1,c}
 &+(P-b)z_{r2}-2b p_{r+2,c-2}\\
 &-\min\{(-z_{r3})_+,\,3p_{r+3,c-3}\}
          [D-(c-2)b]_+ .                                          \tag{8}
\end{split}
\]
Omit terms with absent indices. Include the extra rank-three term from §6 in mode 5. To derive (8), add (1) to the residual and use (2) at \(b=b_2\). Each required unit in \(H_3+b_3\) costs at least the smaller penalty in (8). Discard remaining negative terms. Add to the budget \(\binom nr\) times the positive part of the maximum over \(c\) at this rank. This pays even for any adverse rounding. The final budget bounds \(SJ\).

[verify.py](verify.py) uses arbitrary-size integers and tests the endpoints and the adjacent integers to the single possible kink of (8). [independent.cpp](independent.cpp) tries every integral \(b\), independently constructs the residual and uses signed 128-bit arithmetic with undefined-behavior checks enabled. It uses inclusion–exclusion in place of link polynomial multiplication and enumerates ordered link profiles. Exact numerator comparison uses denominators \(15\cdot2^{18}\) in modes 0 and 4, \(60\cdot2^{22}\) in modes 1–3 and 105 in mode 5, before dividing by \(S\). The two implementations agree on every one of the 75 numerators.

## 6. Ten points with zero or one pair

No singleton is present. Consider the full induced system on each six-set \(Y\). Any selection inside \(Y\) has exactly its original core. In the zero-pair case put \(m=3,k=30\), and in the one-pair case \(m=2,k=28\).

The last line of the corresponding price record begins with 10 or 15 prices \(a_{st}\) on nonempty cores, for \(m\le s\le6,\ 0\le t\le s-m\), in increasing order of \(s\) then \(t\). The next entry is \(\gamma\ge0\). In mode 5 the last four entries are \(f_2,f_3,\mu,\nu\). Use zeros for these in mode 0.

Form a local score on \(Y\) as follows.

* Add \(a_{st}\) for every selection of size \(s\) with nonempty core and \(t\) roots.
* For each unordered pair of distinct **triple rows**, add \(\gamma/\binom{4+i}4\), where \(i\) is their intersection size.
* For every triple row with exactly \(j=2,3\) missing directions within \(Y\), add \(f_j\).
* If a pair row is present, for each triple row add \(\mu/\binom{5+i}4\), with \(i\) its intersection size with that pair.

The denominators are precisely the numbers of six-sets containing the two rows. Write \(t_3=h_{3,0}\). The second bullet sums to \(\gamma\binom{t_3}2\ge\gamma(kt_3-\binom{k+1}2)\), by consecutive-integer convexity. In mode 5 the last bullet sums to \(\mu t_3\). For a triple row with \(c\) missing directions, its contribution from the third bullet sums to
\[
 f_2\binom c2(7-c)+f_3\binom c3 .                                  \tag{9}
\]

Accordingly subtract \(\binom{10-s}4 a_{st}\) from \(z_{s-t,t}\), and \(k\gamma+\mu\) from \(z_{3,0}\). Subtract (9) from (8) at rank three. In mode 5 subtract \(\nu\) from \(z_{2,0}\) and add \(\nu\) to \(B\) since there is one pair. Add \(\gamma\binom{k+1}2\) and the sum of the local maxima to \(B\). The sign of the convexity step is important here. The sum of the pieces subtracted, apart from the known pair constant, is at most the local sum plus \(\gamma\binom{k+1}2\).

| Mode | Local pair count | Six-sets | Exact maximum local score |
|---|---:|---:|---:|
| 0 | 0 | 210 | \(245060640/15\) |
| 5 | 0 | 140 | \(41055210000/105\) |
| 5 | 1 | 70 | \(41055209895/105\) |

After (8) the budgets in scaled units are \(995623834697072640/3932160\) and \(26936120493975/105\), respectively. Dividing by \(10^9\) and taking floors gives 253 and 256.

### Two exact six-point enumerations

[deck.cpp](deck.cpp) fixes the possible pair at bits 0 and 1. All \(2^{20}\) triple masks are considered, marking off the images of each representative under all 720 permutations or the 48 preserving the pair. There are 2,136 and 25,136 prefixes. Any triple subset is possible at this stage. The algorithm propagates the cores to every higher rank. At rank four it chooses any sublist of the unforced four-sets, updates the higher cores, does the same at rank five, then takes every permissible top decision. This is exhaustive because a set already equal to its core must be included and any other set can be omitted at its rank. Later decisions cannot change lower cores.

[independent.cpp](independent.cpp) instead sorts triple degrees, within the pair and its complement when present. Relabeling always permits these orders. There are 19,825 and 81,502 ordered prefixes. It branches on individual rows, testing forced inclusion by union of all strictly lower members and computing the local missing-direction statistics directly at the end of rank four. It compares the **entire sorted list** of 19,937 zero-pair and 172,373 one-pair profiles with the first program. The shorter mode-0 projection has 12,149 distinct profiles. The general profile consists of 15 core counts, three triple-intersection counts, three pair-triple counts and two missing-direction counts. The first implementation stores them in bytes. Each count is bounded by the larger of \(2^6\) and \(\binom{20}2=190\).

No continuity or monotonicity assumption about adding high-rank generators is involved. Systems with generators of sizes seven through ten are allowed because (1)–(2) hold in the full cube and all the six-point statistics are intrinsic.

## 7. Pairs and larger generators on ten points

A singleton pivot immediately suffices. The two projected slices are UC, and the lower is contained in the upper, so no upward edge escapes vertically. Add their line-1 bounds from dimension nine. For the rest of this section assume there is no singleton. Let \(G\) have the pair rows as edges.

### Projection

At a pivot let \(L,H\) denote the projected lower and upper slices, \(I=L\cap H\), \(U=L\cup H\). Both \(U\) and the two slices are UC. For upper missing edges the target is outside \(U\), since union with an upper source brings any larger lower row into \(H\). Lower missing edges ending inside \(U\) use at most \(|H\setminus L|\) heads. The other horizontal missing edges are counted by \(e(U)\), with duplicates possible only at sources in \(I\). Adding the vertical edges and subtracting \(N\) gives
\[
 J\le e(U)+\sum_{y\in I}(c_H(y)-2)\le256+\sum_{y\in I}(c_H(y)-2).       \tag{10}
\]
Here \(c_H(y)\) is the missing count at the full upper row. If the pivot has at least seven pair neighbors, it has at most two possible missing directions at every such row. This proves the high-degree assertion.

### The five-coordinate stabilizer lemma

For a bottomless UC family \(H\) on five coordinates set
\[
 Z(H)=\{x\notin H: |x|\ne1,\ x\cup y\in H\text{ for every }y\in H\}.
\]
If \(J(H)>0\) then \(J(H)+|Z(H)|\le8\). This small finite lemma is checked independently twice in [clique.cpp](clique.cpp). The first pass inserts or omits each row in increasing mask order, forcing the unions already present, then scans all stabilizing candidates and missing edges. The second builds a catalogue starting at the empty family and adjoining each possible new row together with all its joins with the old family. Every UC family is reachable by inserting its rows. It tests stabilization by bit-parallel union images and counts escaping edges by shifts. The catalogues agree on all 1,385,552 row sets, including the empty family.

In fact a singleton-free system on \(k+5\) points with a \(k\)-clique of pairs satisfies line 1 for any \(k\ge1\). Slice by the exact selection from that clique. Write \(L\) for the empty-trace slice and \(a=|L|\). For every clique trace of size at least two the slice contains \(L\), by adjoining that clique subset. All edges in clique directions starting with a nonempty clique trace stay inside the family, by the available pairs. Thus each of the \(2^k-k\) slices with trace size other than one contributes at most \(\min(8,16-a)\) using the five-point theorem and the half-cube bound. For a singleton trace with slice \(H\), allocate to it the incoming vertical edges. The contribution is \(J(H)+|L\setminus H|\). This is at most \(a\) when \(J(H)\le0\), and at most 8 otherwise, since \(L\setminus H\subseteq Z(H)\) by mixed union closure and the absence of singleton rows in \(L\). Summing gives the claim since \(2^k-k\ge k\). Take \(k=5\).

### A special thirteen-pair graph

Suppose the pair graph consists of \(K_6\) minus two disjoint pairs, with the other four vertices isolated. Slice by the six vertices. All clique-side selections other than the empty trace, the six singletons and the two absent pairs are internally covered, since each vertex lacks at most one neighbor. Allocate each vertical escape to its **target** trace. The 55 internally covered traces have no such incoming escapes, since every selected vertex is on an available pair in the trace. Each slice contains the empty-trace family \(L\). Write \(a=|L|\), \(l=J(L)\). There are no singletons or pairs in \(L\).

For each absent pair \(ij\), sum the contributions at the empty trace, \(i,j\) and \(ij\). This equals \(J\) of the restriction to the four outside points and \(i,j\), so it is at most 16. The two such sums count \(l\) twice. Each of the two still uncounted singleton traces contributes at most \(1+a\). Indeed its four-point slice \(H\) is bottomless without singletons, so \(J(H)\le4-3=1\) by bottom transfer, and there are at most \(a\) incoming vertical edges.

If \(a\le2\), then \(l\ge2\) by inspection of bottom alone or bottom and one row of size at least three. Hence the total is at most \(55\cdot4+32-2+2\cdot3=256\). Otherwise \(L\) contains a triple and the full four-set by union closure. Each of the 55 slices has score at most 3. At size at least five this follows from the half-cube bound. At size three or four, bottom has at most four escapes, the triple and top have none, and any additional row has at most three. Now \(a\le6\) and \(l\ge-a\), giving at most \(55\cdot3+32+6+14<256\).

### Exhaustive search above the pair threshold

For the remaining graphs of minimum edge count 13 and maximum degree six, the following certificate is a pair of deterministic finite searches. Both allow arbitrary larger rows, with no hypothesis on their incidence structure.

Generate the graphs in vertex order of nonincreasing degree in [graphs.cpp](graphs.cpp), and of nondecreasing degree in [othergraphs.cpp](othergraphs.cpp). Enumerate every such target degree sequence with even sum at least 26 and entries at most six. At each vertex fill its remaining neighbors among later vertices. Residual capacities must be nonnegative and no larger than the number of available vertices. Among vertices having identical target degrees and identical adjacencies to the earlier vertices, choose a prefix as neighbors. Any choice of the same cardinality can be moved to this prefix by a permutation preserving all earlier decisions. This proves coverage inductively, allowing repeats. The first program chooses combinations recursively. The second lists all neighborhood masks of the required cardinality and tests them. Skip the proved clique and special cases. The mandatory graph-generated family consists of exactly the selections without induced isolated points, including bottom. If its size is at least 256 stop by the half-cube bound.

At a row node let \(P\) be the mandatory UC family, \(Q\) the allowed set. Initially \(P\) is the graph family and \(Q\) also allows every row of size at least three. Throughout, \(P\subseteq F\subseteq Q\). Stop whenever \(|P|\ge256\). Define
\[
 C_x=\#\{i\notin x:i\notin a_P(x+i)\},\qquad
 w_x=C_x-1-{\bf1}_{|x\setminus a_P(x)|=1}.
\]
If \(x\in F\), its eventual missing count is at most \(C_x\), since adjoining \(x\) to a mandatory witness covers the new bit. If an included \(x\) has just one root under \(P\), this also kills an escape already counted by \(C\) at its mandatory predecessor. These deductions are distinct and never affect an optional source. Thus
\[
 J(F)\le\sum_{x\in Q}w_x{\bf1}_{x\in F}
 \le\sum_{x\in P}w_x+\sum_{x\in Q\setminus P}\max(w_x,0).
\]
Stop at an upper bound of 256 or less. Also test (10) at every pivot. For upper row \(x\) with both endpoints in \(Q\), include \(C_x-2\) if both are mandatory, and its positive part otherwise. If the sum is nonpositive the node is proved. The first program can restrict its optional upper scan to \(w_x>0\), since \(C_x>2\) implies this condition.

An optional \(x\) implies every \(y=x\cup z\) with \(z\in P\). If any required row is forbidden, or the union of the required rows with \(P\) reaches 256, remove \(x\) from consideration for a violation. For \(w_x>0>w_y\) on optional rows transfer \(\min(w_x,-w_y)\) from \(w_x\) to \(w_y\). The change in the weighted sum is a nonnegative multiple of \({\bf1}_{y\in F}-{\bf1}_{x\in F}\). The upper bound falls by the amount transferred. The transfers can be stopped at any stage. A remaining positive row is chosen to branch. Exclusion forbids that row, inclusion adds every required join, giving precisely the new UC closure. Both branches are checked unless contradictory. Prices are rebuilt at the next node. Failure to find a required branch is fatal. There is no visit limit.

The first implementation propagates cores by subset recursion. The second makes an upward-closed bit plane for mandatory coverage in each direction. They use different orders of transfers, branching scores and search paths.

| Enumeration | Completed graph templates | Row-search nodes | Unresolved in scope |
|---|---:|---:|---:|
| Descending | 32,477,727 | 1,697,262 | 0 |
| Ascending | 25,034,817 | 4,999,434 | 0 |

The template totals include repeats and immediate prunes. They need not agree. Per-edge-count numbers are in [replay.log](replay.log).

## 8. Scope, examples and replay

### Remaining cases

For ten points, a normalized violation must simultaneously have

* no singleton, **2 through 12** pair rows, pair maximum degree at most six and no five-clique of pairs,
* \(29\le N\le255\), by \(J\le9N\) and the half-cube bound,
* a connected spanning hypergraph of irredundant generators of size at least three, by [Track 3 §3.2](../integer-s1-first-band/REPORT.md) with the given theorem through nine.

The first two bullets are necessary filters, and the third is an additional restriction even when the pair graph connects the ground. No assertion is made that every surviving graph admits a difficult UC completion. The searches certify the stated dense range. They do not certify unrestricted dimension ten. The middle pair counts are the gap in this approach. In particular the proof of §6 uses a fixed triple-pair multiplicity in the one-pair case. That multiplicity changes when the pair count changes.

There is a further bottomless consequence. In the absence of singletons a pair row \(P\) may be removed while retaining union closure. The score lost is \(7-t_P\), where \(t_P\) is the number of triple rows containing the pair. Indeed the pair contributes \(8-t_P\) escapes and one unit of size, and no row immediately below it is present. Thus with two pairs the normalized score is at most \(256+7=263\) by retaining one. The bottomless score is at most **254**. A bottomless violation therefore requires **3 through 12** pairs and normalized \(J\ge266\). The analogous bound using all but one deletion is \(J\le256+\sum_{P\ne P_*}(7-t_P)\) for any retained pair \(P_*\).

For linear systems the new all-size theorems require the minimum generator size specified in §1. They do not cover arbitrary degrees at arbitrary \(n\), or arbitrary graph attachments to a large linear system. Even within pure linear triples, degrees above five in general dimension remain unresolved. The exact disjoint-link formula gives one-point marginals. Dependence between different links is real, and the variance calculation in §4 uses both codegree one and the degree cap. The Steiner conclusion uses the separate high-density test. These results do not imply the full Integer S1 envelope.

### Checks on designs

[designs.py](designs.py) constructs the Fano plane, the affine plane of order three, a cyclic system on 13 points, the binary and Bose systems on 15 points, the projective plane of order three and both planes of order four. It also reads **both lists of masks in each** of the supplied Phase 12 linear JSON files. [designs.cpp](designs.cpp) exhausts all selections on each of these systems. It checks the link polynomial by rank, disjoint incoming minimal extensions through size three, persistence of allowed directions and escaping-edge counts with and without bottom. Equal singleton differences contributed by several generators are counted once. The twelve gap values of the six Phase 12 witnesses under the two conventions are in the replay log. The six normalized values agree with the supplied records.

| System | \(N\) | \(e\) | Gap with bottom | Gap without |
|---|---:|---:|---:|---:|
| Fano, STS(7) | 37 | 35 | 34 | 40 |
| AG(2,3), STS(9) | 197 | 81 | 244 | 252 |
| Cyclic STS(13) | 4,032 | 1,599 | 4,481 | 4,493 |
| Binary STS(15) | 18,680 | 4,755 | 22,117 | 22,131 |
| Bose STS(15) | 18,170 | 5,805 | 20,557 | 20,571 |
| PG(2,3) | 704 | 598 | 2,154 | 2,166 |
| AG(2,4) | 6,296 | 5,104 | 17,576 | 17,591 |
| PG(2,4) | 25,237 | 30,765 | 518,760 | 518,780 |

The gap is \(V/4-J\). Exhaustiveness here concerns selections in the listed examples. The universal results come from the proofs, including for Steiner systems outside these examples.

### Reproduction

Run **./run.sh** in this directory. It uses the requested virtual-environment Python with bytecode disabled and both thread counts set to one. It compiles C++17 with clang++ at -O3 in a fresh temporary directory, runs the independent searches, and requires successful completion of both. The price checker also runs with undefined-behavior instrumentation. There are no solver calls, stochastic cuts, timeouts or unfinished indices in the verification. The three read-only Phase 12 JSON files are used only for design checks. All other finite verification inputs are local. The recorded [replay](replay.log) completed with exit code zero in about 168 seconds on this machine.
