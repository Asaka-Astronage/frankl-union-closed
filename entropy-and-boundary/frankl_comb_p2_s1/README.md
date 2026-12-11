# Weighted pair avoidance and the integer boundary inequality

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**Weighted P2 remains open.** The sharp target \(1/4\) holds in arbitrary dimension if all but at most one union generator have a private point. For every eligible family, every maximum-frequency pivot has a partner of loss at most \(37/93=0.39784946\ldots\). The second result uses a published entropy inequality and a finite rational certificate. The asymptotic upper bound from the same argument is \((3-\sqrt5)/2\). Searches covered each dimension from 7 through 24.

**Integer S1 is independently certified through eight points.** The original four pruning arguments are sound. A separately written verifier regenerates the orders, starts the dimension induction at the bottom, and finishes without either shadow-pruning rule. The arbitrary marked-graph theorem passes the mathematical audit. Its parity lemma, multivariate coefficient argument, endpoint algebra, and empty-row reduction are suitable for publication. This verdict concerns correctness. The supplied literature audit reports no exact match in the sources it examined. It does not establish priority.

**The first sparse interval remains open in general.** Integer S1 holds at every size for graphs with singleton generators and any number of additional generators of arbitrary size, if each additional generator has a point private to it. A dimension-minimal counterexample in the first sparse interval has **no private point in any irredundant generator**. The proof carries an explicit nonnegative slack through a coordinate split. A five-fold product with genuine triple generators defeats a different, strengthened two-coordinate induction. The targeted searches reached equality at \(n=9,N=84\).

## 1. Weighted P2, conventions and obstructions to averaging

Write \(d_i\) for the number of rows containing \(i\), \(u_{ij}\) for the number avoiding both points, and \(N=|\mathcal F|\). The loss and integer score are
\[
 D_{ij}=\frac{u_{ij}+\tfrac12|d_i-d_j|}{N},\qquad S_{ij}=N-4ND_{ij}.
\]
We use the union of the rows as ground set and transversals of the nonempty rows. Adjoin the empty row when needed. Removing it subtracts one from the numerator of \(D\) and one from its denominator, improving every certified upper bound below one. Throughout, at least one row is nonempty.

There is a coefficient error in the question's displayed four-cell equivalence. For \(d_x\ge d_y\), the correct condition is
\[
 3p_{00}+p_{10}-3p_{01}-p_{11}\le0.
\]
The \(01\) cell has weight three because \(x\) is absent. Equivalently \(S_{xy}=2W_y-Z\), where \(Z=3|\mathcal F_{\neg x}|+|\mathcal F_x|\) and \(W_y\) counts occurrences of \(y\) with these weights. All searches use the absolute-gap objective directly.

**A single family defeats several dual proposals.** Use the six rows \(\varnothing,b,x,bx,xc,bxc\). Its unique minimum transversal is \(\{b,x\}\). Here are all the losses.

| Pair | Degrees | Avoiders | Loss |
|---|---|---:|---:|
| \(b,x\) | \(3,4\) | 1 | \(1/4\) |
| \(x,c\) | \(4,2\) | 2 | \(1/2\) |
| \(b,c\) | \(3,2\) | 2 | \(5/12\) |

Thus **any distribution assigning any mass outside the winning pair fails on this family**. Uniform pairs give \(7/18\), weights proportional to \(p_i p_j\) give \(19/52\), and weights proportional to \(1-q_{ij}\) give \(59/156\). The mean over the unique minimum transversal crossed with its complement is \(11/24\). Choosing a row with positive probability for the top and uniformly sampling two of its points also fails. Sampling absent pairs with positive mass on the empty row fails for the same reason. A fixed distribution on labelled pairs cannot work on all relabellings. Averaging its loss over the six relabellings already gives \(7/18\). This is an exact obstruction even to a randomized mixture of such fixed distributions. The two maximal proper rows have complements \(\{b\}\) and \(\{c\}\). Cloning these letters into nonempty blocks of size at least two makes sampling within a coatom complement possible and still excludes \(x\) from every such sample. All these pairs lose, including same-block pairs. The example also rules out every universal bound strictly below \(1/4\).

Ordinary one-point witnesses in the two slices need not coincide. At the maximum pivot of the prior 27-row family the lower slice is \(\{\varnothing,B\}\) with \(|B|=3\). Its half-frequency points are exactly \(B\). Each has upper-slice degree \(12/25\), so their signed tilted scores are all \(-1\). This directly blocks a contraction proof that chooses a common half-frequency point from two separate Frankl applications.

A dual distribution chosen after seeing the whole family, with arbitrary zero weights, is equivalent to the existential question by linearity. These examples exclude particular prescriptions. In the earlier 35-row example the three pairs *inside the specified minimum transversal* have 9, 9 and 10 avoiders. The family has \(\tau=3\), so a two-point transversal of the family does not exist. The earlier 27-row example with \(\tau=2\) defeats every minimum transversal pair in the weighted problem. Prior weighted report · Prior transversal constructions

## 2. A combinatorial class with arbitrarily many generators

**Theorem.** Suppose \(\tau\ge2\) and there is a generating list of nonempty sets in which all but at most one generator have a private point, meaning a point in no other listed generator. Then some pair has \(D\le1/4\). There is no bound on generator size or number, and intersections of generators can be arbitrarily complicated.

**Proof.** Include the empty union. If every generator has a private point, the choice of generators can be read from these points. Every subset of labels gives a different row. Two private points from different generators are independent fair bits, and there must be at least two generators.

