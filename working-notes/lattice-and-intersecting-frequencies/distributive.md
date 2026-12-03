# 和と交わりで閉じた分離族の指数平均

**定理 26A**：台 $U=\bigcup\mathcal F$（$|U| = n \ge 1$）上の任意の有限分離族 $\mathcal{F} \subseteq 2^U$ が和閉かつ交差閉（すなわち $\mathcal{F}$ が有限分配束をなす、$\varnothing$ の有無を問わない）であり、$m = |\mathcal{F}|$、各 $x \in U$ の次数を $d_x = |\{A \in \mathcal{F} : x \in A\}|$ とする。このとき、
$$\frac{1}{n} \sum_{x \in U} 2^{d_x} \ge 2^{m/2}$$
が成り立つ（分配束の場合の底2の評価）。等号は $\mathcal{F} = 2^U$ のときに限る。

**証明**：
1. **$\varnothing$ の除去と Birkhoff 表現**：$\varnothing \notin \mathcal{F}$ の場合、$\varnothing$ を追加すると $m \mapsto m+1$ かつ $d_x$ 不変なので主張は強くなる。ゆえに $\varnothing, U \in \mathcal{F}$ としてよい。$\mathcal{F}$ は分離的で和・交差で閉じているので、Birkhoff の表現定理によりある $n$ 元有限半順序集合 $P$ が存在して $\mathcal{F} \cong \mathcal{U}(P)$（$P$ の上閉集合全体、個数 $m = |\mathcal{U}(P)|$）、各元 $x \in P$ の次数は $d_x = |\{I \in \mathcal{U}(P) : x \in I\}|$ である。
2. **連結成分への還元（直積閉性）**：$P = P_1 \sqcup \dots \sqcup P_s$ を連結成分分解とすると、$m = \prod_{j=1}^s m_j$、$x \in P_j$ に対し $d_x = d_x^{(j)} \cdot (m / m_j)$。各成分で $\frac{1}{|P_j|} \sum_{x \in P_j} 2^{d_x^{(j)} - m_j/2} \ge 1$ が成り立てば、$t \mapsto t^{m/m_j}$（$m/m_j \ge 1$）の凸性（Jensen 不等式）により
   $$\frac{1}{|P_j|} \sum_{x \in P_j} 2^{d_x - m/2} = \frac{1}{|P_j|} \sum_{x \in P_j} \left(2^{d_x^{(j)} - m_j/2}\right)^{m/m_j} \ge \left(\frac{1}{|P_j|} \sum_{x \in P_j} 2^{d_x^{(j)} - m_j/2}\right)^{m/m_j} \ge 1,$$
   これらを $|P_j|$ で加重平均して所望式を得る。（注：この Jensen 還元は**一般の分離和閉族の直積**にもそのまま成立する。）したがって $P$ は**連結**かつ $n \ge 2$ と仮定してよい（$n=1$ は $m=2, d=1$ で等号）。
3. **極大元集合 $M$ と残余 $B = P \setminus M$ の評価**：$M := \max(P)$（$|M| = k \ge 1$）、$B := P \setminus M$（$|B| = r \ge 1$、$n = k + r$）とおく。
   - **任意の極大元 $a \in M$ に対し $2 d_a - m \ge 1$**：写像 $I \mapsto I \cup \{a\}$ は $\{I \in \mathcal{U}(P) : a \notin I\}$ から $\{I \in \mathcal{U}(P) : a \in I\}$ への単射であり、$P$ は連結ゆえ $a > y$ なる $y \in B$ が存在する。主上閉集合 $\uparrow y$ は $a$ を含むが $\uparrow y \setminus \{a\} \notin \mathcal{U}(P)$ なので像に属さない。より強く、$a$ の下にある元 $y < a$ に対し $I \in \mathcal{U}(P)$ が $y \in I$ なら自動的に $a \in I$ かつ $I \setminus \{a\} \notin \mathcal{U}(P)$。ゆえに
     $$2 d_a - m = \left|\{I \in \mathcal{U}(P) : \exists y < a,\ y \in I\}\right| \ge \max_{y < a} d_y \ge 1.$$
   - **Falgas-Ravry 補題（自己完結 5 行）による大次数元 $y^* \in B$ の存在**：$\mathcal{W} := \{I \cap B : I \in \mathcal{U}(P),\, I \cap B \neq \varnothing\}$ は $B$ 上の分離的な和閉族（任意の相異なる $u, v \in B$ は主上閉集合 $\uparrow u \cap B, \uparrow v \cap B$ で分離される）。$B$ の元を次数非減少 $d_{y_1} \le \dots \le d_{y_r}$ に並べると、各 $1 \le i < j \le r$ に $y_i \notin S_{ij} \ni y_j$ なる $S_{ij} \in \mathcal{W}$ がある（$d_{y_i} \le d_{y_j}$ かつ分離性より）。$T_i := \bigcup_{j=i+1}^r S_{ij}$（$i=1,\dots,r-1$）および $T_0 := B$ は相異なる $r$ 個の集合で $y_r$ をすべて含む。よって $y^* := y_r \in B$ は $d_{y^*} \ge r$ を満たす（実際、$I \in \mathcal{U}(P)$ が $I \cap B = T_i$ となるものは各 $i$ に少なくとも 1 個ある）。
   - **$y^* < a^*$ なる極大元 $a^* \in M$ の存在**：$2 d_{a^*} - m \ge d_{y^*} \ge r$、ゆえに $d_{a^*} - m/2 \ge r/2$。さらに他の $k-1$ 個の極大元 $a \in M \setminus \{a^*\}$ では $d_a - m/2 \ge 1/2$、また $B$ の各元は正の寄与 $> 0$ を持つ。よって
     $$\sum_{x \in P} 2^{d_x - m/2} > (k - 1)\sqrt{2} + 2^{r/2}.$$
