# 単調重み・サイズ幅・上圧縮の三つの計算

$c_{\rm UC}$ は通常の最大点頻度の下限、$c_{\rm mon}$ は包含単調な確率重みでの同じ下限。空でない台を使用する。$h$ は底2の二項エントロピー。$I_i$ は終端上集合の $i$ 境界の族サイズに対する割合、$\Delta_i$ は圧縮で新しく $i$ を得る行の割合である。

**命題 F1.1.** 任意の有限和閉族 $\mathcal{F} \subseteq 2^X$（$\mathcal{F} \neq \{\emptyset\}$）に対し、ミニマックス値を
$$v(\mathcal{F}) := \max_{q \in \Delta(X)} \min_{\substack{\mathcal{G} \subseteq \mathcal{F} \\ \mathcal{G}\text{ 非空上集合}}} \frac{1}{|\mathcal{G}|}\sum_{A \in \mathcal{G}} q(A)$$
と定める（$q(A) := \sum_{x \in A} q_x$）。このとき：
1. $v(\mathcal{F}) \ge c_{\mathrm{mon}} = c_{\mathrm{UC}}$。特に $p_{\max}(\mathcal{F}) \le c_{\mathrm{UC}} + \delta$ のとき、$v(\mathcal{F})$ を達成する $q^* \in \Delta(X)$ は $\mathbb{E}_{\mathrm{Unif}(\mathcal{F})}[q^*(A)] \in [c_{\mathrm{UC}},\, c_{\mathrm{UC}}+\delta]$、およびすべての非空上集合 $\mathcal{G} \subseteq \mathcal{F}$ で $\mathbb{E}[q^*(A) \mid A \in \mathcal{G}] \ge c_{\mathrm{UC}}$、すべての $B \in \mathcal{F}$ で $\mathbb{E}[q^*(A) \mid A \subseteq B] \le c_{\mathrm{UC}} + \delta / \lambda_B$（$\lambda_B := |\mathcal{F}_{\le B}|/|\mathcal{F}|$）を満たす。
2. 任意の整数 $k \ge 1$ に対し、直積族 $\mathcal{F}^{\otimes k} \subseteq 2^{[k] \times X}$ について $v(\mathcal{F}^{\otimes k}) \ge v(\mathcal{F})$ が成り立つ。

**証明.**
(1) $\mathcal{F}$ 上の包含単調な確率分布全体の凸多面体 $\mathcal{M}_{\mathrm{mon}}(\mathcal{F}) := \{\mu \in \Delta(\mathcal{F}) : A \subseteq B \Rightarrow \mu(A) \le \mu(B)\}$ は、非空な上集合 $\mathcal{G} \subseteq \mathcal{F}$ 上の一様分布 $\mathrm{Unif}(\mathcal{G})$ の凸包に一致する（任意の包含単調非負関数は上集合指示関数の非負線形結合として Choquet 分解できるため）。ゆえに von Neumann のミニマックス定理より
$$v(\mathcal{F}) = \max_{q \in \Delta(X)} \min_{\mu \in \mathcal{M}_{\mathrm{mon}}(\mathcal{F})} \sum_{A \in \mathcal{F}} \mu(A) q(A) = \min_{\mu \in \mathcal{M}_{\mathrm{mon}}(\mathcal{F})} \max_{x \in X} \mu(\mathcal{F}_x) \ge c_{\mathrm{mon}}.$$
Estereg（2026）の単調重み定理 $c_{\mathrm{mon}} = c_{\mathrm{UC}}$ より $v(\mathcal{F}) \ge c_{\mathrm{UC}}$。また $\mathcal{G} = \mathcal{F}$ を取れば $c_{\mathrm{UC}} \le v(\mathcal{F}) \le \mathbb{E}[q^*(A)] = \sum_x q^*_x p_x(\mathcal{F}) \le p_{\max}(\mathcal{F}) \le c_{\mathrm{UC}} + \delta$。主下方部分族 $\mathcal{F}_{\le B}$ の補集合 $\mathcal{G}_B := \mathcal{F} \setminus \mathcal{F}_{\le B}$ は上集合（$B = X$ のときは $\lambda_B = 1$ で自明）ゆえ、$\lambda_B \mathbb{E}[q^*(A) \mid A \subseteq B] + (1-\lambda_B)\mathbb{E}[q^*(A) \mid A \in \mathcal{G}_B] = \mathbb{E}[q^*(A)] \le c_{\mathrm{UC}} + \delta$ に $\mathbb{E}[q^*(A) \mid A \in \mathcal{G}_B] \ge c_{\mathrm{UC}}$ を代入して $\mathbb{E}[q^*(A) \mid A \subseteq B] \le c_{\mathrm{UC}} + \delta/\lambda_B$ を得る。

