# From polynomial size to a frequency bound in union-closed families

Working note, 30 November 2026. Codex developed the argument. Claude and ChatGPT checked the written proof separately. Expert review and Lean verification are pending.

Let $\rho$ be the infimum of the maximum single-element frequency over finite union-closed families containing a nonempty set. Compute frequencies with the uniform distribution on the distinct members. The ground set is the union of all members.

**Theorem.** Fix $D,E>0$. Suppose that for arbitrarily large $n$ there is a union-closed family $\mathcal F$ on $n$ elements with $M\le n^E$ members, every member has size at least $n/2-D$, and every element has frequency at most $1/2$. Then

$$
\rho \le \frac{E}{2E+1}.
$$

For $E=3$, this gives a finite union-closed family with all element frequencies strictly below each prescribed $c>3/7$. Attainment at $c=3/7$ is undetermined. The size condition applies to every member. One may apply the theorem to the family of nonempty members if their frequencies satisfy the stated bound. The existence of input families in the cubic case remains open. Frankl’s conjecture remains open.

## Splitting the input family

Set $k=n/2-D$. Let $p_i$ be the input frequency at element $i$ and $\delta_i=1/2-p_i$. Then $\sum_i\delta_i\le D$ and $\sum_{F\in\mathcal F}(|F|-k)\le DM$.

For an integer $s\ge1$, let $\nu_i(s)$ be the largest size of a matching between rows that differ at coordinate $i$ and have Hamming distance at most $s$. Here a row is the indicator vector of a member of $\mathcal F$. We claim that

$$
\sum_i \nu_i(s) \le sM\log_2(M)/2.
$$

Fix one matching for each coordinate and read the coordinates in a uniformly random order. An edge of the $i$th matching has both ends in the same prefix before $i$ with probability $1/d$, where $d$ is its Hamming length. For a fixed order, the number of such edges in each prefix is at most the smaller next-bit count there. The binary entropy inequality $h_2(p)\ge2\min(p,1-p)$ bounds the total at $i$ by $M H_2(X_i\mid X_{<i})/2$ for a uniform row $X$. Sum by the chain rule and take expectations. Each edge of length at most $s$ contributes at least $1/s$, giving the claim.

Take $s=\lfloor n/(\log n)^2\rfloor$. Some coordinate $i$ has

$$
\nu_i(s)/M+\delta_i\le (s\log_2(M)/2+D)/n=o(1).
$$

By Kőnig’s theorem, deleting a vertex cover of size $\nu_i(s)$ leaves classes $U,V$ each of size $(1/2+o(1))M$ with every cross pair at distance greater than $s$. Its union has size greater than $k+s/2$. Let $K=\{F\in\mathcal F: |F|\ge k+s/2\}$, so $h=|K|\le 2DM/s$ and $K$ contains the full ground set for large $n$.

Take $A=(\uparrow U)\cup K$ and $B=(\uparrow V)\cup K$, with upward closures relative to $\mathcal F$. Any row above both a row from $U$ and a row from $V$ lies in $K$, so $A\cap B=K$. Upward closure gives $A\vee B\subseteq K$, and every member of $K$ is its own union with itself. The union $A\cup B$ omits at most $\nu_i(s)$ rows of $\mathcal F$. Therefore $a=|A|$ and $b=|B|$ satisfy

$$
a,b=(1/2+o(1))M,\qquad h/M\le n^{-1+o(1)},\qquad
p_A(j)+p_B(j)\le 1+o(1)
$$

uniformly in $j$. Indeed the sum of the two counts at $j$ is at most $p_jM+h$, and both sizes are at least $(1/2-o(1))M$.

## Products and mixed unions

Fix a positive rational $\delta<1/(2E+1)$ and write $\delta=e/r$ with positive integers $u,e$ and $r=2u+e$. Form a list with $u$ copies each of $A,B$ and $e$ copies of $O=\{\varnothing\}$. Use one block for each of the $T=r!$ permutations of the positions, including permutations that produce identical lists. Distinct blocks use disjoint copies of the ground set.

For each position $j=1,\dots,r$, form the product family $P_j$ by choosing one row in each block from the family designated by the letter at position $j$. These families are union-closed and have common size $N=(ab)^{uT/r}=\Theta(M^{(1-\delta)T})$ for fixed $u,e,r$.

Fix $q\ge2$ selected positions. Let $v_q$ be the probability of seeing only $O$ and $w_q$ the probability of seeing both $A$ and $B$ in a uniformly chosen block. The number of distinct unions using these positions is at most

$$
M^{(1-v_q)T}(h/M)^{w_q T}.
$$

The block contributes one choice if all letters are $O$, at most $M$ if exactly one nonempty family occurs, and at most $h$ if both occur. Sampling the selected positions is ordered sampling without replacement.

We have $w_q\ge(u/e)(\delta-v_q)$. For $0\le j\le q-2$, the disjoint events starting with $j$ copies of $O$ followed by $A,B$ in either order contribute to $w_q$. The corresponding term in $\delta-v_q$ starts with $j+1$ copies of $O$ followed by the first non-$O$ letter. Their probabilities share the factor $(e)_j/(r)_j$ and denominator $(r-j)(r-j-1)$, with numerators $2u^2$ and $2u(e-j)$, respectively. The first is at least $u/e$ times the second, including at $j=e$. Terms with $j>e$ vanish.

Since $u/e=(1-\delta)/(2\delta)>E$ and $\delta-v_q>0$, the number of these mixed unions divided by $N$ is

$$
O\bigl(M^{(\delta-v_q)T}n^{-w_qT+o(1)}\bigr)
\le n^{T(E(\delta-v_q)-w_q)+o(1)}=o(1).
$$

The number of choices of positions is fixed. Unions using a single $P_j$ stay inside it. Each intersection of two product families lies in the corresponding mixed unions, so the union closure $G$ of all $P_j$ has $rN+o(N)$ distinct members. At a point in a single block, the total count in the $P_j$ with multiplicity is $Nu(p_A(i)+p_B(i))$. The mixed unions add at most $o(N)$ to each count. Thus the maximum frequency in $G$ is at most $u/r+o(1)=(1-\delta)/2+o(1)$. For any fixed rational $\delta$ chosen as above we get $\rho\le(1-\delta)/2$. Let $\delta$ increase to $1/(2E+1)$ to obtain the theorem.

## Finite checks and related work

Run the linked script with Python 3 and its standard library. It checks 40,950 instances of the sampling inequality in exact arithmetic, compares selected permutation tables, and constructs a 94-member product closure in a toy case. [Reproduction code](verify_frequency_transfer.py)

The proof uses the entropy chain rule, as in the work on union-closed families initiated by Gilmer. The product argument controls the number of distinct mixed unions. The universal frequency lower bounds of Gilmer, Sawin and Pebody, and Chase–Lovett’s result for approximately union-closed families, have different hypotheses and conclusions. The searches for this note found no earlier statement of the same transfer. Priority is undetermined. [Gilmer](https://arxiv.org/abs/2211.09055) · [Sawin](https://arxiv.org/abs/2211.11504) · [Pebody](https://arxiv.org/abs/2211.13139) · [Chase–Lovett](https://arxiv.org/abs/2211.11689)
