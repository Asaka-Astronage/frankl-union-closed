# Astra 6.3 · Prescribed-pivot Weighted P2

## 1. Results and scope

Every maximum pivot has loss at most $1/4$, with a mandatory partner fair in both slices in case of equality, in each of the following classes.

* Every physical point is in at most two generating sets. This includes irregular vertex stars, parallel edges, private points and mixed incidences.
* The row lattice has breadth at most two, including planar and dismantlable lattices. The result also covers arbitrary finite products of such lattices and a local extension in §3.
* The row lattice has height at most four, counting edges in a longest chain.
* There are **at most seven nonempty generators**, without a bound on the number of points. Here the proof is computer-assisted. The largest strictly sub-quarter loss is exactly **$16/65$**. The reduced pointed catalog has 455 equality types and 26 strict extremal types.

Sections 3–5 give purely combinatorial proofs. Sections 6–7 give the finite certificate. Section 8 treats transversals. Sections 9–10 give searches, checks and reproduction instructions. The results for lattice classes apply in every union representation. Height and breadth are taken **after** adjoining the empty set. For generator and incidence hypotheses, adjoining it changes no nonempty generator.

The general quarter and slice-fairness conjectures remain open here. I do not obtain arbitrary lower-semimodular, meet- or join-semidistributive lattices, all convex geometries, or all $\tau=2$ families. The orientation matters. For the ordinary lattice conjecture stated using a join-irreducible with small upper interval, the relevant lattice here is the **dual** of the row lattice. For background on the distinction between the semimodular directions see [Czédli and Schmidt, §§1–2](https://www.math.u-szeged.hu/~czedli/m/publ.pdf/czedli-schmidt_Frankls-conjecture-for-large-semimodular-and-planar-semimodular-lattices.pdf) and [Abdollahi, Woodroofe and Zaimi, introduction](https://arxiv.org/pdf/1606.00011). Sections 3–7 do not use an external Frankl theorem.

## 2. Normalization and mandatory partners

All rows are distinct and equally likely. All points occur. No point meets every nonempty row. Fix a maximum-frequency point $x$. Keep the pivot in the physical rows when writing
$L=\{R:x\notin R\}$, $H=\mathcal F\setminus L$, $a=|L|$, $b=|H|$, $N=a+b$, $X=\bigcup L$. Weight rows of $L$ by three and rows of $H$ by one. Write $w$ for this measure and $Z=3a+b$. For $y\ne x$ with counts $l,j$ in the two slices,
$$
 S_y=N-4|\{R:x,y\notin R\}|-2|d_x-d_y|
     =2(3l+j)-Z.
$$
Thus $D_x=(N-\max_y S_y)/(4N)$. Fairness means $2l=a,\ 2j=b$. Deleting the empty row adds three to **every** score, preserving degree order. We work with bottom throughout. Every affirmative result gives strictness without bottom. An avoiding atom exists since $L$ contains a nonempty row. In Sections 3–5 the basic equation for $S_y$ uses the maximum-pivot hypothesis, even when the underlying injection only uses the slice weights. A physical atom means a minimal nonempty row, not necessarily a singleton.

For any coordinate $y$, the absent rows form $\downarrow M_y$, where $M_y$ is their union. Every meet-irreducible $M$ of the row lattice occurs this way. Take any point in the difference of the unique upper cover and $M$. An absent row outside $\downarrow M$ could be joined with $M$ to contradict presence in the cover. These columns are mandatory. They separate rows since for $R\nsubseteq B$ a maximal element above $B$ not containing $R$ has a unique upper cover, namely its join with $R$. Deleting all other columns except the pivot therefore preserves the lattice, all retained counts, eligibility and maximality. One can keep just one copy per distinct column. In particular if the full representation has best score zero and the reduced one has a nonnegative score, the reduced one has best score zero too.

For nonempty generating labels $1,\ldots,k$, put $T_R=\{i:G_i\nsubseteq R\}$. The image $\mathcal T$ is union closed with endpoints, since containment of a generator in a lattice meet is equivalent to containment in both rows. These labels separate the rows. For a physical point the cut is exactly the set of its incident labels. Indeed $G_i\nsubseteq M_y$ iff $y\in G_i$. The cuts are nonempty and proper by activity and eligibility. Conversely $\mathcal T$ is precisely the union closure of all cuts, including the empty union. For example $T_R$ is the union of the cuts absent at $R$, and all cuts are in the image.

The mandatory cuts are $J(\mathcal T)$, its nonzero join-irreducibles. Let $u$ be the pivot and $J'=J(\mathcal T)\setminus\{u\}$. Then
$$
 \mathcal T=\langle J'\cup\{u\}\rangle_\cup,\qquad
 h(t)=|\mathcal T\cap\uparrow t|,\qquad
 S_v=N+2h(u)-2h(v)-4h(u\cup v).
$$
We require $h(u)\le h(v)$ for each $v\in J'$, so $u\nsubseteq v$ by strictness of distinct nested upper intervals. Fairness is $2h(v)=N,\ 2h(u\cup v)=h(u)$. To realize a cut system take the physical row of cuts not contained in $T$ for every $T$. These rows are exactly the unions of the stars of the labels outside $T$, with arbitrary star selections also giving valid rows by taking the union of all absent cuts. Mandatory cuts separate $T$'s. In particular a prescribed optional pivot costs **one additional cut**, not a restriction to mandatory pivots.

## 3. A local trace theorem, breadth two and equality

For any nonempty $A\in L$ let $r(A)$ be the minimum size of $I\subseteq A$ such that every row meeting $A$ hits $I$. Equivalently
$$
 \bigwedge_{y\in I} M_y=\bigwedge_{y\in A} M_y.
$$
The meet is the lattice meet. This follows by intersecting principal ideals. A minimum $I$ has a row with trace exactly $\{i\}$ on $I$ for each $i\in I$, by irredundancy. All nonempty traces on $I$ occur by unions. Adding one missing singleton trace at a time shows that a row with trace $B$ has height at most $h-r(A)+|B|$ in a lattice of height $h$. In particular $r(A)\le h$.

**Local theorem.** One avoiding member with $r(A)\le2$ suffices for the quarter inequality. If every avoiding atom has this property, equality forces $L$ to be the Boolean family of all unions of disjoint avoiding atoms. Every member of each chosen minimum $I$ is then fair in the two slices. Each atom can be deleted from *any* row, including one that contains it only partially.

For $r=1$ or $2$, adjoin $A$ to the rows with empty $I$-trace. They are disjoint from $A$, so this injects into the full-trace rows, preserving slices. The sum of the $S_y$ over $I$ is $r$ times the weighted excess of full over empty traces, since intermediate traces for $r=2$ contribute zero. At equality each selected score must be zero and the injection surjective. Therefore every full-trace row contains $A$ and can lose $A$. For arbitrary $R$, apply this to $R\cup A$ to get $R\setminus A$. Call this property deletion of the block.

If all avoiding atoms admit deletion, two different such atoms cannot meet, as deleting one from the other would give a proper nonempty subrow. Deleting all the full atoms of a lower row leaves nothing, since any nonempty remainder would contain another atom. Union closure gives every block union. Thus $l=a/2$ for each selected point, and $S_y=0$ now forces $j=b/2$. A single local witness without the all-atoms hypothesis only gives the inequality and deletion for that member. For the mandatory-partner version of a local condition, apply it in the reduced representation. The all-atoms hypothesis on an arbitrary physical representation directly supplies physical partners.

**Lattice consequence.** Meet breadth at most two means any finite nonempty meet reduces to at most two entries. This is equivalent to the dual join formulation. Indeed an irredundant meet of three $m_i$ gives lower elements $b_i=\bigwedge_{j\ne i} m_j$ with $b_i\le m_j$ exactly for $j\ne i$. Their join is irredundant. The reverse follows by duality, and larger irredundant meets contain irredundant triples. Hence breadth two gives the local theorem at every atom. This covers width at most two immediately.

The following arguments cover dismantlings, planar diagrams and products.

* In a dismantling by deleting doubly irreducible elements, the displayed six-element configuration would persist. If an upper $m_i$ is deleted replace it by its unique lower cover, still above both required $b_j$ and still missing $b_i$. Dually replace a deleted $b_i$ by its upper cover. The pattern forces distinctness and the two antichains. This contradicts dismantling to a chain or a singleton.
* In a planar lattice, meaning an upward planar lattice diagram, put $z=\bigwedge_i m_i$, $c_i=b_j\vee b_k$ for the other two indices, and $t=\bigvee_i b_i$. The $b$'s meet pairwise in $z$, the $c$'s join pairwise to $t$, and $c_i\wedge c_j=b_k$ since $c_i\le m_i$. The twelve intervals along the edges of the resulting Boolean cube give a subdivision by saturated paths. Two incident intervals meet only at the specified endpoint by the displayed meets and joins, and nonincident paths cannot meet by the six-element comparabilities. There is a further exterior path from $z$ down to bottom, around to top, then down to $t$, as both extremes are on the outer face. Contracting subdivisions gives the cube with one opposite edge added, a simple bipartite graph with eight vertices and thirteen edges, exceeding the planar bound $2\cdot8-4$.
* In a direct product each atom lies in one factor, with bottom in the others. Meet-irreducibles have a single nontop component. In the mandatory representation all meet-irreducibles missing this atom come from that factor. Their meet reduces to two when the factor has breadth at most two. For an optional pivot avoiding the atom, its coordinate is absent from that atom, so the argument is unchanged. This proves the result for arbitrary products, even of unbounded breadth.

For the product assertion deletion and disjointness are conclusions in the reduced representation. Extra coordinates can make two formerly disjoint rows intersect. The lattice of lower rows and the fairness of retained columns are unchanged.


### 3.1. When equality forces a Boolean direct factor

Suppose every avoiding atom $A$ has a point $y\in A$ such that adjoining $A$ is injective on the rows missing $y$. This is a stronger condition than is needed for deletion. At equality the whole physical family factors as
$$
 \mathcal F = \{B\cup R:B\in L,\ R\in\mathcal F,\ R\cap X=\varnothing\},
$$
a direct product on disjoint supports. The blocks generating $L$ consist of clones. Conversely at equality this product with a Boolean family of disjoint blocks gives the stated injections.

Indeed addition sends the missing rows to present rows preserving slices. At equality it must be onto. Hence every $y$-present row contains $A$. Any $z\in A$ occurs at least as often in weighted count as $y$, whose score is zero. Since $S_z\le0$ and weights are positive, their supports coincide. Thus $A$ occurs as an indivisible block and can be toggled on every row. This holds for all avoiding atoms, giving Boolean $L$ by the deletion argument. Erasing all blocks and then adding arbitrary blocks proves the product. Conversely toggling a whole block gives the required injection. The argument works atom by atom, so a mixture of the two-point trace condition and these injections still forces deletion and Boolean $L$ at equality.

In particular this strengthens the equality conclusion for upper-semimodular row lattices. To recall the earlier injection argument, choose $M$ maximal not above $A$. It is meet-irreducible with cover $M\vee A$. A point $y$ in the difference is in $A$ and has absent ideal $\downarrow M$. For $R\le M$, $R\wedge A=0$ and upper semimodularity says $R\vee A$ covers $R$. Therefore $(R\vee A)\wedge M=R$, proving injectivity for every such atom. The product statement applies in the original physical representation. On the catalogs the local injection hypothesis at all avoiding atoms holds in 175 of 312 physical equality cores and 360 of 455 reduced seven-generator equality types. The checker verifies the displayed factorization directly in every applicable equality.

## 4. All generator incidence degrees at most two

**Theorem.** Suppose each point belongs to at most two listed generators, of arbitrary sizes. Then every maximum pivot has a quarter partner. Equality has a mandatory slice-fair partner. With one column per distinct incidence, if all avoiding generators have at least three points the bound is strict.

In the dual use a simple graph on the generating labels, marking the vertices whose singleton is a cut. A point of degree two gives an edge. Collapse repeated cuts, retaining the pivot. For proving the mandatory conclusion one may also first pass to the mandatory cuts plus pivot, as in §2. This keeps incidence at most two. All labels remain active since their original nonempty rows remain distinct from bottom. Parallel physical copies never worsen the result. The vertex degree $d(i)$ counts distinct adjacent edges **plus** one for a mark. A dual row is a vertex set in which every unmarked vertex has an internal neighbor. Give it weight three if it contains $u$, one otherwise. We seek a cut contained in at most half the total weight.

### 4.1. Small stars

An outside vertex means one outside $u$. Its star avoids the pivot. A singleton star gives slice fairness at equality by §3. A two-point star $A=\{y,z\}$ gives the inequality. At equality it admits deletion by §3, including the case $r(A)=1$. If a lower row meets just $y$, some outside generator other than this star contains $y$ and misses $z$. Its star $B$ intersects $A$ in $y$ alone. If $B$ is not a singleton, $B\setminus A$ is a nonempty lower row, so contains a generating star. That star is different from $B$ and contained in $B$, hence has size one since distinct stars share at most one point. This again gives fairness. The argument applies symmetrically to $z$. Otherwise all lower rows have empty or full trace on $A$, so addition and deletion balance the traces in $L$. Both scores are zero, forcing fairness. In the reduced representation these partners are mandatory.

### 4.2. Simultaneous deletion estimates

Now every outside vertex has degree at least three. For a test edge $ij$ with both ends outside, condition on $i,j$ both present in the dual row. Let $M$ be the weight of that cell. For a neighbor $w$ of either end, other than the ends, define
$$
 c_w=\begin{cases}
 0 & w\text{ marked},\\
 (1+2^{d(w)})^{-1} & w\in u\text{ unmarked},\\
 (1+2^{d(w)-1})^{-1} & \text{otherwise}.
 \end{cases}
$$
For $i$ put $A_i=\prod_{w\sim i,\ w\ne j}(1-c_w)$, and define $A_j$ symmetrically. Write $e_i=0$ when marked, $2^{1-d(i)}$ otherwise. The three other cell weights satisfy
$$
 \frac{M_{01}}M\ge A_i(1-e_j),\qquad
 \frac{M_{10}}M\ge A_j(1-e_i),\qquad
 \frac{M_{00}}M\ge A_i A_j. \tag{2}
$$

A common unmarked neighbor of $i,j$ might lose both supports. Counting a common neighbor twice in the product pays for this event, as shown next.


Fix the set $D$ of ends to be deleted. For an exterior unmarked neighbor $w$, forbid the event that $w$ is present and all its present neighbors are in $D$. Enforce these prohibitions one vertex at a time, always on the original cell. If the event is possible, every neighbor of $w$ other than the one or two forced ends is absent. From each offending row remove $w$, or retain it and adjoin an arbitrary subset of those absent neighbors. All images are valid. Removing $w$ cannot isolate a different exterior vertex, and an added vertex has the exterior support $w$. Earlier prohibitions remain satisfied. The images from distinct offending rows are disjoint, since one recovers the original by restoring $w$ and removing the variable neighbors.

With one forced neighbor there are $1+2^{d(w)-1}$ images including the original. With two, the corresponding number is $1+2^{d(w)-2}$. For an unmarked $w\in u$, the pivot is an edge, and the other pivot end is one of the variable neighbors. Exactly half of the subset choices then have triple weight, doubling the subset term. Thus the surviving fraction is at least $1-c_w$ for one forced neighbor. For a common neighbor in double deletion it is at least $(1-c_w)^2$, since for $q>0$,
$$
 \frac{q}{q+2}\ge \left(\frac{q}{q+1}\right)^2,\qquad c_w=\frac1{1+q}.
$$
A common neighbor can never be stranded by single deletion. This proves the external survival products even after conditioning on earlier successes.

For deletion of $i$ alone, an unmarked $j$ must also have another neighbor. From the rows lacking one, freely insert any subset of the $d(j)-1$ other neighbors. The inserted vertices are supported by the retained $j$, no previous prohibition is violated, and weights never decrease. Disjointness of the image collections gives the factor $1-e_j$. Deletion of the specified ends on the surviving rows is injective and weight preserving. This proves (2).

Every $c_w\le1/5$. An unmarked exceptional neighbor in $u$ has degree at least two because of the pivot edge. Hence $A_i\ge(4/5)^{d(i)-1}$ and $e_i/A_i\le25/64$, and likewise for $j$. The sum of the three lower bounds in (2) is at least
$$
 A_i+A_j+(1-50/64)A_iA_j .
$$
It follows that **$A_i+A_j\ge1$ gives a strict win**.

### 4.3. Choosing the edge in an irregular graph

If there is an outside edge, minimize $s=\max(d(i),d(j))$ over outside edges. Vertices outside $u$ of degree below $s$ form an independent set. Put $p=4/5$, $c=(1+2^{s-1})^{-1}$. If both ends of a minimizing edge have degree $s$ and neither has a lower-degree outside neighbor, both products are at least
$p^{\min(2,s-1)}(1-c)^{\max(0,s-3)}$. This exceeds $1/2$ since $(1-c)^{s-3}\ge1-(s-3)2^{1-s}\ge7/8$ for $s\ge3$.

Otherwise take a degree-$s$ end $i$ with $\ell\ge1$ lower-degree outside neighbors. Necessarily $s\ge4$. We choose $j$ among these $\ell$ neighbors. At $i$ at most $\ell-1$ other low outside neighbors and two exceptional vertices contribute factors potentially below $1-c$. At $j$ all other outside neighbors have degree at least $s$. We can attain
$$
 A_i\ge p^{\min(\ell+1,s-1)}(1-c)^{\max(0,s-\ell-2)},\qquad
 A_j\ge(1-c)^{s-2}(1-\delta_\ell),\tag{3}
$$
where
$$
 \delta_\ell=\min\left(\frac9{25},\frac4{9\ell},
 \frac{2}{1+2^{1+\lceil\ell/2\rceil}}\right).
$$
Indeed minimize at $j$ the deficit of the product over exceptional neighbors. Two factors at least $4/5$ give the first estimate. An unmarked exceptional vertex with $t$ outside neighbors incurs total deficit at most $t/(1+2^{t+1})\le2/9$ by the sum bound for deficits. The last inequality is checked at $t=0,1,2$ and the ratio decreases thereafter. Averaging over $j$ gives the second estimate. The two exceptional vertices with fewer than $\lceil\ell/2\rceil$ outside neighbors, if present, cannot together cover the $\ell$ choices. At a remaining choice the sum bound gives the third estimate. Marks only improve all estimates.

For completeness the two bounds in (3) sum to more than one. The small rational checks are in `constants()` in [verify.py](verify.py). Here is the entire finite test, with exact fractions.
```text
for s = 4,...,20 and l = 1,...,min(s,14)
    assert RHS_i(s,l) + RHS_j(s,l) > 1
for l = 1,...,14
    assert p^(l+1) (1-21/2^20) > delta_l + 21/2^20
for l in {15,16}
    assert (99/100) p^(l+1) > 2^(-ceil(l/2)) + l/2^(l-1)
```
The second test suffices for $s\ge21,\ell\le14$ by Bernoulli's inequality and monotonicity of $s/2^{s-1}$. For $s\ge\ell\ge15$, this last ratio is below $1/100$ and bounded by $\ell/2^{\ell-1}$. The last test propagates in steps of two since its left side scales by $16/25$ and each right term by at most $1/2$. This completes the edge choice.

Finally suppose there is no outside edge. An outside vertex exists. All such vertices must be marked and adjacent to both ends of a two-vertex pivot, say $P,Q$. Say there are $m\ge1$ outside vertices. In the cell containing $P,Q$, all $2^m$ subsets occur, exactly half containing a fixed outside $i$. Outside that cell the empty-end cell has $2^m$ rows and each single-end cell at least $2^m-1$. Only $2^{m-1}$ rows outside the double-end cell contain the edge $Pi$. This is strictly less than half there. Thus $Pi$ wins strictly, concluding the proof.

The graph proof uses the bound on **the pivot incidence as well**. A large optional pivot added to a graph of mandatory cuts is covered by the seven-label census when applicable. The unrestricted incidence theorem requires the pivot itself to lie in at most two generators.

## 5. Height at most four

This section gives a separate argument, with height counting strict steps. Work in the mandatory representation with the pivot retained. Suppose all partner scores are nonpositive. It suffices to produce a fair partner. If all avoiding atoms have $r\le2$, §3 gives the conclusion. Otherwise choose an avoiding atom $A$ with minimum hitting trace $I$ of size three or four.

For each proper trace $B\subset I$, the greatest row of that trace is the union of all rows with that trace. It contains every row with trace contained in $B$ by union closure. If $r=4$, each singleton trace occurs on exactly one row and the empty trace only on bottom, by the height bound in §3. Sum the four scores. A trace of size $j$ contributes $(2j-4)$ times its weight. The full traces include the atom $A$ and the top. If $X=A$, all singletons are in $H$, the four triple traces offset them, and full weight at least four beats empty weight three. If $X\ne A$, full weight is at least seven using $X$ too. This gives at least $4(7-3)+2\cdot4-2\cdot12=0$, strictly positive unless all singletons are in $L$ and triple weight is only four. But in that case their unions give triples in $L$. Both cases contradict nonpositivity.

Let $I=\{1,2,3\}$ denote the three selected points, using indices local to this proof. Write $U_i$ for the greatest singleton-trace row, $V_{ij}$ for the greatest pair-trace row. There is at most one nonbottom empty-trace row $D$ since the greatest such row has height at most one. Each $U_i$ has height at most two. All other rows $R$ of trace $i$ are atoms, called extra singletons below. Two distinct extra singletons of the same trace join to $U_i$. If $D$ exists it lies below each $U_i$, and $D\vee R=U_i$ for any extra singleton of trace $i$.

We will use the following count repeatedly. For two distinct nonpivot greatest absent rows $B,C$ each of whose columns has nonpositive score,
$$
 w(\downarrow B\cap\downarrow C)\ \ge\
 w\big(\mathcal F\setminus(\downarrow B\cup\downarrow C)\big). \tag{4}
$$
This follows by adding the two inequalities giving each ideal at least half the total weight. In particular each $V_{ij}$ qualifies, being the greatest row missing the remaining selected point.

**Claim 1.** For an extra singleton $R$ of trace $i$, a maximal row $C$ above $R$ not containing $U_i$ has full trace.

Such a $C$ is meet-irreducible, with unique upper cover $C\vee U_i$. If it has partial trace it differs from $X$, so its mandatory column is a partner. Its trace lies in $\{i,j\}$ for a suitable $j$. Let $k$ be the third index. The common ideal with $V_{ik}$ contains only bottom and $R$, since it cannot contain $D$ or another trace-$i$ row. The rows missed by both include $A$, top, $V_{ij}$ and $V_{jk}$, of weight at least six. If $X=A$ the intersection has weight four. Otherwise $X$ adds three to the missed weight and the intersection weighs at most six. Either contradicts (4).

**Claim 2.** If $U_i\le X$ and $R$ is extra of trace $i$, its weight three can be paid either by a full row of weight three distinct from $A,X,$ top, or by a full row of weight at least one distinct from those three and two additional pair rows, one each of traces $ij,ik$, different from the greatest pair rows.

Here $U_i$ has height two. No other singleton trace can occur in $L$, since its union with $U_i$ would have height at least three and still lie strictly below $X$ by its partial trace. Take $C$ as in Claim 1. If $A\le C$, use $A\vee R$ in $L$, which misses $U_i$ and is strictly above $A$. Otherwise $C$ is full but misses $A$, hence is a nonpivot meet-irreducible. Use $C$ for one unit. In (4) with $C,V_{ik}$, the missed rows include $A,X,$ top and $V_{ij}$ of total weight at least eight. Their common ideal contains no $D$, has only $R$ of trace $i$, and has at most one trace-$k$ row. Indeed two such rows would give one of height at least two, whose join with $R$ has height at least three and trace $ik$, hence equals $V_{ik}$, impossible in $C$. The trace-$k$ row, if present, has weight one. Without a pair trace the common weight is therefore at most seven. Take the greatest common row of trace $ik$ in this ideal. It contains $R$ and is different from $V_{ik}$. Repeat with $j$ in place of $k$.

**Accounting.** Sum the three scores to get
$$
 3(w_{\rm full}-w_{\rm empty})+w_{\rm pairs}-w_{\rm singles}. \tag{5}
$$
A full row has one copy of its weight available per index. For each fixed $i$ the full rows assigned by Claims 1–2 to different extras are different, since each contains its assigned $R$ and misses $U_i$. The same holds for the additional pair rows in Claim 2. Only one index with extras can have $U_i\le X$, by the height-two argument there. Thus those pair rows are never double counted.

Reserve a unit for each $U_i$ from the three greatest pair rows. For every extra singleton use one unit from the full row of Claim 1, except where Claim 2 pays its whole weight instead. These assigned full rows cannot be $A$ or top. If $X=A$, all singleton traces lie in $H$, so all singleton costs are covered. The full rows $A,$ top pay at least $3\cdot4$ and empty weight is at most four. Hence (5) is nonnegative. All three scores must vanish, and $L=\{\varnothing,A\}$ makes all three partners fair.

Suppose $X\ne A$. Reserve $3(7-w_{\rm empty})$ from $A,X,$ top after the empty-trace subtraction, before debiting any use of $X$. For index $i$ with $U_i\le X$, Claim 2 leaves only two extra units for $U_i$ and uses no $X$. Otherwise at most one extra of trace $i$ is in $L$, since two join to $U_i$. Debit at most three units, two for this row's excess and one if its assigned full row is $X$. An extra in $H$ cannot use $X$. If $D$ is absent or in $H$, the reserve is at least nine. Equality would require a lower singleton of each trace, whose unions give pair rows of weight three. Those extra pair units were unused since all three debits would have to be three. This gives strictness. If $D$ is in $L$, every lower singleton forces $U_i\le X$ by adjoining $D$, and each such $U_i$ has height two. There can be at most one such index. The reserve is at least three and the debit at most two. This again contradicts nonpositivity and finishes the height theorem.


## 6. Seven generators, exact certificate and the strict gap

**Theorem.** With at most seven nonempty generators, either $D_x=1/4$ with a mandatory slice-fair partner, or $D_x\le16/65$. Both alternatives occur. This includes tied pivots and optional pivots in arbitrary union representations of the same row lattice.

Use exactly seven labels by repeating a nonempty generator if necessary. A nonempty support of every label is automatic. The proof below needs only [finish.cpp](finish.cpp), its eight shards and finite arithmetic. It is independent of the much longer mixed-size run in §9.

### 6.1. A pruning rule for any label count

Write $B_v=\uparrow v\cap\mathcal T$ and give rows of $B_u$ weight three, others weight one. Thus $S_v=w(\mathcal T)-2w(B_v)$. Put $C_z=2^{k-|z|}$. If $v$ is a partner, $u\nsubseteq v$, whence
$$
 w(B_v)\le 2 C_v,\qquad S_v\ge N-3 C_v.
$$
The first bound follows by counting at most $C_v$ ordinary copies plus twice at most $C_v/2$ common copies. The second uses at least $N-C_v$ weight outside. In particular the presence of **two** mandatory cuts of size at least $r$ and $N>3\cdot2^{k-r}$ gives a strict win at every admissible pivot, in arbitrary dimension.

Suppose all partner scores are nonpositive. For any partial union closure $T\subseteq\mathcal T$ each partner and partner pair must satisfy
$$
 |T\setminus\uparrow v|\le2 C_v,\qquad
 |T\setminus(\uparrow v\cup\uparrow w)|\le
 \begin{cases}
 3C_{v\cup w} & u\subseteq v\cup w,\\
 2C_{v\cup w} & u\nsubseteq v\cup w .
 \end{cases} \tag{6}
$$
Indeed by (4) the weight outside both is at most that of their intersection. Cap the latter by counting in the full cube. This applies even if **the pivot has not been inserted yet**. Exceeding the second, smaller cap only requires us to restrict the remaining pivot mask to subsets of $v\cup w$.

For $k=7$ we seek all reduced presentations with $65\max S_v\le N$. If any partner has size at least three, $N-48\le N/65$, so $N\le48$. Integrality now gives $\max S_v\le0$. It follows that every prune in (6) is sound for this stronger objective **as soon as a triple or larger partner is introduced**. In this case $N\le3 C_v$ for each partner too. When all partners are smaller we perform direct scoring without these prunes.

### 6.2. Exhaustion and implementation

The following details specify the full search. An integer in $[0,127]$ represents a subset of labels. A 128-bit word is a family of such subsets. All counts and products in the certificate are integral.

1. Enumerate $J'$ alone. Normalize singleton partners to an initial segment. A pair with both endpoints in this segment is reducible and forbidden. For the other pairs take one mask per orbit under all label permutations preserving the segment setwise. The program marks the entire orbit of each first unseen mask. There are 16,252 such starting systems, allowing missing labels at this stage. The initial index modulo eight partitions these among the logs.
2. Insert remaining partners in the fixed order of increasing size then integer mask, ranging over all proper subsets of sizes three through six. Skip a choice if already in the closure. Every retained choice stays irreducible, since later distinct partners are no smaller and cannot lie inside it. Conversely every true partner list survives this test. The pair normalization causes no restriction on subsequent choices because all larger subsets are considered after that relabelling.
3. Keep all nonempty proper pivot masks except subsets of a chosen partner, and apply (6) as above. Every newly added candidate $g$ is checked against the earlier partners on the current closure. All rows newly produced by $g$ contain $g$, so the outside counts for pairs involving $g$ do not change. Previous pairs are checked again on the expanded closure. Stop larger choices if the partial size already exceeds $3C_g$. The universal cutoff 48 applies only to **further** choices, after testing the current node.
4. At every nonempty partner node test all remaining pivots $u$ covering the still unused labels together with the partners. Form $F=T\cup\{t\cup u:t\in T\}$. This includes optional pivots already in $T$. For each bit of $u$ the code merges rows without that bit into their shifted positions, preserving those already containing it. The union of the result with the old word is the stated closure. The pivot cannot make a partner reducible because it is not contained in one. The top is generated and is not a generator.
5. Reject $h(u)>h(v)$ or any $65S_v>N$ as soon as detected. On a surviving pivot the program has checked **every** partner. Report the best score and the simultaneous two-equality test. There is an explicit assertion that positive surviving scores satisfy $65\max S_v=N$. It is enabled in the reproduction command. There are no negative scores among the survivors.

For clarity the paired count in the source uses `pop(miss & ~up[w])`, where `miss` is the current closure outside the first filter. The pivot set is restricted by `cand &= down[z]` when the smaller cap fails. The recursion order array is zero-based. Singletons and pairs occupy slots 0–27, triples begin at 28, and 126 is the excluded full cut. This search permits any number of mandatory partners. No assumption that nine or fewer suffice is used.

| Stage | Count |
|---|---:|
| Singleton/pair bases | 16,252 |
| Nodes including those bases | 20,072,454 |
| Larger-cut attempts | 340,183,500 |
| Accepted larger-cut steps | 20,056,202 |
| Final pivot trials, before frequency and score rejections | 384,247,725 |
| Equality records | 1,421,124 |
| Positive records at the strict threshold | 127 |
| Negative best scores | 0 |
| Equalities without mandatory fairness | 0 |

These are branch counts with residual symmetry and redundant labellings. They are not counts of all seven-label systems or isomorphism types. The totals are in [audit.log](audit.log). The raw streams are `finish0.log.gz` through `finish7.log.gz`. A second complete run produced the same hashes for all eight streams and the catalog, recorded in [repeat.log](repeat.log).

### 6.3. Returning to arbitrary representations

Adding columns can only increase the maximum score at a fixed admissible pivot. If it changes a reduced equality to strictness, $N$ was even, so the new score is at least two, and $N\le128$ gives $\max S/N\ge1/64$. A strict reduced system already has $\max S/N\ge1/65$. Deleting bottom gives a score at least three on at most 127 rows. This proves the gap $D_x\le(1-1/65)/4=16/65$ for **every** strictly sub-quarter case. At full equality the fair mandatory column survives.

Here is a sharp construction also in the danger zone. On $m$ points $Y$ and pivot $x$ take
$$
 L=\{\varnothing,A\},\qquad H=\{\{x\}\cup B:\varnothing\ne B\subseteq Y\},
 \qquad \varnothing\ne A\subseteq Y .
$$
The generators are $A$ and all $\{x,y\}$, $y\in Y$. For $m\ge3$ the pivot is maximum, $N=2^m+1$, $j_y=2^{m-1}$ and $S_y=1$ on $A$, $-5$ off $A$. With $m=6$ this gives $16/65$ for every choice $|A|\ge3$ as well as smaller choices. As $m$ grows the strict losses approach $1/4$. A Boolean cube on at least two points attains equality.

## 7. Equality anatomy and exact extremal catalog

[Classify.cpp](classify.cpp) independently converts every survivor into seven physical generator rows by incidence, enumerates distinct unions of physical masks, and checks degree order, eligibility, every signed score against the bottom-free absolute formula, and the unique cover of the greatest absent row of every partner. It verifies the score and fairness flag of each record. It discards redundant generating rows for canonicalization. Columns other than the pivot are ordered by the invariant tuple of total degree, lower count, number of irreducible rows containing the point, and sum of their sizes. The sorted irreducible-row list is minimized over permutations inside ties. This is a complete invariant of pointed reduced physical families, since row irreducibles generate and the pivot is fixed. The catalog is **not** a classification of all optional-column expansions as distinct objects.

Each line of [catalog.jsonl](../../entropy-and-boundary/coupled-record-audit/inputs/catalog.jsonl) is `[best_score, point_count, raw_multiplicity, irreducible_row_masks]`. The pivot bit is 1. Restore all unions including bottom. For each optional new column choose a nonbottom proper greatest absent row $M$, make the column absent exactly on $\downarrow M$, and require $|\downarrow M|\ge a$ and the column's score at most the target best score. This includes pivot clones by choosing $M=X$. Repeated choices are allowed. Such columns preserve unions and cannot merge or create rows. Conversely removing optional columns and clones except the pivot brings every equality and every $16/65$ case to this list, by §6.3. All expansions passing the test work. [audit.py](audit.py) checked all 11,161 frequency-admissible single-column choices on the catalog, of which 2,796 preserved the recorded optimum.

| Number of irreducible physical generators | 2 | 3 | 4 | 5 | 6 | 7 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| Reduced equality types | 1 | 3 | 12 | 44 | 122 | 273 | **455** |
| Reduced strict extremal types | 0 | 0 | 0 | 0 | 0 | 26 | **26** |

The 26 strict types use seven points in 12 cases and eight points in 14. The raw multiplicity in the catalog is a search statistic, not an orbit size. Direct replay of all types is in [audit.log](audit.log).

**Comparison with Phase 12.** [backcheck.py](backcheck.py) reverses the reduction. For each pointed type with $m$ irreducible rows it inserts every multiset of $k-m$ additional nonempty rows as generating labels. This is exhaustive because every generating list must contain every irreducible. Recover the incidence cuts, remove the pivot if it is generated by the other cuts, then canonically sort the mandatory cut list under label permutations. The code groups labels by the multiset of cardinalities of their incident mandatory cuts and tries every order within ties. This gives one unpointed system per label orbit. Finally rescore every admissible pivot within each such system, counting tied isomorphic pivots separately as in Phase 12.

| Labels | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|
| Systems admitting equality | 1 | 4 | 21 | 125 | 769 | 4,782 |
| Equality pivots | 2 | 11 | 55 | 284 | 1,547 | **8,821** |

All five overlapping totals agree exactly with the earlier census for two through six labels. At seven labels 13 further systems have 135 pivots at $16/65$. These numbers count all pivots after fixing a representative of the unpointed system. The branch search normalizes a different object, the singleton/pair part of the partner list with the pivot removed, so one should not divide or multiply its raw record counts by a fixed factor. [Reconstruction log](backcheck.log)


### 7.1. What explains the observed fairness?

In **every one** of the 455 reduced equality types the lower rows are all unions of disjoint atoms, and $R\setminus A$ is a row for every atom $A$ of $L$ and every row $R$. Every block contains a fair point. In 454 types every lower-active point is fair. Exactly 437 types allow XOR by every block. All of these checks were also performed before canonicalization on the 1,421,124 equality records. The local trace theorem applies at all atoms of 440 types. For the other 15, the finite certificate supplies the conclusion. At the abstract level $[0,X]$ is Boolean for every seven-generator equality, since optional columns preserve the order. The literal disjoint-block statement above refers to reduced coordinates.

The separate [Phase 12 core file](../matching-entropy/inputs/anatomy_cores.jsonl) has a different reduction, removing clones but retaining optional columns. The following numbers are from [verify.log](verify.log). Seven strictly near cores lack the empty row. They become equality upon restoration. The near column uses the restored lattice for structural tests.

| Check | Original equality cores | Original strict near cores |
|---|---:|---:|
| Prescribed pivots checked in both conventions | 312 | 2,535 |
| Minimum avoiding member size at least three | 20 | 383 |
| Local trace theorem at all avoiding atoms | 285 | 2,103 |
| Incidence at most two on irreducible generators | 12 | 12 |
| Height at most four | 43 | 69 |
| At most seven irreducible generators | 234 | 931 |
| Boolean disjoint blocks and deletion in every restored equality | 312/312 | 7/7 |
| XOR by every block in those equalities | 277/312 | 7/7 |

All 312 have a fair point in **each** block. For the local theorem the explanation is the surjectivity of a slice-preserving injection. Tightness gives deletion, deletion gives the Boolean lower slice, and lower fairness then forces upper fairness. This is a proof on that class. No converse from raw frequency balance to a global toggle is assumed.

Two stronger guesses fail. In the 14 rows
`0,1,3,5,7,11,15,21,23,24,25,27,29,31` with pivot bit 1, the lower block is 24. XOR sends 11 to 19, which is absent. In the 18 rows
`0,1,14,15,17,21,31,33,41,47,49,51,53,55,57,59,61,63` the block is 14. Bit 2 has score $-2$, bits 4 and 8 are fair, and bits 16 and 32 tie at zero with nonzero slice biases. These do not refute slice fairness. The independent integer test [examples.py](examples.py) checks closure, both conventions and joint counts in [examples.log](examples.log).


## 8. The two-point transversal boundary

Suppose $\{v,w\}$ meets every nonempty row. If $X$ contains both points, their absent ideals meet only at bottom and together miss both $X$ and top. The overlap weighs three and the missed rows weigh at least four. At least one absent ideal has weight strictly below half, giving a **strict** partner. Otherwise one point, say $v$, is absent from $X$, so $\{x,w\}$ is itself a transversal. This exhausts the possibilities, including the case where the given transversal already includes the pivot.

For a pivot transversal $\{x,z\}$ put $j=j_z$. Then $l_z=a-1$ and
$$
 S_z=3a-b-6+2j,\qquad D_{xz}<1/3\ \Longleftrightarrow\ b<5a-9+3j .
$$
There are further automatic restrictions.

* If $j=1$, the only upper row containing $z$ is top. For any nonempty $B\in L$, adjoining it to each upper row yields top. If a lower-active $y$ is absent from some such $B$, every upper row contains $y$, contradicting maximality of $x$. Thus all nonempty lower rows coincide and $a=2$.
* For a nonempty $B\in L$, send every upper row missing $z$ to its union with $B$. The image contains $z$, and each fiber has size at most $2^{|B|-1}$ since the part outside $B$ is fixed and $z$ absent in the preimage. Thus $b\le j(1+2^{|B|-1})$.

Consequently for $a\ge3$ the quarter holds whenever $b\le3a-2$, strictly for $b<3a-2$, and the third holds strictly whenever $b<5a-3$. In the other direction, using the [archived one-point bound](../../frequency-3850905-draft/README.md) $c=770181/2000000$, the third holds strictly for **any** $b\ge26a$. In fact the projection of $H$ off the pivot has $b$ distinct rows and a nonempty word. Some partner has $j\ge cb$ and therefore
$$
 D_x\le \frac{a+(1-c)b/2}{a+b}\le\frac{1+13(1-c)}{27}<1/3.
$$
Only this large-ratio assertion uses that imported constant. The cases here refer to the sizes with bottom restored. Empty-row deletion strictly decreases the loss in this domain.

The small-$a$ obstruction persists with a majority pivot belonging to a transversal. For any ordinary union-closed $K$ with bottom and nonempty top $A$, take $L=\{\varnothing,A\}$ and $H=\{\{x\}\cup B:B\in K\}$. This is union closed. Each $z\in A$ forms a transversal with $x$ and $d_z=1+d_z(K)\le |K|=b$ since $K$ has bottom. The pivot has frequency at least half, strictly above half when $|K|>2$, and
$$
 \max_{z\ne x}S_z=2\max_z d_z(K)-|K|.
$$
Thus a universal prescribed-pivot quarter even for this restricted class would prove ordinary Frankl. Conversely ordinary Frankl gives the quarter on exactly this lift. This reduction does not impose an obstruction on a freely chosen pair. The proved subcases supply existential pairs as well. For a freely chosen transversal pair $v,w$ the direct criterion is $|d_v-d_w|\le(N-4)/2$ for the quarter, or $|d_v-d_w|<2N/3-2$ for the strict third, because joint absence is exactly bottom. Neither criterion closes the unrestricted existential problem.

## 9. Independent computations and searches

### 9.1. Cross-checks

[graph.cpp](graph.cpp) generates every simple graph with arbitrary marked vertices through six labels and every unmarked simple graph on seven labels, excluding inactive labels and invalid full cuts. It constructs dual rows by the no-isolated-unmarked-vertex condition directly. It checks the score at every tied maximum, the strong strict case after removing clones, all applicable product tests, both conventions and the existence of a mandatory fair cut at equality. In this graph language all singleton cuts and all edges not having both ends marked are mandatory.

| Labels | Eligible marked systems (unmarked at 7) | Maximum pivots | Equality | Minimum outside degree at least 3 | Local product inequalities tested successfully |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 2 | 2 | 0 | 0 |
| 3 | 45 | 90 | 24 | 12 | 0 |
| 4 | 809 | 2,182 | 112 | 384 | 360 |
| 5 | 28,217 | 85,000 | 610 | 21,570 | 50,010 |
| 6 | 1,914,733 | 5,763,321 | 3,576 | 1,507,785 | 6,415,920 |
| 7 | 1,887,284 | 3,855,054 | 3,927 | 679,686 | 4,882,920 |

The last column counts edges satisfying the sufficient condition at the tested pivots. [Graph log](graph.log) also separates the no-outside-edge case.

[verify.py](verify.py) independently computes absolute-gap scores and slice counts on all 2,847 input cores. It checks the dual filter bounds and pair pruning inequalities against physical absent-row sets. It tests the applicable implications for all minimum local hitting traces of each avoiding atom, the height bound, incidence theorem, equality consequences, transversals and both choices of bottom. Its random and structured batches had 1,249 random pivot tests, 1,513 from accessible dual systems generated by unions of permutation prefixes, 1,332 from marked stars, 3,430 from horizontal sums of small Boolean lattices, 1,800 from width-two examples and 1,554 from two-row lifts. [audit.py](audit.py) adds 1,027 dense height-at-most-four tests, 284 small lift and product tests, 12 pentagon-product pivots and 36 strict examples from §6. Settings and exact counts are in [verify.log](verify.log) and [audit.log](audit.log).

A second enumeration [census.cpp](census.cpp) directly builds mandatory sets and scans every admissible pivot *in* their closure. For the mixed-size run it appends irreducibles in size order, skipping candidates already present. At each step it keeps the first available representative under the stabilizer fixing each earlier mask. Completeness follows by taking the least possible next image of any remaining generator under this stabilizer, then repeating. This can duplicate a system if later choices break a symmetry. The eight mixed shards split at depth three, so depth-one and depth-two results are counted once. The direct enumerator also treats all uniform sizes and two ranges of mixed sizes. For triples and their complements it chooses a vertex of minimum triple degree, reduces the triples avoiding that vertex under permutations of the other six, then tries every incident triple selection consistent with minimality. For the small ranks it instead reduces the masks supported on six labels, then appends the remaining choices. Complement ranges use missing-label masks. Redundant cuts are eliminated in increasing actual size.

| Mandatory list on seven labels | Pivot evaluations | Equalities | No fair partner at equality | Violations |
|---|---:|---:|---:|---:|
| At most 9, arbitrary sizes | 110,727,576,857 | 21,280 | 0 | 0 |
| Uniform triples | 845,680,271 | 348 | 0 | 0 |
| Uniform four-sets | 449,032,265 | 47 | 0 | 0 |
| Sizes 1, 2 | 52,702,466 | 1,319,531 | 0 | 0 |
| Sizes 5, 6 | 8,404,206 | 158 | 0 | 0 |

The rows overlap and use different symmetry reductions. They should not be added to the main certificate. Full counters and witnesses including the other uniform ranks are in [replay.log](replay.log). The mixed run includes 81,719,241,927 pivot evaluations where all avoiding stars of the reduced presentation have at least three points.

### 9.2. Search aimed at destroying fairness

[Evolve.cpp](evolve.cpp) operates in physical dimensions 7–40 and separately in dual label counts 7–12. It caps distinct rows at 2,048. The primary mutations alter generators, supports or incidences, combine generators, or add and drop them. The dual mutations change cuts before reduction. Every admitted physical family is scored at all tied maximum pivots. Every admitted dual system is scored at all admissible pivots against all mandatory partners other than the pivot. The objective explicitly penalizes the existence of a fair partner. Two of three restart modes also penalize a smallest avoiding generator of size at most two. Floating-point annealing governs proposal acceptance only. All event tests use integers.

| Space | Eligible presentations | Pivot tests | No fair point anywhere | Minimum avoiding size at least 3 | Equality | Unfair equality or violation |
|---|---:|---:|---:|---:|---:|---:|
| Physical | 1,500,462 | 4,928,216 | 4,422,457 | 4,238,162 | 32,365 | 0 |
| Dual | 1,675,038 | 28,905,259 | 17,778,881 | 3,601,596 | 1,140,478 | 0 |

These totals include repeats. No-fair tests usually have a strict winning score. The smallest positive $\max S/N$ seen was $1/133$ in the physical search and $1/513$ in the dual one. The latter uses $k=12$, $u=4023$ and mandatory masks `2,4,24,32,65,128,256,512,1025,2048,4023`. It gives $D_x=128/513$. This is a sampled extremum. Files `primal*.log` and `dual*.log` list totals, strict extrema, strict extrema restricted to large avoiding rows and equality examples. [replay.py](replay.py) checks all 511 stored search and direct-census witnesses against independently reconstructed physical rows, including the bottom-free score transformation. Heuristic counters are for bottom present.

[Slice_milp.py](slice_milp.py) also fixes several lower slices on 7–11 physical points and varies the entire upper slice. The six lists of lower masks are in the source, including two-row lifts, chains and two overlapping triples. Variables indicate inclusion of upper rows, optionally identified under specified point permutations. It enforces top, upper closure, absorption of lower rows and pivot maximality. Each partner satisfies
$$
 2j-b\le3(a-2l)-\mathbf1_{2l=a}.
$$
This excludes exactly the fair ties under the nonpositive-score condition. A feasible solution would be a violation or an equality without any fair physical partner. The script checks any returned incumbent by exact integer operations. Of 40 runs, 38 reported infeasibility and two unsymmetrized eight-point models timed out without incumbents. These are exploratory solver outcomes, not proof certificates. [Solver log](slice_milp.log)

### 9.3. Designs

[designs.py](designs.py) builds block unions and the transposed incidence systems. It verifies Steiner pair uniqueness for the four tested triple systems. The order-two generalized quadrangle uses perfect matchings of six objects on the 15 unordered pairs. Its linearity and absence of a triangle on three distinct pairwise intersections are checked directly, excluding incidence cycles of lengths four and six. Kneser systems use open disjointness neighborhoods. The cyclic examples use the translates of $\{1,3,4,5,9\}$ modulo 11 and $\{0,1,4\}$ modulo 17. All maxima and both conventions are tested exactly. The following worst-pivot losses use bottom present. For the 15-point generalized quadrangle the incidence graph also has an eight-cycle, for example the four points 01, 23, 04, 25 taken cyclically with their unique joining matchings.

| Generators | Rows | Minimum avoiding size | Worst $D_x$ | Transposed worst $D_x$ |
|---|---:|---:|---:|---:|
| Fano plane | 37 | 3 | 4/37 | 4/37 |
| Affine plane of order 3, STS(9) | 197 | 3 | 23/197 | 8/197 |
| Cyclic STS(13) | 4,032 | 3 | 155/1008 | 85/2688 |
| Lines of PG(3,2), STS(15) | 18,680 | 3 | 3179/18680 | 64/2335 |
| PG(2,3) | 704 | 4 | 13/176 | 13/176 |
| Generalized quadrangle of order 2 | 3,264 | 3 | 79/816 | 79/816 |
| Cyclic 11 | 134 | 5 | 4/67 | 4/67 |
| Cyclic 17 | 7,193 | 3 | 685/7193 | 685/7193 |
| Kneser (5,2) | 187 | 3 | 16/187 | 16/187 |
| Kneser (6,2) | 448 | 6 | 1/28 | 1/28 |

See [designs.log](designs.log) for physical dimensions, generator counts and exact scores. These are specific constructions. The STS(13) run does not classify all triple systems of order 13. I stopped a larger Kneser (7,3) closure run for memory use and excluded it from the table and final driver.

## 10. Reproduction and open questions

Run from the Phase 13 directory on the shared checkout. Only the core file is read from Phase 12 by the code. The scripts use the specified interpreter, C++17 with Clang's unsigned 128-bit integer extension, and SciPy for the optional MILP. The small rational checks use Python fractions. No external census files are needed for the seven-generator theorem.

```sh
export TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
PY=python3

# Main branch certificate, independent physical reconstruction and catalog
zsh run_finish.sh
shasum -a 256 -c original_hashes.log >repeat.log

# Structural verification, small examples and designs
"$PY" verify.py >verify.log
"$PY" examples.py >examples.log
"$PY" backcheck.py >backcheck.log
"$PY" designs.py >designs.log
clang++ -O3 -std=c++17 graph.cpp -o graph
./graph >graph.log

# Optional longer census and adversarial searches
zsh run_extra.sh
zsh run_search.sh
"$PY" replay.py >replay.log
"$PY" slice_milp.py >slice_milp.log
```

The main certificate can be inspected without repeating the longer census. The solver timeouts may vary by machine. The shell drivers parallelize shards with independent output files. The exact census relies on a proof of exhaustive pruning plus executable enumeration. It has not been formalized in a proof assistant.

The remaining questions include whether every equality has a fair mandatory partner, whether its principal lower interval must be Boolean, and whether deletion always holds in the reduced representation. No counterexample to any of these three statements appeared in the equality catalogs. The graph result does not settle arbitrary large optional pivots appended to a graph of mandatory cuts in unbounded dimension. No complete eight-generator or seven-physical-point census is claimed.