(2) $q^* \in \Delta(X)$ を $v(\mathcal{F})$ の達成点とし、$Q \in \Delta([k] \times X)$ を $Q_{(j, x)} := \frac{1}{k} q^*_x$ と定義する。$\mathcal{G} \subseteq \mathcal{F}^k$ を任意の非空上集合とする。各 $j \in [k]$ と $A_{-j} \in \mathcal{F}^{k-1}$ に対し、スライス $\mathcal{G}_{j, A_{-j}} := \{A_j \in \mathcal{F} : (A_1,\dots,A_k) \in \mathcal{G}\}$ は空か $\mathcal{F}$ の非空上集合である。非空な各スライス上で $\mathbb{E}[q^*(A_j) \mid A_j \in \mathcal{G}_{j, A_{-j}}] \ge v(\mathcal{F})$ が成り立つので、$A_{-j}$ にわたり重み $|\mathcal{G}_{j, A_{-j}}|/|\mathcal{G}|$ で平均すれば $\mathbb{E}[q^*(A_j) \mid A \in \mathcal{G}] \ge v(\mathcal{F})$。$j = 1,\dots,k$ で平均して $\mathbb{E}[Q(A) \mid A \in \mathcal{G}] \ge v(\mathcal{F})$ を得る。$\square$

**命題 F2.1.** 任意の有限和閉族 $\mathcal{A} \subseteq 2^{[n]}$ に対し、$p_i := p_i(\mathcal{A})$、$V(\mathcal{A}) := \sum_{i=1}^n p_i(1 - p_i)$ とおく。このとき：
1. $\mathbb{E}_{A, B \sim \mathrm{Unif}(\mathcal{A})}[|A \cup B| - |A|] = V(\mathcal{A})$。特に、$W := \max_{A \in \mathcal{A}} |A| - \min_{A \in \mathcal{A}} |A|$ なら $V(\mathcal{A}) \le W$。
2. $g(t) := h\bigl(\frac{1-\sqrt{1-4t}}{2}\bigr)$ は $[0, \frac{1}{4}]$ 上で厳密に凹かつ単調増加であり、
   $$\log_2 |\mathcal{A}| \le n \cdot g\!\left(\min\!\left(\frac{1}{4},\, \frac{V(\mathcal{A})}{n}\right)\right).$$
   特に $0<W \le n/4$ なら $|\mathcal{A}| \le \bigl(\frac{e n}{2 W}\bigr)^{2 W}$（さらに $W/n \to 0$ では $\log_2|\mathcal{A}| \le W \log_2(en/W) + O(W^2/n)$）。

**証明.**
(1) $A, B \sim \mathrm{Unif}(\mathcal{A})$ 独立のとき、各座標 $i \in [n]$ について $\Pr(i \in A \cup B) - \Pr(i \in A) = (2p_i - p_i^2) - p_i = p_i(1-p_i)$。線形性より $\mathbb{E}[|A \cup B| - |A|] = \sum_{i=1}^n p_i(1-p_i) = V(\mathcal{A})$。$\mathcal{A}$ が和閉ゆえ $A \cup B \in \mathcal{A}$ であり、$|A \cup B| - |A| \le \max_{C \in \mathcal{A}}|C| - \min_{C \in \mathcal{A}}|C| = W$ が常に成り立つため $V(\mathcal{A}) \le W$。

