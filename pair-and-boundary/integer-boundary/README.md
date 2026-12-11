# The integer upper-boundary inequality

[Independent eight-point certificate, graph argument and private-generator extension](../../entropy-and-boundary/frankl_comb_p2_s1/README.md)

Research note. A separate Claude review checked the scope of these results. No formal A/B/C grade, Lean formalization or separate ChatGPT web review is recorded for these claims. The seven-point result has an independent gluing check. Eight points rely on branch-and-bound and lack an independent implementation. Global Integer S1 remains open.

**Verdict. Both the unrestricted first sparse interval and unrestricted Integer S1 are PARTIAL.** We prove the inequality for **every family on at most eight points, at every cardinality**, and characterize all its equality families in those dimensions. The seven- and eight-point steps are computer-assisted proofs. We also obtain dimension-independent sufficient conditions for the first interval and for general intervals. The high-dimensional search found zero violations in **56,891** targeted evaluations. The first dimension outside the finite proof is nine. [Finite certificate](finite.json) · [Equality counts](equality_orbits.json) · [Search audit](audit.json)

Throughout, an internal cube edge is counted once. Write \(W=\sum_{A\in F}|A|\), \(C=W+E=nN-e\), \(e=e^+(F)\), \(k=\lfloor\log_2 N\rfloor\), and \(B(N)=(k+2)N-2^{k+1}\), with \(B(0)=0\). The affine bound under test is
\[
 e\le jN+2^{n-j-1},\qquad j=n-k-2. \tag{1}
\]
For \(N=2^n\) everything follows directly. For \(N\ge 2^{n-1}\) one can use the dense line \(e\le 2^n-N\) throughout. Dimensions in the search tables are ambient. Counts of isomorphism classes use exact support and allow arbitrary permutations of the points. Unused coordinates preserve both \(C\) and \(N\).

