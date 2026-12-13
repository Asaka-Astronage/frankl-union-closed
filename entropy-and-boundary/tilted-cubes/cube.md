# A tilted entropy inequality for upper sets of the Boolean cube

**Research draft, 13 December 2026.** The argument below treats the whole Boolean cube as the ambient family. The tilt is constant on a nonempty proper upper set and constant on its complement. The comparison works for every reading order. The proof goes from C to B to A. [Verification and prior work](README.md) · [Order restrictions for general families](splitting.md)

**Correction.** The original equality assertion following Theorem A was too broad. For a one-coordinate event, equality there holds only at unit tilt. For a codimension greater than one, even unit tilt gives strict inequality on a subcube. The proof of the lower bound uses neither equality claim.

## 1. Statement of Main Theorems

Let $n \ge 1$, $A = \{0,1\}^n$, and let $U \subseteq A$ be a proper non-empty **upset** (monotone increasing family: $x \in U, x \le y \implies y \in U$), with size $f := |U|$, complement size $s := 2^n - f$, and density $\mu := f / 2^n \in (0, 1)$.

Fix any real weight parameter $t \ge 1$ (set $\lambda := t - 1 \ge 0$ and $L := \log_2 t \ge 0$) and **any** coordinate ordering $\pi = (\pi_1, \dots, \pi_n) \in S_n$. Without loss of generality (by relabeling coordinates), assume $\pi = (1, 2, \dots, n)$.

Define the $t$-tilted probability distribution $W$ on $A$ by

$$
W(x) := \frac{t^{\mathbf{1}_{x \in U}}}{L_w}, \qquad L_w := s + t f = 2^n (1 + \lambda\mu),
$$

and the uniform distribution $U_{\mathrm{unif}}$ on $U$. For each bit $j \in \{1, \dots, n\}$:
- $u_j := \Pr_{X \sim U_{\mathrm{unif}}}[X_j = 1]$, $\quad p_j := \Pr_{X \sim W}[X_j = 1]$.
- $I_j(U) := \mathbb{E}_{X_{-j}}\!\big[\mathbf{1}_U(X_{-j}, 1) - \mathbf{1}_U(X_{-j}, 0)\big] \in [0, 1]$ is the Boolean influence of coordinate $j$ (where $X \sim \mathrm{Unif}(\{0,1\}^n)$).
- For each prefix $p \in \{0,1\}^{j-1}$, let $\rho_j^{(U)}(p) := \Pr_{X \sim \mathrm{Unif}(\{0,1\}^n)}[X \in U \mid X_{<j} = p, X_j = 1] \in [0, 1]$.
- $H_{A, j} := H_W(X_j \mid X_{<j})$ is the conditional binary entropy of $X_j$ given $X_{<j}$ under $W$.
- $H_{\mathrm{cross}, j} := \mathbb{E}_{X \sim U_{\mathrm{unif}}}\!\big[-\log_2 W(X_j \mid X_{<j})\big]$ is the conditional cross-entropy of $X_j$ given $X_{<j}$ between $U_{\mathrm{unif}}$ and $W$.

### Theorem A (Tilted entropy comparison on $\{0, 1\}^n$)
For every $n \ge 1$, every proper non-empty upset $U \subseteq \{0,1\}^n$, every $t \ge 1$, and **every** coordinate ordering $\pi \in S_n$:

$$
\mathrm{LHS}_{\mathrm{bits}}(\{0,1\}^n, U, t; \pi) := \sum_{j=1}^n \Big(p_j H_{\mathrm{cross}, j} - (1 - u_j) H_{A, j}\Big) \ge \frac{s}{s + t f}.
$$

For $U=\{x_k=1\}$ the other coordinates cancel. The two sides are $t\log_2(1+1/t)/(1+t)$ and $1/(1+t)$. Lemma 2 below gives strictness for $t>1$. For $t=1$ and a subcube obtained by requiring $r\ge1$ coordinates to equal one, the sides are $r/2$ and $1-2^{-r}$, equal precisely when $r=1$.