(2) $t = p(1-p)$（$p \in (0, \frac{1}{2})$）、$s := 1 - 2p = \sqrt{1-4t} \in (0, 1)$ と変数変換すると $\frac{dt}{dp} = s$ であり、
$$g'(t) = \frac{h'(p)}{dt/dp} = \frac{1}{\ln 2}\cdot \frac{\ln\frac{1+s}{1-s}}{s} = \frac{2}{\ln 2}\sum_{k=0}^\infty \frac{s^{2k}}{2k+1}.$$
右辺の冪級数は全係数正ゆえ $s \in (0, 1)$ の狭義単調増加関数であり、$s = \sqrt{1-4t}$ は $t \in (0, \frac{1}{4})$ の狭義単調減少関数なので、$g'(t)$ は $t$ について狭義単調減少（すなわち $g''(t) < 0$、厳密凹）かつ正である。
よってエントロピーの劣加法性と Jensen の不等式より
$$\log_2 |\mathcal{A}| = H(A) \le \sum_{i=1}^n h(p_i) = \sum_{i=1}^n g\bigl(p_i(1-p_i)\bigr) \le n \cdot g\!\left(\frac{V(\mathcal{A})}{n}\right).$$
（$W \le n/4$ のとき $p_{\mathrm{eff}} = \frac{1-\sqrt{1-4W/n}}{2} = \frac{2W/n}{1+\sqrt{1-4W/n}} \le \frac{2W}{n} \le \frac{1}{2}$ であり、任意の $p \in (0, 1)$ で $-(1-p)\ln(1-p) \le p$ より $h(p) \le p \log_2(e/p)$ かつ $h$ は $[0, \frac{1}{2}]$ で単調増加ゆえ、$g(W/n) = h(p_{\mathrm{eff}}) \le h(2W/n) \le \frac{2W}{n}\log_2\bigl(\frac{e n}{2 W}\bigr)$、すなわち $|\mathcal{A}| \le \bigl(\frac{en}{2W}\bigr)^{2W}$ が無条件に従う。さらに族の最大元から欠ける点は高々 $W$ 個なので、$1\le W\le n/4$ では $|\mathcal A|\le\sum_{j=0}^W\binom{n}{j}\le(en/W)^W$ も従う。$W=0$ は一点族として扱う。）$\square$

**命題 F3.1.** 任意の有限集合族 $\mathcal{A} \subseteq 2^{[n]}$（$|\mathcal{A}| \ge 1$）、任意の順列 $\pi \in S_n$、任意の $i \in [n]$ に対し、座標上圧縮列 $u_{\pi(n)} \circ \dots \circ u_{\pi(1)}$ が定める全単射 $A \mapsto F_A^\pi$ と終端フィルター $\mathcal{F}^\pi = \{F_A^\pi : A \in \mathcal{A}\}$ について
$$p_i(\mathcal{A}) - \frac{1}{2} = \frac{1}{2}\, I_i(\mathcal{F}^\pi) - \Delta_i(\pi)$$
が成り立つ。

**証明.** フィルター $\mathcal{F}^\pi$ において、$i \notin F \in \mathcal{F}^\pi$ ならば $F \cup \{i\} \in \mathcal{F}^\pi$ なので、$F \mapsto F \cup \{i\}$ は $\mathcal{F}^\pi_{\bar{i}}$ から $\mathcal{F}^\pi_i$ への単射であり、その像の補集合が正確に $i$-境界 $\partial_i \mathcal{F}^\pi := \{F \in \mathcal{F}^\pi : i \in F,\, F \setminus \{i\} \notin \mathcal{F}^\pi\}$ である。したがって
$$|\mathcal{F}^\pi_i| - |\mathcal{F}^\pi_{\bar{i}}| = |\partial_i \mathcal{F}^\pi| \implies p_i(\mathcal{F}^\pi) = \frac{|\mathcal{F}^\pi_i|}{|\mathcal{A}|} = \frac{1}{2} + \frac{1}{2}\, I_i(\mathcal{F}^\pi).$$
一方、各 $A \in \mathcal{A}$ に対し $A \subseteq F_A^\pi$ なので、$i \in F_A^\pi$ であるのは「$i \in A$」または「$i \in F_A^\pi \setminus A$」（互いに排反）のときに限る。全 $A \in \mathcal{A}$ で平均して $p_i(\mathcal{F}^\pi) = p_i(\mathcal{A}) + \Delta_i(\pi)$。両式を等置すれば求める恒等式を得る。$\square$