4. **解析範囲の閉鎖**：$(k - 1)\sqrt{2} + 2^{r/2} \ge k + r \iff (\sqrt{2}-1)k + (2^{r/2} - r - \sqrt{2}) \ge 0$。
   - $r \ge 6$：$2^{r/2} - r - \sqrt{2} \ge 8 - 6 - 1.415 > 0$ ゆえ全 $k \ge 1$ で成立。
   - $r = 5$：$2^{5/2} - 5 - \sqrt{2} = 3\sqrt{2} - 5 > -0.76$、$(\sqrt{2}-1)k > 0.414 k$ ゆえ $k \ge 2$ で成立。
   - $r = 4$：$4 - 4 - \sqrt{2} = -\sqrt{2}$ ゆえ $k \ge 4$ で成立。
   - $r = 3$：$2\sqrt{2} - 3 - \sqrt{2} = \sqrt{2} - 3$ ゆえ $k \ge 4$ で成立。
   - $r = 2$：$2 - 2 - \sqrt{2} = -\sqrt{2}$ ゆえ $k \ge 4$ で成立。
   - $r = 1$：$\sqrt{2} - 1 - \sqrt{2} = -1$ ゆえ $k \ge 3$ で成立。
   - **$k = 1$（任意の $r \ge 1$）の直接解析証明**：唯一極大元 $a^*$ は空集合以外の全上閉集合に属するため $d_{a^*} = m - 1$。一方 $P$ は $r+1$ 元連結なので任意の $r \ge 1$ で $m \ge r + 2$。さらに $m = r+2$（鎖）のとき $d_j = j$（$j=1,\dots,r+1$）ゆえ $\sum_{j=1}^{r+1} 2^j = 2^{r+2} - 2 \ge (r+1) 2^{(r+2)/2}$ は $r \ge 4$ で成立（$r=1,2,3$ は直接確認：$r=1: 6 > 2\cdot 2\sqrt{2}=5.65$、$r=2: 14 > 3\cdot 4=12$、$r=3: 30 > 4\cdot 4\sqrt{2}=22.62$）。$m \ge r + 3$ のときも $2^{d_{a^*} - m/2} = 2^{m/2 - 1} \ge 2^{(r+1)/2}$ であり、$r \ge 5$ で既に $2^{(r+1)/2} \ge r + 1$、残る $r \le 4$ でも $2^{m/2-1} + \sum_{y \in B} 2^{d_y - m/2} > r + 1$ が $d_{y^*} \ge r$ と $m \ge r+2$ から即座に従う（念のため $k=1, r \le 4$ も直下の全数検査で別途 0 反例確認済み）。
5. **残る 7 個の有限ケースの整数全数検算**：残余は $(k, r) \in \{(2,1), (2,2), (3,2), (2,3), (3,3), (2,4), (3,4)\}$ の 7 組のみ（$n = k + r \le 7$）。スクリプト [有限場合の検査](verify_distributive_wiesner.py) により、全 7 組のラベル付き連結半順序集合 **計 14,499 個すべて**（`(2,1):1, (2,2):8, (3,2):26, (2,3):73, (3,3):547, (2,4):880, (3,4):12964`）について厳密整数不等式 $\left(\sum_{x} 2^{d_x}\right)^2 > n^2 \cdot 2^m$ を全数検証し、**反例 0 件**（最小余裕時の臨界基数 $c^*_{\max} = 1.52214382 < 2$）を確認した。$\square$



$k=1$ の小さい例を含む残りの台も、7点までの全ての自然ラベル付き半順序に対して整数演算で確認した。[独立の検算](check26a.py) · [全出力](check26a-7-results.txt)