## 1. What the two cited papers prove
**Karpas.** Theorem 1.3 has **no size hypothesis**. The outside shadow has at most \(2^{n-1}\) vertices. To see the mechanism, adjoin the empty set if necessary, which can only enlarge the shadow. For each cube vertex \(X\), let \(a(X)\) be the union of the members contained in \(X\). The roots are \(X\setminus a(X)\). A shadow vertex has exactly one root \(i\), and its unique predecessor in the family is \(X-i\). Conversely, a unique root gives this predecessor. Two immediate predecessors in the family would have union \(X\). [Karpas, Theorem 1.3 and §4](https://arxiv.org/pdf/1708.01434#page=9)

Colour the shadow by its root. Adjacent shadow vertices have the same colour. Indeed, going down from a vertex with root \(i\), deleting \(i\) reaches the family. Deleting another bit preserves the fact that no contained member covers \(i\). Each monochromatic component sits in \(x_i=1\). Kotlov's theorem says that any set larger than half the cube has a component using all directions. This proves the bound. It gives the \(j=0\) line at all sizes. On the entire half-open \(j=1\) interval the desired improvement over it is exactly \(2^{n-2}-N>0\). Karpas also reports strictness below density \(1/4\) without the proof, and poses a dyadic-threshold positive-influence conjecture in §6. Integrality of that reported strictness alone covers the top cardinality \(2^{n-2}-1\). [Karpas, §§4 and 6](https://arxiv.org/pdf/1708.01434#page=11)

**Balla–Bollobás–Eccles (BBE).** Theorem 3 minimizes \(W\) exactly. For \(d=\lceil\log_2N\rceil\), \(N>1\), its construction is a whole \((d-1)\)-cube together with an upper fibre of size \(N-2^{d-1}\), chosen as the complement of a colex initial segment. Lemma 8 identifies the full lower cube and minimum-weight upset in an extremizer. Their proof applies successive coordinate up-compressions, uses disjoint intervals from original rows to their risen images, and minimizes the terminal upset's weight. Equivalently their minimum is \((d-2)2^{d-1}+N-\sum_{0\le t<2^d-N}\operatorname{popcount}(t)\), by summing the deleted colex weights. The linear pieces defining \(B(N)\) concern a different objective. [BBE, Theorems 3–4 and Lemmas 5–8](https://www.igorballa.com/nov-30-UC.pdf#page=4)

Here is the precise obstacle in transferring that proof. Split into the absent and present slices \(L,H\), with sizes \(a,b\), write \(I=L\cap H,\ U=L\cup H\), and let \(X\) count horizontal edges between the two exclusive slices. A rising step makes the slices \(I,U\). It moves \(a-|I|\) rows and creates \(X\) horizontal edges, preserving the vertical edges. Thus in a full rising sequence
\[
 e(F)=\sum_{A\in F}r(A)+\sum_{\rm steps}X,\qquad
 \sum_{A\in F}2^{r(A)}\le 2^n. \tag{2}
\]
Here \(r(A)\) is that row's number of moves. The first identity follows by telescoping to an upset, whose outward boundary is zero. Since \(2^r\ge 2^{j+1}(r-j)\) for integral \(r\ge0,\ j\ge-1\), (2) proves Integer S1 whenever a rising order creates no horizontal edges. On the triangle, any first step moves the empty row once, creates two horizontal edges and already gives an upset. The disjoint-interval estimate controls one of the three outward edges in this accounting. The triangle and the five-row BBE construction have \((W,E)=(9,3)\) and \((7,5)\) respectively. Both attain \(B(5)=12\).


## 2. An \(N\)-dependent improvement of the Karpas argument
For a member \(x\) of a projected family \(H\), let \(d_H(x)\) count its missing immediate extensions in that cube. For every coordinate split as above,
\[
 e(F)-jN \ \le\ e(U)-(j-1)|U|+
             \sum_{x\in I}\bigl(d_H(x)-j-1\bigr). \tag{3}
\]
In particular, **if one coordinate has \(\sum_{I}d_H(x)\le2|I|\), then \(e(F)\le N+2^{n-2}\) at every size**. A strict inequality in the hypothesis yields strictness in the conclusion. This uses Karpas on \(U\) in one lower dimension. An edgeless direction qualifies automatically. Applying (3) successively also reduces higher \(j\) when the corresponding average bounds hold.

**Proof.** The exact boundary recurrence is \(e(F)=e(U)+e(I)+a-|I|+X\). An edge counted in \(X\) goes upward from \(L\setminus H\) to \(H\setminus L\), by mixed union closure. An immediate extension of \(x\in I\) that belongs to \(L\) also belongs to \(H\). Consequently, an outward edge of \(I\) goes either to \(H\setminus L\) or outside \(U\). There are \(\sum_I d_H(x)\) of the latter. Among the former and the \(X\) edges combined, each upper endpoint has at most one predecessor in \(L\). Hence \(e(I)+X\le b-|I|+\sum_I d_H(x)\). Substitute in the exact recurrence and use \(|U|=N-|I|\). The split identities and (3) were checked at 146,216 pivots. [Engine checks](engine_checks.json)

The averaging hypothesis itself cannot cover the entire first interval. Take 32 disjoint copies of a four-cube with one singleton removed and form their Cartesian product. Its density \((15/16)^{32}\) lies strictly between \(1/8\) and \(1/4\). For every coordinate, its internal upper endpoints see an average of \(31/15>2\) missing extensions from the other factors alone. Its integer bound follows by multiplying the factor certificates. For two factors the cost is \(N_2C_1+N_1C_2\), and concatenation of optimal binary prefix codes gives \(B(N_1N_2)\le N_2B(N_1)+N_1B(N_2)\).

A second improvement is useful at \(j=0\). If a vertex outside the shadow has no shadow neighbour, it can be added to the shadow as an isolated vertex in the Kotlov argument. The same works if all of its shadow neighbours have a common colour \(i\) and the vertex contains \(i\). Every component meeting the new vertex still misses direction \(i\). Thus either condition gives \(e\le2^{n-1}-1\). This strictness test helps determine equality on eight points.


## 3. Counting the second and higher outside layers
For each \(A\in F\) let \(D_A\) be its outward directions and \(d_A=|D_A|\). The vertices with largest contained member \(A\) have the form \(A\cup T\), \(T\subseteq D_A\). Their allowed residual sets \(T\) form a downset. If the empty set is absent, just omit vertices containing no member. These fibres are disjoint. Write \(h_t\) for their number of vertices with \(|T|=t\). Thus \(h_0=N,\ h_1=e\), and \(h_{t\ge2}\) counts a disjoint part of the complement. In fact \(|T|\) is the minimum upward distance from a member below that vertex.

Call \(A\subsetneq B\) a *cover in \(F\)* when no member lies strictly between them. Let \(c_2(A)\) count covers above \(A\) adding exactly two bits. Then
\[
 h_2=\sum_A\left[\binom{d_A}{2}-c_2(A)\right]. \tag{4}
\]
Indeed, two outward additions either produce a member, necessarily a cover, or leave \(A\) as the largest contained member. In the latter case the largest contained member is also the unique source for this count. For \(h_3\), take the triples in \(D_A\) containing no blocked pair and discard the triples giving three-bit covers. This explains which collisions an unfiltered two-step or three-step injection would count incorrectly.

**Short-cover theorem.** Fix an integer \(j\ge0\) with \(j+1\le n\). Suppose that every cover in \(F\) adds one bit or at least \(j+3\) bits. Then (1) holds for this \(j\) at **every** \(N\). In particular, excluding two- and three-bit covers proves the first sparse bound. If every cover adds one bit, Integer S1 holds for all sizes. These hypotheses allow families failing intersection closure.

**Proof.** Every \(T\subseteq D_A\) of size at most \(j+2\) remains in the fibre of \(A\). Otherwise the union of \(A\) with a contained member yields a larger member under \(A\cup T\). Choose a minimal such larger member. Its cover gap lies between two and \(j+2\), since every direction in \(T\) is outward. Disjointness gives
\[
 2^n\ge\sum_{t=0}^{j+2} h_t
 =\sum_A P_j(d_A),\qquad P_j(d)=\sum_{t=0}^{j+2}\binom dt
 \ \ge\ 2^{j+1}(d-j).
\]
For \(d\le j+2\) the last inequality is the integer supporting line for \(2^d\), with equality at \(j+1,j+2\). Thereafter Pascal's identity gives successive increments at least \(2^{j+1}\). Summing proves (1). On exact support, the top row has \(d_A=0\), contributing surplus \(1+j2^{j+1}\) over the supporting line. Thus the upper bound improves by at least \(j+1\) integer units under these hypotheses. The dense interval already follows by counting outside vertices. ∎

For a first-interval example, take the empty set and all subsets of size at least four on five points. Its size is seven, all five directions have an internal edge, and its nonunit covers have gap four. Taking a product with a full cube preserves its density \(7/32\) and the cover condition.

At \(j=1\) the stated complement inequality is exactly \(2^n-N-e\ge3\cdot2^{n-2}-2N\). Even an equality family can need a third layer. On six points take three independent pairs of twins, each pair entirely present or absent. Here \(N=8,\ e=24,\ h_2=24,\ h_3=8\). The required remainder is 32. Counting \(h_2\) alone misses eight. A stronger possible route is \(\sum_{t=0}^{j+2}h_t\ge2^{j+1}(e-jN)\) with **arbitrary** covers. Its minimum tested margin was zero for each of \(j=1,2,3\), across 97,932 small-orbit and padding tests per \(j\), plus 393 retained search witnesses per \(j\). General control of the blocked pairs and triples in (4) remains open here. [Layer tests and attaining examples](layers.json)


## 4. Strengthening the one- and two-coordinate induction
The following reduction deals with both empty-set conventions. If \(F\) omits the empty set and has \(s\) singletons, adjoining it adds exactly \(s\) internal edges. Its \(s\) singletons generate at least \(2^s-1\) members, and \(B(N+1)-B(N)=\lfloor\log_2N\rfloor+2\). Thus adjoining the empty set strictly decreases the integer slack. A proof for families containing it suffices, and every equality family must contain it in any dimension where the bound holds.

For induction in lower dimension use
\[
 \Phi(G)=B(m+1)-B(m)-s(G)
\]
when \(G\ne\varnothing,\ \varnothing\notin G,\ m=|G|\), and zero otherwise. The strengthened child inequality \(C(G)\ge B(m)+\Phi(G)\) follows from the bound after adjoining the empty set in that child. For a split on a block of \(r=1,2\) coordinates let \(G_T\) be the projected slice with trace \(T\). Its exact increment over the sum of child costs is
\[
 \sum_T |T|\,|G_T|+\sum_{T,\ i\in T}|G_T\cap G_{T-i}|.
\]
Add that increment to \(\sum_T(B(|G_T|)+\Phi(G_T))\). On the triangle the ordinary one-coordinate children have sizes two and three. The latter has two singletons and lacks the empty set, giving \(\Phi=B(4)-B(3)-2=1\). The strengthened certificate is exact at every pivot.

The Python test checked \(\Phi\) on every exact-support orbit through five points, under both conventions; zero and one point are immediate. For all 14,662 tested normalized orbits on two through five points there was a successful one-coordinate choice and a successful two-coordinate choice. Unused coordinates do not affect the cost or the potential. The two-coordinate statement here concerns exact support of size at least two. Three independent triangles defeat **both** strengthened inductions in the first sparse interval. They have \(n=9,N=125,C=900,B=872\). Up to symmetry, the best one-coordinate margin is \(-8\); two coordinates from one triangle and from distinct triangles both give \(-22\). The family itself has slack 28. A uniform random ordering of coordinate queries also fails to certify some five-row equalities. [Orbit tests](structure.json) · [Product certificates](audit.json) · Decision-tree probe


## 5. Exact equality through eight points
**Classification.** Remove unused points. Begin with the following dense family on a set \(T\cup S\), where \(T\) indexes its present singletons and \(S\) its missing singletons.

* Include all rows using zero or at least two points from \(S\).
* For rows \(X\cup\{i\}\) with \(X\subseteq T,\ i\in S\), omit precisely \(X\in D_i\), where each \(D_i\) is a nonempty downset of \(2^T\).
* One may duplicate a coordinate \(i\) into two twins when deleting \(i\) from **every** row containing it gives another row. Use disjoint eligible coordinates.

These rules produce equality in any dimension. For every \(N=2^k+r\), \(0\le r<2^k\), one may take a full lower \(k\)-cube and an upper upset of size \(r\). Its cost is \(k2^k+(k+2)r=B(N)\). Through eight points they produce **every** equality family. In particular there are twin-free dense examples beyond the BBE shape. The five-row triangle has no singleton, so it cannot contain BBE's full two-dimensional lower cube.

**Dense necessity and sufficiency.** When \(N\ge2^{n-1}\), equality means that every outside vertex has an immediate predecessor in \(F\). Hence the empty set is present. For two missing singletons their pair has to be present, since otherwise it has no predecessor. Conversely, these conditions and union closure force all rows with at least two missing-singleton points, and all rows on \(T\). In a one-point slice the present rows form an upset on \(T\). Every omitted row has the predecessor obtained by removing that point. The description is union-closed and omits at most \(|S|2^{|T|}\le2^{n-1}\) rows (zero if \(S\) is empty). At exactly half density on full support, equality forces \(|S|=2\), with all one-point slices omitted, giving a pair of twins. The other arithmetic possibility \(|S|=1\) would omit that point from the support.

**Deletion at zero cost.** With an edgeless direction \(i\), the projected slices are disjoint. The cost drop on passing to \(U\) is \(b-X\ge0\). If \(i\) is used and the drop is zero, every \(H\)-row has a lower neighbour in \(L\). In particular the projected top \(m\) lies in \(H\), with \(m-t\in L\) for some point \(t\). No \(L\)-row can contain \(t\), since its union with \(m-t\) would give \(m\in L\). No \(H\)-row can lie in \(m-t\), since its mixed union with \(m-t\) would put that row \(m-t\) in \(H\). Thus \(i,t\) are twins and the lower neighbour of each \(H\)-row deletes \(t\). Conversely, duplicating \(t\) adds one incidence per row containing it and removes exactly its former internal edges. This gives cost equality precisely under the deletion condition above. A third copy of a used point has positive cost. Whether another coordinate is deletable in every row containing it is unaffected by duplicating a different point.

**Singleton reduction.** If \(\{i\}\in F\) then \(L\subseteq H\), and \(C(F)=C(L)+C(H)+N\). Joining binary prefix trees gives \(B(a+b)\le B(a)+B(b)+a+b\). A tree of minimum total leaf depth has its leaves on two adjacent levels: splitting a shallow leaf while replacing a deepest sibling pair by their parent improves any larger depth difference. Kraft equality then gives \(B\). At equality with both children nonempty, the two child trees must be optimal and have sizes in \([2^{k-1},2^k]\), by their possible leaf levels. In an exact-support sparse parent this places \(H\) at or below half its ambient cube. It has full projected support. By lower-dimensional classification, it has twins when strictly sparse, and the half-density result gives twins at the endpoint. Since \(L\subseteq H\), those twins persist in the parent. The preceding deletion and the lower-dimensional inequality force zero loss. This reduces the finite proof to **normalized, full-support, singleton-free families having an edge in every direction**. Such a family is automatically twin-free.

| Exact support | Dense equality orbits | Sparse equality orbits | All equality orbits |
|---:|---:|---:|---:|
| 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 1 |
| 2 | 3 | 0 | 3 |
| 3 | 8 | 1 | 9 |
| 4 | 25 | 5 | 30 |
| 5 | 119 | 16 | 135 |
| 6 | 1,603 | 57 | 1,660 |
| 7 | 337,905 | 342 | 338,247 |
| 8 | 43,954,951,524 | 18,010 | 43,954,969,534 |

The orbit count uses a canonical reduced representation. Collapse all twins, remove unused bits, then separate the free singleton coordinates. A present singleton can be duplicated precisely when it is free, since adding it is already allowed everywhere. A missing singleton can be duplicated precisely when it is the only missing singleton: a pair of missing singletons witnesses failure whenever there is another. With \(s\) missing singletons and \(v\) collectively essential variables in the downsets, count multisets of \(s\) nonempty downsets modulo \(S_v\). The number with all \(v\) essential is the orbit count on \(v\) minus that on \(v-1\). Append \(f\) free coordinates, choose how many to duplicate, and optionally duplicate the unique missing singleton. Exclude the absent-point and uncollapsed twin presentations at \(v=0,s=1,2\). For \(s=0\) the reduced family is a cube. These data are recoverable from the family's equal columns, singletons and downsets.

The script applies Burnside to unordered multisets. An invariant downset of a coordinate permutation is an ideal of its orbit poset on subsets. Counting antichains gives the fixed-point counts, and permutation powers determine cycles on downsets of length at most \(s\). For \(s=1\) the script uses the published counts of inequivalent monotone Boolean functions, subtracting the empty downset. The resulting totals independently agree with the direct orbit census through six. [Counting code](equality_orbits.py) · [Orbit totals](equality_orbits.json) · [Stephen–Yusun](https://arxiv.org/abs/1209.4623)


## 6. Finite proof and verification
**Base through six.** We reran the study 1 canonical enumerator on exact support, scoring both empty-set conventions. On six points its nonempty-row cores have 108,281,182 orbits and labelled weight 75,965,474,236 before the optional empty row. All 1,660 equality representatives have the structure in §5. The saved smaller catalogues contain every orbit under both conventions. The six-point catalogue retains equality and any negative slack. [Enumerator](census.py) · [Six-point masks](census6.json) · [Structural test](structural.py)

**Implication orders, seven and eight.** On the remaining families from §5, write \(i\preceq t\) if every member containing \(t\) contains \(i\). Distinct columns make this a partial order, and every row is an ideal. The largest member avoiding \(i\) is
\[
 M_i=[n]\setminus{\uparrow i}.
\]
It exists by union closure and the empty row. An internal \(i\)-edge \(A,A+i\) forces \(M_i+i\) by taking the union of the upper endpoint with \(M_i\). Therefore the union closure of all \(M_i,M_i+i\), together with the empty set, is **mandatory**. Every singleton is forbidden in the residual search. We generate all posets by adding a maximal point whose strict predecessors form an ideal. Relabelling and deduplicating gives 2,045 and 16,999 orders. Every finite poset arises by this recursion. [Poset generator](posets.py) · Eight-point inputs

The C++ search keeps a mandatory union-closed family \(P\) and an allowed list \(V\) containing every possible completion. Including \(x\) forces every \(x\cup A,\ A\in P\); these and \(P\) are already union-closed. A row leaves \(V\) if these unions are forbidden or exceed the cardinality limit. Branching either includes \(x\) or excludes its orbit under the current stabilizer. Any completion meeting that orbit has an isomorphic copy containing \(x\). The program checks \(C(P)\) itself whenever its size is in the interval. The following lower and upper bounds justify the remaining pruning.

1. For each optional row \(x\) charge its rank and all its edges to \(P\). For an optional upper neighbour \(y=x+i\), also charge the edge at \(x\) if some \(A\in P\) lies in \(y\) and contains \(i\). Selecting \(x\) then forces \(y=x\cup A\). Each charged edge is counted once. Adding the cheapest required number of optional weights to \(C(P)\) bounds every completion at that size from below.
2. Subtract an integer slope from each row weight. Positive weight at an optional \(y=x\cup A\) may be transferred to a negative-weight \(x\) because the selection indicator of \(x\) is at most that of \(y\). Including all remaining negative weights gives a valid affine lower bound; restore the slope at each candidate cardinality.
3. A possible shadow head \(y\) of colour \(i\) needs \(y-i\in V\), \(y\notin P\), and no mandatory member inside \(y\) containing \(i\). These necessary conditions overestimate the possible heads and colours. On the \(j=0\) interval, a count below half or a vertex eligible for the monochromatic augmentation in §2 proves strictness.
4. On the \(j=1\) interval, use (3). For a possible internal upper endpoint \(y\) of an \(i\)-edge, count every possible outward head \(y+t\) of colour \(t\) to upper-bound \(d_H\). Keep the full excess over two on mandatory internal endpoints, and only its positive part on optional endpoints. If the resulting upper bound on the sum in (3) is negative, every completion is strict.

These are one-sided bounds. The final run exhausted every order in each interval before its per-order limit. There were **zero residual equalities, zero violations and zero unfinished orders**. At eight points the node counts for \(N=2\!:\!15,\ 16\!:\!31,\ 32\!:\!63,\ 64\!:\!127\) were respectively **10,792**, **146,554**, **400,850** and **25,210**. The dense case, dimension reductions and empty-row argument cover all omitted cases. Together with §5 this proves the finite inequality and classification by induction in the dimension. [Search source](poset_check.cpp) · [Checked finite results](finite.json)

**Independent seven-point proof.** Choose a coordinate maximizing \(b+|I|\); the sum of these increments over coordinates is \(C(F)\). A seven-point equality or violation must therefore admit a split with
\[
 7(C(L)+C(H))\le6B(N),\qquad C(L)+C(H)+b\le B(N).
\]
For a normalized singleton-free parent, \(H\) has exact projected support and excludes the empty row, while \(L\) contains the empty row and no singletons. Enumerate canonical six-dimensional \(H\) and all embeddings of the admissible lower slices, including \(L=\{\varnothing\}\). The known lower bound on the opposite slice makes the catalogue cost caps rigorous. A pair is compatible precisely when \(x\cup h\in H\) for all \(x\in L,h\in H\). Of 312,624,261 size-and-cost candidates, 561,110 were compatible. The only ties in this enumeration were at \(N=20,54\), both with twins. No violation occurred. These counts are filtered, oriented slice pairs, rather than labelled seven-point family totals. [Slice data by cardinality](glue7.tsv) · [Independent checker](glue7.cpp)


## 7. Sparse search on 7–20 points
| \(n\) | \(j=1\) | \(j=2\) | \(j=3\) |
|---:|---:|---:|---:|
| 7 | 2,063 | 1,477 | 785 |
| 8 | 2,240 | 1,798 | 1,502 |
| 9 | 2,228 | 2,041 | 1,552 |
| 10 | 2,295 | 2,193 | 1,830 |
| 11 | 2,362 | 2,201 | 2,034 |
| 12 | 2,384 | 2,245 | 2,006 |
| 13 | 1,526 | 1,537 | 1,475 |
| 14 | 1,581 | 1,573 | 1,455 |
| 15 | 929 | 948 | 908 |
| 16 | 966 | 957 | 919 |
| 17 | 558 | 587 | 618 |
| 18 | 545 | 564 | 591 |
| 19 | 532 | 592 | 578 |
| 20 | 550 | 583 | 583 |
| **Total** | **20,759** | **19,296** | **16,836** |

Entries are in-window evaluations and include repeats. Every cell was reached. Both integer and ordinary S1 had zero violations. All costs and integer comparisons were exact; \(B(N)\ge N\log_2N\) certifies ordinary S1 for every integer pass.

* The first search supplied 31,302 in-window scores, including 28,247 annealer evaluations and 2,595 ties. It mutated generators, rebuilt their union closure, required full support for the annealer, rejected sizes outside the target window, and applied a cooling acceptance probability to the **total** integer slack. The structured inputs included uniform and complementary-uniform hypergraphs, cyclic orbits, triangle modifications, projective planes of orders two and three, and Steiner triple systems on 7, 9, 13, 15 and 19 points. Another 2,153 scores outside the windows remain in the raw output. The Fano complement had \((n,N,j,C-B)=(7,16,1,20)\); the order-three plane's line unions had \((13,704,2,1834)\); the complement of the nine-point Steiner system gave \((9,23,3,56)\). [Search code](sparse.py) · [Raw results and generator witnesses](sparse.json)
* A second annealer enforced full support and distinct coordinate columns. It supplied 23,469 in-window evaluations, 16,031 distinct family bit vectors across the dimension/window cells, and 16,456 evaluations with an internal edge in **every** direction. At \(n=20\) the smallest seen slacks in this distinct-column run were 12, 24 and 36, respectively, at \(N=131078,65544,32777\). All three witnesses have edges in every direction. For the normalized seven-point \(j=3\) cell no full-support distinct-column example exists: each used coordinate's absent rows have a distinct largest member different from the top, so \(n\le N-1\). The other searches still cover that cell. [Perturbation code](perturb.py) · [Witnesses](perturb.json)
* A further 2,120 scores used explicit disjoint point blow-ups of the triangle, free cube factors, upper fibres selected by a final segment, and optional coatom perturbations. Of these, 1,624 used a proper, nonempty upper fibre. These families were materialized and scored on the full ambient cube. [Construction](triangle_blocks.py) · [Results](triangle_blocks.json)
* Independently, all graph-generated families on seven and eight points were tested, with arbitrary selected singletons and all choices of two-point generators. For a fixed number of singletons, enumerate the graph on the remaining points up to isomorphism and the multiset of neighbourhoods of the singleton points. Edges between two selected singletons are redundant. There were 39,396 and 719,895 templates, respectively, before the independent choice to omit the empty row. Some templates are isomorphic. There was no unexplained equality. [Graph census](graph_census.json) · [Enumerator](graph_census.py)

A separate set-based implementation reconstructed and rescored 481 distinct saved generator specifications using incidence sums and edges at their upper endpoints. The search is sampled above dimension eight. No result here settles arbitrary dimension or improves a Frankl frequency bound. [Independent audit](audit.py) · [Per-cell audit](audit.json)

## Reproduction

Run in this directory with Python 3. NumPy and SciPy are used by the numerical programs. A C compiler and a C++17 compiler are required. The first three commands regenerate the slice and poset catalogues used by the last command.

```sh
python3 slice_list.py
python3 low_slices.py
python3 posets.py
python3 finite.py
```
