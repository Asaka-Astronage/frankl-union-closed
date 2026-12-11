# Projection, covariance and cube-boundary tests

Two inequalities passed enumeration through six points. A covariance strengthening and the proposed cubic bound have explicit counterexamples. The follow-on weighted-pair, boundary and conditional-frequency notes give the reviewed scopes. No formal grade, external ChatGPT web review or Lean formalization is recorded for these initial tests.

## Six inequalities and their tests

Probabilities use the uniform law on the actual members, counting the empty set exactly when present. The ground set is the union of the members. A margin is positive on the conjectured side. A list of generators specifies all their nonempty unions, with the empty set separately indicated. In integer masks, bit zero is the first point.

| Seed | Verdict | Exact witness or obstruction |
|---|---|---|
| 1. Projection multiplicity and hidden coordinates | **Proved; limited separation.** The minimum generator margin was 0. | Both archived atom laws, independently replicated across visible sites with no hidden coordinates, give singleton generator margin $-0.229776425038$. A genuine uniform lift must pay the incidence cost in (1). |
| 2. Weighted P2 | **Survived, minimum 0.** Requiring a nonpositively correlated pair as well is **false**. | The coefficient $1/2$ is optimal on a three-point, six-member family. The covariance variant already fails by $-1/25$ on $\{\varnothing,1,2,12,123\}$, where strings denote subsets. Plain P2 and the triple baseline both survived. |
| 3. Three-point avoidance closures for Claim S | **Dead.** | With $P,Q$ disjoint triples, $\{P,Q,P\cup Q\}$ gives $-7/10$. The same construction on 14 points gives $-389/78$. |
| 4. Integer strengthening of S1 | **Survived, minimum 0.** There are equality families at **every** $N$. | Two candidate dimension inductions fail on $\{\varnothing,12,13,23,123\}$, by 1 and 2 units of total cost. The integer bound does hold for every family closed under unions and intersections. |
| 5. Rank difference of union translations | **Dead.** | The five-member family in row 2 gives $-1/10$. A threshold family on 14 points gives $-443/942$, and the same construction approaches $-1/2$. |
| 6. Uniform coordinate deletion | **Dead.** | On the seven masks $\{6,7,9,11,13,14,15\}$, every deletion raises the maximum frequency from $5/7$ to $4/5$, giving $-3/35$. |

### 1. A projection inequality that charges the hidden coordinates

Fix a visible set $V$. Write $m_T=\#\{A:A\cap V=T\}$ and $M_0=\bigcup_{A\cap V=\varnothing}A$, taking the empty union as empty. For each realized $T$, let $b_T$ be the smallest nonnegative integer satisfying $m_\varnothing\le 2^{b_T}m_T$. For **every** member $A$ of trace $T$,
$$
 |A\cap M_0|\ge b_T,\qquad
 \sum_{h\in M_0}p_h\ \ge\ \sum_T (m_T/N)b_T. \tag{1}
$$
In particular the left side is at most $|M_0|p_{\max}$. The rowwise statement also applies to every nonempty irreducible generator.

**Proof.** For fixed $A$, send each empty-trace row $S$ to $S\cup A$. The image belongs to the $T$-fibre. Given the image and $S\cap A$, one recovers $S$ by restoring these bits to the part outside $A$. All the ambiguous bits lie in $A\cap M_0$. Consequently $m_\varnothing\le m_T2^{|A\cap M_0|}$. Averaging gives (1).

An observable generator test is $G=\min_{J}\{\Pr(J\subseteq A)-\Pr(A\cap J=\varnothing)\}\ge0$. Here $J$ ranges over the indispensable nonempty generators, equivalently the join-irreducibles after adjoining bottom. For fixed $J$, union with $J$ is injective on the rows disjoint from $J$. In particular $p_{\max}\ge\max_J\Pr(A\cap J=\varnothing)$. The diagnostic $G$ and (1) were tested separately. The latter passed all 80,371 choices of nonempty family and visible mask through four ambient points, including 14,771 with a positive right side. A further 11,052 sampled projections contained 2,487 positive charges. [Projection tests](probes.json)

