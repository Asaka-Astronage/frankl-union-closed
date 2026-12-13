# Entropy deficit after taking unions

Let $F$ be a union-closed family with at least two rows. Remove constant coordinates, put $p$ equal to the largest remaining frequency, and set $\alpha=1-p$. For independent uniform rows $X,Y$ put $D(F)=\log_2|F|-H(X\vee Y)$. Equivalently this is the divergence in bits from the uniform law on $F$. Write $\delta=1-h_2(3/4)$.

## Question

Is $D(F)\ge 4\delta\alpha^2\log_2|F|$? More generally for $r\ge2$ independent uniform rows, replace $4\delta\alpha^2$ by $(2\alpha)^r(1-h_2(2^{-r}))$. Cubes give equality. These are open questions here. The first would combine with the lower bound on union entropy in the [Chase–Lovett argument](https://arxiv.org/pdf/2211.11689) to give $\varphi\alpha+4\delta\alpha^2\le1$, where $\varphi=(1+\sqrt5)/2$. No frequency improvement is inferred from the searches.

## Decomposition and two closure operations

For a nonconstant bit, let the zero slice $A$ have proportion $w$, with one slice $B$. The union bit is zero with probability $w^2$. The divergence chain rule therefore gives

$$
D(F)=\Phi(w)+w^2D(A)+(1-w^2)D_{\rm KL}(\nu\Vert {\rm Unif}(B)),
\qquad
\Phi(w)=w^2\log_2 w+(1-w^2)\log_2(1+w).
$$

Here $\nu$ mixes the union of independent rows from $A,B$ with the union of two independent rows from $B$, in proportions $2w/(1+w)$ and $(1-w)/(1+w)$. The singleton deficit is zero. In an ideal lattice split at a minimal point $a$, the zero slice consists of ideals avoiding the upper cone of $a$, and the projected one slice consists of ideals on the poset with $a$ removed. At a maximal point $b$, the zero slice deletes $b$, while the one slice forces the lower cone of $b$. Under uniform measure on ideals, the FKG inequality for the distributive lattice gives nonnegative association of two membership indicators. Conditioning on absence of $b$ can only decrease any surviving membership probability, so the zero slice has weakly larger $\alpha$ when it still has a varying bit. [Fortuin, Kasteleyn and Ginibre](https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/fortuin_kasteleyn_ginibre.pdf)

1. For a direct product, deficits and log sizes add while $\alpha$ is the smaller factor value. Thus the two-input inequality passes to products.
2. Start from a family $A$ satisfying the two-input inequality with $\alpha_A\le1/2$. Above it place any nonempty union-closed family $B$ on disjoint new coordinates. Use a separating bit, zeros on the new coordinates in the lower slice, and the top of $A$ on the old coordinates throughout the upper slice. A maximizing old point gives $\alpha_F\le w\alpha_A$. Dropping the last divergence in the display, strictness follows from
   $$
   \Phi(w)+\delta w^2\log_2 w>0,\qquad 0<w<1.
   $$
   Indeed $-\ln w\le(1/w-w)/2$ by differentiation and $\ln(1+w)\ge w\ln2$ by concavity. The left side after multiplication by $\ln2$ is at least $w(1-w^2)(\ln2-(1+\delta)/2)>0$. Here $\ln2>2/3$ and $\delta<1/4$.

For a lower $k$-cube and an upper chain of size asymptotic to $\gamma 2^k$ with fixed $\gamma>0$, the old-bit absence is $w/2$ and each new bit has absence at least $w$. The conditional law on the upper chain is a mixture of a uniform row and the maximum of two uniform rows. Its density relative to uniform is at most two. Thus the last term of the decomposition is bounded, while $D(A)=k\delta$. It follows that $D(F)/(\alpha_F^2\log_2|F|)\to4\delta$ for every limiting $w=1/(1+\gamma)$. This concerns sharpness of the proposed coefficient.

## Limitation of using only marginals

The variational test with linear functions gives

$$
D_{\rm lin}(F)=\sup_{\theta}\left[\theta\cdot r-\log_2\mathbb E 2^{\theta\cdot X}\right],
\qquad r_i=2p_i-p_i^2 .
$$

Any law on $F$ with marginals $r_i$ bounds this quantity above by its divergence from uniform, by applying nonnegativity of divergence from the exponentially tilted uniform law. Take two $m$-cubes with the top of the first identified with the bottom of the second, represented by $(x,0)$ and $(\mathbf{1},y)$. There are $2^{m+1}-1$ rows. The first and second blocks have uniform marginals $p_0=(3\cdot 2^{m-1}-1)/(2^{m+1}-1)$ and $p_1=1-p_0$. Put $r_j=2p_j-p_j^2$. Mix the upper uniform cube with weight $\lambda=2r_1$ and a lower product cube of bias $(r_0-\lambda)/(1-\lambda)$ with weight $1-\lambda$. For sufficiently large $m$ these are valid parameters, tending to $7/8$ and $1/2$ respectively. This realizes the required marginals. Entropy conditional on the mixture component is $m-o(m)$, so $D_{\rm lin}/\log_2|F|\to0$ while $p\to3/4$. The example rules out substituting this linear test for the full deficit.

The threshold $3/4$ in the associated two-block equal-rate calculation has a restricted meaning. In its zero-cost equations use upper mass $u$, upper means $\beta,\rho\in[1/2,1]$ and lower means $(1/2,0)$. A full-rate reweighting keeping these two profiles must satisfy $\lambda=u(2-u\rho)$ and $x(1-u\rho+x)=1/4$ for $x=u(\beta-1/2)$. Since $x\le u/2\le u\rho$, this forces $x\ge1/4$, hence $p_0\ge3/4$. The example attains the limiting parameters. This calculation is confined to those profiles. [Two-block model](experiments/attack_dlin_asymptotic.py) · [Parameter search](experiments/test_dlin_phase_transition.py)

## Computational scope

The four-point enumeration visits all 4,943 union-closed families with at least two members, including families with constant columns. It found no violation for $r=2,3,4$ using floating-point comparisons with tolerance $10^{-7}$ in the normalized coefficient. The searches for larger systems and tests of particular inductive estimates are exploratory. [Enumeration](experiments/stress_or_ceiling_lattices.py) · [Additional lattices](experiments/test_famous_lattices_or_ceiling.py) · [Search with generators](experiments/attack_or_ceiling.cpp) · [Linear tradeoffs](experiments/probe_or_tradeoff.cpp) · [Ideal lattices](experiments/probe_distributive_or_ceiling.py) · [Conditional tests](experiments/probe_distributive_engines.py)