### Theorem B (Core Entropy-Influence Inequality on $\{0, 1\}^n$)
For every $n \ge 1$, every upset $U \subseteq \{0,1\}^n$ of density $\mu = |U|/2^n$, every $t \ge 1$, and **every** coordinate ordering $\pi \in S_n$:

$$
\mathrm{Core}(U, t) := \frac{1}{4}\sum_{j=1}^n I_j(U)\,\mathbb{E}_{X_{<j}}\!\left[1 + \frac{1}{2}\log_2\!\big(1 + (t-1)\rho_j^{(U)}(X_{<j})\big)\right] \ge \mu(1 - \mu)\Big(1 + \frac{1}{2}\log_2 t\Big).
$$

Notice that $t = 1$ recovers the Boolean Poincaré inequality $\sum_{j=1}^n I_j(U) \ge 4\mu(1-\mu)$, while dividing by $\frac{1}{2}\log_2 t$ and letting $t \to \infty$ recovers the **Projection-Influence Theorem** $\sum_{j=1}^n I_j(U)\Pr_{X_{<j}}[\rho_j^{(U)}(X_{<j}) > 0] \ge 4\mu(1-\mu)$.

### Theorem C (Two-Upset Core-Bellman Inequality on $\{0, 1\}^n$)
For every $n \ge 0$, every pair of upsets $U, V \subseteq \{0,1\}^n$ with densities $u := \mu(U)$, $v := \mu(V)$, $c := \mu(U \cap V)$, $w := \mu(U \cup V) = u + v - c$, every $t \ge 1$ ($L := \log_2 t \ge 0$), and every coordinate ordering $\pi \in S_n$:

$$
F_{\mathrm{core}}(U, V; L) := \frac{1}{4}\sum_{j=1}^n \Big(I_j(U)\,A_j^{(V)}(L) + I_j(V)\,A_j^{(U)}(L)\Big) \ge \Phi(u, v, c, w; L),
$$

where

$$
A_j^{(U)}(L) := 2 + \mathbb{E}_{X_{<j}}\!\Big[\log_2\!\big(1 + (t-1)\rho_j^{(U)}(X_{<j})\big)\Big],
$$

$$
\Phi(u, v, c, w; L) := 2c(1-w)(2+L) + (u-c)\log_2\!\left(\frac{t}{1 + (t-1)u}\right) + (v-c)\log_2\!\left(\frac{t}{1 + (t-1)v}\right).
$$

Setting $U = V$ gives $F_{\mathrm{core}}(U, U; L) = 4\,\mathrm{Core}(U, t)$ and $\Phi(\mu, \mu, \mu, \mu; L) = 4\mu(1-\mu)(1 + \frac{1}{2}\log_2 t)$, so Theorem C immediately implies Theorem B.

---

## 2. Reduction from Theorem A to Theorem B (Exact Identity + 2-Line Lemma)

### Lemma 1 (Exact Chain-Rule Identity on $\{0,1\}^n$)
On $A = \{0,1\}^n$ with $\lambda = t - 1 \ge 0$ and $v_j := u_j - \frac{1}{2} = \frac{I_j(U)}{4\mu} \ge 0$:

$$
\mathrm{LHS}_{\mathrm{bits}}(\{0,1\}^n, U, t; \pi) - \frac{s}{s + tf} = \frac{1}{\mu(1 + \lambda\mu)}\left[G(U, t) - \mu(1 - \mu)\Big(1 + \frac{1}{2}\log_2 t\Big)\right],
$$

where

$$
G(U, t) := \frac{1}{4}\sum_{j=1}^n I_j(U)\Big[\lambda\mu\,H_{\mathrm{cross}, j} + (1 + \lambda\mu)\,H_{A, j}\Big].
$$

**Proof.**
Since $U$ is an upset on $\{0,1\}^n$, for each $j$:

$$
I_j(U) = 2\Pr[X \in U, X_j = 1] - 2\Pr[X \in U, X_j = 0] = 2\mu\big(u_j - (1 - u_j)\big) = 4\mu\left(u_j - \frac{1}{2}\right) = 4\mu v_j \ge 0.
$$

Under $W$, the marginal probability of $X_j = 1$ is

$$
p_j = \frac{\frac{1}{2} + \lambda\mu u_j}{1 + \lambda\mu} = \frac{1}{2} + \frac{\lambda\mu}{1 + \lambda\mu} v_j, \qquad 1 - u_j = \frac{1}{2} - v_j.
$$

Hence

$$
\sum_{j=1}^n \Big(p_j H_{\mathrm{cross}, j} - (1 - u_j) H_{A, j}\Big) = \frac{1}{2}\sum_{j=1}^n \big(H_{\mathrm{cross}, j} - H_{A, j}\big) + \sum_{j=1}^n v_j\left(\frac{\lambda\mu}{1+\lambda\mu}H_{\mathrm{cross}, j} + H_{A, j}\right).
$$

By the chain rule for entropy and cross-entropy:
- $\sum_{j=1}^n H_{\mathrm{cross}, j} = \mathbb{E}_{X \sim U_{\mathrm{unif}}}[-\log_2 W(X)] = \log_2(L_w / t)$ (since $W(x) = t / L_w$ is constant on $U$).
- $\sum_{j=1}^n H_{A, j} = H(W) = \frac{s}{L_w}\log_2(L_w) + \frac{tf}{L_w}\log_2(L_w / t) = \log_2(L_w) - \frac{tf}{L_w}\log_2 t$.

Subtracting yields

$$
\frac{1}{2}\sum_{j=1}^n \big(H_{\mathrm{cross}, j} - H_{A, j}\big) = -\frac{1}{2}\left(1 - \frac{tf}{L_w}\right)\log_2 t = -\frac{s}{2 L_w}\log_2 t = -\frac{1-\mu}{1+\lambda\mu}\cdot\frac{1}{2}\log_2 t.
$$

Substituting $v_j = \frac{I_j(U)}{4\mu}$ and $\frac{s}{L_w} = \frac{1-\mu}{1+\lambda\mu}$ gives the exact identity. $\square$

### Lemma 2 (Pointwise Prefix Reduction $G(U, t) \ge \mathrm{Core}(U, t)$)
For every nonempty upset $U \subseteq \{0,1\}^n$ and every $t \ge 1$,

$$
G(U, t) \ge \mathrm{Core}(U, t).
$$

**Proof.**
Fix a bit $j \in \{1,\dots,n\}$ and a prefix $p \in \{0,1\}^{j-1}$. Let

$$
\rho_0 := \Pr[X \in U \mid X_{<j}=p, X_j=0], \qquad \rho_1 := \Pr[X \in U \mid X_{<j}=p, X_j=1].
$$

Because $U$ is an upset, $0 \le \rho_0 \le \rho_1 \le 1$. Set $a := 1 + \lambda\rho_0$ and $b := 1 + \lambda\rho_1$, so $1 \le a \le b \le t$. Under $W$, conditioned on $X_{<j} = p$, the weights of $X_j = 0$ and $X_j = 1$ are proportional to $a$ and $b$, and the prefix probability under $W$ is $\frac{a+b}{2 \cdot 2^{j-1}(1 + \lambda\mu)}$. Under $U_{\mathrm{unif}}$, the probability of $(X_{<j}=p, X_j=r)$ is $\frac{\rho_r}{2^j \mu}$ ($r \in \{0,1\}$).

Expanding the contribution of prefix $p$ to $\lambda\mu H_{\mathrm{cross}, j} + (1 + \lambda\mu) H_{A, j}$ gives

$$
\frac{1}{2^{j-1}}\cdot\frac{1}{2}\left[(a + \lambda\rho_0)\log_2\!\left(\frac{a+b}{a}\right) + (b + \lambda\rho_1)\log_2\!\left(\frac{a+b}{b}\right)\right] = \frac{1}{2^{j-1}}\,\Psi(a, b),
$$

