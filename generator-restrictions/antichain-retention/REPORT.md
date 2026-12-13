# Phase 18. The last equal-trace triple

**Verdict — ALL_ANTICHAIN_CLOSED.** This is a mathematical proof by extension of the local allocation lemmas in the supplied research notes. Sections 2–7 give the new argument, including its exact finite comparisons. Sections 8–10 state the imported results, check their use and give further tests. The result has the same human-proof trust boundary as the lemmas it uses.

## 1. The theorem and a slightly stronger form

Let $\mathcal F$ be a finite union-closed family containing a nonempty set, in which every element occurs in strictly fewer than half the rows. Put $\mathcal F^+=\mathcal F\cup\{\varnothing\}$. For a set $S$ retain **all** rows in $\mathcal A=\{R\in\mathcal F^+:R\subseteq S\}$, where $2a\ge|\mathcal F^+|$ and $a=|\mathcal A|$. Let $g$ count the nonempty union-irreducibles of $\mathcal A$. They generate $\mathcal A$ by induction on row size.

**Theorem.** If these $g$ generators are an antichain, then
$$
                              a<2^{g-1}.
$$

In fact some connected component of their intersection graph must have fewer than $2^{m-1}$ distinct unions, including the empty union, for its own $m$ generators. The proof only assumes density at least one half **in each component** to derive a contradiction. A component that can be excluded by the disjoint-generator criterion in §10 needs neither density nor the antichain condition. In particular this allows every non-antichain component of size at most three. Section 10 further handles size four under the component density hypothesis.

The strict frequency assumption remains true after adjoining the empty row. The case $g=0$ would give $a=1$ and $|\mathcal F^+|\le2$, impossible for such a family with a nonempty row.

### Reduction to one component

Components have disjoint grounds and their numbers of unions multiply. Each component has at most $2^m$ unions. Thus $a\ge 2^{g-1}$ implies the componentwise assumption. The following reduction is Note 10 §1 with the strictness adjustment of Note 33 §2.

There is a component with $m$ generators $S_j$, union family $\mathcal H$, $l=|\mathcal H|=2^m\theta$, and a random nonempty family $W$ on its ground, closed under adding each $S_j$. A conditionally uniform $Z\in W$ satisfies, in bits,
$$
 H(Z\mid W)=\mathbb E\log |W|<\log l,\qquad
 \Pr(i\in Z)< q_i:=\Pr_{R\sim\mathrm{Unif}(\mathcal H)}(i\notin R).       \tag{1}
$$
Indeed, for $M=|\mathcal F^+|>a$, choose a uniform discarded row and condition on all points outside a given component. Each fiber remains discarded after generator additions, since some point outside $S$ stays present. The sum over components of their entropies conditional on everything else is at most $\log(M-a)\le\log a$ by the chain rule. Choose a component whose term is at most $\log l$. Mix this random fiber with $\mathcal H$, giving the fiber probability $2(1-a/M)$. The inclusion rate becomes twice the full-family inclusion rate minus the retained inclusion rate, hence is strictly below $q_i$. For $M=a$ take just $\mathcal H$ in any component. Finally mix in the singleton family consisting of the whole component ground with sufficiently small positive probability. All point inequalities remain strict and $l>1$ gives the strict entropy inequality. All entropy allocations below are computed after this adjustment.

## 2. The precise interface

Let the mask $M_i=\{j:i\in S_j\}$ have size $d_i$. The trace $\tau_j$ consists of points of $S_j$ with $d_i\ge3$. The high generators have nonempty trace. The rest are low. A class consists of all generators of one given nonempty trace.

The bit $X_j=1$ denotes nonuse. Under $\pi$ the $m$ bits are independent and fair. For each union take the canonical unused set consisting of the indices of **all generators not contained in the union**. It is the union of the masks of the absent points. Conversely a subset of indices is canonical precisely when it is a union of masks, including the empty union. Indeed a mask contained in the unused set precisely describes an absent point, and canonicalization preserves all these tests. Thus the canonical event $E$ has probability $\theta$, and $\nu=\pi(\cdot\mid E)$ is uniform on the representatives. Assume $\theta\ge 1/2$. Then
$$
 \mu=2\pi-\nu,\quad 0\le\mu\le 2\pi,\qquad
 q_i=2^{1-d_i}-\mu(X_j=1\ \forall j\in M_i).                        \tag{2}
$$
The domination survives every projection. It also survives adjoining independent fair dummy bits to both measures.

Use the common point order of Note 36 (private points, low-low shared points, the rest) and the separate bit order of Notes 28 §3 and 22 §7. Write
$$
 y_i=H(Z_i\mid W,Z_{\rm earlier}),\quad
 z_j=1-H_\mu(X_j\mid X_{\rm earlier}),\quad
 h(D)=H(Z\cap D\mid W,Z\setminus D),\quad h_j=h(S_j).
$$
Thus $\sum y_i=H(Z\mid W)$, $\sum_{i\in D}y_i\ge h(D)$ and
$$
 \sum_{j\in J}z_j\ \ge\ |J|-H_\mu(X_J)=D_2(\mu_J\Vert\pi_J)             \tag{3}
$$
for every subset $J$, by retaining only earlier bits within $J$ in the conditioning. Here $D_2$ is ordinary KL divergence in bits. If $D$ is a nonempty union of generators and $K_D$ is the fiber size in $h(D)$, exactly one row of that fiber contains $D$. Consequently $h(D)=\mathbb E\log K_D$ and $\Pr(D\subseteq Z)=\mathbb E(1/K_D)$. In particular $h_j>d_i-1$ for $i\in S_j$ by Jensen and (1)–(2).

### What the earlier allocations supply

Use the decomposition of Note 28 §2. Remove each low center with at least two original leaves and all those leaves. In the remaining low graph remove isolates $I$, then repeatedly remove an independent set maximizing the neighborhood ratio and its neighbors while that ratio is above one. Write $A_2$ for the independent sides of ratio at least two, $R$ for all lower-ratio blocks and the final remainder. $P$ denotes the high generators meeting $I\cup A_2$, as in Note 37. All degrees and original leaves are measured in the initial graph. Define
$$
 \alpha_j=(1-z_j)/h_j,\qquad
 t_j=\max\left(\{.71\}\cup\{\alpha_i:i\in I\cup A_2
                 \text{ a nonleaf meeting } S_j\}\right)
$$
for high $j$ (with $\alpha_i$ defined also on the indicated low vertices).
The permitted high-side share of a point of degree two is $1/2$, except that a high $j\in P$ meeting a low generator there gets
$\beta_j=\max(1-t_j,\alpha_j)$. For high $j$, $0\le\alpha_j<1/2$ and $1/4\le\beta_j<1/2$. Private points get full share. Write $L_j$ for the resulting low-degree amount on high $j$, and $X$ for the sum of $y_i$ on a class trace. The scalar $X$ is distinct from the bits $X_j$.

We invoke the following **allocation results**, not merely the existential conclusions of Notes 39 and 40.

