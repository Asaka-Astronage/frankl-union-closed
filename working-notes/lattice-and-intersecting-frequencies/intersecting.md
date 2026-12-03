# 交差和閉族の第2頻度の比較

**定理 26B**：台 $U = \bigcup \mathcal{F}$ のサイズが $|U| \ge 2$ である任意の有限**交差和閉族** $\mathcal{F}$（任意の $A, B \in \mathcal{F}$ に対し $A \cap B \neq \varnothing$ かつ $A \cup B \in \mathcal{F}$；分離性は不要）の第 2 最大頻度 $f_2(\mathcal{F})$ は、
$$f_2(\mathcal{F}) > \frac{343}{1000} = 0.343$$
を満たす。[既報の $7/19$](../separating-ranks/NAGEL23.md) からも従う。

**証明**：$M = |\mathcal{F}|$ とし、最大頻度元を $x \in U$、残余台を $L := U \setminus \{x\}$（非空）、第 2 頻度 $f_2(\mathcal{F}) = d/M$（$d := \max_{y \in L} \deg_{\mathcal{F}}(y)$）とする。
- **Case 1（$f_1(\mathcal{F}) = 1$、すなわち $\forall A \in \mathcal{F},\ x \in A$）**：$\mathcal{G} := \{A \setminus \{x\} : A \in \mathcal{F}\}$ は $L$ 上の非自明和閉族（$|\mathcal{G}| = M$）であり、$f_2(\mathcal{F}) = f_1(\mathcal{G}) \ge \psi = \frac{3-\sqrt{5}}{2} > 0.3819 > \frac{343}{1000}$。
- **Case 2（$f_1(\mathcal{F}) < 1$）**：背理法のため $f_2 = d/M \le u := \frac{343}{1000}$ と仮定する。
  1. **交差性からの $D=0$（単元 $\{x\}$・空集合の禁止）**：$\mathcal{F}$ は交差族なので $\varnothing \notin \mathcal{F}$。また $f_1 < 1$ より $x \notin B$ なる $B \in \mathcal{F}$ が存在するので、もし $\{x\} \in \mathcal{F}$ なら $\{x\} \cap B = \varnothing$ となり交差性に反する。したがって**全ての $A \in \mathcal{F}$ に対して $A \cap L \neq \varnothing$** である。
  2. **最小横断集合（hitting set）による $M \ge 47$ の組合せ下界**：$\mathcal{F}_L := \{A \cap L : A \in \mathcal{F}\}$ は空集合を含まないため、$L$ の包含極小な横断集合 $T \subseteq L$（$t := |T| \ge 1$）をとれる。極小性より各 $y \in T$ に対し $B_y \cap T = \{y\}$ なる $B_y \in \mathcal{F}$ が存在する。$\{B_y : y \in T\}$ の非空部分集合の合併は相異なる $2^t - 1$ 個の $\mathcal{F}$ の元を与え、各 $y \in T$ はそのうち $2^{t-1}$ 個に属するため **$d \ge 2^{t-1}$**。さらに全ての $A \in \mathcal{F}$ が $T$ と交わり、上の $2^t - 1$ 個の合併のうち $k$ 個の合併（$\binom{t}{k}$ 個）は $T$ の $k$ 点に重複計上されるため、
     $$\sum_{y \in T} \deg_{\mathcal{F}}(y) - M \ge \sum_{k=1}^t \binom{t}{k}(k - 1) = (t - 2) 2^{t-1} + 1.$$
     左辺 $\le t d \le t \lfloor u M \rfloor$ ゆえ、
     $$M \le t \lfloor u M \rfloor - (t - 2) 2^{t-1} - 1, \qquad 2^{t-1} \le \lfloor u M \rfloor.$$
     $t \ge 5$ なら $u M \ge 2^{t-1} \ge 16 \implies M \ge \lceil 16000/343 \rceil = 47$。$t \in \{1, 2, 3, 4\}$ については $1 \le M \le 46$ の全整数で上式が成立しない（$t=1: M \le \lfloor u M \rfloor$ 不可；$t=2: M \le 2\lfloor u M \rfloor - 1 < 0.686 M$ 不可；$t=3,4$ は verify_f26_inter_f2_rational.py で全数 0 解を確認）。よって**無条件に $M \ge 47$**。
  3. **$x$-末尾エントロピー連鎖律による $M \le 45$ の上界**：$A, B \sim \mathrm{Unif}(\mathcal{F})$ を独立にとる。写像 $A \mapsto A_L := A \cap L$ の繊維サイズは $1$ または $2$ であり、サイズ $2$ の繊維の個数を $g_2$、$q := \frac{2 g_2}{M} \in [0, 1]$ とおく。すると
     $$H(A_L) = \log_2 M - q.$$
     また $L$ の全座標 $y \in L$ で $\Pr(y \in A_L) \le u < \psi$ ゆえ、Sawin (2022) Lemma 3 / Das–Wu (2024) Lemma 2.5（$\kappa_2(u) := \frac{h_2(2u - u^2)}{h_2(u)}$、$u \le \psi$）より
     $$H((A \cup B)_L) \ge \kappa_2(u) H(A_L) = \kappa_2(u)(\log_2 M - q).$$
     次に $x$ 座標を連鎖律の**末尾**に置くと、データ処理不等式（条件付けはエントロピーを減らす）より
     $$H((A \cup B)_x \mid (A \cup B)_L) \ge H((A \cup B)_x \mid A_L, B_L).$$
     $A_L, B_L$ がともにサイズ $2$ の繊維に落ちる事象は確率 $q^2$ で起き、その条件のもとで $A_x, B_x$ は独立な $\mathrm{Bernoulli}(1/2)$ ゆえ $(A \cup B)_x \sim \mathrm{Bernoulli}(3/4)$ となり条件付きエントロピーは $h_2(3/4)$。したがって
     $$\log_2 M \ge H(A \cup B) = H((A \cup B)_L) + H((A \cup B)_x \mid (A \cup B)_L) \ge \kappa_2(u)(\log_2 M - q) + q^2 h_2(3/4).$$
     移項して $q \in [0, 1]$ について右辺を最大化すると、
     $$(\kappa_2(u) - 1) \log_2 M \le \kappa_2(u) q - h_2(3/4) q^2 \le \frac{\kappa_2(u)^2}{4 h_2(3/4)}.$$
     verify_f26_inter_f2_rational.py により、浮動小数点を一切使わない純粋な有理数区間算術（`fractions.Fraction`＋テイラー厳密誤差上界）で
     $$\kappa_2(343/1000) \in [1.063403525632,\, 1.063403525634], \quad h_2(3/4) \in [0.811278124459,\, 0.811278124459],$$
     $$\log_2 M \le \frac{\kappa_2(u)^2}{4(\kappa_2(u)-1) h_2(3/4)} \le 5.496080 < 5.523561 \le \log_2 46$$
     を厳密検証した。よって **$M \le 45$**。これは $M \ge 47$ と矛盾する。$\square$
