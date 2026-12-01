# Large intersecting subfamilies of union-closed families

Every inclusion-maximal intersecting subfamily $E$ of a finite union-closed family $F$ with a nonempty member has $|E|\ge\lceil |F|/2\rceil$. This answers Nagel's Question 3.16 as a direct application of Ahlswede and Daykin's 1979 Theorem 2. The maximum size of an intersecting subfamily equals $|F|/2$ precisely when $F$ consists of all unions of blocks of a partition of its ground set. The half bound is verified in Lean. The equality case has a paper proof. [Nagel, Question 3.16](https://arxiv.org/pdf/2208.03803v2#page=16) · [Ahlswede–Daykin, Theorem 2](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/28.pdf#page=1)

Here intersecting means that any two members meet, allowing a member to be chosen twice. In particular an intersecting family cannot contain the empty set.

## The half bound

Put $U=\bigcup F$. For two families $A,B$ on $U$, write $A\vee B=\{X\cup Y:X\in A,\ Y\in B\}$. If each $X\in A$ has a disjoint partner in $B$, then $|A\vee B|\ge |A|$. To obtain this from Ahlswede–Daykin, take $S=U\setminus X$ and $T=Y$. The hypotheses $T\subseteq S$ and $X\cap Y=\varnothing$ are equivalent, and $S\setminus T=U\setminus(X\cup Y)$. [The original paper](https://doi.org/10.1112/blms/11.1.49)

A maximal intersecting $E\subseteq F$ is nonempty. Each member outside $E$ has a disjoint partner in $E$ by maximality, with any member of $E$ serving for the empty set. Also, every superset in $F$ of a member of $E$ belongs to $E$. Union closure and the two-family inequality give
$$
|F\setminus E|\le |(F\setminus E)\vee E|\le |E|.
$$

## Equality for the maximum

For $X\in F$, let $p(X)$ be the union of all members of $F$ disjoint from $X$, with an empty union interpreted as the empty set. There is a permutation $\sigma$ of $F$ such that $p(X)\subseteq\sigma(X)$ for every $X$. In Hall's theorem take the neighbors of $X$ to be the members containing $p(X)$. If some $X$ in a nonempty test family $T$ has $p(X)=\varnothing$, its neighborhood is all of $F$. Otherwise the neighborhood of $T$ contains $T\vee\{p(X):X\in T\}$. This family has at least $|T|$ members by Ahlswede–Daykin, since each $X$ is disjoint from $p(X)$.

Suppose the maximum size of an intersecting subfamily is $|F|/2$. Every maximal intersecting $E$ has that size. For each $X\notin E$, the set $\sigma(X)$ contains a disjoint partner of $X$ from $E$, so $\sigma(X)\in E$. Since $\sigma$ is a permutation and the two parts have equal size, it exchanges $E$ and $F\setminus E$. If $X$ met $\sigma(X)$, both would belong to some maximal intersecting subfamily, which is impossible. Thus $\sigma(X)$ is disjoint from $X$, so $\sigma(X)=p(X)$ and $p$ is injective.

Every member disjoint from $X\cup p(X)$ is both contained in and disjoint from $p(X)$. Hence $p(X\cup p(X))=\varnothing=p(U)$. Both inputs belong to $F$, and injectivity gives $X\cup p(X)=U$. Consequently $F$ is complement-closed and union-closed. It is a finite Boolean algebra of subsets of $U$ whose atoms form the required partition. Conversely, an intersecting subfamily of a Boolean algebra can use at most one set from each complementary pair, and the members containing a fixed point attain half.

## Verification

The Lean file proves the two-family inequality, the disjoint-partner property of inclusion-maximal intersecting subfamilies, the half bound `nagel_316` and Nagel's existence statement `nagel_316_exists`. All four statements depend on `propext`, `Classical.choice` and `Quot.sound`. The C++ census tests both the half bound and the equality classification on all labeled families of exact support through five points. At five points it checks 2,747,402 union-closed families and 12,235,682 inclusion-maximal intersecting subfamilies. [Lean source](Nagel316.lean) · [Finite census](verify_nagel.cpp)

With Elan installed, run these commands from this directory. The Lean project pins Lean 4.37.0-rc1 and the Mathlib commit in its manifest.

~~~sh
lake exe cache get
lake env lean Nagel316.lean
c++ -O3 -std=c++17 verify_nagel.cpp -o verify_nagel
./verify_nagel
~~~

The checked sources did not yield an earlier statement of the application to Question 3.16 or of the equality classification. Priority remains unconfirmed. Nagel's next question concerns the maximum point frequency when the whole family is intersecting. [Nagel, Question 3.18](../intersecting-union-closed/README.md)