* Notes 23–29 and 34–37 pay the low vertices respecting these shares. The target is $1-z_j$ outside $R$, and in aggregate $|R|-\delta+\sum_{j\notin R}z_j$ on $R$, where $\delta=-\log\theta$. When $R$ is empty the unused allowance is nonnegative.
* Notes 20, 22, 25, 30–33 and 37–38 pay the high classes, with the degree-three equal-trace triples left for separate treatment. Note 39 pays those triples with a missing external coordinate. The detailed interfaces and dependencies are in §8.
* A class of three equal nonempty traces all of whose points have degree three has **no other user of its trace**. For each such class $J=\{A,B,C\}$ it suffices to prove
$$
              X+\sum_{j\in J}L_j+Z_3\ge3,\qquad Z_3=\sum_{j\in J}z_j. \tag{4}
$$
No simultaneous choice of exceptional triples from an existence theorem is needed. They are separate classes and can be paid at the same time.

We prove (4) whenever all three external coordinates exist. This also gives another treatment of the 0P and 1P cases.

## 3. Two reductions that must be used together

Let $U=\bigcup_{j\in J}S_j$. Let $E_j$ consist of the points of degree two on $S_j$ whose other generator lies outside $J$, and $Y_j$ their pattern in $Z$, with the full pattern called $0$. All dimensions in the proof may be different. Any other pattern is a nonzero letter, including a partially filled pattern. Put $\mathcal D=(W,Z\setminus U)$. In each fiber let $n$ count rows and $u$ count distinct outputs after adding one or more of the three generators. These are exactly the fiber rows containing at least one of them.

Put $p=\mu(X_A=X_B=X_C=1)$. By a trace point, (1) and (2) give $\mathbb E(u/n)<1/4-p$. In particular $p<1/4$ and
$$
 \mathbb E\log(n/u)>2+5.76p.                                      \tag{5}
$$
This uses $-\log(1-4p)\ge4p/\ln 2$ and the certified $4/\ln 2>5.76$.

### The sum of the actual losses is limited

Let $b_j$ be the smallest permitted share on $E_j$. Then $b_j\ge\alpha_j$ and $w_j=1-b_j\le t_j$. If $\sum_j\alpha_j\le1$, then each $\alpha_j h_j=1-z_j$ is paid by taking at most $\alpha_j$ from every point of $S_j$, including the common trace. This proves (4). Otherwise
$$
                      \sum_j w_j<2.                              \tag{6}
$$
For 2P the non-$P$ share is $1/2$. For 3P, (6) excludes the use of three simultaneous worst-case losses of $.75$ in a failing class. This is where the maximum with $\alpha_j$ matters, even on the floor $t_j=.71$.

Now add all of $U^c$ to the conditioning in the chain rule for each point in $U$, keeping the point order. Write $\ell_j$ for the sum of the resulting terms on $E_j$. Private points, internal pairs and the trace are paid in full in the sum. Thus
$$
 X+\sum_j L_j\ge\mathbb E\log n-\sum_j w_j\ell_j,\qquad
 \sum_{j\in F}\ell_j\le H(Y_F\mid\mathcal D)\quad(F\subseteq J).     \tag{7}
$$
The subset bound follows by dropping all earlier points outside those coordinates. The appropriate entropy upper bound on a weighted deduction uses **decreasing weights first**, by writing it as a nonnegative sum of prefix sums. It need not hold in an arbitrary chain order. For example two identical fair labels have total entropy one. Reading the more expensive one first can assign it the whole bit, whereas the reversed weighted chain assigns the bit the cheaper price.

Let $w$ be the first of $.73,.74,.75$ at least $\max t_j$, and $v=2-2w$. By (6) we may increase the $w_j$ to have sum two, keeping each at most $w$. The resulting vector is a convex combination of permutations of $(w,w,v)$, since its deficits from $(w,w,w)$ are nonnegative with sum $w-v$. For a permutation with $v$ last, rename the coordinates $1,2,3$. By (7) it suffices to subtract
$$
       (w-v)H(Y_1,Y_2\mid\mathcal D)+vH(Y_1,Y_2,Y_3\mid\mathcal D). \tag{8}
$$
We will bound every permutation with the same constants.

### Keep the extra nonzero probability

For each $j$ choose any one external partner $f(j)$ and a point realizing that contact. Put
$$
   p_j=\mu(X_j=X_{f(j)}=1).
$$
By (1)–(2), the event of missing just that point gives
$$
                         \Pr(Y_j\ne0)>1/2+p_j.                    \tag{9}
$$
The choice need not attain $b_j$ or $t_j$. This separation is important when one coordinate mixes different types of neighbors.

## 4. A sharp weighted plane inequality

Use the following rational data. The last two columns concern the bit estimate in §5. All terminating decimals in this report denote exact rationals.

| $w$ | $v$ | $a_0$ | $b_0$ | $G$ | $c$ | cap $s_0$ | $L$ |
|---|---|---|---|---|---|---|---|
| .73 | .54 | 1.57 | 1.845 | .7135 | .475 | 1 | 0 |
| .74 | .52 | 1.55 | 1.884 | .7053 | .4678 | .339 | .45 |
| .75 | .50 | 1.519 | 1.976 | .6979 | .4523 | .304 | .45 |

Fix a fiber, write $T$ for the realized triples, and $T_0$ for the projection on the first two coordinates. Adding a generator sets just its own external coordinate to zero. Hence $T$ is closed under zeroing, and the distinct output labels are **exactly** its union of coordinate planes. An output label can represent multiple rows. For $y=(y_1,y_2,y_3)$ let $r(y)$ count its first two nonzero entries, and let $e(y)=[y_3\ne0]$. Define
$$
 S=\sum_{y'\in T_0} a_0^{r(y')},\qquad
 B=\sum_{y\in T}a_0^{r(y)} b_0^{e(y)},\qquad
 N=|\{y\in T:y_1y_2y_3=0\}|.
$$
The product notation here means that at least one letter is zero. We prove
$$
                        S^{w-v} B^v\le N\le u.                     \tag{10}
$$

**Sharpness with $w,a_0$ fixed.** In (10) the largest possible $b$ in place of $b_0$ is
$$
                    b_*=\left(\frac{14}{(1+2a_0)^{2w}}\right)^{1/v}-1 .
$$
Indeed a full box with alphabet sizes $3,3,2$ has $N=14$, $S=(1+2a_0)^2$, $B=S(1+b)$, giving this upper bound. We prove the matching lower bound next. The normalized product weights on that box also attain equality in both entropy comparisons used below. The rounded $b_0$ is used for the main proof.

### Reduction and finite part

For this subsection write $a'=a_0$ and use $b=b_*$. Write $M=|T_0|=1+r+q$ with $r$ one-nonzero and $q$ two-nonzero pairs. Then $q\le\lfloor r^2/4\rfloor$ and $S=1+a'r+(a')^2q$. For each nonzero third letter $z$ define $r_z,q_z$ similarly on its slice. Each slice is a subset of the zero slice. Set $x=\sum_{z\ne0}(1+r_z)$. Exactly
$$
                   N=M+x,\qquad B=S+b\sum_{z\ne0}(1+a'r_z+(a')^2 q_z).
$$
If $x>0$, each $r_z\le\min(r,x-1)$ and $q_z\le\min(q,\lfloor r_z^2/4\rfloor)$. Therefore $B\le S+bCx$ with
$$
 C=\max_{0\le j\le\min(r,x-1)}
       \frac{1+a'j+(a')^2\min(q,\lfloor j^2/4\rfloor)}{1+j}