where $\lambda\rho_0 = a - 1$, $\lambda\rho_1 = b - 1$, and

$$
\Psi(a, b) := \frac{1}{2}\left[(2a - 1)\log_2\!\left(\frac{a+b}{a}\right) + (2b - 1)\log_2\!\left(\frac{a+b}{b}\right)\right].
$$

We claim that $\Psi(a, b) \ge 1 + \frac{1}{2}\log_2 b$ for all $1 \le a \le b$:
1. Differentiating with respect to $a \in [1, b]$:

   $$
   \ln(2)\,\frac{\partial \Psi}{\partial a}(a, b) = \ln\!\left(\frac{a+b}{a}\right) + \frac{1}{2}\left[\frac{2a+2b-2}{a+b} - \frac{2a-1}{a}\right] = \ln\!\left(1 + \frac{b}{a}\right) + \frac{b - a}{2a(a+b)} \ge \ln 2 > 0.
   $$

2. Therefore $\Psi(a, b) \ge \Psi(1, b)$ for all $1 \le a \le b$. At $a = 1$:

   $$
   \Psi(1, b) - \left(1 + \frac{1}{2}\log_2 b\right) = \frac{1}{2}\log_2(1+b) + \left(b - \frac{1}{2}\right)\log_2\!\left(\frac{1+b}{b}\right) - 1 - \frac{1}{2}\log_2 b = b\log_2\!\left(1 + \frac{1}{b}\right) - 1.
   $$

   Since $b \mapsto (1 + 1/b)^b$ is strictly increasing on $[1, \infty)$ (as $\frac{d}{db}[b\ln(1+1/b)] = \ln(1+1/b) - \frac{1}{b+1} > 0$), we have $(1 + 1/b)^b \ge (1 + 1)^1 = 2$, hence $b\log_2(1 + 1/b) - 1 \ge 0$.

Averaging over $p \in \{0,1\}^{j-1}$ and summing $\frac{1}{4}\sum_{j=1}^n I_j(U)(\cdots)$ yields $G(U, t) \ge \mathrm{Core}(U, t)$. $\square$

---

## 3. Proof of Theorem C (Two-Upset Core-Bellman Inequality)

We prove Theorem C by **first-bit induction** on $n \ge 0$.

### Step 1. Base Case $n = 0$
For $n = 0$, $F_{\mathrm{core}}(U, V; L) = 0$ and $(u, v, c, w) \in \{(0,0,0,0), (0,1,0,1), (1,0,0,1), (1,1,1,1)\}$.
In all four cases $c(1-w) = 0$, and whenever $u - c > 0$ we have $u = 1$ so $\log_2\big(\frac{t}{1 + (t-1)\cdot 1}\big) = \log_2 1 = 0$ (and symmetrically for $v - c$). Thus $\Phi(u, v, c, w; L) = 0 = F_{\mathrm{core}}(U, V; L)$.

### Step 2. Exact First-Bit Linear Recursion ($n \ge 1$)
Split $U, V \subseteq \{0,1\}^n$ along coordinate $1$ into upsets $U_0 \subseteq U_1 \subseteq \{0,1\}^{n-1}$ and $V_0 \subseteq V_1 \subseteq \{0,1\}^{n-1}$:

$$
U_\alpha := \{y \in \{0,1\}^{n-1} : (\alpha, y) \in U\}, \qquad V_\beta := \{y \in \{0,1\}^{n-1} : (\beta, y) \in V\} \qquad (\alpha, \beta \in \{0,1\}).
$$

Let $u_\alpha := \mu(U_\alpha)$, $v_\beta := \mu(V_\beta)$, $c_{\alpha\beta} := \mu(U_\alpha \cap V_\beta)$, and $w_{\alpha\beta} := \mu(U_\alpha \cup V_\beta) = u_\alpha + v_\beta - c_{\alpha\beta}$. Then:

