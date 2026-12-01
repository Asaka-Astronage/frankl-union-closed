# Sharp bounds for the third, fourth and fifth frequencies in separating union-closed families

**Abstract.** In a finite union-closed family, let $f_k$ be the proportion of sets containing the $k$th most frequent point. If the family separates its support, then $f_3\ge 4/11$ on at least five points, $f_4\ge 4/13$ on at least seven points, and $f_5\ge 5/22$ on at least nine points. Each constant and each support threshold is sharp. There are respectively one, ten and thirty-eight equality families up to isomorphism. We describe them all. The proof combines entropy bounds on the number of sets with a count of incidences on a minimal transversal. For the fourth frequency, the decisive count also uses the entropy of unions of rows whose traces on the transversal are singletons.

## 1. The bounds and their extremizers

Let $\mathcal F$ be a finite family of distinct finite sets, called *rows*. It is *union-closed* if $A\cup B\in\mathcal F$ whenever $A,B\in\mathcal F$. Write $\Omega=\bigcup\mathcal F$, $n=|\Omega|$ and $M=|\mathcal F|$. The family is *separating* if each pair of distinct points of $\Omega$ is distinguished by some row containing exactly one of them. The ambient set may be arbitrary. Separation bounds $n$ by $2^M-1$, the number of possible nonempty columns. The empty row is allowed. For $x\in\Omega$ let $d(x)=|\{A\in\mathcal F:x\in A\}|$. Write $d_1\ge\cdots\ge d_n$ for these degrees, with multiplicities, and set $f_k=d_k/M$ for $1\le k\le n$. All isomorphisms below are bijections of supports carrying rows to rows.

**Theorem 1.** For finite separating union-closed families the following bounds hold. In each row of the table, equality is possible only at the indicated support size and family size.

| Rank $k$ | Hypothesis | Lower bound on $f_k$ | $(n,M,d_k)$ at equality | Isomorphism classes |
|---:|:---:|:---:|:---:|---:|
| $3$ | $n\ge5$ | $4/11$ | $(5,11,4)$ | $1$ |
| $4$ | $n\ge7$ | $4/13$ | $(7,13,4)$ | $10$ |
| $5$ | $n\ge9$ | $5/22$ | $(9,22,5)$ | $38$ |

For rank three, let $\Omega=H\sqcup L$ with $|H|=2$ and $|L|=3$. The unique extremizer up to isomorphism is

$$
  2^H\ \cup\ \{H\cup S:\varnothing\ne S\subseteq L\}.
  \tag{1}
$$

The two points of $H$ have degree $9$ and the other three have degree $4$. For ranks four and five take $(|H|,|L|)=(3,4)$ and $(4,5)$, respectively. In both cases an extremizer is

$$
  2^H\ \cup\ \{H\cup L\}\
       \cup\ \{H\cup(L\setminus\{j\}):j\in L\}.
  \tag{2}
$$

Writing $b=|L|$, each low point has degree $b$, and each head point has degree $2^{|H|-1}+b+1$. The displayed families are union-closed. The head singletons distinguish the head points from all other points, and the low traces distinguish the low points. The nonempty low traces in (2) form the plateau family $U_b$ of Falgas-Ravry [FR].

**Theorem 2.** All equality families at ranks four and five are obtained as follows. Take $H,L$ of the sizes in (2). Choose a partial order on $L$ with no least element, in which every pair having a common upper bound has a least upper bound. Put $\uparrow j=\{x\in L:j\le x\}$. The rows are

$$
  2^H\ \cup\ \{H\cup L\}\
       \cup\ \{H\cup(L\setminus{\uparrow j}):j\in L\}.
  \tag{3}
$$

Two such families are isomorphic exactly when the orders on $L$ are isomorphic. The antichain gives (2).

**Corollary 3.** Each threshold in Theorem 1 is the least possible. The following entries are minima on a support of exactly $n$ points. A dash lies outside the range of values tabulated.

| $k$ | $n=3$ | $n=4$ | $n=5$ | $n=6$ | $n=7$ | $n=8$ | $n=9$ |
|---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| $3$ | $1/5$ | $2/7$ | $4/11$ | $2/5$ | — | — | — |
| $4$ | — | $1/9$ | $2/11$ | $1/4$ | $4/13$ | — | — |
| $5$ | — | — | $1/17$ | $2/19$ | $3/20$ | $4/21$ | $5/22$ |

The minima just below the three thresholds are $2/7$, $1/4$ and $4/21$. In particular, for $b=2,3,4,5$, the minimum of $f_5$ over all $n\ge4+b$ is $b/(17+b)$, attained only at $n=4+b$. Section 6 gives the fixed-support proof, including the six-point calculation at rank three.

**Relation to Nagel's question.** Nagel [N, Question 2.3] asked whether separation improves the rank bound $c_k=1/(2^{k-1}+1)$. For the ranks considered here, Das and Wu [DW, Theorem 1.4] proved the unrestricted bound and characterized equality by the near-$k$-cube. This family consists of all subsets of $k-1$ points and one additional row equal to the whole support. It separates when $n=k$. When $n>k$, at least two points occur only in the additional row, so a separating family has $f_k>c_k$.

The *uniform* qualitative improvement for fixed $k\in\{3,4,5\}$ and $n>k$ already follows from [DW, Theorems 1.4 and 1.5]. Choose $c_k<\gamma<(3-\sqrt5)/2$. Theorem 1.5 gives $f_k\ge\gamma$ for all sufficiently large $M$. Among the remaining families, the denominators of $f_k$ are bounded, so the strictly positive differences $f_k-c_k$ have a positive lower bound. The contribution here is the sharp constants on the specified support ranges, the least support size for each bound, and the complete equality descriptions.

## 2. Traces, parents and a transversal

