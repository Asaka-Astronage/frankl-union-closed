# Weighted two-point avoidance

Research note. A separate Claude review checked the scope of these results. No formal A/B/C grade, Lean formalization or separate ChatGPT web review is recorded for these claims. The 154,666 evaluations count eligible visits, with repetition. The general inequality remains open.

**SURVIVED.** In 154,666 eligible evaluations on 7–20 active points, the best ordered pair always had nonnegative integer score. Equality occurred 9,352 times, including repeat visits. The global statement remains open. The proposed proof using a point of an avoiding triple fails already on seven points, even with a unique most frequent pivot and only one nonempty row avoiding it. [Search audit](audit.json)

Weighted P2 holds in arbitrary dimension at nonempty height at most three, with at most five nonempty union generators, and when a minimum transversal of size two or three is itself a member. The height and transversal proofs are direct. The generator result uses an exact enumeration on five labels. Wang's unweighted construction admits a winning pair of most frequent elements at its full published parameters. Requiring a specified maximum pivot to win in all families would imply Frankl, even at transversal number two. None of these statements establishes either implication between the two *unrestricted* conjectures.

## 1. What is being scored
The ground set is the union of the members. Transversals hit the nonempty members. We assume at least one nonempty member and $\tau\ge2$. Put $N=|\mathcal F|$, $d_i=|\{A:i\in A\}|$, and $e=\mathbf1_{\varnothing\in\mathcal F}$. For distinct $i,j$, put $u=|\{A:i,j\notin A\}|$. The integer score and the probability margin are
\[
 S_{ij}=N-4u-2|d_i-d_j|,\qquad
 \frac{S_{ij}}{4N}=\frac14-q_{ij}-\frac12|p_i-p_j|.
\]
The objective is $\max_{i<j}S_{ij}$. With $d_x\ge d_y$ and trace counts $(u,v,w,z)$ in order $00,01,10,11$, the same score is $z-w+3(v-u)$. It is the weighted count containing $y$ minus the weighted count missing $y$, with weights 3 below $x$ and 1 above. Removing an existing empty member increases **every** integer score by exactly 3. It preserves all degree comparisons, $\tau$, and the set of nonempty avoiding rows. Thus testing the empty-present convention covers both signs of interest. study 1 definitions and exhaustive counts

**Sharpness persists in the search regime.** Start with the six rows $\varnothing,b,x,xb,xc,xbc$. Replace each letter by a disjoint nonempty block, with at least three copies of $b$. The maximum points are precisely the copies of $x$, and their only nonempty avoiding row is the $b$ block. A cross-block $x,b$ pair has $u=1$ and degree gap 1. All other cross-block pairs have $u\ge2$. Within a block, the avoidance probability is at least $1/3$. Thus $1/2$ is an upper bound on any universal coefficient even in this restricted regime, at **every** $n=7,\ldots,20$ and beyond. This is an exact obstruction to improving the coefficient whether or not the conjecture is ultimately proved.