$$
u = \frac{u_0 + u_1}{2}, \qquad v = \frac{v_0 + v_1}{2}, \qquad c = \frac{c_{00} + c_{11}}{2}, \qquad w = u + v - c.
$$

For coordinate $j = 1$, $I_1(U) = u_1 - u_0$, $I_1(V) = v_1 - v_0$, $\rho_1^{(U)} = u_1$, and $\rho_1^{(V)} = v_1$.
For every coordinate $j \ge 2$, by averaging over $X_1 \in \{0, 1\}$,

$$
I_j(U) = \frac{I_j(U_0) + I_j(U_1)}{2}, \qquad A_j^{(U)}(L) = \frac{A_j^{(U_0)}(L) + A_j^{(U_1)}(L)}{2},
$$

and similarly for $V$. Expanding the bilinear sum gives the **exact identity**:

$$
F_{\mathrm{core}}(U, V; L) = \mathrm{bit}_1(u_0, u_1, v_0, v_1; L) + \frac{1}{4}\sum_{\alpha, \beta \in \{0,1\}} F_{\mathrm{core}}(U_\alpha, V_\beta; L),
$$

where, setting $g(x) := \log_2\big(1 + (t-1)x\big)$ (so $g(0) = 0$, $g(1) = L$, and $g$ is nondecreasing and concave on $[0, 1]$),

$$
\mathrm{bit}_1(u_0, u_1, v_0, v_1; L) := \frac{1}{4}\Big[(u_1 - u_0)\big(2 + g(v_1)\big) + (v_1 - v_0)\big(2 + g(u_1)\big)\Big].
$$

Applying the induction hypothesis to all four pairs $(U_\alpha, V_\beta)$ on $\{0,1\}^{n-1}$, Theorem C follows once we prove the purely scalar 1-step Bellman inequality:

$$
\Delta := \mathrm{bit}_1(u_0, u_1, v_0, v_1; L) + \frac{1}{4}\sum_{\alpha,\beta \in \{0,1\}} \Phi(u_\alpha, v_\beta, c_{\alpha\beta}, w_{\alpha\beta}; L) - \Phi(u, v, c, w; L) \ge 0.
$$

### Step 3. Exact 9-Atom Decomposition
Since $U_0 \subseteq U_1$ and $V_0 \subseteq V_1$ are subsets of $\{0,1\}^{n-1}$, every point $y \in \{0,1\}^{n-1}$ lies in one of $9$ disjoint regions indexed by $(a, b) \in \{0, 1, 2\}^2$, where $a = \mathbf{1}_{U_1}(y) + \mathbf{1}_{U_0}(y)$ and $b = \mathbf{1}_{V_1}(y) + \mathbf{1}_{V_0}(y)$. Let $p_{ab} \ge 0$ be the probability mass of region $(a, b)$, so $\sum_{a,b=0}^2 p_{ab} = 1$, and:

$$
u_0 = \sum_b p_{2b}, \quad u_1 = \sum_{a\ge 1}\sum_b p_{ab}, \quad v_0 = \sum_a p_{a2}, \quad v_1 = \sum_a\sum_{b\ge 1} p_{ab},
$$

$$
c_{00} = p_{22}, \quad c_{01} = p_{21} + p_{22}, \quad c_{10} = p_{12} + p_{22}, \quad c_{11} = p_{11} + p_{12} + p_{21} + p_{22}.
$$

Write $\Phi(u, v, c, w; L) = 4c(1-w) + \big(2c(1-w) + w - c\big)L - (u-c)g(u) - (v-c)g(v)$.
Expanding $4\Delta$ directly in terms of $p_{ab}$ (using $S := \sum_{a,b} p_{ab} = 1$) yields the **exact algebraic identity**:

$$
4\Delta = 8Q(P) + 4L_{\mathrm{coef}}(P)\cdot L + 4G_U(t) + 4G_V(t),
$$