$$
over integers, and $C=0$ for $x=0$.

For $M\le12$, check $0\le x\le32$. From 32 onward $C$ is constant and the ratio $S^{w-v}(S+bCx)^v/(M+x)$ decreases since $vM<(1-v)32$. The code checks all 1,320 triples $(r,q,x)$ per row. It brackets $b_*$ between $b_0$ and the respective upper endpoints $1.8463,1.8842,1.9769$ by testing the box inequality. It uses the upper endpoint throughout except at $(4,4,5)$, where $5C=S=(1+2a')^2$ and the exact box equality applies. Powers are compared by raising to 100.

### Unbounded part

For $M\ge13$ put $s=\sqrt M-1\ge5/2$. Since $r\ge2\sqrt q$, we have $q\le s^2$ and $S\le(1+a's)^2$. The same slice ratio is at most
$$
                             C\le (1+a's)^2/(1+2s).
$$
For $j\le 2s$, use $(1+a'j/2)^2/(1+j)$, which increases for $a'\ge1$. For $j\ge 2s$, replace the minimum by $s^2$, giving a decreasing ratio since $(a')^2s^2>a'-1$.

Take $b$ at its rational upper endpoint and $D=(1+s)^2-(1+2s)/b>0$. The ratio to bound is at most
$$
 \frac{(1+a's)^{2w}(1+bx/(1+2s))^v}{(1+s)^2+x}
 \le R(s):=(1+a's)^{2w}
        \left(\frac{bv}{1+2s}\right)^v
        \left(\frac{1-v}{D}\right)^{1-v}.
$$
Apply weighted AM–GM to $x+(1+2s)/b$ and $D$ with weights $v,1-v$ after dividing the two terms by their weights. The code tests $R(5/2)\le1$. The logarithmic derivative in natural units, multiplied by $(1+a's)(1+2s)D$, is
$$
  2wa'(1+2s)D-2v(1+a's)D-(1-v)(1+a's)(1+2s)D'.
$$
The cubic term vanishes since $2w+v=2$. The remaining coefficients in powers of $s-5/2$ are nonpositive by rational calculation. This proves (10) for arbitrary finite alphabets.

### Entropy form

For a finite law on a support with positive weights $m_y$, KL nonnegativity gives $H\le\log\sum m_y-\mathbb E\log m_y$. Apply this to $T_0$ and $T$ separately. By (10), $\mathbb E\log u$ minus (8) is at least
$$
    w\log a_0\,[\Pr(Y_1\ne0)+\Pr(Y_2\ne0)]
                     +v\log b_0\,\Pr(Y_3\ne0)
       \ \ge\ G+c\sum_j p_j .                                     \tag{11}
$$
Here $w\log a_0+(v/2)\log b_0\ge G$ and $\min(w\log a_0,v\log b_0)\ge c$. This holds for each permutation, so (5)–(8) reduce (4) to
$$
                       G+Z_3+5.76p+c\sum_jp_j\ge1.                \tag{12}
$$

For comparison, the raw unweighted expression with all three losses $.75$ is unbounded below over zero-closed supports. Uniform full $k^3$ boxes with one trace point and three disjoint coordinate blocks attain $u=k^3-(k-1)^3$ if one uses the minimal outputs. One realization takes a row for each label, with the trace present precisely on the planes. At $k=2,3$ the plane counts are 7 and 19. As $k$ grows $\log u-(9/4)\log k$ tends to $-\infty$. Conversely with losses at most one and sum at most two the unweighted lower bound is zero, attained by the singleton support. Indeed for any two coordinates $u$ dominates their projection size, and (7) bounds their joint charge. Convex combinations of pair bounds suffice. Formula (11) uses the additional averaged nonzero constraints to get a positive gain.

## 5. Coupling the low generators and the high bits

### The floor and the available marginal caps

The $.71$ in the notes is a switch in a construction. In Note 29 §§2–5 a low center can take $.29$ when the adjacent nonleaf branch ratios are at most $.71$. Above that switch, the large-ratio comparison pays the center differently. Note 36 keeps this switch and uses variable shares on the high contacts. Leaf contacts have a separate proof in Note 34. Thus a $P$ contact need not force a large deduction or any marginal cap. We retain the switch and exploit the actual high share in (6). For the new proof even a floor of $.73$ in the definition of the maximum **for choosing a row of the table** would suffice. We do not alter the low-center inequalities.

**An optional improvement to the high-contact floor.** One can in fact reduce the floor used for our high triple's *available low-contact shares* from $.71$ to $.708$, leaving the center switch at $.71$. First compute all original assignments. Increase a triple member's high share on low contacts to $\max(\alpha_j,1-\max(.708,\max_i\alpha_i))$, taking the inner maximum over the same nonleaf neighbors as before and using zero if none. This is an increase of at most $.002$. Individually paid nonleaves still fit by their actual ratios and Note 24 §4. True leaves still fit by Note 34. Centers and the remainder already allow halves. In a selected three-vertex group at a $.29$ center, every assigned nonleaf branch received at least half on its high contacts. Reduce each such charge as needed by at most $.002$ times the point entropy, keeping at least $.996$ times the previous payment. All unaffected terms are nonnegative. The absolute surplus over the group target is at least $.0127$ by Note 36 §§5–6 (including the concavity interpolation), and for an ordinary branch paired with a leaf by Note 29 §5, first row. For any target $T\le3$, $.996(T+.0127)>T$. Large-ratio centers already pay nonleaf branches individually. Thus the improved floor is feasible. In this argument the equality test of Note 36 is used only **before** reducing charges. No claim of an optimal floor is made.

Here is a derivation of Note 31 (7). A nonleaf $i$ in $I\cup A_2$ meeting a high $j$ has a second neighbor $k$, with both read before $i$. For $I$ the other neighbor can be an already removed center. For an independent side of ratio at least two it can also be an earlier or current center. Neither needs to be high. Set $p_1=\mu(X_i=X_j=1)$, $p_2=\mu(X_i=X_k=1)$. The chord
$$
             \log K+7/(2K)\ge 1+7/4\qquad(K=1,2,\ldots)
$$
follows at 1,2,3 by $3^{12}>2^{19}$ and thereafter by differentiation. Each edge inclusion probability exceeds or equals $\mathbb E(1/K_i)$ and is strictly below $1/2-p_r$. Hence
$$
 h_i>1+(7/2)\max(p_1,p_2).
$$
Write $F(t)=1-\log(1+2^{-t})=\min_d(1-H_2(d)+td)$ on $0\le d\le1$. If $\alpha_i\ge u_0>0$ and $B+D=7u_0/2$ with $B,D\ge0$, conditioning the $i$ bit on the earlier bits gives
$$
 \begin{split}
 1-u_0 &>z_i+Bp_1+Dp_2\\
       &\ge \mathbb E_\mu F(BX_j+DX_k)\\
       &\ge s_jF(B)+(1/2-s_j)_+ F(D),\quad s_j=\mu(X_j=1).          \tag{13}
 \end{split}
$$
The last step uses $\mu(X_j=X_k=0)\le1/2$. With $u_0=.75$ and $B=D=21/16$ this is impossible. Thus every such ratio is below $.75$. For the following choices $F(B)/2>1-u_0$ first rules out $s_j\ge1/2$, and substitution of the indicated upper endpoint in the last line gives a strict contradiction. The expression there increases up to $1/2$.

| $u_0$ | $D$ | strict upper bound for $s_j$ |
|---|---|---|
| .71 | .05 | .381 |
| .72 | .25 | .363 |
| .73 | .50 | .339 |
| .74 | .85 | .304 |

If $t_j>.71$, the corresponding neighbor realizing the maximum exists, so every applicable bound holds **simultaneously**, even for repeated choices of $i$. If $w=.74$ or $.75$ at least one bit, say $j_*$, satisfies $s_{j_*}\le s_0$ from the main table. For $w=.73$ choose any bit and use $L=0$.

A common low neighbor allows a stronger joint version. For $k=2$ or $3$ high contacts and arbitrary $d_j\ge0$ of sum $7u_0/2$, the first two steps of (13) give
$$
      \alpha_i\ge u_0\quad\Longrightarrow\quad
      1-u_0>\mathbb E_\mu F\left(\sum_j d_jX_j\right).              \tag{14}
$$
With two contacts this retains the probability of both bits being one. With three, take $u_0=.73$ and equal $d_j$. Since $\mu(000)\le1/4$ the right side is at least $(3/4)F(7u_0/6)>1-u_0$. Thus a low neighbor meeting all three has $\alpha_i<.73$. For a shared pair the bound $<.75$ and (14) apply. These are sufficient upper bounds, without an optimality claim.

### Two or three distinct chosen partners

Whenever a nonconstant choice of $f$ is possible, make one. Project $\mu$ on the three bits $x$ and the two or three distinct partner bits $y$, adding one dummy bit if necessary. Label the partners by positions in $y$. Under this joint law $M_{xy}$ on 64 cells,
$$
            M_{xy}\le1/32,\qquad P_x=\sum_y M_{xy}.
$$
No independence of genuine partner bits is assumed. Put
$$
    d(x,y)=c\sum_{i=1}^3x_i y_{f(i)},\qquad h(x)=Lx_{j_*}.
$$
For any real thresholds $t(x)$, bounding only the negative part of $d-t$ by the cell cap gives
$$
 c\sum_jp_j\ge\sum_xP_x t(x)-B_0,\qquad
 B_0=\frac1{32}\sum_{x,y}(t(x)-d(x,y))_+.                         \tag{15}
$$
This is the step that uses the simultaneous nonzero requirements even on the $.71$ floor. For example, with two active high bits pointing to different partners, only two of the eight $y$'s avoid both contacts. With one shared partner, four do.

Use $t(x)=0$ for zero or three active bits. Use $t(x)=.60-h(x)$ for exactly two active bits pointing to the same partner, and $t(x)=c$ otherwise. By (3), (15), $L(s_{j_*}-s_0)\le0$ and the Gibbs variational inequality on $x$ alone, the left side of (12) is at least
$$
 G+3-\log\left(\sum_{x\in\{0,1\}^3}
      2^{-5.76[x=111]-h(x)-t(x)}\right)-B_0-Ls_0.                 \tag{16}
$$
This argument spends only the three high $z_j$. It projects the additional bits to bound the contact probabilities, leaving the low entropy allocations intact.

The exact check evaluates (16) for the three choices of $j_*$ and all four nonconstant partitions of the three indices into partner groups. Partner names have no effect. The entries are downward-rounded excesses over 1, in millionths of a bit.

| $w$ | two partners | three partners |
|---|---:|---:|
| .73 | 1680 | 30755 |
| .74 | 6996 | 35425 |
| .75 | 12869 | 40273 |

In particular this handles a pair forced to use the same neighbor even if the third contact determining the cap is different.

## 6. A single possible partner for the entire triple

If no nonconstant choice is possible, each of the three nonempty partner sets equals the same singleton $\{D\}$. All contacts of the triple to the rest of the component then have masks $AD,BD,CD$. The argument here even allows $D$ to be high. In 2P a sole shared low partner in $I\cup A_2$ would put all three in $P$, so in that case the nonconstant argument already suffices.

Set $\rho_b=\nu(111,b)$ and $p^{(b)}=\mu(111,b)=1/8-\rho_b$ for the four bits of $A,B,C,D$. Then $p=p^{(0)}+p^{(1)}$. Use canonical representatives, fixing the other $m-4$ bits.

* At $111,0$, clearing all three high bits preserves validity. Indeed no other active bit can rely on a mask involving one of the three, since $D$ is off. Conversely one can adjoin the common mask. Thus $000,0$ and $111,0$ have the same number of completions.
* At $111,1$, replacing $111$ by **any nonempty subset** of the three ones preserves validity. Each remaining one is covered by its own pair mask with $D$, and these also cover $D$. No other bit loses coverage. Conversely one can adjoin the common mask. These seven cells therefore each have mass $\rho_1$ under $\nu$.
* Adjoining a pair mask makes $111,0$ into $111,1$, so $\rho_0\le\rho_1$.

In particular
$$
 2\rho_0+7\rho_1\le1,\qquad
       p^{(1)}\le p/2,\qquad 2p+5p^{(1)}\ge1/8,\qquad
       p_j=4p^{(1)}.
$$
It follows that $p\ge1/36$. By data processing on the atom $111$, $Z_3\ge D_{\rm bin}(p\Vert1/8)$. With $G\ge.697$ and $c\ge.45$, a lower bound on (12) is
$$
 .697+D_{\rm bin}(p\Vert1/8)+5.76p
                    +\frac{12\cdot.45}{5}(1/8-2p).               \tag{17}
$$
The last term may be negative, which causes no problem. The derivative at $1/36$ is $5.76-\log 5-24\cdot.45/5>0$. By convexity the value there is minimal on the allowed interval. It exceeds $1.019$ by the rational check. This proves (12) in the last case.

### What four-generator counting adds

For a low $D$, (3) on the four bits gives $Z_3+z_D\ge4-H_\mu(X_A,X_B,X_C,X_D)$ and $z_D\ge1-H_\mu(X_D\mid X_A,X_B,X_C)$ because the high bits are earlier. Spending $z_D$ again in (12) would require replacing its low allocation. The four-bit **counts** above avoid this.

One can also count joint outputs exactly. Condition on $W$ and the outside of $U\cup S_D$, and split this fiber according to the value on $S_D\setminus U$. Within these slices let $u_s$ be the three-generator output counts. In the full fiber the four-generator output count is
$$
 \sum_s u_s+\#\{R:S_D\subseteq R,\ \ S_j\nsubseteq R\text{ for every }j\in J\}.
$$
The extra term is at least the number of distinct patterns on $U\setminus S_D$ among candidates missing a chosen common trace point, since adding a low $D$ keeps that point absent. The extra outputs need not contain the trace. Hence the $1/4-p$ bound applies to the first sum divided by fiber size and averaged, without automatically covering the extra term. Using the original low allocation and (4) gives at least four units including deductions when $D$ is paid individually. An assigned $A_2$ branch can instead be paid in its star, so no separate four-unit inequality for that branch is assumed. This also avoids conflicts when several classes touch a low neighbor.

**Conclusion of the proof.** Equations (5), (7), (11) and (12) imply (4), with strict surplus in the case requiring (6). This handles every all-external equal-trace triple, both 2P and 3P, with the same low-side allocations. After the imported allocations in §8, every point has total charge at most one. The targets sum to at least $m-\delta=\log l$ by §2. This contradicts (1).

## 7. Exact three-bit optimization with simultaneous caps

Here is the separate sharp KL calculation. It quantifies what is available before using (9) and (15). For arbitrary upper bounds $0\le u_j\le1$ and penalty $K>0$, let $r=1-2^{-K}$ and solve
$$
       d=r\prod_{j=1}^3 b_j,\qquad b_j=\min(1/2,u_j+(1-u_j)d).
$$
There is a unique solution in $[0,1/8]$. The right side maps this interval into itself and has Lipschitz constant at most $3/4$ by telescoping the product. Start from independent Bernoulli means $b_j$, multiply the atom $111$ by $2^{-K}$, then divide all masses by $1-d$. The resulting means are $(b_j-d)/(1-d)\le u_j$, with equality whenever $b_j<1/2$. The exact minimum of $3-H(X)+K\Pr(111)$ is
$$
       3+\sum_j\log(1-b_j)-\log(1-d)
                       +\sum_j u_j\log\frac{b_j}{1-b_j}.         \tag{18}
$$
Indeed subtracting this value from the objective gives KL divergence to the displayed law plus $\sum_j(\Pr(X_j=1)-u_j)\log(b_j/(1-b_j))\ge0$. Zero caps force the corresponding bits off, with zero contributions in the last sum. This is the exact optimization for the projected three-bit divergence. Actual $Z_3$ may be larger due to earlier outside bits.

For $K=4/\ln2$, $2^{-K}=\exp(-4)$. Selected certified lower endpoints from `kl.py` are below. Each upper endpoint is obtained by adding one millionth. Uncapped coordinates use $u_j=1$.

| common cap | one capped | two capped | three capped |
|---|---:|---:|---:|
| .381 | .196038 | .205933 | .219576 |
| .363 | .202325 | .220864 | .245818 |
| .339 | .213862 | .248189 | .293021 |
| .304 | .237376 | .303644 | .386756 |

The uncapped lower endpoints are $.188685$ for $K=5.7$ and $.188875$ for $K=4/\ln2$. The script brackets all 35 unordered triples from the five caps for each of these penalties and checks the interval widths before printing. Near the floor the caps alone leave a gap in the estimate $G+\text{(18)}$. The joint contact estimate closes it.


## 8. Interface audit and trust boundary

Read the citations below relative to the [companion notes and checks](../resampling-and-generators/README.md). The imported statements are local lemmas in unreviewed manuscripts. Their proofs and finite tables remain part of the proof by reference. The Phase 18 argument does not start by placing more restrictions on the triple whose existence was asserted in Note 40. Existence alone would not justify that move. It completes the common allocation, class by class.

### 8.1 Low side, ordering and the total deduction

1. **Graph decomposition.** Use Note 28 `stars.md` §§2–4. Extending a later independent set by an earlier maximizing side proves nonincrease of the ratios and excludes fresh isolates. The maximizing ratio gives the fractional assignment by Hall after clearing denominators. Integral bounds of floor and ceiling follow by integral flow. The residual permutation into neighbors follows by Hall on two copies of the graph. Its cycles split into pairs and odd cycles. These steps keep the original masks. Within the high bits use Note 20 `masks3.md` §3, modified by Note 22 `covered.md` §7. Singletons come first in decreasing trace size, repeated classes internally in increasing nonprivate size. Move the lone lower generator of the mixed upper pair of maximum degree four to the end of the high order. Its only degree-three mask is that triple, so no competing order is changed. The low bit order is exactly the one giving two earlier neighbors in (13). The point order is independent.
2. **Nonleaf and leaf contacts.** Note 26 `leaves.md` §§2–5 pays removed centers and their leaves with coefficient at most $1/5$ at outgoing points. The proof of Note 24 `neighbors.md` §4 gives $\alpha_i+\alpha_j<1$ at a nonleaf $i\in I\cup A_2$ and high neighbor $j$. Its hypotheses are two earlier neighbors, a high point outside $S_i$ on $j$, and a different degree-two edge on $i$ outside $S_j$. Hence the original $S_j$ works without attaching leaves. Together with (13) this proves compatibility with $\beta_j$ for an individually paid nonleaf. For a true leaf use Note 34 `private.md`, which gives a share at most $5/8$ and strictly below $1-\alpha_j$ when the private points are read first. Both $5/8\le.71$ and the $\alpha_j$ comparison are needed for the maximum defining $\beta_j$. In particular the repair here leaves all of a leaf's private budget available.
3. **Stars.** Use Note 27 `twobranches.md` §§2–4, Note 29 `four.md` §§2–5, and Note 36 `junction.md` §§2–7. The switch tests all adjacent nonleaf branches, even assignments to other centers. In the large-ratio case the selected branch's ratio is used as information about the center and its payment is still available separately. In the other case, on a special branch one uses the largest demanded high share or $.29$, whichever is larger. Any demand above $.29$ from our triples is exactly $\alpha_j$, so the compensating expression (2) of Note 36 is zero. The endpoint concavity test there is on the expression **before** local minimization. At a shared high neighbor the zero expression may be inserted twice without spending $z_j$ twice. The proof pays a star in aggregate. It would be unsafe to replace every special branch charge simply by $\alpha_i$.
4. **Remainder.** Use Note 23 `balanced.md` §§2–5, Note 24 §8 (9), Note 28 §§3,5–7 and Note 35 `half.md` §§2–4. The latter replaces the older asymmetric small-star assignment by halves. The bonus terms used in the path and matching estimates are justified below. Endpoints outside the remainder that are adjacent to it have already been read. A true leaf still in the remainder has its neighbor there. For the small matching checks a previously read exterior low bit plays exactly the role of an exterior high bit. In particular the cases in Note 23 §5 distinguishing whether two outside neighbors can be different depend on their indices, not their degrees. The canonical restriction excluding a lone valid $11$ for a leaf pair is unchanged. If two nonleaves have the same sole external neighbor, a 1 there allows one endpoint to be removed, and a 0 allows retaining only those supported by private points or removing both. These are the restrictions used in the finite checks.
5. **Budget.** Let $H$ here denote the vector of all bits before $R$, $U_0=1-\theta$, $f=\pi(E^c\mid H)$ and $J_0=\mathbb E_\pi[-f\log f]$. The available allowance is exactly $A_R=\delta-D_2(\mu_H\Vert\pi_H)$ by the common order. For $U_0>0$, Note 24 §8 bounds the divergence by
$$
 \frac{\delta}{-\log U_0}\left(-\log U_0-J_0/U_0\right).
$$
This uses $\sigma=\pi(\cdot\mid E^c)$, $\mu=(1-U_0/\theta)\pi+(U_0/\theta)\sigma$ and $\sigma_H/\pi_H=f/U_0$. Thus $\theta A_R\ge2U_0J_0$ by Note 23 §2. For $U_0=0$, $\mu=\pi$ and all allowances vanish. This is the input to the residual score tests. It also proves $\sum z_j\le\delta$ by taking the whole bit vector. No later use of the projected KL bound changes this budget.

### 8.2 A direct proof of the residual edge input

The notes cite Long's degree-two draft for the residual edge inequality. The following proof supplies the versions used here, so reading a separate manuscript for this step is unnecessary. For each residual vertex use its generator enlarged by all adjacent true leaves, with conditional entropy denoted by $H_u$ or $H_v$. In a connected two-generator leaf pair both share a point, impossible by §10. Consider an edge $uv$ with absence $q$, oriented with the leaf first if present. We need, for $x=1/2,2/3$,
$$
 xH_u+(1-x)H_v>-\log q+H_2(x)/2+(1-x)(1/2-q_b),               \tag{19}
$$
where $b$ is another edge at $v$ with absence $q_b$. When neither endpoint is a leaf one can also add $- (1-x)\log(1-x)(1/2-q_{b'})$ for another edge $b'$ at $u$.

For two nonleaves count rows containing each enlarged generator. When both are contained, split the output weights in ratio $x:1-x$, and otherwise give full weight to the contained side. The event that adding the enlarged $u$ covers the enlarged $v$ depends on the outside of enlarged $u$, and requires a point of $b$ already present, with probability at most $q_b$. The other direction uses $b'$. The witnesses are outside the other enlarged set because the edge points have degree two and any attached leaves have no other neighbor. Thus Jensen applied to the two weighted inverse fiber sizes, with weights $x,1-x$, gives the gain
$$
 H_2(x)+xq_b\log x+(1-x)q_{b'}\log(1-x).
$$
This suffices since $-x\log x\ge1-x$ at the two values.

For a leaf $u$ choose a private point. Write $q_0$ for its absence under $\nu$. Then $q_0\le1/2+q/4$. To see this, remove the $u$ bit from canonical one-sets containing it. This preserves validity unless $v$ is covered only via $u$. The exceptional sets have $X_u=X_v=1$ and $X_w=0$ for the other endpoint $w$ of $b$. Adding $w$ to these sets preserves validity and injects into the disjoint part of the $11$ set with $X_w=1$. The exceptional mass is at most $q/2$, and $q_0\le1-q_0+q/2$ follows by injectivity on the rest.

Let $n$ be the fiber size for enlarged $v$, and let $I$ indicate that some candidate there lacks the private point. Then $\mathbb E I>1-q_0\ge 3/8$ and
$$
              \mathbb E I>1-q_0+\mathbb E(I/n)
$$
since one full row is mandatory. If (19) fails, $H_u>-\log q$ implies $H_v\le-\log q+2$ at both $x$'s. For $q>.49$ this is less than $27/8$. Conditional Jensen gives $\mathbb E(I/n)\ge(\mathbb E I)2^{-H_v/\mathbb E I}>(3/8)2^{-9}$. For $q\le.49$ use $1-q_0\ge1/2-.49/4$. Thus in either case $\mathbb E I\ge f_*:=3/8+3/4096$ under failure.

Give the leaf output weight $t$ when enlarged $v$ is also contained, and 1 otherwise. The enlarged $v$ fiber supplies the full row of weight $1-t$ and, if $I=1$, another row of weight 1 by adding $v$ while preserving the missing private point. These weights are compatible. The same Jensen argument gives gain at least
$$
 H_2(x)+x q_b\log t+
 (1-x)\left[\log(1-t)+f_*\log\frac{2-t}{1-t}\right].
$$
For $(x,t)=(1/2,1/2),(2/3,.575)$ this exceeds $H_2(x)/2+(1-x)(1/2-q_b)$ at both endpoints $q_b=0,1/2$ and hence throughout. This contradicts failure. The checks are in `certify.py`. Multiplication by the edge weights in Note 35 gives exactly the needed bonuses, including $1/4$ on the two end contributions in its five-vertex path.

### 8.3 High masks and the interfaces of Notes 37–38

For a class of size $b\le3$ use Note 37 `boundary.md` §2,
$$
 \Gamma=(b-\sum_j(z_j+L_j))_+/X,\qquad
 \gamma_j=(1-z_j-L_j)_+/X .
$$
For $X=0$ put these coefficients equal to zero. With $P_j$ the private $y$ sum, $\alpha_j(h_j+P_j)\le\alpha_j X+L_j$ by the point bounds and $2\alpha_j\le1$. This immediately handles $X=0$ and gives $\gamma_j\le\alpha_j$ for $X>0$. If $\gamma_j>0$ the same point bounds then give $\gamma_j(h_j+P_j)\le\gamma_j X+L_j=1-z_j$. If $\gamma_j=0$ the desired final inequality is automatic. Finally $\Gamma\le\sum_j\gamma_j$. In particular an internal degree-two point of an equal-trace triple is paid by its two halves, even if both generators belong to $P$.

Here is the mask-by-mask application of the cited results. A mask containing any member of a trace class contains all its members.

* **Size at least four.** Use Note 33 `double.md` §§3–6, based on Note 22 §§3–6, Note 25 `gap.md` §§2,4, Note 30 `five.md` §§2–5,7, Note 31 `quartet.md` §§2–7 and Note 32 `triad.md` §§2–5. All classes on these masks have maximum degree at least four. Singletons and pairs with both external coordinates can use the individual upper bounds. The other pairs get at least the quarter-share used in Note 33. Triples get at least the Note 32 shares. For larger classes use their own allocations, which need at most halves at outgoing high contacts. For four or more members with three outside $P$, Note 25 §2 uses only those three and the half-share triple estimate of Note 16 `triples.md` §§3–8. With fewer than three outside $P$, at most two coordinates can be missing in a four- or five-member selection. The four-member table and the five-member $.75$ row then apply. Their outgoing shares of at most $.29$ and $.25$ respectively trigger no special high equality test. The updated $P$ is admissible because Note 35 pays all of $R$ by halves. The prefix constants of Note 33 are $1,1.415,1.75,2.11,b/2$ for sizes one through four and then $b\ge5$. The separate degree-four endings use Notes 31–33. On a size-three mask with all maximum degrees at least four, $\gamma_j<1/3$ already suffices.
* **Distinct traces, or equal pair incomparable with the singleton on a size-three mask.** Use Note 20 §§4–5. Its (8) uses exactly $\gamma_j(h_j+P_j)\le1-z_j$ above, and (9) uses the full private amount with a nonprivate containment witness. The ordered bit minimization (6) follows from (2)–(3) with penalty at least 5 and the same within-triple order. Previously read outside bits can only increase each deficit relative to that local order. This avoids importing the old distribution on discarded choices.
* **Proper inclusion with mixed maximum degrees.** Use Note 37 §§3–4. If the upper trace occurs twice, maximum degree at least five is immediate from two coefficients below $1/4$ and one below $1/2$. At maximum four the singleton is last in the high bit order. The point outside the lower trace witnessing the upper maximum has inclusion probability below $1/8$. The reverse difference has probability at most $3/4$ by Note 20 §5. Under a failing coefficient sum one of the two upper $h$'s is below four and both are below six. This gives the bounds (2)–(3) there, using the individual pair estimate or Note 33's missing-coordinate estimate. If the lower trace occurs twice, the upper singleton is first and the higher-degree witness is outside both lower generators. The parameter $1/(1-\alpha_A)<1.5$ and the two-coordinate sum constraint in Note 37 §4 therefore apply. The $5/16$ private-mark input in (5) is Note 19 `quarter.md` §3 (4), using the Note 16 §4 collision count. Its argument requires just the common trace of the lower pair, covered by the third generator, and the stated degree-two contacts. The extra points of the upper trace do not enter the loss count. The archived checker covers the full 32 intervals.
* **Proper inclusion with maximum degree three throughout.** Use Note 38 `pairtie.md` §§2–8. The singleton is first, since the order modification of Note 22 applies only opposite a maximum-four pair. For the repeated pair (1) uses $\Gamma_{BC}\le\beta_B+\beta_C$ and the singleton uses $\gamma_A$, giving $1<\lambda<2$ under failure. In (2) the improved term uses only points of actual half share. The output split (3) follows by adding the two nonnegative logarithm remainders and discarding one. In (4) either internal ordering of the last two bits works after lowering both coefficients to $L$, by the conditional two-bit chain rule. For a lower pair with a contact only to $A$, §6 uses that same half share in (2). When both have witnesses away from $A$, the saved mutual information in §7 follows from the two subset bounds and their joint bound, since the loss coefficients are at least $1/4$ there after extension to sum one. The saved $A$ output occurs when both witnesses are missing. The archived checks cover 420 upper intervals, 240 lower intervals with four subcases and 170 final lower intervals. These are comparisons for the common coefficient choices, so a pair involved in several masks does not need different payments for different masks.
* **All three traces equal.** Their common points have degree exactly three and there is no further high mask on these generators. Apply §8.4 below or the new proof. No old procedure of choosing and binding an additional singleton to a pair is required.

### 8.4 Missing coordinates and the checks of Notes 39–40

For Note 39 `doublemark.md` (1) use (5)–(7) with the uniform upper loss $t$ rounded **up** in increments of $.005$ and $5.7$ in place of $5.76$. With no coordinates, Note 16 §8 gives $\mathbb E\log u\ge1$. With one, use the $.75$ endpoint of Note 32 §3 with Note 16 §§4,7. These two arguments need no bit cap.

With two coordinates the missing generator $C$ has a mark outside each of the other generators by antichainness. Choose the $AC$ point or a private point for the mark outside $B$, and the $BC$ point or a private point for the mark outside $A$. The full $C$ outputs give every label. The marked outputs at nonzero axis labels are disjoint, with at most one extra origin counted, giving (2). For (3) compare the projected law to the normalized weights, not to a law on full rows. In (4) the count with both flags is at most $\lfloor j^2/4\rfloor$ and the count with exactly one flag is at most $j(M-j)$, where $j$ counts flagged nonzero letters. This justifies both truncated terms. In (5) the same private point has to trigger both flags on a row missing it. Its absence survives zeroing either coordinate, so $I=0$ forces $j=0$. The tail uses $|T|\le N$ and the weight bound $c^2b^2\le128^{1/t-1}$. For the private probability, absence in the uniform union law is $1-s_C$, hence absence in $Z$ exceeds $s_C$. With no internal contact the collision bound also gives $3/8$. Note 39 §5 uses the capped bit only among the two with external contacts, since $C$ cannot have the required low neighbor. Its monotonicity step is safe after rounding the continuation values down, as their difference is at most $1/2$ and the cap lies below $.4$. The nine rows of `doublemark.py` give total gains above 1 in all three mark configurations.

For Note 40 `onecontact.md` (1) the larger coefficient belongs to $Y_A$ and the remaining pair costs exactly the joint conditional term in that upper bound, by (7). In (2)–(3) each slice fits in the zero slice. The nonzero slices contribute their two axes and origin, so the convex increment can start at $U_x$. At $r=0$ the test is $1+c\le2^{1/t}$, at $1\le r\le5$ it is finite. For $r\ge6$ use $q\le 1+r$ or $q>1+r$ as in the note. The inner Gibbs weights are $b^k$, the outer ones $c^{[x\ne0]} S_x^{1/(2t)}$. Taking expectations gives (4), with the cap supplied by (13) if $t>.71$. The checker reproduces all nine rows. This is an audit cross-check. The new proof already handles these cases.

### 8.5 Scope of verification

The reference archive and its comparison files were read only. The run calls the 23 relevant checkers enumerated in `replay_notes.py` using the specified interpreter with `-IB`, in the Phase 18 working directory, and checks their archived stdout byte for byte. Some checkers include extra ranges beyond the lemmas invoked here. No external recent frequency bound, global resolution of Frankl, or assumptions from the two ceiling addenda are used. The reduction, graph facts and residual edge input above spell out the interfaces to the drafts cited by the archive. The proof still relies on the mathematical content of the cited local allocation lemmas and their checker implementations. Reproducing a log certifies reproducibility only. Neither the imported arguments nor this proof have been verified in a proof assistant.


## 9. Certificates and independent finite checks

Run `./run.sh` here. It uses Python 3 (optionally set `PYTHON`) with bytecode disabled, both requested thread limits, and `clang++ -O3 -std=c++20`. Intermediate files live in a fresh subdirectory here. The saved output is `replay.log`. The run requires the sibling resampling-and-generators directory.

* **Arithmetic.** `certify.py` uses integers and `Fraction`. After binary range reduction to $1\le t\le2$, it bounds $\ln t$ by the first 80 terms of $2\operatorname{atanh}((t-1)/(t+1))$. It floors each term in units of $10^{-68}$ and adds 81 units for the upper bound, since $2\cdot3^{-161}/(1-1/9)<10^{-68}$. Division uses the opposite endpoint for $\ln2$. For $\exp(-t)$, $0\le t\le6$, invert the degree-100 positive series for $\exp(t)$, bounding the remainder above by term 101 divided by $1-t/102$. In (16) the partition sum is bounded **above**. The plane tests use only integer powers of rational numbers. `kl.py` uses 80 bisections on each side of the scalar fixed point for (18), with separate endpoint values of $1-2^{-K}$. Every printed interval is outward.
* **Supports.** `check_examples.py` recursively branches over labeled boxes in lexicographic order, allowing a point only when all its zeroed predecessors are present. This visits each nonempty zero-closed subset exactly once. The counts for $2^3,3^3,2\times3\times4$ boxes are respectively 19, 15,935 and 7,031. Each of the three choices of last coordinate is checked against the actual sums in (10), bypassing the bounds on $C$. The code also directly checks (8) plus the empirical weighted nonzero terms against $\log N$ under nonuniform integer multiplicities, using upper bounds on the entropies. It tests 483 distinct plane profiles and 39,569 distinct empirical profiles. The universal argument uses KL and does not assume these particular multiplicities.
* **Families.** `crosscheck.cpp` independently constructs unions and recovers the canonical bits by testing which generators each union contains. It enumerates the following entire labeled model for $m=4,5,6$ with no duplicate columns. Include the triple mask, any subset of its six proper nonempty submasks, arbitrary nonempty sets of outside degree-two partners for each of the three, and any subset of masks entirely outside. Retain connected antichains. They have respectively 128, 11,520 and 2,384,000 instances, of which 128, 11,508 and 2,380,142 have density at least half. For a sole partner the four-bit cell comparisons are tested directly. Otherwise the least favorable sum over nonconstant selections is retained. An output profile records $l$, $2l\sum p_j$ and $4lP_x$ with the seven non-111 cells sorted. Python checks (12) from the actual projected entropy for the first row of the table on all 4,100 reduced profiles. This last diagnostic is a check of a bit inequality. It does not assume any of the examples admits a counterexample distribution or has $w\le.73$.
* **Note 40 §4.** For $\{h,u\},\{h,v\},\{h,w\},\{u,v,w,d\}$ the first three generators give eight unions. The fourth contributes its own row and the full row. Counts of $h,u,v,w,d$ are $8,6,6,6,2$. The sole-partner parameters are $\rho_0=\rho_1=1/10$, $p=1/20$, $p_j=1/10$. With the ten rows as $W$, conditioning on $d$ gives $(n,|T|,u)=(8,8,7),(2,1,1)$. The enlarged cluster has nine outputs, eight of them with $h$. This $W$ fails (1). All 39 nonempty subfamilies stable under the four additions are also checked, with a new output on adding $D$ in 20 of them. A separate abstract stable fiber with a private mark gives ten outputs on seven plane labels. Thus extra internal information can help, but equality in the bare plane count already occurs.
* **Archive.** The exact script list is `triples, quarter, masks3, covered, balanced, neighbors, gap, leaves, stars, four, five, quartet, triad, double, private, half, junction, boundary, upper, lower, doublemark, onecontact, contact_example` under `checks/`, each with extension `.py`. All outputs match the corresponding `.log` files. This includes checks for Note 40 even though (11) supersedes its all-external calculation.

## 10. How far the hypotheses can be moved

### Nested generators

Irreducibility allows nesting. The two generators $\{a\}\subset\{a,b\}$ have three unions, both generators irreducible. A single nested pair forces only $a\le3\cdot2^{g-2}$ by identifying the two choices of the smaller whenever the larger is used. This is attained by adjoining disjoint singleton generators. Deleting the smaller can change both the number of rows and the point absence rates. For example the nested pair alone changes from three to two unions and the absence rate of $a$ changes from $1/3$ to $1/2$. One cannot simply replace such a family by its maximal generators in (1). Three vertex-disjoint comparable pairs would force $a/2^g\le(3/4)^3<1/2$, since a subset with a redundant smaller choice can always be normalized. The family $\{a\},\{a,b\},\{b,c\}$ has five unions. Adding a private point to the middle generator gives six. Both versions have a connected nested pair without a common point of all three.

The following criterion handles genuine nested components without changing any rows. In a component of size $l$, let $n(B)$ be the least **count** of absent rows among points in $B$, with $n(\varnothing)=l$. Take a nonempty group $J$ of generators, put $k=|J|$, and let $d$ be the maximum number in the group containing a common point. If
$$
                   \prod_{j\in J} n(S_j)\le l^{k-d},              \tag{20}
$$
then the component cannot be the component in (1). Indeed $h_j>\log(l/n(S_j))$ by (1) and the inverse fiber bound. Also $\sum_{j\in J}h_j\le d H(Z\mid W)$ by the point chain rule. This contradicts (1). The disjoint case has $d=1$. A point common to all generators has absence count one, which suffices with a single generator. For three connected generators $S_1\subset S_2,S_3$, either all have a common point or $S_1,S_3$ are disjoint and $S_3$ meets $S_2$. Each of the disjoint two has a point in two generators, with absence count at most two. Since $l\ge4$ the disjoint criterion applies.

One pair refinement makes a complete test through four generators possible. For intersecting $S_i,S_j$ in $J$ set $n_{ij}=n(S_i\cap S_j)$ and $e=2l-n(S_i\setminus S_j)-n(S_j\setminus S_i)$. It also suffices that
$$
    \left(n_{ij}^2\prod_{r\in J\setminus\{i,j\}}n(S_r)\right)^l
                           \le l^{(k-d)l}\,2^e .                  \tag{21}
$$
Split outputs containing both generators equally, giving full weight to lone outputs. For the $i$ output the loss in the average log weight is at most $n(S_j\setminus S_i)/l$, since all of that difference must already be present. The value 1 is valid for an empty difference. The reverse direction is analogous. Jensen on the two weighted inverse fiber sizes now gives
$$
              h_i+h_j>2\log(l/n_{ij})+e/l.
$$
Use this in the proof of (20) to get (21). Neither test uses nonnegativity of $\mu$.

For $g'\le4$ generators in a component it suffices to enumerate subsets of the $2^{g'}-1$ nonempty possible point masks. Duplicate columns do not affect containments, row counts, the tests or irreducibility. The code generates all unions and tests that each generator has a point missing from the union of all its strictly smaller rows. This is equivalent to irreducibility. One need not simplify a hypothetical $W$ by identifying duplicate points.

| generators | connected labeled non-antichains of irreducibles | disjoint criterion | additional (20) | additional (21) | unresolved by these tests |
|---|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 | 0 | 0 |
| 3 | 48 | 48 | 0 | 0 | 0 |
| 4 | 11,700 | 9,700 | 1,660 | 328 | 12 |

Each of the last 12 has $l=7<8$, excluded by the assumed component density. Thus **the theorem still holds if every non-antichain component has at most four generators**, or more generally if each larger non-antichain component passes (20) or (21). The proof does not resolve arbitrary nesting. A nested leaf can have no private point, and treating it by Note 34 without a new argument would lose its witness.

### Density threshold

The componentwise conclusion is stronger than a product-density condition. For example two disjoint copies of the 10-row four-generator family each have density $10/16$ while the product has density $100/256<1/2$. Even such a product cannot be the indicated restriction of a strict counterexample. More quantitatively, if the largest component has at most $m_*$ generators and the theorem's component hypotheses hold, integrality gives
$$
             a\ \le\ \left(\frac12-2^{-m_*}\right)2^g .
$$
Some component with $m\le m_*$ has at most $2^{m-1}-1$ unions, and all other factors have density at most one. This tightens the integer bound when there is more than one component.

For unrestricted ordinary antichains, the threshold is approached from below. Use six generators specified by point masks $6,10,12,17,33,40,48$ (bit $j$ stands for generator $j$, starting at zero). Direct union enumeration gives an irreducible antichain with 32 unions. Take its product with a $k$-generator star, $k\ge3$, whose edges each carry a point and whose leaves each have one additional private point. The center and leaves form an antichain. The only unused-bit set that is not a union of masks is the center alone. Thus the product has
$$
              g=6+k,\qquad a=32(2^k-1)=2^{g-1}-32.
$$
One can even make the intersection graph connected by adding one point whose mask is the union of an old mask from each factor. The new point is present exactly when at least one of the two old points is present, so the distinct unions and antichain property are unchanged. The family counts are checked at the six-generator base and for stars $3\le k\le10$, with the preceding argument covering all $k$.

These are examples of generator geometry alone. They do not establish sharpness for restrictions of counterexamples. The nonnegative law $\mu=2\pi-\nu$ is lost below component density $1/2$ because a representative then has negative mass. A uniform multiplicative improvement for arbitrary connected restrictions, general nesting, and the unrestricted Frankl conjecture remain open here.