## 2. Local counting theorems and the obstruction at size three
**Pivots below maximum frequency.** Let $x\notin B\in\mathcal F$, with $B$ nonempty. Fix the entire trace outside $B$. The resulting fibre $\mathcal T\subseteq2^B$ is union-closed and, whenever nonempty, contains $B$ by union with $B$. Its rows have a common pivot weight $\lambda\in\{1,3\}$. More generally, fix coefficients $c_i\ge0$ supported on $i\in B$ with $d_i\le d_x$, with $\sum c_i=1$. If
\[
 \sum_{\mathcal T}\lambda_{\mathcal T}
 \sum_{D\in\mathcal T}\left(2\sum_{i\in D}c_i-1\right)\ge0,
\]
some supported $i$ has $S_{xi}\ge0$. This follows by interchanging the two sums. It suffices that each fibre sum is nonnegative. This is the fixed-coefficient averaging principle behind the local tests. A coefficient certificate for fibres stable under union with specified subsets of $B$ transfers unchanged whenever those subsets are members avoiding $x$. [Poonen's extension criterion](https://www.sciencedirect.com/science/article/pii/0097316592900686)

For $|B|=1,2$, equal coefficients work when $x$ dominates all points used. For a singleton, adding it injects its missing rows into its present rows separately in both $x$-slices. For two points, the sum of their weighted incidences minus total weight equals weighted full trace minus weighted empty trace. The same injection proves the claim. A singleton therefore suffices whenever a distinct point has at least its frequency. Two singleton members always suffice. For a two-point member it is enough that the particular point certified by the weighted counts has degree at most $d_x$.

The orientation matters for a unique most frequent singleton. In the six-row sharp family above, take singleton $x$ and the less frequent $c$. The ordered pair has $u=2$, gap 2, and $S_{xc}=-6$. The singleton injection survives but certifies the opposite orientation. The family has a winning pair elsewhere. The assertion for every family having just one singleton, with no degree qualification, remains unresolved here.

**Triple and quadruple fibres.** Let $f_j$ denote the number of $j$-element traces in one nonempty outside fibre. Twice the total incidence minus $|B|$ times its row count equals
\[
 D_3=3(1-f_0)+f_2-f_1,\qquad
 D_4=4(1-f_0)+2(f_3-f_1)
\]
for a triple and a quadruple respectively. If $\sum\lambda D_k\ge0$ and $x$ dominates $B$, equal coefficients certify some $y\in B$. The following are sufficient conditions that can be checked from the structure.

- On a triple, every fibre without the empty trace has $D_3\ge0$. Up to relabelling, the only negative fibres are $\{\varnothing,1,123\}$ and $\{\varnothing,1,2,12,123\}$, both of deficit one. Indeed, two singleton traces force their pair and three force all pairs. Hence the whole class avoiding those two fibre types is proved. Positive fibres can also compensate their weighted deficits.
- On a quadruple, a fibre without the empty trace has $D_4\ge0$. At most two singleton traces cost at most 4. Three force one triple, and four force all four. A fibre with the empty trace is good precisely when $f_3\ge f_1$. In particular, three distinct triple members on a common four-point set, all avoided by a pivot dominating that set, suffice. An empty-trace fibre then contains all three triples by union, and if all four singletons occur it contains the fourth triple as well.

**An exact failure of the proposed triple witness.** Use $B=\{b_0,b_1,b_2\}$, $C=\{c_0,c_1,c_2\}$ and a new $x$. On $B\cup C$ let $\mathcal H$ be generated, including the empty union, by $B$, the three $\{c_i\}$, and the three $\{b_i\}\cup(C\setminus\{c_i\})$. Take
\[
 \mathcal F=\{\varnothing,B\}\ \cup\ \{\{x\}\cup H:H\in\mathcal H\}.
\]
It is union-closed since $B\in\mathcal H$. For each fixed $C$-trace the baseline $B$-traces are $\varnothing,B$. At $C\setminus\{c_i\}$ there is one extra singleton $b_i$, and at $C$ the whole three-cube occurs. Consequently $|\mathcal H|=16+3+6=25$. Each $b_i$ occurs in 12 upper rows and each $c_i$ in 16. In $\mathcal F$, $N=27$ and $d_x=25$ is the unique maximum. For every $b_i$ the four counts are $(1,1,13,12)$, giving **$S_{x b_i}=-1$**. The only nonempty row avoiding $x$ is $B$. All minimum transversals are precisely the pairs $\{x,b_i\}$ because $\{x\}$ and $B$ are members. Thus even looking at *all* minimum transversals can miss every weighted witness. A pair of distinct $c_i$ has $S=3$, and $S_{x c_i}=1$. Plain P2 has $q_{xb_i}=1/27$.

Cloning $b_0$ gives an eight-point example with a four-point unique avoiding row and the same negative score for each of its points. These examples rule out any unconditional sub-injection or averaging proof that must return a point *of the given row* in sizes three and four. They leave the existential statement intact. Related examples of rare elements in a small member are known in the ordinary one-point problem. [Independently reconstructed fixtures](audit.json) · [Ellis, Ivan and Leader](https://research-information.bris.ac.uk/files/353082521/UCC_3_.pdf)

**Two classes in arbitrary dimension.** If the nonempty rows form an upset of the Boolean cube, choose a maximum pivot $x$ and an inclusion-minimal nonempty avoiding row $B$. For any $y\in B$, send each nonempty row missing $y$ to its union with $\{y\}$. This is an injection preserving the $x$-slice. The row $B$ is outside its image by minimality. When present, the empty row can be sent to $B$, also preserving its pivot weight. This proves the inequality for every $y\in B$.

If $\mathcal F$ is also intersection-closed, every minimal nonempty member $B$ is a block of identical columns. Any row meeting it contains it, by intersection and minimality. There are at least two such blocks since a unique minimum nonempty member would hit every nonempty row in each of its points. Take one point from each of two blocks, and use the lower-frequency block as the avoiding member. Union with this block toggles its common column injectively on missing rows and preserves the other pivot. The proof also works in any family with two such disjoint member blocks.


## 3. Transversals of size two and three
**Theorem.** If an inclusion-minimal transversal $T$ of size two or three belongs to $\mathcal F$, a pair inside $T$ satisfies Weighted P2, for either empty-set convention. Frequency comparisons are needed only within $T$.

For two points $T=\{a,b\}$ with $d_a\ge d_b$, $u=e$ and $v\ge1$ because $\{a\}$ is not a transversal. Union with $T$ injects the $a$-only rows into rows containing both, so $z\ge w$. Thus $S_{ab}\ge0$.

For three points write $T=\{a,b,c\}$ with $d_a\ge d_b,d_c$. Let $t_D$ count rows with exact trace $D$ on $T$. Summing the two signed scores gives the identity
\[
 \frac{S_{ab}+S_{ac}}2
   =t_{abc}-t_a+3(t_{bc}-t_\varnothing).
\]
Indeed the two scores in the $a$-present slice cancel the middle traces and leave full minus empty on $\{b,c\}$, and the same cancellation in the $a$-absent slice has factor three. Adding $T$ injects $a$-only rows into full-trace rows. Minimality of the transversal gives private rows for $b$ and $c$ whose union has trace $bc$. Thus $t_{bc}\ge1\ge e=t_\varnothing$. At least one of the two scores is nonnegative. More generally **any triple member** with $t_{bc}\ge t_\varnothing$ for its highest-frequency point $a$ meets the same conclusion, without a transversal hypothesis.

Plain P2 holds for **every** $\tau=2$ family. A transversal pair misses only the optional empty row, and its two private witnesses and their union give $N\ge3+e$. The seven-point obstruction in §2 shows why the same pair argument fails for Weighted P2. For $\tau=3$, if a minimum transversal contains an element of frequency at least $1/2$, plain P2 also follows without the member hypothesis. Avoid that element. In the avoidance family the other two points cover every nonempty row and their joint trace occurs by private witnesses. Their counts sum to at least the size of the avoidance family, so one halves that family again. General weighted conclusions from $\tau=2$ or $\tau=3$ alone, and plain P2 from $\tau=3$ alone, remain unresolved by this attack.


## 4. Bounded height and bounded generator count
**Theorem.** Weighted P2 holds if the longest chain of nonempty members has at most three rows. The dimension is arbitrary.

Adjoin the empty row first. For an element $x$, its absence rows form the principal ideal $I_x$ of all rows contained in the union of the $x$-absent rows. Hence
\[
 S_{xy}=N-4|I_x\cap I_y|-2\big||I_x|-|I_y|\big|.
\]
Write $U$ for the top row. Let the $k$ maximal proper nonempty rows be the coatoms. Every other proper nonempty row is minimal, since a strict chain below a coatom has room for only one nonempty row. Call these latter rows the lower atoms, numbering $a$ of them, so $N=2+k+a$. Two coatoms share at most one lower atom. Otherwise the union of two distinct shared atoms would be strictly above both and strictly below both coatoms, contradicting height. For each coatom $C$, any point in $U\setminus C$ has absence ideal exactly $\downarrow C$. For a lower atom $P$ under a unique coatom $C$, any point in $C\setminus P$ has absence ideal exactly $\{\varnothing,P\}$: the largest avoiding row contains $P$ and cannot contain $C$. Call such an atom private.

Two private atoms give equal ideal sizes and intersection $\{\varnothing\}$, hence score $N-4\ge0$. If $k=1$ and there are fewer than two private atoms, all nonempty rows form a chain, contrary to $\tau\ge2$. Assume $k\ge2$.

If there is exactly one private atom $P$, choose a coatom $C$ other than its unique coatom. Let $d$ be the number of lower atoms in $C$. Each of these atoms is shared with another coatom, and distinct atoms in $C$ must use distinct other coatoms. Hence $d\le k-1$ and $d\le a-1$ since $P$ is absent. The ideals of $P$ and $C$ have size difference $d$ and intersect only in bottom. Thus $4+2d\le4+(k-1)+(a-1)=N$, as needed.

Suppose there are no private atoms. If some coatom $C_0$ contains no lower atoms, pair it with any other coatom $C$. Each atom of $C$ must be shared with a coatom other than $C,C_0$, and these sharing coatoms must be distinct. Now $d\le k-2$ and $d\le a$, giving $4+2d\le N$ for these disjoint-above-bottom ideals.

It remains that every coatom has positive degree and all lower atoms are shared. The coatom degrees are in $[1,k-1]$, so two of the $k$ coatoms have equal degree. Their ideals intersect in at most two rows. This proves the bound if $N\ge8$. For $N\le7$ we have $k+a\le5$. There are at least two lower atoms, since a unique one would lie below every nonempty row. Also $k\ge3$, since two coatoms cannot share two atoms. Necessarily $k=3,a=2$. Each atom belongs to at least two coatoms and the two sets of incident coatoms overlap in at most one coatom. They are distinct two-subsets of a three-set. Take the coatom unique to each. Their ideals have equal size and share only bottom. This completes the proof.

An independent integer check enumerates the small incidence configurations with $k\le5$, $k+a\le7$ and at most one private atom. All 577 qualifying configurations pass. [Independent check](verify.py) · [Counts](audit.json)

**Theorem (finite verification on generator labels).** At most five nonempty union generators suffice for Weighted P2, with arbitrary ground size and either empty-set convention.

Adjoin bottom and list five nonempty generators, repeating if necessary. Map a row $A$ to $\{i:G_i\subseteq A\}$. The map is an order isomorphism onto the closed sets of the closure operator $D\mapsto\{i:G_i\subseteq\bigcup_{j\in D}G_j\}$ on five labels. The image contains bottom and top and is intersection-closed. For any proper closed set $M$ with unique upper cover $C$, choose an original ground point in the row for $C$ but outside the row for $M$. Its absence ideal is exactly $\downarrow M$, since its greatest absent row lies above $M$ and cannot contain $C$. Such proper $M$ are the meet-irreducible closed sets. Under $\tau\ge2$, bottom cannot have a unique upper cover. The forced columns separate rows: for $Q\nsubseteq P$ choose a maximal $M\supseteq P$ not containing $Q$ in this lattice. Every strict upper bound of $M$ contains $M\vee Q>M$, so $M$ has a unique cover and its column distinguishes $P,Q$. Thus at least two forced columns occur in an eligible system. It suffices to score these columns. Additional columns can only improve the best score.

Enumerate all intersection-closed systems on five labels with top. In increasing order of cardinality branch on omitting or including each proper subset. Inclusion is legal precisely if all its intersections with previously included rows are present. Every system occurs once. For each eligible system score the principal ideals of its meet-irreducibles directly. There were 1,385,552 systems, 1,373,701 containing the empty closed set, and 1,361,850 eligible systems. There were 3,901 equalities on the mandatory columns and zero failures. This exhausts an arbitrary-dimension class distinct from the study 1 bound on ground size. [Complete enumerator](finite.py) · [Counts](finite.json)


## 5. Wang's construction, exactly and with twists
Wang's admissible weight is a mixture of uniform laws on nested families. In contrast, the pivot law here has exactly two row weights fixed by absence of a single point. We checked the uniform support of Wang's actual last extension analytically, as well as small extensions with modified blocks and tags computationally. [Wang, §§2–6](https://arxiv.org/html/2609.25101v1)

**Theorem.** On the uniform support of Wang's rare-coordinate extension with its published parameters, two auxiliary points from distinct blocks are both most frequent and satisfy (3) strictly. This also holds with the empty row adjoined.

Use Wang's notation. An old family of $M$ nonempty rows on $m$ points is cloned into $r\ge2$ blocks $Y_j$ of size $mt$. Each nonempty cloned row meets every $Y_j$. Auxiliary blocks $X_j$ have size $s=(m+1)t$. A generator of principal class $j$ contains all of $X_j$, an arbitrary subset of the other auxiliary points, and an arbitrary subset of $Y_j$. Its class has size $L=2^{(r-1)s+mt}$. The extension consists of the old clones and unions using these principal generators. Write $K=M+e$ for the number of rows with no auxiliary points.

Pick $x\in X_1$, $y\in X_2$. Permuting blocks simultaneously preserves the extension and all old clones, so $d_x=d_y$. Among the rows using a principal generator, either selected auxiliary bit can be added at will. If the bit is missing, it is free in any principal generator used in a representation. Thus each such row avoiding both gives four distinct rows by toggling the pair. The four-row groups are disjoint because clearing the pair recovers the input.

For $j=1,2$, consider principal-class-$j$ rows with nonempty inherited trace in $Y_j$. There are $D=L(1-2^{-mt})$ in each specified class. Any row with that inherited trace must use class $j$ and cannot use an old clone, so it contains all of $X_j$. In particular none of these $2D$ rows belongs to a four-row group: its group's avoiding input would have the very same inherited trace. The old rows are also separate. Consequently
\[
 N\ \ge\ 4(u-K)+K+2D,\qquad S_{xy}=N-4u\ \ge\ 2D-3K.
\]
With $t=m+r+3$, $D=2^{(r-1)s}(2^{mt}-1)>3\cdot 2^m$, whereas $K\le2^m$. For maximality, adding $x$ pairs all principal-using rows missing $x$ with rows containing $x$, and the $D$ distinguished class-1 rows are outside this image. Hence $2d_x-N\ge D-K>0$. All auxiliary points are symmetric, and Wang's inherited-point bound is at most $1/r\le1/2$. Adjoining bottom only lowers inherited frequencies. This proves the assertion at any stage used as the outermost family, including parameters far beyond the search range. [Wang, construction (4.1), (5.1) and Lemma 5.6](https://arxiv.org/html/2609.25101v1)

**Finite adaptations.** We instantiated one old point, $r=2,3,4$, clone length $t=1,2,3$, and all sorted auxiliary block sizes from 1 to 7 fitting the dimension bound. Each principal cube was generated by its base plus its individual free-bit extensions. In addition to the raw family we attached one pivot tag to the old generator only, to all new classes, to just the first class, or to all except the first class. All unions were then taken literally. This includes reduced versions with $s=2t$ and asymmetric choices destroying block symmetry. Among 1,942 proposals, 1,232 met every regime restriction. Their minimum global probability margin was $11/406$ on 14 points with block sizes $(1,7)$. Across **all 2,845 individual maximum pivots** there was no pivot failure. The designated tag was maximal 359 times and its smallest best-partner score divided by $N$ was $4/34$. These are finite tests of the twists. [Constructions and global scores](wang.json) · [Per-pivot checks](wang_pivots.json)


## 6. What follows about Frankl
**Frankl implies plain P2.** Choose a most frequent $x$ using Frankl so that $p_x\ge1/2$. The union-closed subfamily avoiding $x$ has a nonempty member by hypothesis. Apply Frankl again to get $y$ present in at least half that subfamily. This gives $q_{xy}\le(1-p_x)/2\le1/4$. This successive-avoidance argument applies on any class where Frankl is known for the family and its avoidance subfamilies. In particular, Tian's height-four theorem for nonempty rows gives plain P2 up to that height. [Knill, §2](https://arxiv.org/pdf/math/9409215) · [Tian's height theorem](https://arxiv.org/abs/2608.25147)

There is also an unconditional plain-P2 class without a height or transversal-size bound. Apply the Chase–Lovett frequency bound $\alpha=(3-\sqrt5)/2$ to the nontrivial avoidance family of a maximum $x$. Then $q_{xy}\le(1-p_x)(1-\alpha)$ for some $y$, which is at most $1/4$ whenever $p_{\max}\ge1-1/[4(1-\alpha)]=(7-\sqrt5)/8$. For the weighted bound, the elementary sufficient condition $p_x+p_y\ge3/2$ works for any pair, since $q_{xy}\le1-\max(p_x,p_y)$. [Chase–Lovett](https://arxiv.org/abs/2211.11689)

**The same argument stops short for Weighted P2.** With $L_x=|\{A:x\notin A\}|$, the ordered score splits as
\[
 S_{xy}=(2d_y-N)+2(2v-L_x).
\]
Halving the avoidance family makes the second term nonnegative. The first can be negative. In the 27-row example every Frankl witness of that avoidance family gives $S=-1$. If the same $y$ is also abundant in the whole family, the argument does prove Weighted P2 for this pivot. The example disproves the direct selection rule, not a logical implication between universal conjectures.

**A specified maximum pivot can encode Frankl exactly.** Take any nontrivial union-closed $\mathcal H$ on its union $U$, with bottom adjoined, and form
\[
 \mathcal L(\mathcal H)=\{\varnothing,U\}\ \cup\
 \{\{x\}\cup H:H\in\mathcal H\}
\]
using a fresh point $x$. This is union-closed. Its rows $\{x\}$ and $U$ force $\tau=2$, and $\{x,y\}$ is a transversal for every $y\in U$. With $h=|\mathcal H|$, $d_x=h$, while $d_y=d_{\mathcal H}(y)+1\le h$. Its only nonempty row avoiding this maximum pivot is $U$. For every other point $u=v=1$, so
\[
 S^{\mathcal L}_{xy}=2d_{\mathcal H}(y)-h.
\]
Thus the assertion that this designated maximum has a partner on **every such lift** is equivalent to Frankl. Restricting to $|U|\ge3$ loses only elementary small supports. If $\mathcal H$ were a counterexample to Frankl, $x$ would be the unique maximum. An old pair $i,j$ still has $S^{\mathcal L}_{ij}=S^{\mathcal H}_{ij}-2$, since the two extra rows have traces $00,11$. Such a pair is the precise escape from the reduction for the unrestricted conjecture. In particular, universal Weighted P2 would force a pair of score at least 2 in any bottom-present Frankl counterexample.

**Logical status.** Weighted P2 implies plain P2 immediately. Frankl implies plain P2 by halving. We obtained neither Frankl $\Rightarrow$ unrestricted Weighted P2 nor the reverse, and found no primary source establishing either implication. Strict strength and incomparability are both unestablished. The restricted equivalence just proved is a reason to allow witnesses away from a prescribed maximum.

**Marginal consequences.** Let $\delta=|p_x-p_y|$ and $r=\Pr(x,y\in A)$ for a witnessing pair. Inclusion-exclusion and (2) give
\[
 p_x+p_y=1+r-q_{xy}\ \ge\ \tfrac34+r+\tfrac12\delta,\qquad
 p_{\max}\ \ge\ \tfrac38+\tfrac12r+\tfrac34\delta.
\]
Here $r\ge1/N$ because the ground-set union is a row. Also $\min(p_x,p_y)\ge1/4+(q_{xy}+r)/2$, by rearranging (2). The marginal inequalities hold unconditionally on the proved classes and conditionally on a witness elsewhere. As statements about two binary coordinates the limiting $3/8$ alone cannot give $1/2$: masses $(1/4,3/8,3/8,0)$ give equality in the pair inequality. That distribution is only an arithmetic example. Existing unconditional one-point estimates for union-closed families already exceed $3/8$. [Chase–Lovett](https://arxiv.org/abs/2211.11689)


## 7. Targeted search record
For every evaluation we required exact support $n$, $\tau\ge2$, and no nonempty member of size one or two avoiding **any** point tied for highest degree. The score uses all unordered pairs. The primary search uses packed incidence columns and integer population counts. An independent verifier rebuilt the 242 distinct stored extremal generator lists by reachability or by reconstructing each mask from all generators it contains. It then counted traces from the actual row masks and checked the score, best maximum-pivot score, and plain P2 score. The separate Wang pivot audit revisits the same families and is excluded from the evaluation total. [Search](hunt.py) · [Focused search](focused.py) · [Independent verifier](verify.py) · [Audit](audit.json)

| Search | Eligible evaluations | Zero scores | Negative scores |
|---|---:|---:|---:|
| Designs, cyclic orbits, uniform blocks and asymmetric layers | 7,731 | 8 | 0 |
| Generator annealing, $n=7,\ldots,16$ | 54,698 | 7,512 | 0 |
| Wang extensions and tagged variants | 1,232 | 0 | 0 |
| Triple-obstruction and distinct-column starts, $n=7,\ldots,20$ | 91,005 | 1,832 | 0 |
| **Total** | **154,666** | **9,352** | **0** |

Eligible counts include repeated proposals. The first annealer rebuilds the closure after each generator addition, deletion, replacement or bit mutation. It uses 30 restarts of 220 moves per dimension, with uniform, pivot-biased and sharp-example starts. It minimizes $\max S_{ij}/N$ to avoid rewarding cardinality reduction alone. Its sign target is identical to the unnormalized objective. The focused run alternates this objective with the best score involving a maximum pivot and uses 350 moves per accepted start. In the distinct-column modes every accepted candidate has pairwise different incidence columns, giving 39,373 eligible evaluations. Some starts failed the hard restrictions and were skipped. The focused log counts only evaluated eligible proposals. No claim of global deduplication is made. [Main annealing](anneal.json) · [Focused objectives](focused.json)

| $n$ | Eligible | Minimum $S/(4N)$ | $n$ | Eligible | Minimum $S/(4N)$ |
|---:|---:|---:|---:|---:|---:|
| 7 | 11,457 | 0 | 14 | 12,563 | 0 |
| 8 | 12,060 | 0 | 15 | 14,067 | 0 |
| 9 | 12,265 | 0 | 16 | 12,936 | 0 |
| 10 | 12,054 | 0 | 17 | 8,162 | $1459/32364$ |
| 11 | 12,331 | 0 | 18 | 7,851 | 0 |
| 12 | 12,360 | 0 | 19 | 7,623 | $729/22700$ |
| 13 | 12,599 | 0 | 20 | 6,338 | 0 |

The positive entries at 17 and 19 are minima of the recorded search. Section 1 gives equality constructions at both dimensions. The search included all 1,596 translation orbits of individual triples or quadruples over the specified cyclic groups, counted by base orbit (each family uses the whole orbit), plus orbit deletions, sampled $k$-uniform generators, high-frequency pivot layers allowing small rows through the pivot, and Kneser and Johnson neighbourhood blocks on sets of $k$-subsets. The Steiner instances use every admissible order in the interval and check that each ground pair occurs in exactly one generator block. The Fano and order-three projective planes were also generated directly from finite-field incidence. The named plane of order four would require 21 points. [Generators and scores](algebra.json)

| Full Steiner closure | Rows including bottom | Best integer score |
|---|---:|---:|
| STS(7), Fano | 37 | 21 |
| STS(9) | 197 | 105 |
| STS(13) | 4,032 | 1,552 |
| STS(15) | 18,680 | 5,964 |
| STS(19) | 348,386 | 78,462 |
| Projective plane of order 3 (four-point lines) | 704 | 496 |

**MILP.** The full model has a binary variable for every row, fixes bottom and top, imposes union closure and decreasing degrees, and encodes the precise open regime. For each small nonempty $A$ missing $i$, it imposes $d_0-d_i\ge \mathbf1_{A\in\mathcal F}$, so ties are included in the exclusion. Every pair is required to have integer score at most $-1$ in the global feasibility run. Both all-pair runs ($n=7,8$) and the prescribed-leader run ($n=7$) timed out after 30 seconds without an incumbent. A separate model fixes the absent slice to $\{\varnothing,B\}$ and requires the upper slice to contain $\varnothing,B$ and its top. It asks whether all partners of the designated pivot fail. On six upper coordinates the solver reported infeasibility for $|B|=3,4$. Three larger models timed out. These numerical solver statuses are not used as proofs. [Full model](milp.py) · [Statuses](milp.json) · [Pinned slices](slice_milp.py) · [Slice statuses](slice_milp.json)


## 8. What is still missing
A counterexample must survive **all pairs**, can have neither nonempty height at most three nor five or fewer nonempty generators, and must defeat the ordered local certificates of §§2–3. The seven-point obstruction shows that replacing a two-point avoiding row by a triple while insisting on a partner inside it cannot close the gap. The lift in §6 shows that insisting on the designated maximum in general already encompasses Frankl. For a maximum $x$, partition the rows into its absent slice $L$ and its present slice $H$ with $x$ erased. For each $y\ne x$ put $b_y(G)=2d_G(y)-|G|$. The remaining structural problem can be posed without pivot weights. Under $L\vee H\subseteq H$, if $b_y(H)+3b_y(L)<0$ for every $y$, find two distinct old points $i,j$ for which the sum of their **signed** scores on $L,H$ is nonnegative, orienting both slices by the combined degrees. These are exactly the remaining candidate scores by additivity. The local obstruction in §2 explains why restricting the choice to one avoiding member loses information. In the canonical lift the exact two alternatives are an abundant element of $\mathcal H$ or an old pair of score at least 2. The high-dimensional searches do not prove that alternative for general families.

## Reproduction

Run in this directory with Python 3. NumPy and SciPy are used by the numerical programs.

```sh
python3 verify.py
```