where:
1. **Constant term** $8Q(P)$:

   $$
   4Q(P) = p_{01}(1 - p_{21}) + p_{21}(1 - p_{01}) + p_{10}(1 - p_{12}) + p_{12}(1 - p_{10}) + 2p_{11}(p_{02} + p_{20}).
   $$

2. **$L$-coefficient** $4L_{\mathrm{coef}}(P)$:

   $$
   4L_{\mathrm{coef}}(P) = 2p_{11}(p_{02} + p_{20}) - 2p_{01}p_{21} - 2p_{10}p_{12}.
   $$

3. **$U$-log and $V$-log terms**:

   $$
   4G_U(t) = (2p_{20} + p_{21})\big(2g(u) - g(u_0) - g(u_1)\big) + (p_{01} + p_{21})g(u_1) - 2p_{10}\big(g(u_1) - g(u)\big),
   $$

   $$
   4G_V(t) = (2p_{02} + p_{12})\big(2g(v) - g(v_0) - g(v_1)\big) + (p_{10} + p_{12})g(v_1) - 2p_{01}\big(g(v_1) - g(v)\big).
   $$

*(Verification of $4G_U(t)$: collecting $g(u), g(u_0), g(u_1)$ gives $(4p_{20}+2p_{21}+2p_{10})g(u) - (2p_{20}+p_{21})g(u_0) + (p_{01}-2p_{10}-2p_{20})g(u_1)$, which matches $4(u-c)g(u) - (2u_0 - c_{00} - c_{01})g(u_0) + [(v_1 - v_0) - (2u_1 - c_{11} - c_{10})]g(u_1)$ term by term.)*

By concavity of $g$ at $u = \frac{u_0+u_1}{2}$ and $v = \frac{v_0+v_1}{2}$, we have $2g(u) - g(u_0) - g(u_1) \ge 0$ and $2g(v) - g(v_0) - g(v_1) \ge 0$. Also $2p_{11}(p_{02} + p_{20})(2 + L) \ge 0$. Dropping these non-negative terms splits $4\Delta$ into two completely symmetric pieces:

$$
4\Delta \ge R(p_{10}, p_{12}; u_0, u_1, v_1; t) + R(p_{01}, p_{21}; v_0, v_1, u_1; t),
$$

where

$$
R(x, y; u_0, u_1, v_1; t) := 2x(1-y) + 2y(1-x) + (x+y)g(v_1) - 2xy\log_2 t - 2x\big(g(u_1) - g(u)\big).
$$

### Step 4. Reduction to a Single 1-Variable-Plus-$t$ Inequality
Consider the first piece $R(x, y; u_0, u_1, v_1; t)$ with $x = p_{10} \ge 0$, $y = p_{12} \ge 0$, $x + y \le 1$.
1. Since $v_1 \ge p_{12} = y$ and $g$ is increasing, $g(v_1) \ge g(y)$.
2. Since $u = \frac{u_0 + u_1}{2} \ge \frac{u_1}{2}$ and $z \mapsto \frac{1 + (t-1)z}{1 + \frac{1}{2}(t-1)z}$ is increasing on $[0, 1]$,

   $$
   g(u_1) - g(u) \le g(u_1) - g\!\left(\frac{u_1}{2}\right) \le g(1) - g\!\left(\frac{1}{2}\right) = \log_2\!\left(\frac{2t}{t+1}\right).
   $$

Hence

$$
R(x, y; u_0, u_1, v_1; t) \ge \widetilde{R}(x, y; t) := 2x(1-y) + 2y(1-x) + (x+y)g(y) - 2xy\log_2 t - 2x\log_2\!\left(\frac{2t}{t+1}\right).
$$

