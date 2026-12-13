# Mixtures, a failed induction and a surviving fibre estimate

This note records what the [counterexample to Note 62](../../generator-restrictions/resampling-and-generators/afternoon/correction-62/README.md) implies for a proposed induction. In this note $D$ is nonempty and union-closed, and a nonempty $U$ is admissible if $D\vee U\subseteq U$. Write $y_i$ for conditional entropies in the indicated order. Let $d_i$ be the marginal under the uniform law on $D$.

## A dual formulation

For fixed $D$ and a fixed order $1,\ldots,n$, consider all admissible $U$. Write $q_i(U)$ for absence probabilities. The following two assertions are equivalent.

1. For every random mixture $U\mid K=k$ uniform on an admissible family $U_k$, with average absence probabilities $q_1\le\cdots\le q_n$, one has
   $$
   \sum_i d_i H(U_i\mid U_{<i},K)\ge\sum_i q_i y_i(D).
   $$
2. There exist $\lambda_i\ge0$ with $\lambda_0=\lambda_n=0$ such that $w_i=y_i(D)+\lambda_{i-1}-\lambda_i$ satisfy
   $$
   \sum_i d_i y_i(U)\ge\sum_i q_i(U)w_i
   $$
   for every admissible family, in the fixed order regardless of its marginals.

Indeed the weighted right side exceeds the original right side by $\sum_{i<n}\lambda_i(q_{i+1}-q_i)$ after averaging over any ordered mixture. Conversely minimize the unshifted gap over the finite simplex of mixing weights with the stated order constraints. The dual subtracts this same nonnegative correction from each column's gap and maximizes the minimum corrected gap. The all-ones singleton gives feasibility and finite LP duality gives the implication.

Quantified over **all dimensions and orders**, the first assertion is equivalent to the original Note 62 proposal, which allowed any order among equal marginals. One direction takes a single component. For the converse it suffices to consider rational mixtures, since the order constraints cut out a rational polytope. Realize each component with a multiplicity proportional to its mass divided by its size. Give each copy a distinct binary tag having a single zero, one tag coordinate per copy. Extend $D$ by zeros on these coordinates. The resulting tagged family is admissible. Multiplying all multiplicities by the same large integer makes every tag frequency exceed every original marginal strictly below one. Coordinates of frequency one are constant on the tagged family and may precede the tags. The tags then reveal the copy before any varying original coordinate, and have zero coefficients on both sides. This gives the conditional entropies in assertion 1.

The published 14-point pair already violates assertion 1 for a single component and therefore defeats assertion 2 for that order. A separate six-coordinate example rules out a particular greedy weight recursion. Its gap is about $-0.02564$, a test of that choice of weights alone. [Greedy recursion and rows](experiments/verify_n6_counterex.py)

## What fails in the first-coordinate reduction

Let $p=d_1$ be strictly between zero and one. Write $D_0,D_1$ for the two projected slices and $d_i^{(a)}$ for their marginals. Define the gap to be left side minus right side in assertion 1. By conditioning on the first coordinate this gap is $(1-p)$ times the gap for $D_0$ with mixture label $(K,U_1)$, plus $p$ times

$$
H(U_1\mid K)-q_1 h_2(p)/p+
\sum_{i>1}\left[d_i^{(1)}H(U_i\mid U_{<i},K)-q_i y_i(D_1)\right].
$$

The conditional families are $D_0$-admissible and their average tail frequencies retain the original order. For the 14-point example $D_0$ consists solely of the zero row, so its gap is zero. The displayed residual is therefore strictly negative. The induction requiring a universally nonnegative residual fails.

## A valid single-fibre estimate

Now take one uniform family with nonempty projected slices $U_0,U_1$ of sizes $a,b$ and put $r=a/(a+b)$. Suppose $D_1$ is nonempty and $U_0\vee D_1\subseteq U_1$. Then, in any tail order,

$$
h_2(r)+r\sum_{i>1}d_i^{(1)}y_i(U_0)\ge 2r.
$$

For a fixed row $T\in D_1$, the projection of $U_0$ outside $T$ has at most $b$ images, because union with $T$ records precisely that projection. The sum of the original conditional entropy increments outside $T$ is at most the entropy of the projection, by conditioning. Hence the sum inside $T$ is at least $\max(0,\log_2(a/b))$. Average over $T$. For $r\le1/2$ use $h_2(r)\ge2r$. For $r\ge1/2$ the resulting lower bound is $-\log_2(1-r)\ge2r$, by equality at $1/2$ and the derivative there and above. This estimate addresses one part of the failed induction.