Fix a rank $k$, and put $d=d_k$ and $h=k-1$. Choose $h$ points of largest degree as the *head* $H$, breaking ties arbitrarily. The *low points* are $L=\Omega\setminus H$, with $b=|L|$ and $C=2^h$. The largest degree on $L$ equals $d$. For a projection onto a set of coordinates, the *fibre* over a trace is the collection of rows giving that trace.

Two facts about fibres will be used throughout. First, if $a_x$ is the number of rows with low trace $x$, then for any two realized traces $x,y$,

$$
  a_xa_y\le C a_{x\cup y}.
  \tag{4}
$$

Indeed, for their head patterns $\mathcal U,\mathcal V\subseteq2^H$, the Ahlswede–Daykin four-functions inequality [AD] gives $|\mathcal U||\mathcal V|\le|\mathcal U\wedge\mathcal V||\mathcal U\vee\mathcal V|$, where $\wedge$ and $\vee$ take all pairwise intersections and unions. The intersections have at most $C$ possible values. Each union occurs over $x\cup y$. The same proof works for any projection, with $C$ replaced by the number of possible patterns off the projection.

Second, consider the low columns $\mathcal C_j=\{A\in\mathcal F:j\in A\}$ and the set $\mathcal W$ of rows meeting $L$. Every column is contained in an inclusion-maximal low column. The points with maximal columns therefore meet every row of $\mathcal W$. Choose from these points an inclusion-minimal transversal $T$ of $\mathcal W$, and put $t=|T|$ and $q=b-t$. There is a row with trace $\{i\}$ on $T$ for each $i\in T$, since otherwise $i$ could be removed. Taking unions realizes all nonempty traces on $T$. The rows with empty $T$-trace are contained in $H$.

For a low point $j$, whenever some row misses $j$, let $P_j$ be the union of all rows missing $j$. This *parent* is a row, and for every $A\in\mathcal F$ one has

$$
  j\notin A\quad\Longleftrightarrow\quad A\subseteq P_j .
  \tag{5}
$$

In particular existing parents are distinct by separation. If $i\in T$ and $j\in L\setminus\{i\}$, maximality and separation give $\mathcal C_i\not\subseteq\mathcal C_j$. Thus $P_j$ exists and contains $i$. For each fixed $i\in T$, the $b-1$ parents with $j\ne i$, together with the whole-support row $\Omega$, give $d\ge b$. For $j\in L\setminus T$ all of $T$ lies in $P_j$. The full $T$-trace consequently has at least $q+1$ rows, including $\Omega$.

Reserve one row for each nonempty $T$-trace, and $q$ more for the full trace. If $e_S$ is the number of remaining rows with nonempty trace $S\subseteq T$, then

$$
 \begin{aligned}
 M&\le C+2^t-1+q+\sum_{S\ne\varnothing}e_S,\\
 \sum_{S\ni i}e_S&\le B:=d-2^{t-1}-q\qquad(i\in T).
 \end{aligned} \tag{6}
$$

Indeed, each $i$ belongs to $2^{t-1}$ nonempty traces and to all $q$ additional reserved rows. In particular $B\ge0$ and $\sum e_S\le tB$.

A second choice of reserved rows is useful for small $t$. If $|\mathcal W|>d$, each $j\in L$ is missed by some row of $\mathcal W$. All $b$ parents then meet $L$. Each $i\in T$ belongs to exactly $b$ of the $b$ parents and $\Omega$. Every other row of $\mathcal W$ uses at least one further incidence in $T$. Hence

$$
 M\le C+b+1+t(d-b)\qquad (|\mathcal W|>d).
 \tag{7}
$$

In the complementary case $|\mathcal W|=d$ one has $M\le C+d$. These are the only cases since some low point has degree $d$.

## 3. Bounding the number of rows by entropy

We need upper bounds on $M$ only when $f_k$ is at most the proposed sharp constant. Write $\operatorname{Ent}$ for entropy in nats, and $\eta(p)=-p\ln p-(1-p)\ln(1-p)$, with $0\ln0=0$. We use Sawin's entropy growth inequality in the form of [DW, Lemma 2.5]. If $X,Y$ are independent copies of a random set and every coordinate has inclusion probability at most $0<\beta<(3-\sqrt5)/2$, then

$$
 \operatorname{Ent}(X\cup Y)\ge\ell\,\operatorname{Ent}(X)
 \quad\text{for}\quad
 0<\ell\le\frac{\eta(2\beta-\beta^2)}{\eta(\beta)} .
 \tag{8}
$$

The coordinate condition concerns unconditional marginals. In particular, (8) also applies to the auxiliary distribution used below at rank three.

Suppose the traces under consideration have positive fibre sizes $a_x$ summing to $N$, and let $P(x)=a_x/N$. Then $\operatorname{Ent}(P)=\ln N-\mathbb E_P\ln a_x$. For any probability law $U$ on these traces and positive weights $w_i$, the tangent to $-u\ln u$ at $v=w_{a_x}/N$ gives

$$
 \operatorname{Ent}(U)\le\ln N+\mathbb E_P[w_{a_x}/a_x]-1-\mathbb E_U\ln w_{a_x}.
 \tag{9}
$$

Indeed, $-u\ln u\le v-u-u\ln v$ term by term. This estimate allows the entropy comparison to depend on the size of each fibre.

**Lemma 4.** Under the respective assumptions $f_3\le4/11$, $f_4\le4/13$ and $f_5\le5/22$, the corresponding bounds on $(M,d)$ are $(63,22)$, $(181,55)$ and $(149,33)$, componentwise.

### The fifth frequency

Use all low traces, $N=M$. Draw $X,Y$ independently from $P$, let $Q$ be the law of $X\cup Y$, and set $I=a_X$, $J=a_Y$, $V=a_{X\cup Y}$. Choose $\ell=31/25$, $w_i=(i+9)/5$ and $s_i=\ell\ln i+w_i/i$. Condition (8) holds at $\beta=5/22$. Combining (8) and (9) yields

