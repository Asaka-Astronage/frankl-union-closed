# Maximum point frequency in intersecting union-closed families

**Working proof.** For a nontrivial finite union-closed family $F$ of distinct sets, let $p(F)$ be the largest fraction of members containing a single point, and let $\alpha=\inf_F p(F)$. For every fixed integer $r\ge 2$, the infimum remains $\alpha$ when restricted to families in which any $r$ members have nonempty common intersection. Repetitions are allowed when choosing the $r$ members.

In particular, Frankl's half-frequency conjecture is equivalent to its restriction to pairwise-intersecting union-closed families. This addresses the best universal constant in Nagel's Question 3.18. The value of $\alpha$ remains open. [Nagel, Question 3.18](https://arxiv.org/pdf/2208.03803v2#page=17)

## Construction for any intersection order

Let $F$ have ground set $U=\bigcup F\ne\varnothing$ and $N=|F|$. Closure under union gives $U\in F$. Fix a prime $q$, and index disjoint copies of $U$ by the one-dimensional subspaces of $\mathbb F_q^{r+1}$. There are $v=(q^{r+1}-1)/(q-1)$ blocks. Each hyperplane contains $w=(q^r-1)/(q-1)$ blocks, and any $r$ hyperplanes have a common block by the codimension bound.

Use the words of $F^v$ as sets on these disjoint blocks. Keep a word if all the blocks of some hyperplane carry the full set $U$. Call such a hyperplane a witness. The union of any two kept words stays in the family because a witness for either word survives. Given any $r$ kept words, choose a witness for each. A block common to those witnesses carries $U$ in every word, so the $r$ sets meet.

Take a uniform kept word and fix a block $j$. After all other block entries have been specified, there are two possibilities with positive conditional probability.

- If a witness avoids $j$, all $N$ entries at $j$ are allowed and equally likely.
- If every witness includes $j$, the entry at $j$ must be $U$.

The second event has probability $\theta$ independent of $j$, since the linear automorphisms of $\mathbb F_q^{r+1}$ act transitively on the blocks and preserve the uniform law on kept words. For every word, the intersection of its witnesses has at most $w$ blocks. Thus $v\theta\le w$. The original frequency $p_x$ of each $x\in U$ becomes
$$
p'_x=p_x+(1-p_x)\theta,\qquad 0\le\theta\le w/v<1/q
$$
in every copy of $U$. Given any $p>\alpha$, take $F$ with $p(F)<p$ and choose a prime $q$ so large that $p(F)+(1-p(F))/q<p$. Then the output has maximum frequency below $p$. Since the restricted class is contained in the general class, their infima are equal.

## Growing intersection order

Fix $F$ and $q$ as above and let $r$ grow. The number of points is $n=|U|(q^{r+1}-1)/(q-1)$, so $r=\log n/\log q+O(1)$. For any $p>\alpha$, this gives a sequence of families with maximum frequency below $p$ in which every $\lfloor c\log n\rfloor$ members meet for some $c>0$. For any family with maximum frequency at most $p<1$, the expected size of the intersection of $r$ independent uniform members is $\sum_x p_x^r\le np^r$. If every such intersection is nonempty, then $1\le np^r$. Thus logarithmic order is the largest possible order of growth at fixed $p<1$.

## A shorter construction for pairs

If the starting family contains the empty set, first take its $s$-fold product and delete the single all-empty word. For $N\ge2$, this multiplies each frequency by $1/(1-N^{-s})$, which tends to $1$. The resulting family remains union-closed. Call the empty-set-free family $V$ and write $b=|V|$.

Keep those words in $V^t$ with at least one block equal to the full ground set of $V$. The family is union-closed. Two words intersect because at a full block of the first word, the second has a nonempty entry. There are $b^t-(b-1)^t$ kept words. For a point of degree $d$ in $V$, its degree in each block is $d b^{t-1}-(d-1)(b-1)^{t-1}$. The frequency approaches $d/b$ as $t$ grows, and equal degrees in $V$ remain equal. If $V$ is already $k$-wise intersecting, the same construction is $(k+1)$-wise intersecting: choose a full block from one word and apply the hypothesis to the other $k$ entries there.

## Checks and related work

The proof is elementary. The small-case checks use integer and rational arithmetic and can be run using Python 3.10 or later. They verify the product counts on all 100 union-closed families on exact ground sets of size one through three, and the projective construction for nine small parameter choices. A second implementation checks the pairwise construction on seeded examples. The proof has yet to be formalized in Lean or peer reviewed.

~~~sh
python3 -B verify_intersect.py
python3 -B verify_projective.py
python3 -B verify_pairwise_independent.py
~~~

Nagel used projective planes as examples for the general intersecting-family estimate following Theorem 3.17. Question 3.18 adds union closure. Question 3.16 asks for a large intersecting subfamily inside a given family, while the construction here produces a family on a new ground set. [Answer to Question 3.16](../nagel-3-16/README.md) Hu–Shi–Zhou's equivalence with Nagel's conjecture concerns the separate ranked-frequency question. A search of the literature, GitHub and Palomar did not identify an earlier result giving the same infimum for intersecting union-closed families. Priority remains unconfirmed. [Nagel, Questions 3.16 and 3.18](https://arxiv.org/pdf/2208.03803v2#page=16) · [Hu–Shi–Zhou, Proposition 3.1](https://arxiv.org/pdf/2507.11008v2#page=4)
