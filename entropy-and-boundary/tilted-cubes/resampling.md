# A bit that lowers the posterior resampling score

Let $X,Y$ be independent copies of a binary word, $G_0=X\vee Y$ their bitwise union, and $G_1=X'\vee Y'$ the union of two conditionally independent draws from the law of $X$ given $G_0$. Define the score, in bits, by

$$
L(X)=0.3524H(G_0)+0.6476H(G_1)-H(X).
$$

These tests concern one way to prove an entropy inequality. Background on posterior resampling appears in [Long's two-experiment manuscript](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md) and the [earlier certificate](../resampling-401706/README.md).

## Three modes

Choose a mode $I$ with probabilities $(2/5,2/5,1/5)$ on $\{0,1,2\}$. Given $I=i$, let the $m$ bits of $U$ be independent with success probability $1-2^{-i}$. Append $B=\mathbf{1}_{I=2}$. Each ordinary bit has marginal $7/20$ and the additional bit has marginal $1/5$. The bit is a function of the mode. At finite length the observed word can leave uncertainty about it.

**Claim.** For all sufficiently large $m$, $L(U,B)<L(U)$. The two laws have all marginals below $0.4035$.

Let $J$ be the mode in the second independent draw. Given the pair, the union has iid bits of mean $1-2^{-(I+J)}$. Its empirical frequency identifies the sum with error tending to zero, by the law of large numbers. Conditional on the sum, the ordinary union word has exactly the same law for every compatible pair. Only at sum two does the extra union bit distinguish pairs. It separates $(1,1)$ from $(0,2),(2,0)$.

We can give the mode sum to the posterior sampler when computing the limiting entropy per bit. Indeed the expected total variation distance from the posterior with the true sum revealed is bounded by twice the classification error, by comparing with the posterior using the estimated sum. Two draws cost at most twice this error again. An error probability $\eta=o(1)$ changes entropy per bit by at most $(h_2(\eta)+\eta(m+1))/m=o(1)$. After revealing the sum and, where applicable, the union tag, conditioning additionally on the two resampled modes costs only a bounded number of bits. Conditional on these labels, integrating over the iid union word leaves a product law on the ordinary output bits.

The sum-two event has probability $8/25$. Without a tag, the first mode given this event has probabilities $(1/4,1/2,1/4)$. On each one of the observed union, the three conditional one-probabilities are $0,2/3,1$. With two independent posterior draws, the entropy per original coordinate in this event tends to

$$
\tfrac14 h_2(2/3)+\tfrac14 h_2(1/2)+\tfrac7{16}h_2(3/4).
$$

Here the first term corresponds to drawing mode one twice, the second to drawing zero and one in either order, and the third to drawing mode two at least once. With the tag the two subevents have equal probability. One forces mode one twice. In the other the two draws independently select zero or two with equal chance. The new rate is

$$
\tfrac12 h_2(2/3)+\tfrac38 h_2(3/4).
$$

The input and first union each gain at most one bit. All other sums have the same limiting contribution. Therefore

$$
\lim_{m\to\infty}\frac{L(U,B)-L(U)}m
=0.6476\cdot\frac8{25}
\left[\frac{h_2(2/3)-1}{4}-\frac{h_2(3/4)}{16}\right]<0.
$$

This proves failure of the monotonicity step. Positivity of the full score for arbitrary inputs below the proposed cap remains open.

At $m=64$ a separate calculation gives $L(U)=6.2216748888$ and $L(U,B)=5.7792981873$. It groups outcomes by Hamming weight and tag, computes the two posterior draws using ordered mode pairs, and restores the entropy inside each weight class. The two evaluations at 55 and 90 decimal digits agree as printed. These digits are numerical evidence. The limiting argument proves the sign for large lengths. [Finite calculation](checks/collision.py)

## Other numerical tests and corrections

- A finite search for the local inequality called $lb_2$ gave approximately $-0.03243$ at $p=0.4017$ and $-0.03461$ at $p=0.4035$. The two parameter values were conflated in the initial summary. A separate four-bit search with all marginals bounded by 0.403 returned $-0.053275$ for a middle-coordinate contribution. [Future-reveal test](experiments/attack_lb2_future_reveal.py) · [Coordinate test](experiments/test_bit_by_bit_lbdirG0.py)
- The multi-input linear programs use the Bernoulli and limiting mixture tests, with $2\le m\le M$ and $2\le s\le\min(m,5)$. At $M=2,3,4,6,10$ the numerical threshold rounded to $0.403540$. The asymmetric calculation uses a different sampled mixture grid and returned $0.40360241$ with either two or six choices. These numbers concern the respective test problems. Zero weights in an optimizer give no proof of strict dominance for arbitrary inputs or larger $m$. [Multi-input programs](experiments/probe_m_arm_and_p19_exact.py) · [Asymmetric programs](experiments/probe_break_401788_mechanisms.py)
- The same script explores lower values of the parameter $k$ in the [two-test relaxation](../resampling-401706/CEILING.md). It returned $0.4017832843$ before the lift in all three searches. Extending the certified interval to a larger parameter domain would require another argument.
- Experiments with other symmetric observations and the reverse Z-channel concern separate proposed refinements. Their search ranges are in the sources. [Last-bit test](experiments/test_lastbit_arbitrary_phi.py) · [Reverse Z-channel](experiments/attack_revz_monster.py)