$$
 (\ell-1)\ln M\le
 \mathbb E\big[(s_I+s_J)/2-1-\ln w_V\big].
 \tag{10}
$$

By (4), $IJ\le16V$. For all triples $1\le i,j,v\le16$ with $ij\le16v$, the expression inside (10) is less than $119/100$, which is less than $(\ell-1)\ln150$. The rational check is given in Appendix A. Thus $M\le149$ and $d\le\lfloor 5M/22\rfloor\le33$.

### The fourth frequency

Again use all low traces and denote the input and union laws by $P,Q$. Here $a_x\le8$. The collection $G=\{x:a_x\ge7\}$ is union-closed by (4), since $7^2>8\cdot6$. Thus $p=P(G)$ and $u=Q(G)$ satisfy $u\ge p^2$.

Partition the realized traces into $G$ and its complement, omitting empty groups. In group $j$ let $p_j,q_j$ be the respective masses and set $r_j=(\text{number of traces in group }j)/(Mp_j)$. Conditioning on the group and bounding entropy there by the logarithm of its cardinality gives

$$
 \operatorname{Ent}(Q)\le\ln M+\sum_j q_j\ln(p_jr_j/q_j).
$$

Take $\ell=56079/50000$, which satisfies (8) at $\beta=4/13$, and put

$$
 K=\tfrac65\ell\ln6,\qquad \epsilon=\ell\ln8-\tfrac78 K,\qquad z=K/7 .
$$

For $1\le i\le6$, the chord of the convex function $i\ln i$ between $1$ and $6$ gives $\ell i\ln i\le K(i-1)$. For $i=7,8$ the excess per row is at most $\epsilon>0$, since $\ell\ln i-(1-1/i)K$ increases on $[6,8]$. Summation gives

$$
 \ell\,\mathbb E_P\ln a_x\le K(1-\textstyle\sum_j p_jr_j)+\epsilon p.
$$

For $D(y,v)=y\ln(y/v)-y+v\ge0$, substitution in (8) now gives

$$
 (\ell-1)\ln M\le K-1-\ln K+\epsilon p
                    -\sum_j p_jD(q_j/p_j,Kr_j).
$$

If $p>z$, the group $G$ has $Kr_G\le z$ and $u/p\ge p$. Monotonicity in both arguments in this range gives $D(u/p,Kr_G)\ge D(p,z)\ge(p-z)^2/(2p)$. The last bound follows by integrating the second derivative $1/y\ge1/p$ on $[z,p]$. Thus the sum subtracted above is at least $(p-z)_+^2/2$, also for $p\le z$. Here $v_+=\max(v,0)$. Completing the square yields

$$
 (\ell-1)\ln M\le K-1-\ln K+\epsilon z+\epsilon^2/2
                     <(\ell-1)\ln182 .
 \tag{11}
$$

It follows that $M\le181$ and $d\le55$.

### The third frequency

Let $m$ be the number of rows with nonempty low trace. At most four rows have empty low trace, so $m\le M\le m+4$. Use only the nonempty traces to define $P(x)=a_x/m$. Let $Q$ be the union law of two independent samples from $P$. To apply (8), assign mass $r\in(0,1)$ to the empty trace and use $P$ for the remaining mass. Each low marginal of this new law is at most $(1-r)4(m+4)/(11m)$.

Let $X$ have the new law and $Z$ be the union of two independent copies. The probability of an empty output is $r^2$. Conditional on a nonempty output, the law is $U=uP+(1-u)Q$, where $u=2r/(1+r)$ is the conditional probability that exactly one input is nonempty. Consequently

$$
 \begin{aligned}
 \operatorname{Ent}(X)&=\eta(r)+(1-r)\operatorname{Ent}(P),\\
 \operatorname{Ent}(Z)&=\eta(r^2)+(1-r^2)\operatorname{Ent}(U).
 \end{aligned}
$$

Put $A=\ell/(1+r)$ and $s_i=A\ln i+w_i/i-u\ln w_i$. Draw $x,y$ independently from the nonempty-trace law $P$ and put $I=a_x$, $J=a_y$, $V=a_{x\cup y}$. Combining (8) for $X$ with (9) for $U$, with $N=m$, gives

$$
 \begin{aligned}
 (A-1)\ln m
 &\le\mathbb E\big[(s_I+s_J)/2-1-(1-u)\ln w_V\big]\\
 &\qquad+\frac{\eta(r^2)-\ell\eta(r)}{1-r^2}.
 \end{aligned} \tag{12}
$$

For any four vectors $g_i\in\mathbb Q^3$, independence gives $\mathbb E[g_I\cdot g_J]=\|\mathbb E g_I\|^2\ge0$. We may therefore bound the expectation in (12) above by

$$
 D_*=\max_{\substack{1\le i,j,v\le4\\ij\le4v}}
   \big[(s_i+s_j)/2-1-(1-u)\ln w_v+g_i\cdot g_j\big].
 \tag{13}
$$

In Appendix A we give thirteen choices of $r,\ell,w,g$. Their intervals cover every integer $m\ge60$. On each interval (8) holds for the largest permitted marginal, and the right side of (12), with $D_*$ in place of the expectation, is strictly less than the infimum of its left side. Hence $m\le59$, $M\le63$ and $d\le22$. This proves Lemma 4.

## 4. The third and fifth frequencies

First consider rank five and suppose $b\ge5$ and $5M\ge22d$. In (6), use $\sum e_S\le tB$ with $d\le33$ from Lemma 4. Only one triple $(d,t,q)$ can give a sufficiently large $M$. It is $(5,2,3)$, with $B=0$ and $M\le22$. The integer ranges and checks are in Appendix B. The assumed inequality forces $M=22$, and then $n=9$. All sixteen head-only rows are present and precisely six rows meet $L$. This proves the lower bound and fixes the parameters needed for classification.