**Exact model comparison.** The archived conditional certificate gives $p=0.385111787481,\ s=1-p,\ r=0.80298146622414,\ a=10^{-14}$. Its middle absence-rate law puts masses $1-s/r,s/r$ at $0,r$. Its low law puts masses $p-a/2,a,s-a/2$ at $0,1/2,1$. Each has mean $s$. Draw the latent rate independently at every visible site and then draw the bit with that absence probability. Either construction gives a full-support visible product of presence rate $p$. If these are **all** physical coordinates, every singleton is a generator and $G=p-s<0$. In the one-site test (1) the mass-ratio version of (1) gives a hidden-incidence margin of $-p$. On $k$ independent visible sites the charge for a trace $T$ is $\lceil |T|\log_2(s/p)\rceil$. Thus a uniform lift in which every hidden frequency is at most $p$ needs $|M_0|\ge k\log_2(s/p)>0.6750k$, even before integer rounding. [Exact rational evaluation](refine.json) · [Archive model](../yang-zhang/cap-equal-s005.json.gz)

**Limit of the separation.** The certificate takes a product over *two sampled histories of one site*. It leaves dependence across distinct physical sites unspecified. Its atoms encode posterior probabilities. Indeed each finite rational atom law here can be encoded on a chain of visible tags, with forced-absent tags first, optional tags next, and forced-present tags last. The joint support of tag and bit is union-closed. The archive gives an explicit uniform extension of any positive rational law on such a support by private blocks. Taking products realizes both designated laws simultaneously if auxiliary frequencies are unrestricted. A sufficient missing lemma for this approach would force some visibility choice to have $\sum_T(m_T/N)b_T>p_0|M_0|$ in every common physical realization of the near-ceiling profiles with all frequencies $\le p_0$. The multiplicity inequality alone supplies no upper bound on $|M_0|$. No complete archive certificate was excluded. The disjoint-row injection extends the elementary small-member counting argument; the quantitative hidden-coordinate charge is an elementary consequence, with no priority claim. Archive extension, Lemma 1 · Upper model and its quantifiers · [Knill, §2](https://arxiv.org/pdf/math/9409215)

### 2. A sharp frequency-weighted P2

Write $q_T=\Pr(A\cap T=\varnothing)$. For $\tau\ge2$, the seed asks for a pair satisfying
$$
 q_{xy}+\tfrac12|p_x-p_y|\le\tfrac14. \tag{2}
$$
The baseline deletes the penalty. A separate covariance strengthening asks that **one pair** satisfy both $q_{xy}\le1/4$ and $q_{xy}\le(1-p_x)(1-p_y)$. Its margin is the best over pairs of the smaller slack. On $\{\varnothing,\{1\},\{2\},\{1,2\},\{1,2,3\}\}$, pair $1,2$ has $q_{12}=1/5$ against a product $4/25$. Both other pairs miss the quarter threshold. The covariance condition also fails on the Fano line-union family. For triples we tested $\min_{|T|=3}q_T\le1/8$ under $\tau\ge3$, so every two-point avoidance fibre still contains a nonempty row.

**The coefficient is sharp.** Take $\{\varnothing,\{b\},\{x\},\{x,b\},\{x,c\},\{x,b,c\}\}$. Only $x,b$ has avoidance below $1/4$. Its avoidance is $1/6$ and its frequency gap is $1/6$. Any increase above $1/2$ fails. An iid completion of either archive law gives weighted margin $1/4-s^2=-0.12808751389481\ldots$. As in §1, the actual certificate leaves cross-site coupling open.

**A partial direct proof and the missing lemma.** Order a candidate pair so $d_x\ge d_y$, where $d_i=Np_i$. Write $u,v,w,z$ for counts of the $00,01,10,11$ traces on $x,y$. Four times $N$ times its weighted margin is
$$
 (z-w)+3(v-u). \tag{3}
$$
Thus (2) asks for a point $y$ of at least half the mass when rows avoiding $x$ have weight 3 and all other rows weight 1, with $d_y\le d_x$. Suppose a most frequent $x$ is avoided by a member $B$ of size one or two. In each $x$-slice, union with $B$ sends the rows disjoint from $B$ injectively into those containing $B$. The injection preserves the weight. If $|B|=2$, the total weighted incidence of its two points minus the total weight equals the weight of the full trace minus that of the empty trace, hence is nonnegative. The singleton case is immediate. Some $y\in B$ therefore satisfies (3). This proves weighted P2 directly for that class. The missing lemma is to find an ordered pair with $z+3v\ge w+3u$ when every nonempty member avoiding any most frequent point has size at least three. Allowing $x$ below maximum still suffices. The special proof was checked on 9,328 small pivot/member choices. [Proof checks](refine.json)

For ordinary P2, $\tau=2$ gives a direct proof: a minimum transversal pair is avoided only by the optional empty set. Its two private witnesses and their union are three distinct nonempty rows, so the avoidance is at most $1/4$. For general $\tau$, Knill's successive avoidance argument proves the pair and triple baselines **assuming Frankl**. It gives them unconditionally in the published support-$\le12$ range. The computation at those dimensions mainly tests our weighted and covariance extensions. The repository already enumerated plain P2 at six points. No general direct proof or counterexample to plain P2 emerged here. Tian studies the double-avoidance fibre under height and criticality hypotheses. Poonen's extension criterion and Knill's halving argument do not state the ordered $3:1$ conclusion. I found no primary source asserting (2) for all families. [Knill, §2](https://arxiv.org/pdf/math/9409215#page=10) · [Vučković–Živković](https://ipsitransactions.org/journals/papers/tir/2017jan/p9.pdf) · [Tian, §3](https://arxiv.org/html/2608.25147v1#S3) · [Poonen](https://www.sciencedirect.com/science/article/pii/0097316592900686) · [Repository P2 enumeration](../../two-point-avoidance/REPORT.md)

Wang constructs counterexamples for general admissible row weights. Formula (3) fixes the weights from a single pivot and retains the original unweighted frequency order. Transferring Wang's construction would require these extra properties. Gilmer and Chase–Lovett bound a one-point marginal using unions of random samples. Those marginal conclusions alone leave the four counts in (3) underdetermined. [Wang](https://arxiv.org/abs/2609.25101) · [Gilmer](https://arxiv.org/abs/2211.09055) · [Chase–Lovett](https://arxiv.org/abs/2211.11689)

### 3. Triple closures and a proposed cubic Claim S bound

Use $\mathcal H=\mathcal F\setminus\{\varnothing\}$, $r=|\mathcal H|$, $p^+=\max_i d_i/r$, and $D=\max(0,n/2-\min_{A\in\mathcal H}|A|)$. For a uniform ground triple $T$, set $K_T=U\setminus\bigcup\{A\in\mathcal H:A\cap T=\varnothing\}$, with $K_T=U$ for an empty fibre. The testable robust conjecture was
$$
 \mathbb E_T |K_T|\le 3+2D+n(2p^+-1)_+. \tag{4}
$$
At fixed $D$ and $p^+\le1/2$, Markov would give at least half of all triples with $|K_T|\le 2(3+2D)$. Each such $K_T$ accounts for at most $\binom{\lfloor2(3+2D)\rfloor}{3}$ triples since $T\subseteq K_T$. There are at most $r+1$ different $K_T$ by union-closure. This would give $\Omega_D(n^3)$, strictly beyond the repository's actual $n^{2.750002}$ bound for sufficiently large $n$. Precise Claim S hypotheses

**Failure.** In the two-triple family of the table, $D=0,\ p^+=2/3$. Two of the 20 triples lie in one block and have $|K_T|=3$. The other 18 have $|K_T|=6$. Thus (4) reads $57/10\le5$. With equally sized larger blocks the left side is asymptotic to $7n/8$ against $3+n/3$. The experiment falsifies the proposed control by frequency excess. None of the finite Claim S tests had $p^+\le1/2$. There is no balanced counterexample here and no exponent improvement.

### 4. An integer strengthening of sparse S1

Let $E$ be the number of internal cube edges, counted once at the lower endpoint. Put $C=\sum_{A\in\mathcal F}|A|+E$; thus $C/N=m+\bar u$, with $\bar u$ the average **internal** up-degree. For $N\ge1$ write $k=\lfloor\log_2 N\rfloor$. The new test was
$$
 C\ \ge\ B(N):=(k+2)N-2^{k+1},\qquad B(0)=0. \tag{5}
$$
This is the chord joining consecutive powers of two on $N\log_2N$. Convexity implies S1, strictly improving its real-valued right side between powers. It also improves integer rounding, for instance $B(24)=112>\lceil24\log_2 24\rceil=111$.

**Exact attainment for every $N$.** Write $N=2^k+r$. Take the whole bottom $k$-cube and, above a new coordinate $x$, an upset of size $r$ in the same cube. A final segment in binary order works. The result is union-closed. The bottom contributes $k2^k$ to size plus its horizontal edges. The upset contributes $kr$ in its old coordinates because every upwards extension is internal. The new coordinate contributes $r$ incidences and $r$ vertical edges. The sum is $B(N)$. This family shape already occurs in Balla–Bollobás–Eccles for the minimum **total set size** problem. Here every upper upset of the specified size attains the displayed joint cost. [Balla–Bollobás–Eccles, §4, Lemma 8](https://www.igorballa.com/nov-30-UC.pdf#page=7)

**Exact missing sparse bound.** Let $e^+$ count upward edges leaving the family. An outside vertex has at most one immediate predecessor in the family since two such predecessors have that vertex as union. Thus $e^+$ also counts outside upper-shadow vertices, and $C=nN-e^+$. Inequality (5) is equivalent to
$$
 e^+\le jN+2^{n-j-1},\qquad j=n-\lfloor\log_2 N\rfloor-2. \tag{6}
$$
For $j=-1$ this is the number of outside vertices; $j=0$ is Karpas's Theorem 1.3. Here the outside-vertex bound covers density at least one half, and Theorem 1.3 covers the next interval down to one quarter. The first missing interval in this form is $2^{n-3}\le N<2^{n-2}$, where the target is $e^+\le N+2^{n-2}$. At the dyadic endpoints (5) agrees with S1. The repo's review gives a tensor-power equivalence of universal S1 and Karpas's Conjecture 6.1 using Theorem 1.3. The named sparse lemma L4 used to infer Frankl is false even for $\{\varnothing,U\}$, $n\ge3$. No inference to Frankl is made from (5). The archived one-site laws give neither $N$ nor internal cube edges, so (5) is a sparse-family attack with no direct certificate-level product test. [Karpas, Theorem 1.3 and Conjecture 6.1](https://arxiv.org/pdf/1708.01434) · Repo equivalence and L4 audit

**Two induction attempts.** Split at $i$; write $L,H$ for the projected absent and present slices, $a=|L|,\ b=|H|,\ I=|L\cap H|$. The exact recurrence is $C(F)=C(L)+C(H)+b+I$. For plain S1 a sufficient local test is $b+I\ge N\log_2N-a\log_2a-b\log_2b$ (zero terms omitted). On $\{\varnothing,\{1,2\}\}$, every coordinate gives $1<2$, margin $-1/2$ per row, while S1 itself is tight. This is arithmetic of slicing one uniform family.

For (5) one can also recurse on $L\cup H,L\cap H$, both union-closed. Relative to the original two slices, the total internal horizontal edge count increases by the number $X$ of edges joining $L\setminus H$ and $H\setminus L$. Such an edge goes upward into $H\setminus L$, since the reverse inclusion contradicts mixed union-closure. Each such upper row has at most one predecessor in $L$. Hence $X\le b-I$, and the available increment for this recursion is exactly $b+I-X$. In particular **a direction with no internal edge can be deleted without increasing $C$ or changing $N$**. If every local certificate were sufficient, this would give a proof by dimension. The triangle family $\{\varnothing,12,13,23,123\}$ has $C=B(5)=12$. At every coordinate the ordinary increment falls 1 short of $B(5)-B(a)-B(b)$; the projection increment falls 2 short of its corresponding requirement. A proof for all families must retain some slack in the children or use another reduction. [Exact split failures](split.json)

**A class with a clean induction.** Formula (5) holds on every Boolean sublattice, here meaning a set family closed under both intersection and union, even if its ground coordinates have twins. Delete fixed coordinates first; deleting a fixed-present bit lowers $C$ by $N$. If two coordinates are twins, either has no internal edge and the deletion above applies. Once the bottom is empty and there are no twins, an inclusion-minimal nonempty member is a singleton. Indeed, for any point in that member, intersect all rows containing the point. Minimality forces the intersection to be the entire member, so all its points would otherwise be twins. For a singleton $\{i\}$ one has $L\subseteq H$, and $b+I=N$. Both slices inherit the two closure properties. The inequality $B(a+b)\le B(a)+B(b)+a+b$ follows by joining two optimal binary prefix trees under one root. The minimum total leaf depth for $s$ equiprobable leaves is $B(s)$: shortening a deepest sibling pair and splitting a shallowest leaf improves any optimal tree with depths differing by at least two, and counting leaves at the two adjacent depths gives the formula. This closes the induction, with a one-row family immediate. The proof uses only counting. A search of primary sources turned up Karpas's threshold conjecture and the distinct Balla–Bollobás–Eccles objective; priority for (5) or this subclass proof is unestablished.

### 5. A semilattice rank test with the eigenvalues in the correct direction

Let $L_J e_A=e_{A\cup J}$ on $\mathbb R[\mathcal F]$. The characters $\chi_T(e_A)=1_{A\subseteq T}$ diagonalize these operators: the character transform is a triangular zeta matrix with diagonal ones. Thus $L_J$ has eigenvalues zero and one with rank $|\mathcal F_{\supseteq J}|$. The eigenvalues of $\sum_{A\in F} L_A$ are **downset sizes** $|\{A:A\subseteq T\}|$. Upset sizes enter here as multiplicities for an individual translation.

The candidate, under $\tau\ge2$, was $\max_{J\ne K}\mathrm{rank}(L_J-L_K)/N\ge1/2$ over irreducible generators. Its numerator counts character positions containing exactly one of $J,K$. On a biased iid full cube with the singleton generators, the weighted character analogue has disagreement $2p(1-p)<1/2$. The actual rank uses uniform counting. On $\{\varnothing,1,2,12,123\}$ the three relevant upsets have pairwise symmetric differences of size 2, giving $2/5-1/2=-1/10$. More strongly, take the empty set and all sets of size at least $n-3$, $n\ge6$. Every irreducible is missing three elements, its upset has size eight, and two such upsets intersect in at least the top. Disjoint missing triples attain a symmetric difference of 14. The normalized maximum tends to zero. No positive dimension-free constant survives.

### 6. Coordinate deletion with re-uniformization

For $n\ge2$, project away $i$, discard duplicate traces, and give the resulting family its own uniform law. The conjecture was that some deletion has $p_{\max}(\pi_iF)\le p_{\max}(F)$. Iteration down to one active coordinate would imply Frankl. On the four-point family in the verdict table all four columns have count five. Every projection has five distinct rows and maximum count four. The five-point upward-injection fixture independently kills deletion by $-1/88$. This failure concerns the choice of a projection preserving the frequency bound. Projection always preserves union-closure.



Run `python3 probes.py` in this directory with NumPy and SciPy and compare the output with [the saved checks](probes.json). The [six-point counts](../conditional-frequency/exact6.json) are shared with the follow-on enumeration.