Observe that $\widetilde{R}(x, y; t)$ is **affine in $x \in [0, 1-y]$**. Therefore its minimum over $x \in [0, 1-y]$ is attained at an endpoint:
- At $x = 0$: $\widetilde{R}(0, y; t) = 2y + y\,g(y) \ge 0$.
- At $x = 1 - y$: writing $\log_2\big(\frac{2t}{t+1}\big) = 1 - \log_2\big(1 + \frac{1}{t}\big)$ and noting $2(1-y)^2 + 2y^2 - 2(1-y) = 2y(2y - 1)$, we obtain

  $$
  H(y, t) := \widetilde{R}(1-y, y; t) = 2y(2y-1) + 2(1-y)\log_2\!\left(1 + \frac{1}{t}\right) + \log_2\!\big(1 + (t-1)y\big) - 2y(1-y)\log_2 t.
  $$

### Step 5. Elementary Proof of $H(y, t) \ge 0$ for All $y \in [0, 1]$ and $t \ge 1$

- **Case 1: $y \in [1/2, 1]$.**
  By weighted AM–GM, $1 + (t-1)y = (1-y)\cdot 1 + y\cdot t \ge t^y$, so $\log_2(1 + (t-1)y) \ge y\log_2 t$. Therefore:

  $$
  H(y, t) \ge 2y(2y - 1) + 2(1-y)\log_2\!\left(1 + \frac{1}{t}\right) + y(2y - 1)\log_2 t \ge 0,
  $$

  since every term is non-negative for $y \in [1/2, 1]$ and $t \ge 1$.

- **Case 2: $y \in [0, 1/2]$.**
  At $y = 0$, $H(0, t) = 2\log_2(1 + 1/t) > 0$. Assume $y \in (0, 1/2]$ and set $s := 1/t \in (0, 1]$, $a := 2y(1-y) \in (0, 1/2]$, $b := 1 - a = 1 - 2y + 2y^2 \in [1/2, 1)$. Rewrite

  $$
  H(y, t) = 2y(2y-1) + \log_2\!\left(\frac{\big(y + (1-y)s\big)(1 + s)^{2(1-y)}}{s^b}\right).
  $$

  Since $2(1-y) \ge 1$ and $s > 0$, **Bernoulli's inequality** gives $(1+s)^{2(1-y)} \ge 1 + 2(1-y)s$, and dropping $2(1-y)^2 s^2 \ge 0$ yields

  $$
  \big(y + (1-y)s\big)(1+s)^{2(1-y)} \ge y + (1-y)(1+2y)s.
  $$

  Applying **weighted AM–GM** with weights $a + b = 1$:

  $$
  y + (1-y)(1+2y)s \ge \left(\frac{y}{a}\right)^a \left(\frac{(1-y)(1+2y)}{b}\right)^b s^b = \left(\frac{1}{2(1-y)}\right)^a \left(\frac{1+y-2y^2}{1-2y+2y^2}\right)^b s^b.
  $$

  The factor $s^b$ cancels identically! Using $2y(2y-1) - a = 6y^2 - 4y$, we obtain the $t$-independent lower bound

  $$
  H(y, t) \ge \psi(y) := (6y^2 - 4y) - \frac{a}{\ln 2}\ln(1-y) + \frac{b}{\ln 2}\ln\!\left(1 + \frac{y(3-4y)}{1-2y+2y^2}\right).
  $$

  Now apply three elementary inequalities valid on $y \in (0, 1/2]$:
  1. $6y^2 - 4y \le 0$ and $\ln 2 < 7/10$, so $(6y^2 - 4y)\ln 2 \ge \frac{7}{10}(6y^2 - 4y)$.
  2. $-\ln(1-y) \ge y$.
  3. $\ln(1 + u) \ge \frac{2u}{2+u}$ for all $u \ge 0$ (since $\frac{d}{du}[\ln(1+u) - \frac{2u}{2+u}] = \frac{u^2}{(1+u)(2+u)^2} \ge 0$). With $u = \frac{y(3-4y)}{1-2y+2y^2} \ge 0$, we have $2 + u = \frac{2-y}{1-2y+2y^2}$, so $\frac{2u}{2+u} = \frac{2y(3-4y)}{2-y}$.

  Multiplying $\ln(2)\,\psi(y)$ by $\frac{10(2-y)}{y} > 0$ gives

  $$
  \frac{10(2-y)\ln 2}{y}\,\psi(y) \ge 7(6y-4)(2-y) + 20y(1-y)(2-y) + 20(1-2y+2y^2)(3-4y) = 4 - 48y + 178y^2 - 140y^3.
  $$

  Substituting $z := 2y \in (0, 1]$ and $h := z - \frac{1}{3} \in \big(-\frac{1}{3}, \frac{2}{3}\big]$:

  $$
  2(4 - 48y + 178y^2 - 140y^3) = 8 - 48z + 89z^2 - 35z^3 = \frac{16}{27} - \frac{1}{3}h + 54h^2 - 35h^3.
  $$

  Since $h \le \frac{2}{3}$, we have $54h^2 - 35h^3 = h^2(54 - 35h) \ge \frac{92}{3}h^2 \ge 30h^2$, hence

  $$
  \frac{16}{27} - \frac{1}{3}h + 54h^2 - 35h^3 \ge 30\left(h - \frac{1}{180}\right)^2 + \frac{16}{27} - \frac{1}{1080} > \frac{1}{2} > 0.
  $$

  Thus $\psi(y) > 0$ and $H(y, t) > 0$ for all $y \in (0, 1/2], t \ge 1$.