At rank three assume $b\ge3$ and $4M\ge11d$. For $t\le2$ keep the same bound $tB$. For $t\ge3$ let $s=\max_{i\in T}e_{\{i\}}$ and let $E_1=\sum_{i\in T}e_{\{i\}}$. Fix $i$ attaining $s$. The singleton and two-point traces are proper subsets of $T$. Applying (4) to the projection onto $T$ gives, for $j\ne i$,

$$
 (1+s)(1+e_{\{j\}})\le2^{h+q}(1+e_{\{i,j\}}).
$$

The sum of the $e_{\{i,j\}}$ over $j\ne i$ is at most $B-s$. Summing the last display and using the trivial bound $E_1\le ts$ yields

$$
 E_1\le \min\left\{ts,\ s+
 \left\lfloor\frac{2^{h+q}(t-1+B-s)}{1+s}\right\rfloor-(t-1)\right\}.
 \tag{14}
$$

Each remaining row beyond the $E_1$ singleton rows uses at least two incidences. Thus $\sum e_S\le\lfloor(tB+E_1)/2\rfloor$. With $d\le22$, the only possibilities in Appendix B are

$$
 (d,t,q,s,M_{\max})=(4,3,0,0,11),\qquad (5,3,0,1,14).
$$

In the second case $M=14$ is necessary. The residual incidence budget is one at each of the three transversal points. To reach fourteen rows, three extra rows are needed, one on each singleton. Each singleton fibre has two rows and each two-point fibre has one. In each singleton fibre choose a head coordinate distinguishing its two rows. Two of the three fibres choose the same coordinate, since the head has only two points. Take a union of rows that both contain this coordinate, one from each of the two fibres. Taking instead a row from each fibre that misses it gives a different union with the same two-point trace. This is impossible.

In the first case $M=11$ is necessary. The four head-only rows and one row for each of the seven nonempty low traces exhaust $\mathcal F$. Union with $H$ fixes the low trace, so its unique row already contains $H$. This recovers (1) and proves both the lower bound and the uniqueness assertion at rank three.

## 5. The fourth frequency

Suppose $b\ge4$ and $13d\le4M$. By Section 2 and Lemma 4, $4\le b\le d\le55$. If $|\mathcal W|=d$, then $M\le8+d<13d/4$, a contradiction. Thus (7) applies. When $d=4$, it gives $b=4$ and $M\le13$. The assumed inequality forces equality, with all eight head-only rows and five rows meeting $L$. It remains to exclude $d\ge5$. For $t\le3$, (7) gives $M\le9+3d-2b\le3d+1<13d/4$. Since $2^{t-1}\le d$, it suffices to consider $4\le t\le6$.

### Incidences of singleton and larger traces

Write $n_S$ for the number of rows with trace $S$ on $T$, $a_i=n_{\{i\}}$, $n_{ij}=n_{\{i,j\}}$, $X=\sum_i a_i$ and $K_0=2^{3+q}$. In this section $a_i$ always refers to a singleton fibre on $T$. Define lower bounds $v_S$ in increasing order of $|S|$ by

$$
 v_{\{i\}}=a_i,\qquad
 v_S=\max_{i\in S}\left\lceil\frac{a_i v_{S\setminus\{i\}}}{K_0}\right\rceil
 \quad (|S|\ge2).
 \tag{15}
$$

Finally replace $v_T$ by $\max(v_T,q+1)$. Inequality (4) on the projection onto $T$ and the full-trace count in Section 2 give $n_S\ge v_S$. Consequently

$$
 \begin{aligned}
 1\le a_i&\le\min(K_0,d-q-2^{t-1}+1),\qquad
           \sum_{S\ni i}v_S\le d,\\
 (13-2t)d&\le32+2\left(X-\sum_{|S|\ge3}(|S|-2)v_S\right).
 \end{aligned} \tag{16}
$$

The first line reserves one row in each other incident trace and $q$ extra in the full trace. For the second line, twice the number of nonempty-trace rows equals their total incidences plus $X-\sum_{|S|\ge3}(|S|-2)n_S$. There are at most eight empty-trace rows, the incidence total is at most $td$, and $M\ge13d/4$. The pair fibres at each $i$ have the budget

$$
 \sum_{j\ne i}n_{ij}\le B_i:=d-a_i-\sum_{\substack{|S|\ge3\\i\in S}}v_S .
 \tag{17}
$$

### How much entropy must a pair fibre carry?

Use bits in the rest of this section and write $h_2=\eta/\ln2$. Choose a common order of the $3+q$ coordinates outside $T$. For a uniformly random row in singleton fibre $i$, let $p_{iu}$ be the probability of containing coordinate $u$, and let $e_{iu}$ be the entropy of that bit conditional on its earlier bits. Thus $0\le e_{iu}\le h_2(p_{iu})\le1$ and $\sum_u e_{iu}=\log_2 a_i$.

Fix $u\in L\setminus T$ with $e_{iu}>0$. There is a row in fibre $i$ containing $u$. If $u$ also occurs in singleton fibre $j\ne i$, it occurs on some row of every nonsingleton trace containing $i$ or $j$. Indeed, take the witness in the appropriate fibre and add witnesses for the other points of the trace. This accounts for $3\cdot2^{t-2}-2$ distinct nonsingleton rows, as well as at least one row in fibre $i$. Since the degree of $u$ is at most $d$, it follows that

$$
 \sum_{j\ne i}a_jp_{ju}\le D_0:=\max(0,d-3\cdot2^{t-2}+1).
$$

The inequality also holds if $u$ occurs in no other singleton fibre. Set $O_i=X-a_i$, $C_i=(O_i-D_0)_+$, $c_i=C_i/O_i$ and $R_{iu}=\sum_{j\ne i}a_j(1-p_{ju})$. We have $R_{iu}e_{iu}\ge C_i e_{iu}$ for every $u\in L\setminus T$.