Otherwise call the exceptional generator \(G\) and label the other \(m\) generators by \([m]\). Their private points identify the selected subset \(T\subseteq[m]\). Each \(T\) gives its baseline union, and one extra row precisely when the baseline misses part of \(G\). For \(z\in G\), let \(J_z\) be the labels of the other generators containing \(z\). Every \(J_z\) is nonempty since \(G\) has no private point. Each is proper since a point in all generators would hit every nonempty row. The rows missing \(z\) are exactly the baseline choices disjoint from \(J_z\). Their number is \(a_z=2^{m-|J_z|}\). Two such columns have \(u_{zw}=2^{m-|J_z\cup J_w|}\) common avoiders.

If two label sets are incomparable, \(2u_{zw}\le\min(a_z,a_w)\). Hence
\[
 4u_{zw}+2|a_z-a_w|\le2\max(a_z,a_w)\le 2^m\le N.
\]
If all the label sets form a chain under inclusion, take \(z\) with minimum \(J_z\). An extra row occurs precisely for \(T\cap J_z=\varnothing\). Choose a label \(j\notin J_z\) and its private point \(y\). Toggling \(j\) preserves the number of rows above \(T\), their baseline/extra status and the presence of \(z\). Thus \(y\) is a fair bit independent of \(z\). Since \(a_z\le2^{m-1}\le N/2\), \(p_z\ge1/2\). This pair has \(D=(1-p_z)/2+(p_z-1/2)/2=1/4\). This includes repeated identical label sets and singleton \(G\). ∎

Thus every irredundant generating system of a counterexample has at least two generators without private points. The theorem can apply beyond both the five-generator and height-three results. For example, use arbitrarily many distinct private points on ordinary generators, with a further three-point generator whose points are shared with different ordinary generators. A direct check of 1,482 random eligible constructions is in the tactics log. [Checks](tactics.json)

## 3. What union entropy actually gives for the 3:1 tilt

**Theorem with a finite arithmetic certificate.** For every maximum-degree \(x\) there is a distinct \(y\) with \(D_{xy}\le37/93\). Along any sequence with \(N\to\infty\), \(\limsup\min_{y\ne x}D_{xy}\le\alpha=(3-\sqrt5)/2\). Neither constant is asserted optimal.

**Why applying the uniform argument verbatim fails.** Let \(\mu\) be the tilted law on the original rows and \(\nu\) the union of two independent samples. If \(r=\mu(x\text{ absent})\), the Gibbs identity in bits is
\[
 H(\nu)-H(\mu)=(r-r^2)\log_2 3-D_{\rm KL}(\nu\|\mu).
\]
It follows by substituting \(\log_2\mu(A)=\mathbf1_{x\notin A}\log_2 3-\log_2 Z\). The left side can be positive even at a unique maximum pivot. In the six-row example of §1, the input weights in row order \(\varnothing,x,xc,b,bx,bxc\) are \((3,1,1,3,1,1)\). The union weights over denominator 100 are \((9,7,9,27,21,27)\). The entropies are approximately 2.370951 and 2.386729 bits. Closure supplies support, while uniformity provided the old entropy ceiling. The ordinary Frankl statement does not apply directly to this nonuniform measure. The earlier specified-pivot lift already encodes Frankl at the exact half threshold. Poonen-style coefficients can still certify a partner using local union-stable traces, but the §1 example precludes diffuse averaging, and the prior triple obstruction defeats fixed support on the avoiding member. The conditioned Bernoulli realization has ambient bias \(1/4\) at \(x\), \(1/2\) elsewhere. Gendler's density theorem has an ambient mass hypothesis of \(3/4\) here and no distinct-partner selection. These facts leave room for stronger arguments. [Gilmer](https://arxiv.org/abs/2211.09055) · [Poonen](https://www.sciencedirect.com/science/article/pii/0097316592900686) · [Gendler, Theorems 2.5–2.6](https://arxiv.org/pdf/2504.13347) · Prior audit of the printed \(p_i,q_i\) issue

