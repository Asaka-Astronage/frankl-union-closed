# Polynomial gaps under the global weighted two-point hypotheses

This paper argument uses the global degree and loss assumptions in the [main statement](README.md). With $\phi=(1+\sqrt5)/2$ the proposed lower bounds, as $N$ grows, are

| $k$ | Gap $\Delta$ | Exponent in $\Delta=\Omega(N^\theta)$ |
|---|---|---|
| 4 | $2N-3b$ | $(3\sqrt5-2)/5\simeq0.941641$ |
| 5 | $19N-21b$ | $(95\sqrt5-86)/180\simeq0.702369$ |

### Tight fibres

A key specifies the part of a row outside $U$. All rows over one key have the same weight, either 1 when $x$ is present or 3 when absent. Their total weight over the family is $Z=3N-2b$. For each $v\ne x$, its weighted number of occurrences $m_v$ satisfies $m_v\le4N/3-b$ by the global assumptions. Write $r,I$ for the number of traces in a fibre and their total size. Give each fibre slack $s=5I-8r$ for $k=4$, or $s=5I-9r$ for $k=5$. The sum of slack times key weight is at most $4\Delta/3$ or $\Delta/3$, respectively, by summing $m_v$ over $U$.

Every occupied fibre contains its top, so slack is nonnegative. A tight fibre ($s=0$) consists of a two-point cube and the full set. Its type is that pair. For each nontight fibre, $r\le3s$ on four points and $r\le9s/4$ on five. Thus nontight keys account for $O(\Delta)$ weighted rows. Two tight keys of different types can only join to a nontight key because each input fibre contains the empty trace, so the output contains both input pairs' singletons. A tight fibre has only two singleton traces. There are $O(\Delta)$ possible nontight output keys. [Four-point proof](K4Fibers.lean) · [Five-point exact census](five_fibres.cpp)

### Choice of the input distribution

Put $\delta=\Delta/N$ and consider the small-$\delta$ range. Let $W$ be the sum of key weights over all tight fibres, and $W_i$ the sum over tight fibres whose type contains $i$. Each such fibre has five rows. Each inside point $i$ occurs once per fibre, with two further occurrences if its type contains $i$. Consequently $5W=Z-O(\Delta)$ and $W+2W_i\le m_i$.

- **Four points.** Sample a tight key $X$ with probability proportional to key weight. Here $b=(2N-\Delta)/3$, so $W=N/3+O(\Delta)$ and $W_i/W\le1/2+O(\delta)$. A particular type has probability at most that quantity, hence the probability $p_0$ of equal types in two independent samples is at most $1/2+O(\delta)$. Every external nonpivot bit occurs with probability at most $m_v/(5W)=2/5+O(\delta)$, and the pivot with probability at most $b/(5W)=2/5+O(\delta)$. The largest atom is at most $3/W$, so $H(X)\ge\log N-O(1)$.
- **Five points.** Sample uniformly from the tight keys containing $x$ after deleting the constant bit $x$. If $a$ is their number, $5a=b-O(\Delta)$, as all rows containing $x$ have weight one. Here $b=(19N-\Delta)/21$, $a=19N/105+O(\Delta)$ and $W=5N/21+O(\Delta)$. Each remaining outside bit has probability at most $m_v/(5a)=9/19+O(\delta)$. The probability of a particular pair type containing $i$ is at most $W_i/a\le10/19+O(\delta)$. For masses summing to one with cap $c\ge1/2$, their squared sum is at most $c^2+(1-c)^2$, by concentrating mass up to the cap. Thus $p_0\le181/361+O(\delta)$ and $H(X)=\log a=\log N-O(1)$.

### Entropy comparison

Take independent copies $X,Y$. If each bit occurs with probability at most $p$, the entropy bound of Chase and Lovett gives $H(X\cup Y)\ge\phi(1-p)H(X)$. On conditioning on whether the types match, the equal-type output has at most $N$ possible keys and the other output at most $C\Delta$ for an absolute constant $C$. For small $\delta$, writing $p_* = 2/5$ or $9/19$, and $q_* = 1/2$ or $181/361$, this gives
$$
[\phi(1-p_*)-O(\delta)]\log N-O(1)
\le (q_*+O(\delta))\log N+(1-q_*)\log \Delta+O(1).
$$
Here one may first bound the output by $O(1)+p_0\log N+(1-p_0)\log(C\Delta)$, which increases with $p_0$ when $C\Delta\le N$. If $\Delta\ge N/(\log N)^2$ the claimed sublinear power already follows for large $N$. Otherwise $\delta\log N$ is bounded, and rearranging gives $\log\Delta\ge\theta\log N-O(1)$ with $\theta=[\phi(1-p_*)-q_*]/(1-q_*)$. Substituting gives the table. [Chase–Lovett, Corollary 3.2 and Claim 4.1, checked 2026-12-12](https://arxiv.org/pdf/2211.11689)

**Verification.** The incidence lemmas and finite counts used above have the checks described in the README. The distribution and entropy comparison form a working paper proof. Separate manuscript referee acceptance and a Lean proof of this comparison remain unrecorded. The accompanying finite-size calculation uses 60-digit round-to-nearest arithmetic and a binary search on trial gaps. Its table is a numerical diagnostic. The argument above needs only the asymptotic support counts and the published entropy inequality. [Numerical calculation](entropy_tables.py)