Take independent rows from fibres $i,j$. Once the second row is given, their union determines the first row on every coordinate missed by the second. The entropy of this projection is at least the sum of $e_{iu}$ over the retained coordinates, by the chain rule and monotonicity under conditioning. The union has at most $n_{ij}$ possible values. Averaging over the second row, summing with weights $a_j$ and retaining the coordinates of $L\setminus T$ gives

$$
 \sum_{j\ne i}a_j\log_2 n_{ij}\ge C_i(\log_2 a_i-3)_+ .
 \tag{18}
$$

Here the head accounts for at most three bits.

To use some of those three bits as well, apply the binary entropy inequality [CL, Claim 3.1], with $\phi=(1+\sqrt5)/2$,

$$
 h_2(xy)\ge\tfrac{\phi}{2}\big(xh_2(y)+yh_2(x)\big)\qquad(0\le x,y\le1).
$$

Condition on both input histories up to coordinate $u$. Their conditional absence probabilities are independent random variables, and the product is the conditional absence probability of the union. The entropy conditioned on both histories is at most the entropy conditioned on the union history. Applying the chain rule and then independence gives a lower bound for $\log_2 n_{ij}$ by

$$
 \tfrac{\phi}{2}\sum_u\big((1-p_{ju})e_{iu}+(1-p_{iu})e_{ju}\big).
$$

After weighting by $a_ia_j$ and summing over ordered pairs $i\ne j$, the two terms agree. The resulting lower bound is $\phi\sum_{i,u}a_i R_{iu}e_{iu}$.

Restrict this nonnegative sum to $i$ in $I=\{i:a_i\ge8\}$. For a head coordinate $u$, the loss from replacing $R_{iu}e_{iu}$ by $C_i e_{iu}$ is at most $c_i\sum_{j\ne i}a_jp_{ju}h_2(p_{iu})$. Indeed, $C_i=c_iO_i$, $0\le c_i\le1$ and $(C_i-R_{iu})_+\le c_i\sum_{j\ne i}a_jp_{ju}$. Bounding $p_{ju}h_2(p_{iu})$ by one would allow a loss of $C_i$ at $i$. For a pair $i,j\in I$ we can improve the sum of the two allowances, since

$$
 p h_2(v)+v h_2(p)\le5/4\qquad (0\le p,v\le1).
 \tag{19}
$$

Appendix A gives a rational check on the unit square. The saving for that unordered pair, including weights, is at least $(3/4)a_ia_j\min(c_i,c_j)$ per head point. Summing over the three head points yields the second necessary inequality

$$
 \begin{aligned}
 \sum_{i\ne j}a_ia_j\log_2 n_{ij}\ \ge\ \phi\bigg[
 &\sum_i a_i C_i(\log_2 a_i-3)_+\\
 &+\tfrac94\sum_{\substack{i<j\\i,j\in I}}a_i a_j\min(c_i,c_j)\bigg].
 \end{aligned} \tag{20}
$$

It remains to bound the left sides without guessing individual pair sizes. Apply concavity of the logarithm to $n_{ij}/a_j$ with weights $a_j/O_i$, and use (17). This gives

$$
 \sum_{j\ne i}a_j\log_2 n_{ij}\le
 U_i:=\sum_{j\ne i}a_j\log_2 a_j+O_i\log_2(B_i/O_i).
 \tag{21}
$$

In (18) and (20) the left sides can now be replaced by $U_i$ and $\sum_i a_iU_i$, respectively. Both sides of the resulting tests are functions of $t,b,d$ and the sorted vector $(a_1,\ldots,a_t)$. Appendix B enumerates these data. Of the vectors satisfying (15)–(17), none passes both entropy tests. This excludes $d\ge5$ and proves the fourth-frequency bound.

## 6. Equality and small supports

### Equality at ranks four and five

The preceding arguments force $(h,b,M,d)=(3,4,13,4)$ or $(4,5,22,5)$. In either case all $2^h$ head-only rows occur and exactly $b+1$ rows meet $L$. Each low point is missed by at least one of the latter rows, since $d=b$. Thus all $b$ parents $P_j$ meet $L$. Their low traces are distinct. Indeed, if $P_i$ and $P_j$ had the same low trace, each would miss both points, so (5) would give both inclusions $P_i\subseteq P_j\subseteq P_i$, contrary to separation. Each parent misses its own point, whereas $\Omega$ misses none. These $b+1$ distinct traces exhaust the rows meeting $L$. Union with the row $H$ preserves each trace, so each of its rows contains $H$.

On $L$ define $j\le x$ when $\mathcal C_x\subseteq\mathcal C_j$. This is a partial order by separation. A point $x$ is missing from $P_j$ precisely when every row containing $x$ also contains $j$. The complements in $L$ of the $b+1$ traces are therefore $\varnothing$ and the principal up-sets $\uparrow j$. All are proper subsets of $L$, so the order has no least element. Closure under unions of traces is equivalent to closure of these complements under intersection. The intersection of two principal up-sets consists of all common upper bounds. It is empty or principal precisely under the least-upper-bound condition of Theorem 2.

Conversely, an order as in Theorem 2 yields distinct nonempty parent traces, and its intersection condition proves union closure of (3). A low point $x$ is missed by the parents indexed by $\downarrow x=\{j:j\le x\}$. These principal down-sets distinguish the low columns, and the degree of $x$ is $b+1-|\downarrow x|$. Its maximum is $b$, attained at any minimal element. Every head point has degree $2^{h-1}+b+1>b$. Thus an isomorphism must preserve the partition into head and low points, and the low columns recover the order. Every order isomorphism extends to an isomorphism of families. Appendix B counts ten orders on four points and thirty-eight on five points up to isomorphism. This proves Theorems 1 and 2.

### Exact values on smaller supports

For $b=1$ all rows meeting $L$ contain its unique point. Thus $M\le C+d$ and $f_k\ge1/(C+1)$, attained by $2^H\cup\{\Omega\}$. For fixed $b\ge2$ with $b^2\le C+b+1$, equations (5)–(7) give

