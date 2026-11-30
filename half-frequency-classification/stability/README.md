# Stability near half frequency in union-closed families

Identify points that belong to exactly the same members. Let $r$ be the resulting ground size, $M$ the family size, $D=1-M/2^r$ the fraction of missing subsets, and $\varepsilon$ the positive part of the amount by which the largest point frequency exceeds one half.

- For every allowed excess $e>0$, there are families with $\varepsilon\le e$ and $D$ arbitrarily close to one.
- With density at least $1/2+\eta$ for fixed $0<\eta<1/2$, $D\le C_\eta r\varepsilon/\ln(2+r)$. The dependence on $r$ is sharp up to constants. The proof is unconditional.
- If twice the maximum appearance count minus $M$ equals one and the density is strictly greater than $5/8$, exactly one subset is missing. It is empty or a singleton. The threshold is sharp. The proof includes a finite check for $r\le5$.

The note also gives conditional stability bounds assuming Frankl's conjecture on all finite grounds. These are written proofs with separately reproduced finite checks. Lean verification applies to the earlier equivalence. Human expert review of the stability results is pending. [Proofs in Japanese](PROOF.ja.md) · [Two-fibre inequality used for the conditional bounds](TWO-FIBER-PROOF.ja.md) · [Earlier equivalence](../README.md)

## Prior work

The high-density proof starts from Karpas's one-sided edge estimate and uses Friedgut's junta theorem while retaining the frequency error. Eccles's stability theorem concerns the minimum average set size. The direct-product examples use the Boolean function known as dual tribes. The connection with Frankl's equality case continues the line of Poonen's conjecture. [Karpas](https://arxiv.org/abs/1708.01434) · [Friedgut](https://doi.org/10.1007/PL00009809) · [Eccles](https://arxiv.org/abs/1311.2298) · [Ben-Or and Linial](https://doi.org/10.1109/SFCS.1985.15) · [Bruhn and Schaudt, Conjecture 14](https://arxiv.org/abs/1309.3297)

## Reproduce the finite checks

The C program generates the full census for ground sizes up to five, followed by samples at sizes six to eight. The independent Python program enumerates the small cases through a different decomposition and compares the census. It checks the boundary at $5/8$ directly. Run from this directory with a C compiler and Python 3.10 or later.

~~~sh
cc -O3 -std=c11 stability.c -lm -o stability
./stability > census.out
python3 -B verify.py
python3 -B tables.py
~~~

[Enumerator](stability.c) · [Independent check](verify.py) · [Summary tables](tables.py)