By symmetry, $R(p_{01}, p_{21}; v_0, v_1, u_1; t) \ge 0$ as well, so $4\Delta \ge 0$. By induction on $n$, Theorem C holds. Its diagonal case gives Theorem B, and Lemmas 1 and 2 then give Theorem A. $\blacksquare$

---

## 4. Projection and influence

### Theorem D (Two-Upset Projection-Influence Theorem)
For any $m \ge 1$, any two nested upsets $U_0 \subseteq U_1 \subseteq \{0,1\}^m$ (densities $\mu_0 \le \mu_1$), and any coordinate ordering $\pi \in S_m$:

$$
\frac{1}{4}\sum_{j=1}^m \Big(I_j(U_0)\Pr_{X_{<j}}[\rho_j^{(U_1)}(X_{<j}) > 0] + I_j(U_1)\Pr_{X_{<j}}[\rho_j^{(U_0)}(X_{<j}) > 0]\Big) \ge 2\mu_0(1 - \mu_1).
$$

**Proof.** Use $U=U_0$ and $V=U_1$ in Theorem C, divide by $L$, and let $L$ increase to infinity. For each prefix the logarithm divided by $L$ tends to the indicator of positive conditional density. The sum is finite. On the right, $c=\mu_0$ and $w=\mu_1$. Each term with a positive coefficient multiplying $\log_2(t/(1+(t-1)x))$ has $x>0$, so that logarithm stays bounded. This proves the displayed inequality, including empty-set cases. $\square$

## 5. Checks

The [algebra checker](checks/cube.py) tests the nine-atom identity over the rationals. Subtract the right side from the left with the seven logarithms regarded as independent symbols. The difference is affine in those symbols, and of degree at most two in the nine masses. Its values at the vertices and edge midpoints of the probability simplex determine this quadratic. At each node it suffices to check zero and the seven coordinate vectors for the log symbols. The shifted cubic is checked at four distinct rational arguments.

For the numerical portion the checker enumerates 166 nonempty proper upsets on four bits in all 24 orders, for $t=1,1.5,2,4,25,50$. It checks all $168^2$ ordered pairs in the standard order for C, including empty and full upsets. Simultaneous relabelling covers every order. These comparisons use floating point with tolerance $10^{-11}$. The [original diagnostic calculations](experiments/cube_diagnostics.py) include a finite-difference test of the derivative and 5,000 sampled atom vectors. Their numerical precision differs by test. The derivative error in our replay was about $10^{-7}$. The finite checks supplement the paper argument.