$$
 f_k\ge \frac{b}{C+b+1}.
 \tag{22}
$$

Indeed $d\ge b$. If $|\mathcal W|=d$, use $d/(C+d)\ge b/(C+b)$. Otherwise (7) gives $M\le C+b+1+b(d-b)$. Multiplying by $b$ and using $b^2(d-b)\le(C+b+1)(d-b)$ proves (22). The construction (2) with these values of $h,b$ attains it. This covers rank three at $n=4$, rank four at $n=5,6$, and rank five at $n=6,7,8$. Together with Theorem 1 and the endpoint $b=1$, this proves every entry of Corollary 3 except the six-point third frequency.

### Six points at rank three

Take the two head coordinates in turn. On each pair of rows differing only in the chosen coordinate, move a lone lower row to the upper position. Writing the two layers as $V_0,V_1$, their new values are $V_0\cap V_1$ and $V_0\cup V_1$. The latter is the full projection and is union-closed. The former is union-closed since each old layer is, and mixed unions belong to the new upper layer. This operation preserves the number of rows over each low trace. It also preserves upward closure along a previously treated coordinate, since intersection and union preserve the inclusions between its layers.

We may now add all missing head-only rows. Taking a union with one of them only raises head coordinates, so closure is preserved. Low degrees stay fixed and the denominator can only increase. It suffices to find a low point of frequency at least $2/5$ in this enlarged family. The four layers on $L$ indexed by $\varnothing,\{h_1\},\{h_2\},H$ form union-closed families $E,A,B,D$ containing $\varnothing$, with $E\subseteq A,B\subseteq D$. The top layer $D$ realizes every low trace, has full support on the four low points, and separates them.

For each layer $V$ put $\sigma_i(V)=5d_V(i)-2|V|$, for $i\in L$. A low point of frequency at least $2/5$ exists precisely when $\sigma(E)+\sigma(A)+\sigma(B)+\sigma(D)$ has a nonnegative component. The finite check in Appendix B establishes this for every admissible quadruple. To see sharpness, split $L=L_1\sqcup L_2$ into pairs and take the layers $\{\varnothing\},2^{L_1},2^{L_2},2^L$, respectively. They give a separating union-closed family of $25$ rows, with head degrees $20$ and low degrees $10$. This is the instance of [DW, Example 4.3] with two blocks of three points. Corollary 3 follows.

## Appendix A. Entropy certificates

All numerical tests in this appendix reduce to rational arithmetic. Here is one choice of enclosures. Reduce a positive rational to $x=2^a y$, $1\le y\le2$, and use $\ln x=a\ln2+\ln y$, reversing interval endpoints when multiplying by a negative number. Put $z=(y-1)/(y+1)$. Lower and upper bounds for $\ln y$ are $s$ and $s+\rho$, where

$$
  s=2\sum_{j=0}^{13}\frac{z^{2j+1}}{2j+1},
  \qquad \rho=\frac{2z^{29}}{29(1-z^2)} .
  \tag{23}
$$

This follows by bounding the tail of the positive series for $2\operatorname{atanh}z$. Use $y=2$ for $\ln2$. Compute $\eta(p)$ as $p\ln(1/p)+(1-p)\ln(1/(1-p))$ with exact endpoint values. To check an entropy growth factor, test $\beta^2-3\beta+1>0$ with $0<\beta<1$, and compare an upper bound on $\ell\eta(\beta)$ with a lower bound on $\eta(2\beta-\beta^2)$.

**Rank five.** Set $\beta,\ell,w_i,s_i$ as in (10). Loop over $1\le i,j,v\le16$, omit $ij>16v$, and take the largest upper bound on $(s_i+s_j)/2-1-\ln w_v$. It is less than $119/100$. Check $119/100<(\ell-1)\ln150$ using the lower bound for $\ln150$. Alternatively, [DW, Theorem 2.6] at $\beta=5/22$ gives $M\le233$ and $d\le52$. The same cap follows from (9) with constant weights $w_i=93/25$ and $\ell=125786/100000$, by checking $\max_i(\ell\ln i+w_i/i-1-\ln w_i)<(\ell-1)\ln234$. In the weak integer test of Appendix B, this larger range gives $5{,}404$ triples and the same unique survivor.

**Rank four.** Use (23) on the constants in (11), checking $\epsilon>0$ and the growth condition at $4/13$. In $(\ell-1)\ln182-(K-1-\ln K+\epsilon K/7+\epsilon^2/2)$ the lower bound exceeds $1/5000$. To verify (19), divide $[0,1]$ into $128$ equal closed intervals. For interval $i$, indexed from zero, let $u_i=(i+1)/128$ and let $v_i$ be its point nearest $1/2$. By the monotonicity of binary entropy on either side of $1/2$, take $H_i$ to be an upper bound on $\eta(v_i)/\ln2$ from (23), rounded up to the next multiple of $10^{-6}$. For all $0\le i,j<128$, $u_iH_j+u_jH_i<1248/1000<5/4$. These rectangles include the boundary of the square.

**Rank three.** The following data specify (12)–(13). Intervals are inclusive. If $a$ is the left endpoint and $e$ the right endpoint, use $\beta=(1-r)4(a+4)/(11a)$, the largest marginal bound on that interval. The tuple $W$ in the table is $10^5(w_1,w_2,w_3,w_4)$. Each entry in the last column is a strict lower bound on $10^6$ times the gap between the infimum of the left side of (12) and the upper bound for its right side.