**Project away the pivot first.** Let \(L,H\) be the projected absent and present slices, with sizes \(a,b\), put \(i=|L\cap H|\), \(U=L\cup H\), \(M=|U|=a+b-i\), \(Z=3a+b\), and \(z=Z/N\). The projected tilted law \(P\) has unnormalized weights 3 on \(L\setminus H\), 1 on \(H\setminus L\), and 4 on \(L\cap H\). Every coordinate in its ground set is a possible distinct partner. Its support is union-closed, and
\[
 h=H(P)=\log_2 Z-\frac{3(a-i)\log_2 3+8i}{Z}.
\]
Writing \(\varphi=(1+\sqrt5)/2\) and \(t=\max_{y\ne x}P(y)\), Chase–Lovett Claim 4.1 gives \(H(P\vee P)\ge\varphi(1-t)h\) for independent inputs. Closure gives \(H(P\vee P)\le\log_2M\). Consequently
\[
 t\ge1-\frac{\log_2 M}{\varphi h},\qquad
 \min_{y\ne x}D_{xy}=\tfrac14+\tfrac z2(\tfrac12-t).
 \tag{1}
\]
The equality uses maximum pivot orientation. The usual one-point bound gives \(b/N\ge\alpha\), so \(1\le z\le\sqrt5\). Since weights vary by a factor at most four, \(\log_2M-h\le2\) and \(M\ge N/2\). Letting \(N\to\infty\) in (1) gives \(t\ge\alpha-o(1)\) and \(\tfrac14+\tfrac{\sqrt5}{2}(\tfrac12-\alpha)=\alpha\). [Chase–Lovett, Claim 4.1](https://arxiv.org/pdf/2211.11689)

**All \(M\ge128\), with an explicit bound.** Put \(s=i/N\) and \(K=4\ln4-3\ln3\). The entropy deficit in natural units is
\[
 (\log_2M-h)\ln2
 =\frac{\tfrac32(z-1)\ln3+Ks}{z}+\ln\frac{1-s}{z}.
\]
The expression is concave in \(s<1\). Its unrestricted maximum is at \(1-s=z/K\). Therefore the deficit in bits is at most \(A+T/z\), where
\[
 A=(\tfrac32\ln3-1-\ln K)/\ln2<-.2347,\qquad
 T=(K-\tfrac32\ln3)/\ln2<.8677.
\]
Since \(\log_2 M\ge7\), (1) bounds the loss by
\[
 f(z)=\tfrac14+\tfrac z2\left(\frac{.61804\cdot7}{7+.2347-.8677/z}-\tfrac12\right).
\]
Here \(1/\varphi<.61804\). This function is convex on \([1,2.23607]\) because \(z^2/(cz-d)\) is affine plus a positive multiple of \(1/(cz-d)\) with \(c,d>0\). Both endpoint values are below \(37/93\), the larger being below .397450. All decimal constants in these comparisons are rationals, with the logarithm enclosures checked in the certificate.

**A simpler \(7/16\) corollary without a new finite enumeration.** If \(M\le50\), both projected slices satisfy the published 50-set Frankl theorem. Thus \(2W\ge\max(3a,b)\) for the largest tilted incidence, even if the two slice witnesses differ. The loss is at most \(1/4+\min(3a,b)/(4N)\le7/16\). For \(M>50\), repeat the preceding convex endpoint calculation with 5 in place of 7 since \(\log_2 M>5\). Both endpoint values are below .407, which is already below \(7/16\). Refining this small-size step gives the next certificate.

**All smaller \(M\).** Normalization and \(\tau\ge2\) give \(a\ge2\), \(M\ge2\). Both slices have a nonempty projected member. Let \(g(m)=\lceil m/2\rceil\) for \(m\le50\) and \(g(m)=\lceil381966011\,m/10^9\rceil\) otherwise. Every such union-closed slice has a column of degree at least \(g(m)\) by the published 50-set corollary and the one-point entropy theorem. Enumerate \(2\le M<128,\ 2\le a\le M,\ \max(1,M-a)\le b\le M,\ b\ge g(a+b)\). This includes all feasible cardinalities. The maximum tilted incidence \(W=Zt\) is an integer bounded below by
\[
 \max\{\lceil Z(1-\log_2 M/(\varphi h))\rceil,\ 3g(a)+1,\ g(b)\}.
\]
The extra 1 comes from the top row in \(H\), which contains the witness in \(L\). With outward rational rounding, the largest bound on \((N+Z-2W)/(4N)\) in 269,496 parameter tuples is \(37/93\), at \(M=85,a=57,b=36,i=8,W_{\rm lower}=76\). This is a maximum of the relaxation. No realizing family is claimed. The checker uses 18 terms of the rational atanh expansion of a range-reduced logarithm and bounds its tail by a geometric series. It also certifies the constants and endpoints in the large-\(M\) argument. Removing an adjoined bottom preserves the original degree order and the upper bound. [Arithmetic certificate](tilt_bound.py) · [Output](tilt.json) · [Vučković–Živković, Corollary 3](https://ipsitransactions.org/journals/papers/tir/2017jan/p9.pdf#page=5)

## 4. Weighted counterexample searches

Every accepted proposal uses its actual union closure, all ground points, \(\tau\ge2\), and the maximum integer score over **all** pairs. A nonempty intersection of the nonempty generators fails the transversal requirement and is excluded. Annealing ranks valid moves by \(S_{\max}/N\), so a negative numerator would be a counterexample.

| Search, covering every \(n=7,\ldots,24\) | Eligible evaluations | Distinct objects within dimensions | Lowest score |
|---|---:|---:|---|
| Structured seeds and mutations | 16,812 | 16,160 normalized generator lists | 0 in every dimension |
| Distinct ground columns enforced | 37,658 | 36,785 labelled families by SHA-256 of sorted rows | Strictly positive in every dimension |

The structured seeds include the actual 35-row family, its projection at \(n=7\), disjoint-point blow-ups, its square and cube, the six-row equality family, and line and complementary-line generators of \(PG(2,2), PG(2,3), PG(2,4)\). The order-four construction uses \(\mathbb F_2[t]/(t^2+t+1)\). The code checks line sizes and all line intersections. The exact \((N,S_{\max})\) values for line unions are \((37,21),(704,496),(25237,19341)\). The 35-row example and its square and cube give \((35,27),(1225,945),(42875,33075)\). In particular its global loss is \(2/35\). More generally cloning preserves the old cross-column witnesses, and taking a Cartesian product preserves every within-factor probability. These operations alone cannot turn a witness into an all-pairs failure. The perturbations change the incidences themselves.

The second run mutates incidence vectors on generator labels, includes starts derived from the 35-row example, rejects equal ground columns, and saves the best family both overall and with \(N\ge35\) in each dimension. Its closest probability margin was \(1/(4\cdot13)\) at \(n=7,N=13,S=1\). The closure caps of 2,400 and 3,000 rows apply to random proposals in the respective runs. Large specified seeds were scored without the first cap. Counts across searches can overlap. [Structured search](hunt_pairs.py) · [All seed scores and witnesses](pairs.json) · [Distinct-column search](hunt_distinct.py) · [Per-dimension witnesses](distinct.json)

## 5. Integer S1 and the marked-graph audit

Write \(W=\sum_{A\in F}|A|\), \(E\) for internal cube edges counted once, \(e=e^+(F)\) for upward edges leaving the family, and \(C=W+E=nN-e\). Two different immediate predecessors of an outside vertex would union to it. Thus \(e\) also counts outside heads. Put \(B(0)=0\), \(B(N)=(k+2)N-2^{k+1}\), \(k=\lfloor\log_2N\rfloor\). The first sparse line is \(e\le N+2^{n-2}\) on \(2^{n-3}\le N<2^{n-2}\). For \(N\ge2^{n-1}\) the outside-head bound \(e\le2^n-N\) suffices. For \(2^{n-2}\le N<2^{n-1}\) use Karpas's theorem \(e\le2^{n-1}\). [Karpas, Theorem 1.3](https://arxiv.org/pdf/1708.01434)

For a family of \(N>0\) that omits bottom, adding it increases \(C\) by its number \(s\) of singleton rows. Those rows generate at least \(2^s-1\) nonempty sets, and \(s<B(N+1)-B(N)=\lfloor\log_2N\rfloor+2\), including the last cardinality before a power of two. Thus normalization suffices. The empty family can be covered by \(B(0)=0\).

**Audited theorem.** Generate \(F\) from the edges of any finite simple graph \(G\) and singleton marks \(P\). Then \(C(F)\ge B(N)\) for either convention on the empty union. With bottom present its root polynomial has nonnegative coefficients in the basis \((1+t)^k\). The following checks the actual sign argument, including the states created by fixing witnesses. Original argument, §§B1–B2

1. **What the polynomial counts.** For any cube vertex \(X\), the largest contained member is the union of all generators in \(X\), with bottom available. Its complement within \(X\) is \(R(X)\), exactly the selected unmarked vertices with no selected graph neighbour. Zero roots characterize a member. A single root gives a unique immediate predecessor in \(F\), and an outside vertex with such a predecessor has one root. For \(H(t)=\sum_Xt^{|R(X)|}\), this gives \(H(0)=N,\ H'(0)=e,\ H(1)=2^n\).
2. **Parity lemma.** Let \(L(G,P)=\sum_X(-1)^{|R(X)|}\). Induct on the number of vertices, allowing arbitrary marks in the induction hypothesis. For the edgeless graph, toggle one unmarked vertex to cancel every term, or get \(2^n\) if all are marked. The zero-vertex graph gives 1. Build up the desired graph one edge at a time. On adding \(uv\), only subsets containing both endpoints change isolation statuses, and only at these endpoints. If zero or two old roots disappear, the sign change is zero. If only \(u\) was an old root, the change is twice the sign contributed by all other old roots. Here “other” excludes both endpoints.
3. **Why the signed residual is nonnegative.** In that last case \(u\) is unmarked. Fix \(u,v\) present and every old neighbour of \(u\) absent. A marked \(v\) needs no witness. For unmarked \(v\), partition by its first selected old neighbour \(w\) in a fixed order, force \(w\) present and earlier neighbours absent, and discard inconsistent prescriptions. This covers precisely the case of \(v\) already being covered. The witness \(w\), when present, is covered by \(v\). After the edge addition both endpoints are covered. Mark every free vertex adjacent to a fixed present vertex, retaining all its previous marks. The sign from the remaining vertices is exactly the parity sign of this smaller induced marked graph. The induction hypothesis applies. Summing the disjoint cases and interchanging the endpoint roles proves that adding an edge cannot decrease \(L\). This proves the parity lemma for every graph of the given order. Shared neighbours and triangles only affect which prescriptions are inconsistent.
4. **Every shifted coefficient.** In \(\sum_X\prod_{v\in R(X)}(s_v-1)\), the coefficient for a set \(I\) is \(\sum_{X:I\subseteq R(X)}(-1)^{|R(X)\setminus I|}\). It vanishes if \(I\) meets a mark or contains an edge. Otherwise force \(I\) present and its open neighbourhood absent. No free vertex is adjacent to \(I\), so the coefficient is exactly \(L(G-N[I],P\setminus N[I])\ge0\). Specializing \(s_v=1+t\) gives \(H(t)=\sum c_k(1+t)^k,\ c_k\ge0\).
5. **Integer bound.** The three polynomial evaluations give \(\sum c_k=N,\ \sum k c_k=e,\ \sum2^k c_k=2^n\). Consecutive differences of \(2^k\) increase, so \(2^k\ge2^{j+1}(k-j)\) for integral \(k\ge0,j\ge-1\), with contact at \(k=j+1,j+2\). Sum with weights \(c_k\). This yields \(e\le jN+2^{n-j-1}\), hence \(C\ge B(N)\) with \(j=n-\lfloor\log_2N\rfloor-2\) for \(N<2^n\). The full cube gives equality directly.

An unmarked isolate of the ambient graph contributes a factor \(1+t\). A marked isolate contributes 2. Components multiply independently. This handles unused coordinates, disconnected graphs, all marks, no edges, and the singleton family \(\{\varnothing\}\). Removing bottom uses the cost argument above. No assumption of disjoint triangles, connectedness or regularity entered the proof.

**Independent computational audit.** On 5,005 cases in dimensions 1–11, including 3,066 distinct labelled inputs, an independent script forms the literal generator closure, counts edges by deletion, and calculates root signs by vertex adjacency. It checks every univariate shifted coefficient and all three moments, every multivariate coefficient in 3,640 cases through dimension eight, 3,752 missing-edge comparisons, and 4,596 nonempty bottom-deleted cases. Inputs include random densities and marks, overlapping triangles, paths, stars, matchings, cliques and edgeless graphs. All checks passed. The correctness verdict rests on the proof above. [Audit code](audit_graph.py) · [Counts](graph.json)

## 6. Independent certification through eight points

**Reductions for the inequality.** Work by induction in the ambient dimension, adjoining bottom. An unused direction can be erased. Split any used direction into projected slices \(L,H\), with \(a=|L|, b=|H|, I=L\cap H, U=L\cup H\). If its singleton is present, \(L\subseteq H\) and \(C(F)=C(L)+C(H)+N\). We use
\[
 B(a+b)\le B(a)+B(b)+a+b. \tag{2}
\]
Indeed \(B(m)\) is the least total leaf depth of a binary prefix tree with \(m\ge1\) leaves. In an optimal full tree a shallow leaf can be split and a deepest sibling pair merged, reducing cost when their depths differ by at least two. The two possible depths and Kraft equality give the formula for \(B\). Attach two optimal trees to a new root for (2).

If the direction has no internal edge, \(I=\varnothing\). Projection to \(U\) preserves \(N\). \(C(F)-C(U)=b-X\), where \(X\) counts edges between the exclusive slices in the projected cube. Every such edge goes up from \(L\) to \(H\), since a lower \(H\)-row joined with an upper \(L\)-row forces the upper row into \(H\). Each head in \(H\) has at most one predecessor in \(L\), because \(L\) is union-closed. Thus \(X\le b\). This proves the reduction for the inequality without relying on a classification of equality. Together with the two dense lines, the residual problem has bottom, full support, no singleton, an internal edge in every direction, and \(N<2^{n-2}\). At \(n\le2\) the analytic cases suffice.

**Why enumerating orders suffices.** Write \(s\le t\) if the presence of \(t\) implies the presence of \(s\). This is a partial order because twins would prevent an internal edge in their directions. Every row is a downset. The union \(M_i\) of the rows avoiding \(i\) is the complement of the principal filter of \(i\), by the definition of implication. It is a member. Join it to the upper endpoint of an \(i\)-edge to force \(M_i+i\). Thus bottom and all \(M_i,M_i+i\), closed under union, are mandatory. Other nonsingleton ideals are initially permitted. Starting from a mandatory UC family \(P\), including one candidate \(x\) adds exactly \(x\cup A,\ A\in P\), and gives another UC family. Checking every feasible binary continuation therefore suffices.

**Hostile review of the original pruning rules.** The following addresses the predicates in the C++ source, including their strictness. [Original verifier](../../pair-and-boundary/integer-boundary/poset_check.cpp)

1. **Sorted row prices.** Charge each optional selected row \(x\) its rank and every edge to a mandatory row. For an optional upward neighbour \(y=x+t\), charge at \(x\) if a mandatory subset of \(y\) contains \(t\). Then union with that subset forces \(y\) as soon as \(x\) is present. A mandatory edge is in the base cost. An edge with one mandatory endpoint is charged at its optional endpoint. An optional–optional edge is charged only at its lower endpoint. No double counting occurs. The bitwise union of mandatory subsets computes precisely the required bit test. Summing the cheapest required number is a lower bound even when the cheapest choices cannot coexist. Excluding candidates whose mandatory unions are forbidden or exceed the size ceiling loses no completion.
2. **Affine transfers.** Subtract a common slope from each optional price. For \(y=x\cup A\) with mandatory \(A\), the selection bits satisfy \(1_x\le1_y\). Moving \(\delta\ge0\) from the price of \(y\) to that of \(x\) changes the linear form by \(\delta(1_x-1_y)\le0\). Zero-initialized slots outside the optional list cannot donate positive mass. Multiple transfers telescope. Select every remaining negative coefficient for a lower bound, then restore slope times the candidate size. The original implementation compares at each actual size, so the \(2\)–\(15\) bucket crossing dyadic breakpoints is safe.
3. **Potential heads and the \(j=0\) strictness test.** A head \(y\) of colour \(t\) must be outside the mandatory family. Its predecessor \(y-t\) must be viable. Every mandatory subset of \(y\) must miss \(t\), or joining it to \(y-t\) would force \(y\). This overestimates possible colours and heads. Adjacent actual heads have the same colour. Going down from a head without deleting its root preserves the uncovered root, and deleting its root reaches a member. Thus every monochromatic component misses its colour direction. Karpas's component theorem argument gives the half-cube ceiling. A vertex guaranteed not to be a head can be added if it has no potential head neighbours, or if all potential neighbour colours equal a single bit present in that vertex. In the latter case the enlarged component still lies in the hyperplane where that bit is present. This proves **strict** inequality for the original shadow, which is necessary when searching for ties. The possible-head count in the sparse bucket also uses the least allowed \(N\), a conservative threshold. [Karpas, §4](https://arxiv.org/pdf/1708.01434#page=9)
4. **Projected excess for \(j=1\).** Let \(d_H(v)\) count horizontal missing upward neighbours in \(H\) at a projected row \(v\). Direct inclusion–exclusion of slice edges gives \(e(F)=e(U)+e(I)+a-|I|+X\), with \(X\) the exclusive cross edges as above. A missing extension of an \(I\)-row either goes outside \(U\), counted by \(d_H\), or goes to \(H\setminus L\). It cannot go to \(L\setminus H\) by mixed union closure. The latter heads and the \(X\) heads together use at most \(b-|I|\) predecessors-to-head edges, by union closure of \(L\). Therefore
\[
 e(F)-N\le e(U)+\sum_{v\in I}(d_H(v)-2). \tag{3}
\]
Karpas in dimension \(n-1\) bounds \(e(U)\le2^{n-2}\). The program counts a potential horizontal head in direction \(t\) at an internal upper endpoint only when the potential colours include \(t\). This upper-bounds \(d_H\). Keep the entire excess on forced vertical edges and only its positive part on possible vertical edges. A negative upper bound proves strictness. Empty intersections give excess zero and cannot trigger the original strict prune.

The optional-row feasibility tests are invariant under the current group. The inclusion branch stabilizes the chosen row. The omission branch removes its whole orbit only after the inclusion branch is covered. Any completion meeting the orbit can be carried to one containing the chosen row. The program checks the mandatory family's actual cost before searching descendants. Hitting a per-order budget returns “unfinished”. The driver requires zero unfinished orders. All masks and row-image bytes fit at \(n=8\), including image 255. The 16,999 upstream order encodings also match the independent catalogue type for type after canonicalization. The original four eight-point runs reproduced all node, order, tie and violation counts exactly. [Replay driver](replay.py) · Original-run comparison

**Separate certificate for the inequality.** The new order enumerator adds a maximal point above an arbitrary ideal, and canonically minimizes the sequence of strict predecessor masks in a linear extension. The next least predecessor mask can be selected greedily, branching over ties. Eligible tied vertices with the same successors are interchangeable. Removing a maximal element proves inductive coverage, and each encoding reconstructs its order. The resulting counts for \(n=1,\ldots,8\) are \(1,2,5,16,63,318,2045,16999\). The verifier consumes this independent catalogue. It computes mandatory costs incrementally, branches with a different tie order, and quotients only by symmetric groups of vertices with identical strict predecessors and successors, refined by included branches. Within such a cell, intersection size with a candidate determines its orbit. It tests strict violations, uses dyadic buckets, and has no node budget. It uses the audited price and transfer inequalities. **Both original shadow rules are disabled**. Dense buckets are covered analytically.

| Eight-point sizes | Orders | Roots surviving forced rows and size cap | Visited nodes | Violations |
|---|---:|---:|---:|---:|
| 1–7, three dyadic buckets | 16,999 each | 0 | 0 | 0 |
| 8–15 | 16,999 | 10,738 | 10,738 | 0 |
| 16–31 | 16,999 | 10,792 | 155,018 | 0 |
| 32–63 | 16,999 | 10,792 | 3,997,074 | 0 |

A separately enabled (3) upper bound using mandatory unions alone reduces the last search to 270,456 nodes and agrees. The primary independent run certifies the inequality by dimension induction, without importing the older six-point UC census or the seven-point gluing counts. The original residual zero-tie results were audited and replayed. The new strict-violation run does not independently enumerate the claimed equality isomorphism classes. Two earlier no-symmetry timing runs stopped after a complete certificate became available. Their partial logs are not proof inputs. [Order generator](orders.py) · [Independent verifier](certify.cpp) · [Driver](certify.py) · Primary proof log · Projection-enabled log

## 7. A slack-carrying S1 reduction for a private point

**Least-member split lemma.** Let the parent contain bottom. Suppose the rows containing \(x\) have a least member \(\{x\}\cup D\) under inclusion. In the lower slice keep \(L\) on the coordinates other than \(x\). In the upper slice strip \(x\) and all of \(D\), leaving a UC family \(K\). Put \(d=|D|,\ a=|L|,\ b=|K|\), and \(c=|\{T\in K:T\cup D\in L\}|\). Then
\[
 C(F)-B(a+b)=[C(L)-B(a)]+[C(K)-B(b)]+\Delta,\qquad
 \Delta=B(a)+B(b)+(d+1)b+c-B(a+b)\ \ge0.                     \tag{4}
\]
All terms in \(\Delta\) use cardinalities and vertical overlaps. In the \(j=1\) band the left side is exactly \(N+2^{n-2}-e\). Equation (4) transports any established child slack.

**Proof.** Normalize the parent. Both children are nonempty. The \((d+1)b\) term counts the fixed incidences in the upper slice. Its horizontal edges are exactly those of \(K\). The vertical edges are exactly \(c\). This proves the identity. For \(d=0\) the singleton \(x\) gives \(L\subseteq K\) and \(c=a\), so (2) gives the sign.

Suppose \(d\ge1\) and put \(h=2^{d-1}\). Joining a lower row to the least upper row shows that its trace outside \(D\) belongs to \(K\). Above such a trace, the possible lower \(D\)-traces are union-closed. If the full \(D\)-trace is absent, their union is proper, so there are at most \(h\) choices. Otherwise there are at most \(2h\) and this trace contributes one vertical edge. Empty fibres obey the same bounds. Hence
\[
 a\le h(b+c).                                                   \tag{5}
\]
This is where union closure pays for the split. Using the unrestricted bound of \(2^d-1\) for a fibre missing its top would lose the needed slack.

Extend \(B\) by linear interpolation between dyadic endpoints on \([1,\infty)\). It is convex, and \(B(hu)=hB(u)+hu\log_2h\). Relation (2) holds for dyadic rational arguments at least 1 by scaling them to integers. Write \(D_B(a,b)=B(a+b)-B(a)-B(b)\). This is nondecreasing in \(a\) at fixed \(b\). For \(a\ge hb\), put \(w=a/h\ge b\). Convexity bounds the first chord increment by the average over the longer chord, giving
\[
 \begin{split}
 D_B(a,b)&\le [B(a+hb)-B(a)]/h-B(b)\\
         &= (d-1)b+B(w+b)-B(w)-B(b)\\
         &\le db+w\ \le (d+1)b+c .
 \end{split}
\]
The last inequality is (5). For \(a<hb\), monotonicity and the bound at \(a=hb\) give \(D_B(a,b)\le(d+1)b\), since at that point the preceding calculation gives \(db+w=(d+1)b\) before invoking (5). This proves (4). ∎

**Generator theorem.** If \(x\) belongs to exactly one generator \(G\), that generator is the least row containing \(x\). The lower child is generated by the other sets, and the upper child \(K\) is their projection off \(G\setminus\{x\}\) because adjoining \(G\) to any union of the other sets creates exactly these upper rows. In particular \(b\le a\le2^d b\). If every generator of size at least three has a private point, peel one such generator and apply (4). Each surviving larger generator retains its own private point in both children, since that point did not belong to the peeled generator. Projection may shrink a generator to size two, one or zero, all of which are harmless. Induction on the number of larger generators terminates at the audited graph theorem. The empty-row argument proves the result in both conventions. In particular, a single triple attached to an arbitrary graph at two of its vertices is covered, whether or not its two attachment vertices are adjacent. The proof also handles any size of attachment set.

**Minimal-counterexample consequence specific to \(j=1\).** A lower-dimensional child of an in-band parent with a private generator point has density at least that of its parent. The two child-to-parent density ratios are \(2a/(a+b)\) and \(2^{d+1}b/(a+b)\). Both are at least one by the preceding cardinality bounds. Thus both children lie in the same interval or a denser solved interval. No hypothesis on more sparse intervals is needed. A minimum-dimensional first-interval counterexample must survive *every* private generator point. In particular every used point occurs in at least two irredundant generators. The least-member version also excludes any least \(x\)-row from a minimum-dimensional counterexample to unrestricted S1, where induction applies at all sizes. For least rows of size at least three there is also an interval-only reduction without a private-generator hypothesis. When \(a\ge b\), (5) and \(c\le b\) give the same density comparison. When \(b>a\) and \(d\ge2\), the upper child's dimension is \(m=n-d-1\) and \(b>N/2\ge2^{n-4}\ge2^{m-1}\). The dense bound gives \(C(K)\ge(m-1)b\). Karpas gives \(C(L)\ge(n-1)a-2^{n-2}\). Adding the fixed incidences in (4) gives \(C(F)\ge(n-1)N-2^{n-2}\), precisely the first-interval inequality. For a singleton or a least row of size two without a private point, interval-only induction need not supply the lower child's all-size bound.

**A concrete separation from shifted positivity.** On four active points take generators \(ab,bc,acx\). The triple has the private point \(x\), and the two attachment points have different columns. Its root polynomial is \(6+6t+4t^2\), with shifted coefficients \(4,-2,4\). Thus (4) proves S1 even when an actually attached triple makes the graph coefficient test fail. Its square is a full-support first-interval example at \(n=8,N=36\). For comparison, on the three-point single-triple family the polynomial is \(2+3t+3t^2\), with coefficients \(2,-3,3\). Forcing one vertex to be a root forbids selecting both others together. The allowed signs sum to \(1-2=-1\). The graph proof required a free subcube after fixing the roots. The new reduction counts slices and does not require this subcube. In 6,000 independent random splits with a private added generator, the checker verified (5), the exact cost identity and the sign of \(\Delta\). [Checks](tactics.py) · [Results](tactics.json)

## 8. Two-coordinate induction and shadow compression

For a block of one or two coordinates let \(G_T\) be the projected fibre of exact trace \(T\), \(m_T=|G_T|\). The exact increment over the sum of child costs is
\[
 J=\sum_T |T|m_T +\sum_{T,\,i\in T}|G_T\cap G_{T-i}|.
\]
The original naive test inserts \(B(m_T)\) for each child. In the five-row triangle \(\varnothing,12,13,23,123\), each one-bit split has children of sizes 2 and 3, one vertical edge and three pivot incidences. It gives \(2+5+4=11\) against \(B(5)=12\). The three-row child lacks bottom and has two singletons. Adjoining bottom gives provable extra slack \(B(4)-B(3)-2=1\).

We tested a stronger child contribution. In every nonempty projected fibre strip its common intersection \(P_T\), paying \(|P_T|m_T\) exactly, then apply the empty-row correction to the stripped fibre \(G'_T\). Set \(\Phi(G')=B(m+1)-B(m)-s(G')\) if it is nonempty and lacks bottom, and zero otherwise. The tested parent bound is
\[
 J+\sum_T [B(m_T)+|P_T|m_T+\Phi(G'_T)].
 \tag{6}
\]
This is a valid induction step whenever the lower-dimensional S1 instances used by the children are available. On the triangle, the best one- and two-bit margins change from \((-1,-2)\) to \((0,0)\). On three independent triangles the strengthened two-bit margin is **+18**, whereas the one-bit margin is \(-8\). Stripping common points fixes that particular two-bit obstruction. A connected perturbation scan tested 1,458 in-band constructions on nine points with a new triple and up to three deleted base edges. None defeated both choices under (6). [Small examples](tactics.json) · [Connected scan](split_obstruction.py) · [Count](split.json)

**Exact obstruction with a genuine triple.** In one block take the complete bipartite graph \(K_{3,2}\) between \(A=\{0,1,2\}\) and \(B=\{3,4\}\), and add generator \(A\). The block consists of bottom, the 21 sets meeting both sides, and \(A\), hence has 23 rows. Take five independent blocks. Now \(n=25,N=23^5=6,436,343\), in \(j=1\). \(C=153,912,550\), \(B(N)=146,083,624\). The actual slack is \(7,828,926\). Every one- or two-coordinate choice fails (6).

| Split orbit | (6) minus \(B(N)\) |
|---|---:|
| One \(A\), one \(B\), respectively, as separate one-bit tests | \(-279820,\ -279821\) |
| Two in one block, types \(AA,AB,BB\) | \(-559623,\ -418065,\ -70731\) |
| Two in distinct blocks, types \(AA,AB,BB\) | \(-559620,\ -442378,\ -208992\) |

These are exact integer evaluations over all orbits. To reproduce them, enumerate only the 23 rows of one block. A fibre size is the product of the split-block fibre sizes times \(23\) for every untouched block. Common-point counts add. A singleton of the stripped product must be a singleton in one factor and use bottom in every other factor. A vertical overlap replaces the corresponding factor size by its local overlap size. These rules give (6) and the displayed table. The cost itself is five times the one-block cost times \(23^4\). This product satisfies S1 independently by concatenating optimal prefix codes for the five blocks and using product additivity of cost per row. This example defeats a split certificate, while (4) relies on a different structural hypothesis. [Exact block calculation](split_power.py) · [All orbit margins](powers.json)

**What fails for a Kruskal–Katona approach.** Take the rank-preserving left shift \(j\to i\) that moves \(A\) to \(A-j+i\) only if the target is absent. In binary masks, \(\{0,3,12,15\}\) shifts under \(2\to0\) to \(\{0,3,9,15\}\), which omits \(3\lor9=11\). This is already a product of graph-edge blocks. Even when both sides are union-closed, the shift can increase the cost being minimized. The five-point example in the log moves just mask 12 to 9, preserves all ranks and \(N=17\), and increases \(C\) from 75 to 76. Taking its product with one independent twin pair and one unused bit places both sides at \(n=8,N=34\) in \(j=1\). The cost increase is two. Rank-shadow inequalities alone do not control this edge change. This complements the prior seven-point Hamming-code obstruction, whose starting family was not UC. A compression with a proved cost compensation remains possible. [Both explicit row lists](tactics.json) · Prior shadow analysis

## 9. Targeted sparse searches and the remaining boundary

Both runs started near triangle blocks on \(n=9,\ldots,14\), mutated generator lists and tested first-interval density on the actual closure. Every retained family has full support and an irredundant triple. For each cube vertex the search computes the union of its contained generators. Zero uncovered bits identify a member and exactly one uncovered bit identifies an outside head. It anneals the **integer** slack \(N+2^{n-2}-e\). The second run requires singleton-free minimal generators and every active vertex to occur in at least two of them, specifically targeting the obstruction left by (4). Each run made 36,936 proposals. Counts below are distinct labelled families within a run, by SHA-256 of the membership vector.

| \(n\) | First run | Minimizing \((N,e,\mathrm{slack})\) | No-private-point run | Minimizing \((N,e,\mathrm{slack})\) |
|---:|---:|---|---:|---|
| 9 | 2,173 | \(84,212,0\) | 1,172 | \(65,166,27\) |
| 10 | 2,863 | \(164,408,12\) | 1,674 | \(179,376,59\) |
| 11 | 3,434 | \(266,714,64\) | 1,852 | \(397,788,121\) |
| 12 | 4,563 | \(745,1690,79\) | 3,727 | \(675,1510,189\) |
| 13 | 4,773 | \(1350,3020,378\) | 4,081 | \(1534,3341,241\) |
| 14 | 4,830 | \(2312,5856,552\) | 4,301 | \(2925,5910,1111\) |
| **Total** | **22,636** | **zero violations** | **16,807** | **zero violations** |

The first run had 25,132 eligible visits, the second 18,210. The two populations can overlap. For the nine-point equality the minimal generator masks are \(4,10,48,64,129,192,256,388\), with bit 0 least significant. In particular 388 is a genuine triple. The family has singleton members and twins, so this equality makes no new irreducible equality claim. The upper and lower bounds coincide at \(C=9\cdot84-212=544=B(84)\). [Search code](hunt_s1.py) · [First run](sparse.json) · [No-private-point run](sparse_core.json)

**Exact next boundary.** The first outstanding dimension for the unrestricted sparse interval is nine, with candidate sizes \(64\le N<128\) before using further special-case reductions. An outstanding nine-point counterexample can be taken normalized, singleton-free, with an edge in every direction and every point in at least two irredundant generators. Here singleton reduction can use the all-size theorem through eight points. It must contain a generator of size at least three. Graphs with a single triple whose three vertices also occur in other generators already escape the blanket private-point theorem. Some such families are settled by other reductions. No exhaustive result on the whole nine-point interval follows from the searches. For Weighted P2, the sharp \(1/4\) question remains existential even at general \(\tau=2\). Neither the finite loss relaxation nor the failure of averaging supplies a counterexample.

## 10. Reproduction and scope

Run in this directory. Python uses the requested environment. The independent verifier and upstream replay compile C++17 workers in temporary directories here. The searches have fixed seeds. The finite S1 result uses the published Karpas shadow theorem. The tilt bound uses the specified published one-point and entropy inputs. No local model server is involved.

~~~sh
py=python3
"$py" -B orders.py > orders.log
"$py" -B certify.py > symmetric.log
"$py" -B certify.py projection > projected.log
"$py" -B replay.py > replay.log
"$py" -B audit_graph.py > graph.json
"$py" -B tilt_bound.py > tilt.json
"$py" -B hunt_pairs.py > pairs.log
"$py" -B hunt_distinct.py > distinct.log
"$py" -B hunt_s1.py > sparse.log
"$py" -B hunt_s1.py --core > sparse_core.log
"$py" -B tactics.py > tactics.json
"$py" -B split_obstruction.py > split.json
"$py" -B split_power.py > powers.json
"$py" -B verify_saved.py > verification.json
~~~

A separate reconstruction checked all 54 saved weighted minimizer records, all 24 stored sparse minimizer records, and all eight obstruction orbits. For the last check it materializes up to two entire blocks and uses only the cardinality of the untouched factors. [Independent checks](verify_saved.py) · [Verification log](verification.json)

The auxiliary [product probe](split_product.py) also checked two or three triangle factors times a four-point block generated by edges and one genuine triple. It found no example defeating both strengthened splits in that probe. [Output](product.json) · Original independent audit request · Prior-art search and its limits

[Selected verification output](checked-output.txt)