| $a$ | $e$ | $100r$ | $10^5\ell$ | $W$ | Gap |
|---:|---:|---:|---:|:---|---:|
| 60 | 60 | 23 | 113659 | $(127408,157037,236640,259225)$ | 617 |
| 61 | 62 | 24 | 114356 | $(126590,156238,236976,261198)$ | 275 |
| 63 | 64 | 22 | 113163 | $(128353,157944,236723,257675)$ | 169 |
| 65 | 67 | 22 | 113255 | $(128403,157996,236923,257873)$ | 64 |
| 68 | 71 | 22 | 113383 | $(128472,158067,237200,258149)$ | 441 |
| 72 | 77 | 22 | 113538 | $(128555,158153,237533,258481)$ | 304 |
| 78 | 86 | 22 | 113740 | $(128663,158267,237967,258915)$ | 103 |
| 87 | 99 | 20 | 112724 | $(130615,160097,238017,255794)$ | 454 |
| 100 | 121 | 19 | 112385 | $(131720,161127,238366,254611)$ | 41 |
| 122 | 161 | 17 | 111491 | $(133889,163088,238481,251794)$ | 46 |
| 162 | 251 | 14 | 110047 | $(137288,166099,237251,247399)$ | 40 |
| 252 | 614 | 10 | 108067 | $(142217,170403,234912,241593)$ | 57 |
| 615 | $\infty$ | 4 | 104973 | $(150609,177145,233203,233206)$ | 6844 |

The four vectors for each interval have the following integer numerators.

| $a$ | $10^5g_1$ | $10^5g_2$ | $10^5g_3$ | $10^5g_4$ |
|---:|:---|:---|:---|:---|
| 60 | $(28343,-6911,-1120)$ | $(8134,5900,4144)$ | $(-32021,-19138,4864)$ | $(-36394,8875,1438)$ |
| 61 | $(28073,-6796,-1134)$ | $(7661,5556,3903)$ | $(-32341,-19160,4877)$ | $(-36636,8869,1480)$ |
| 63 | $(28726,-7062,-1102)$ | $(8636,6264,4400)$ | $(-31535,-19129,4849)$ | $(-36050,8862,1383)$ |
| 65 | $(28784,-7079,-1100)$ | $(8652,6275,4408)$ | $(-31456,-19136,4847)$ | $(-36009,8856,1375)$ |
| 68 | $(28864,-7103,-1096)$ | $(8674,6291,4419)$ | $(-31346,-19145,4844)$ | $(-35951,8847,1365)$ |
| 72 | $(28960,-7132,-1092)$ | $(8701,6311,4433)$ | $(-31214,-19156,4842)$ | $(-35883,8837,1353)$ |
| 78 | $(29087,-7171,-1086)$ | $(8737,6336,4451)$ | $(-31041,-19170,4838)$ | $(-35792,8824,1336)$ |
| 87 | $(29802,-7464,-1046)$ | $(9723,7052,4953)$ | $(-30122,-19147,4827)$ | $(-35094,8790,1232)$ |
| 100 | $(30246,-7638,-1019)$ | $(10239,7426,5216)$ | $(-29539,-19141,4827)$ | $(-34658,8753,1168)$ |
| 122 | $(30966,-7914,-984)$ | $(11229,8144,5720)$ | $(-28603,-19100,4837)$ | $(-33856,8653,1076)$ |
| 162 | $(31920,-8095,-993)$ | $(12658,9180,6448)$ | $(-27810,-18916,4878)$ | $(-32659,8283,1016)$ |
| 252 | $(32954,-8193,-1092)$ | $(14489,10508,7381)$ | $(-27104,-18602,4942)$ | $(-30913,7686,1024)$ |
| 615 | $(33780,-8412,-1171)$ | $(16882,11800,8423)$ | $(-25428,-18382,5026)$ | $(-27832,6931,965)$ |

For each row, verify (8) at $\beta$ and form $u,A,s_i$ as in Section 3. In (13) take upper endpoints for $A\ln i$ and lower endpoints for the logarithms of weights that are subtracted. Add the upper bound on $[\eta(r^2)-\ell\eta(r)]/(1-r^2)$. Compare this result with a lower bound on $(A-1)\ln a$ if $A\ge1$, and on $(A-1)\ln e$ if $A<1$. In the latter case use the *upper* endpoint for $\ln e$ before multiplying. The last interval has $A>1$. The thirteen integer intervals are consecutive, and their smallest certified gap exceeds $40/10^6$.

## Appendix B. Finite counts and orbit enumeration

### The residual incidence table

The following loops use inclusive integer ranges. A negative upper limit for $q$ gives an empty range. Write $\alpha$ for the proposed lower bound, $b_0$ for the least allowed number of low points, and $d_{\max}$ for the cap from Lemma 4.

~~~text
for d = 1,...,d_max:
  for t >= 1 with 2^(t-1) <= d:
    for q = max(0,b0-t),...,d-2^(t-1):
      B = d-2^(t-1)-q
      if using (14) and t >= 3:
        for s = 0,...,B:
          take E1 equal to the upper bound in (14)
          test R = floor((t*B+E1)/2)
      else:
        test R = t*B once
~~~

To test $R$, form $M_{\max}=2^h+2^t-1+q+R$ and retain the tuple if $\alpha M_{\max}\ge d$. At rank three use $(h,b_0,d_{\max},\alpha)=(2,3,22,4/11)$ and (14). The $2{,}514$ tuples leave precisely $(d,t,q,s,M_{\max})=(4,3,0,0,11),(5,3,0,1,14)$. At rank five use $(4,5,33,5/22)$ and the weak bound. The $1{,}775$ tuples leave only $(d,t,q,M_{\max})=(5,2,3,22)$.

### The fourth-frequency table

For $4\le t\le6$, $5\le d\le55$ and $t\le b\le d$, put $q=b-t$ and enumerate nondecreasing positive integers $a_1,\ldots,a_t$ up to $\min(2^{3+q},d-q-2^{t-1}+1)$. First apply the second line of (16) with the preliminary values $v_S=1$ for $|S|\ge3$, except $v_T=q+1$. This is a lower bound on $X$ and can be used while generating the vectors. For the vectors retained, compute (15), impose both lines of (16) and compute the $B_i$ in (17). They satisfy $B_i\ge t-1$ by the incidence test. The counts at the three stages are as follows.

| $t$ | After preliminary test | After incidence tests | After (18), (20), (21) |
|---:|---:|---:|---:|
| $4$ | $207{,}419$ | $2{,}146$ | $0$ |
| $5$ | $6{,}059{,}707$ | $522{,}368$ | $0$ |
| $6$ | $73{,}556$ | $1$ | $0$ |

The last column can be reproduced entirely with integers. For $\delta=4096$, set $l_j=\operatorname{bitlength}(j^\delta)-1$ and $u_j=l_j+\mathbf1_{\{j\text{ is not a power of two}\}}$ for positive integers $j$. These bound $\delta\log_2 j$ below and above. For each surviving vector compute

$$
 U'_i=\sum_{j\ne i}a_j u_{a_j}+O_i(u_{B_i}-l_{O_i}),
 \qquad L'_i=C_i\max(0,l_{a_i}-3\delta).
$$

If some $U'_i<L'_i$, discard the vector by (18). Otherwise compute

$$
 R'=\sum_i a_iL'_i+
 \sum_{\substack{i<j\\i,j\in I}}
 \left\lfloor \tfrac94\delta a_i a_j\min(C_i/O_i,C_j/O_j)\right\rfloor .
$$

Discard if $1000\sum_i a_iU'_i<1618R'$, using $\phi>1618/1000$ in (20). Every rounding here enlarges the set that can survive. These instructions account for all $6{,}340{,}682$ vectors in the first column of counts.

### Counting the equality types

Represent a subset of $b$ labelled low points by its binary mask, and put $F=2^b-1$. Choose $b$ distinct masks from $1,\ldots,F-1$ and adjoin $F$. Keep a choice if its rows are closed under bitwise OR, its $b$ incidence columns are distinct, and the maximum column size is $b$. A survivor gives the low part of an equality family by adjoining the head as in Section 6. Conversely Section 6 shows that every equality family occurs. Take the lexicographically least sorted tuple of proper masks over the $b!$ point permutations as the canonical representative, and count distinct representatives.

| $b$ | Choices tested | Labelled survivors | Isomorphism classes |
|---:|---:|---:|---:|
| $4$ | $1{,}001$ | $137$ | $10$ |
| $5$ | $142{,}506$ | $2{,}696$ | $38$ |

One can check the counts directly from Theorem 2 as well. Assign to each unordered pair one of the three relations $<$, $>$ or incomparability. Adjoin the reflexive pairs, discard nontransitive relations and orders with a least element, and test that each intersection of two principal up-sets is empty or principal. Canonicalize the collection of up-sets under point permutations. This gives the same labelled and unlabelled counts.

### The six-point layer calculation

Represent a layer on four low points by a $16$-bit mask $v$, with bit $s$ recording membership of the subset encoded by $s$. Enumerate $0\le v<2^{16}$ with bit zero set, keeping $v$ exactly when all pairs of present subsets have their bitwise OR present. There are $2{,}480$ layers. Precompute each score vector $\sigma(v)$ from Section 6. The following procedure tests the required component inequality. Layer inclusions in the loops are inclusive.

~~~text
for each full-support separating top layer D:
  for each layer E contained in D:
    S = the distinct scores of layers V with E contained in V contained in D
    retain in S only the componentwise minimal score vectors
    for each unordered pair a,b in S, allowing a=b:
      check max_i (score(E)[i]+a[i]+b[i]+score(D)[i]) >= 0
~~~

Replacing either middle score by a componentwise smaller one can only make the test harder. There are $319{,}281$ intervals $[E,D]$ and $24{,}477{,}473$ unordered score pairs tested in total. Each pair passes.

## Appendix C. Scope of formal verification

The Lean 4 formalizations for ranks three, four and five establish the universal integer inequalities $4M\le11d_3$, $4M\le13d_4$ and $5M\le22d_5$ with the support hypotheses of Theorem 1. Each also verifies one extremizing family. The checked declarations for the three main theorems are free of `sorry` and depend only on the three standard axioms `propext`, `Classical.choice` and `Quot.sound`. The builds used no `native_decide`. All three use finite sets of finite sets, separation on their union, and ranks counted with ties.

The rank-four formal proof takes a shorter numerical route. A weighted certificate using all eight fibre sizes gives $M\le99$ and $d\le30$, followed by a four-variable integer check. Section 5 gives the paper proof using (11) and the singleton-fibre entropy estimates. The rank-four declaration is `NagelRank.fourth_frequency`. The rank-five declaration is `NagelRank.Five.fifth_frequency`, and its checked example is `equalityFamily_spec`.

At rank three, `NagelRank.Three.third_frequency` checks the full bound and `NagelRank.Three.third_equality` proves the equality structure. The formal proof adds a rational slope for each of the thirteen intervals, checks the entropy-growth inequalities and excludes the remaining 14-member case. The rank-four and rank-five equality classifications use the written arguments and the finite orbit counts. [Rank-three formal proof](../fourth-rank/lean/ThirdRank/Main.lean) · [Reproduction](../fourth-rank/lean/README.md)

## References

- [AD] R. Ahlswede and D. E. Daykin, *An inequality for the weights of two families of sets, their unions and intersections*, 1978, pp. 183–185. [Original article](https://noah.nrw/ubbihs/content/titleinfo/5106477)
- [CL] Z. Chase and S. Lovett, arXiv:2211.11689, Claim 3.1. [Preprint](https://arxiv.org/abs/2211.11689)
- [DW] Das and Wu, arXiv:2412.03862v3, Theorems 1.4, 1.5 and 2.6, Lemma 2.5, and Example 4.3. [Preprint](https://arxiv.org/abs/2412.03862v3)
- [FR] V. Falgas-Ravry, arXiv:1101.2589, Section 2. [Preprint](https://arxiv.org/abs/1101.2589)
- [N] Nagel, arXiv:2208.03803, 2022, Question 2.3. [Preprint](https://arxiv.org/abs/2208.03803)
