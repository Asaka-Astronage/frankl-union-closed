# 一様な正の傾きでの Reimer の不等式と点頻度

以下の W1 は一様な試験分布を基準にした一出力の自由エネルギー差についての評価である。W2 のスカラー試験では、各入力の条件付き確率の法則に積測度 $\nu^{\otimes k}$ を用いる。この仮定を実際の従属した接頭辞の結合に拡張する主張は取り下げる。
## 1. 記号と設定

記号は [独立標本の補題](../independent.md)（6–11 行）に従う。

- $h(x)=-x\log x-(1-x)\log(1-x)$（自然対数、$h(0)=h(1)=0$）。$\varphi=\frac{1+\sqrt{5}}{2}\approx 1.618034$、$1/\varphi\approx 0.618034$、$\psi=1-1/\varphi=\frac{3-\sqrt{5}}{2}\approx 0.381966$。
- $F\subseteq 2^{[n]}$ は有限の和閉族（$A,B\in F\Rightarrow A\cup B\in F$）、$F\neq\varnothing$、$F\neq\{\varnothing\}$。
- 一様逆温度 $\beta\ge 0$ に対し、$r=e^\beta\ge 1$、$t=e^{-\beta}\in(0,1]$、$p(\beta)=\frac{e^\beta}{1+e^\beta}\in[1/2,1)$、$c(\beta)=1-p(\beta)=\frac{1}{1+e^\beta}\in(0,1/2]$。
- 分配関数 $Z_F(\beta)=\sum_{A\in F}e^{\beta|A|}$、Maxwell–Boltzmann 分布（重み付き立方体 $\mu_{p(\beta)}^{\otimes n}$ の $F$ への条件付け）$\pi_\beta(A)=e^{\beta|A|}/Z_F(\beta)$（$A\in F$）。
- 座標 $i\in[n]$ に対し、$Q_i:=\Pr_{\pi_\beta}(i\notin X\mid X_{<i})$、$m_i:=\mathbb{E}[Q_i]=\Pr_{\pi_\beta}(i\notin X)=1-\Pr_{\pi_\beta}(i\in X)$、$\nu_i:=\mathcal{L}(Q_i)$。
- $g_\beta(x):=h(x)-\beta x$（$x\in[0,1]$）。$g_\beta$ は狭義凹で、$g_\beta'(x)=\log\frac{1-x}{x}-\beta$ は $x=c(\beta)$ でただ一つの最大値 $g_\beta(c(\beta))=\log(1+e^{-\beta})$ を取る。
- $R(m):=\frac{h(m)-h(m^2)}{m(1-m)}$、$q_{\mathrm{ind}}(\beta)=1-m^*(\beta)$（$R(m^*(\beta))=\beta$ の一意解、`PROOF.md` 17 行）。

---

## 2. 定理 1：Reimer（2003）と独立 2 標本 KL による無条件の 1 次改善（紙の証明・計算機支援なし）

KL の余裕に頼らない $\beta=0$ の組合せ論的情報として、**Reimer の平均サイズ定理**（Reimer 2003, *Combin. Probab. Comput.* 12, 89–93；`literature/canon/problems/frankl/lib/arxiv_1704.07022.txt` 31–35 行）を重み付き立方体 $\pi_\beta$ へ持ち込む。

### 補題 1（$\beta\ge 0$ での無条件 Reimer 不等式と厳密分散恒等式、紙）

任意の非空有限和閉族 $F\subseteq 2^{[n]}$ と任意の一様逆温度 $\beta\ge 0$ に対し、
$$\mathbb{E}_{\pi_\beta}|A|-\frac{1}{2\log 2}\,H(\pi_\beta)\;=\;\left(\mathbb{E}_{\pi_0}|A|-\frac{1}{2\log 2}\log|F|\right)+\int_0^\beta\left(1+\frac{s}{2\log 2}\right)\mathrm{Var}_{\pi_s}(|A|)\,ds\;\ge\;0. \tag{1}$$
特に $\mathbb{E}_{\pi_\beta}|A|\ge\frac{1}{2\log 2}H(\pi_\beta)$、鎖律で書けば
$$\sum_{i=1}^n\left(\frac{1}{2\log 2}\,\mathbb{E}[h(Q_i)]-(1-m_i)\right)\;\le\;0. \tag{2}$$

*証明.* $\Phi(s):=\log Z_F(s)$ と置くと $\Phi'(s)=\mathbb{E}_{\pi_s}|A|$、$\Phi''(s)=\mathrm{Var}_{\pi_s}(|A|)\ge 0$。また $H(\pi_s)=\Phi(s)-s\Phi'(s)$ より $\frac{d}{ds}H(\pi_s)=-s\Phi''(s)=-s\,\mathrm{Var}_{\pi_s}(|A|)$。したがって
$$\frac{d}{ds}\left(\mathbb{E}_{\pi_s}|A|-\frac{1}{2\log 2}H(\pi_s)\right)=\left(1+\frac{s}{2\log 2}\right)\mathrm{Var}_{\pi_s}(|A|)\ge 0.$$
これを $[0,\beta]$ で積分し、$s=0$ での非負性に Reimer の平均サイズ定理 $\mathbb{E}_{\pi_0}|A|\ge\frac{1}{2}\log_2|F|=\frac{1}{2\log 2}\log|F|$ を適用すれば (1) を得る。$H(\pi_\beta)=\sum_i\mathbb{E}[h(Q_i)]$ と $\mathbb{E}_{\pi_\beta}|A|=\sum_i(1-m_i)$ より (2) が従う。$\square$

> **注意（不均一 $\vec\beta$ での破れ、反例 2）：** 座標ごとに異なる $\beta_i\ge 0$ では $\mathbb{E}_{\pi_{\vec\beta}}|A|\ge\mathbb{E}_{\pi_0}|A|$ が偽になる。実際、3 成員の和閉族 $F=\{\{1\},\{2,3,4\},\{1,2,3,4\}\}$ で $\beta_1=10,\ \beta_2=\beta_3=\beta_4=0$ とすると $\mathbb{E}_{\pi_0}|A|=8/3\approx 2.6667$ なのに $\mathbb{E}_{\pi_{\vec\beta}}|A|\approx 2.5000<8/3$（`exp17_check_all_numbers.py` で検算）。よって補題 1 は一様逆温度 $\beta$（Zargar 2023・一様重み付き立方体 $\mu_p$）の性質である。

### 補題 2（Sawin の変分還元＋Boppana、紙）

$\lambda_S\in(0,1]$、$m\in(0,1)$ とし、$[0,1]$ 上の平均 $m$ の確率測度 $\nu$ に対し $J_{\lambda_S}(\nu):=\mathbb{E}_{Q,Q'\sim\nu}[h(QQ')]-\lambda_S\mathbb{E}_{Q\sim\nu}[h(Q)]$ と置く。$\varphi m\ge\lambda_S$ ならば $J_{\lambda_S}(\nu)\ge 0$。さらに $\varphi m>\lambda_S$ かつ $\mathrm{supp}(\nu)\not\subseteq\{0,1\}$ ならば $J_{\lambda_S}(\nu)>0$。

*証明.* [独立標本の補題](../independent.md) 補題 B (i)–(iv)（43–57 行）および [共有しきい値による証明](../threshold-coupling.md) 補題 3（72–73 行）と同じ論法による。弱コンパクト性から最小化測度 $\nu_*$ が存在し、$\nu_*$ が $(0,1)$ に質量を持つなら $f(x):=2\mathbb{E}_{Z\sim\nu_*}[h(Zx)]-\lambda_S h(x)$ について
$$x(1-x)f''(x)=\lambda_S-2\mathbb{E}\left[\frac{Z(1-x)}{1-Zx}\right],\qquad \frac{d}{dx}\big[x(1-x)f''(x)\big]=2\mathbb{E}\left[\frac{Z(1-Z)}{(1-Zx)^2}\right]>0.$$
よって $f$ は凹から凸へ高々 1 回変わり、支持直線との接触集合（したがって $\mathrm{supp}(\nu_*)$）は $\{0,q\}$（ある $q\in[m,1]$、$q$ の質量 $m/q$）に入る（$(0,1)$ に質量がなければ $q=1$）。Boppana の不等式 $h(q^2)\ge\varphi q h(q)$（$q\in[0,1]$、`arXiv:2301.09664`）より
$$J_{\lambda_S}(\nu_*)=\frac{m^2}{q^2}h(q^2)-\lambda_S\frac{m}{q}h(q)\;\ge\;\frac{m}{q}h(q)\,(\varphi m-\lambda_S)\;\ge\;0.$$
$\varphi m>\lambda_S$ かつ $J_{\lambda_S}(\nu)=0$ なら $\nu$ は最小化測度なので台は $\{0,q\}$ に入り、$q<1$ なら上式より $J_{\lambda_S}(\nu)>0$ で矛盾、よって $q=1$ すなわち $\mathrm{supp}(\nu)\subseteq\{0,1\}$。$\square$

### 定理 1（無条件・閉じた 1 次改善下界、紙の証明）

非自明な有限和閉族 $F\subseteq 2^{[n]}$（$F\neq\varnothing, F\neq\{\varnothing\}$）と任意の一様逆温度 $\beta\ge 0$ に対し、ある $i\in[n]$ が存在して
$$\Pr_{\pi_\beta}(i\in A)\;\ge\;q_{\mathrm{BR}}(\beta)\;:=\;1-\frac{1}{\varphi+\dfrac{\beta}{2\log 2}}. \tag{3}$$
特に $\beta\to 0^+$ で
$$q_{\mathrm{BR}}(\beta)=\psi+\frac{\psi}{2\log 2}\,\beta+O(\beta^2),\qquad q_{\mathrm{BR}}(\beta)-q_{\mathrm{ind}}(\beta)=\left(\frac{\psi}{2\log 2}-\frac{1}{(4\varphi+3)\log\varphi}\right)\beta+O(\beta^2)\approx\mathbf{+0.056141\,\beta}+O(\beta^2).$$

*証明.* $|F|=1$ なら $F=\{A\}$（$A\neq\varnothing$）で $i\in A$ の頻度は $1>q_{\mathrm{BR}}(\beta)$。以下 $|F|\ge 2$ とし、$m_0:=1-q_{\mathrm{BR}}(\beta)=\frac{1}{\varphi+\beta/(2\log 2)}\in(0,1/\varphi]$、$\lambda:=\beta m_0\ge 0$ と置く。すると
$$\lambda_S:=1-\frac{\lambda}{2\log 2}=1-m_0\left(\frac{1}{m_0}-\varphi\right)=\varphi m_0\in(0,1].$$
独立 2 標本の KL 不等式 $\sum_{i=1}^n\big(\mathbb{E}[h(Q_iQ_i')]-\mathbb{E}[h(Q_i)]+\beta m_i(1-m_i)\big)\le 0$（`PROOF.md` 102 行）に補題 1 の (2) の $\lambda$ 倍を加えると、$\beta m_i(1-m_i)-\lambda(1-m_i)=\beta(1-m_i)(m_i-m_0)$ より
$$\sum_{i=1}^n\Delta_i\;\le\;0,\qquad \Delta_i:=J_{\lambda_S}(\nu_i)+\beta(1-m_i)(m_i-m_0). \tag{4}$$
すべての $i$ で $\Pr_{\pi_\beta}(i\in A)<q_{\mathrm{BR}}(\beta)$、すなわち $m_i>m_0$ と仮定する。
- $m_i=1$ の座標では $Q_i\equiv 1$ なので $\Delta_i=0$。
- $m_0<m_i<1$ の座標では $\varphi m_i>\varphi m_0=\lambda_S$ なので補題 2 より $J_{\lambda_S}(\nu_i)\ge 0$、かつ $\beta(1-m_i)(m_i-m_0)\ge 0$、よって $\Delta_i\ge 0$。
- $|F|\ge 2$ かつ $\pi_\beta>0$ on $F$ より $H(\pi_\beta)=\sum_i\mathbb{E}[h(Q_i)]>0$ なので、ある $j$ で $\mathbb{E}[h(Q_j)]>0$、ゆえに $0<m_j<1$ かつ $\mathrm{supp}(\nu_j)\not\subseteq\{0,1\}$。この $j$ では補題 2 の後半より $J_{\lambda_S}(\nu_j)>0$、したがって $\Delta_j>0$。

以上より $\sum_i\Delta_i>0$ となり (4) に反する。

微分係数の比較：$q_{\mathrm{BR}}'(0)=\frac{1}{2\varphi^2\log 2}=\frac{\psi}{2\log 2}\approx 0.27553024$。一方 [独立標本の評価](../independent.md)の $R'(m)=\frac{\log m}{(1-m)^2}-\frac{\log(1+m)}{m^2}$ に $m=1/\varphi$（$1-m=1/\varphi^2$、$1+m=\varphi$、$\varphi^4+\varphi^2=4\varphi+3$）を代入すると $R'(1/\varphi)=-(4\varphi+3)\log\varphi\approx -4.55810383$、ゆえに $q_{\mathrm{ind}}'(0)=-1/R'(1/\varphi)=\frac{1}{(4\varphi+3)\log\varphi}\approx 0.21938947$。差は $\frac{\psi}{2\log 2}-\frac{1}{(4\varphi+3)\log\varphi}\approx +0.05614076>0$。$\square$

### 壁の定理 W1（$Q\equiv 1/2$ での大域的 2 次消滅障壁、紙の証明）

$X$ を $2^{[n]}$ 上の確率変数で $H(X)=n\log 2,\ \mathbb{E}|X|=n/2$（定数マルチンゲール $Q_i\equiv 1/2$、$\beta=0$ での $F=2^{[n]}$ に対応）とする。このとき $2^{[n]}$ 上の**任意の**確率分布 $P_U$ に対し、
$$\big(H(U)+\beta\mathbb{E}|U|\big)-\big(H(X)+\beta\mathbb{E}|X|\big)\;\le\;n\log\cosh\left(\frac{\beta}{2}\right)\;=\;n\left(\frac{\beta^2}{8}-\frac{\beta^4}{192}+O(\beta^6)\right). \tag{W1}$$

*証明.* 積測度 $\mu_{p(\beta)}^{\otimes n}(A)=e^{\beta|A|}/(1+e^\beta)^n$ に対する KL 発散の非負性より
$$0\le D_{\mathrm{KL}}\big(P_U\,\|\,\mu_{p(\beta)}^{\otimes n}\big)=-H(U)-\beta\mathbb{E}|U|+n\log(1+e^\beta).$$
よって $H(U)+\beta\mathbb{E}|U|\le n\log(1+e^\beta)$。一方 $H(X)+\beta\mathbb{E}|X|=n(\log 2+\beta/2)$。両式を引くと $n\log\frac{1+e^\beta}{2e^{\beta/2}}=n\log\cosh(\beta/2)$。$\square$

**壁 W1 が排除する手法クラス全体：**
KL 不等式 $D_{\mathrm{KL}}(P_U\|\pi_\beta)\ge 0$ は正確に $H(U)+\beta\mathbb{E}|U|\le\log Z_F(\beta)=H(X)+\beta\mathbb{E}|X|$ である。したがって $U\in F$ をどう構成しても——
1. 任意の $k\ge 2$ 標本の独立・従属・条件付き独立結合（Liu・Sawin・共有しきい値の証明・Hexagon）、
2. 共有接頭辞結合（はしご段 4）、
3. 重み付き射影挿入チャネル $Z'\in S_{R_t}$（$Z_{S_{R_t}}(\beta)\le Z_F(\beta)$ より同じ不等式に落ちる、はしご段 5o の重み付き版、`exp11` Part 2 で確認）、
4. エントロピー圧縮／Moser–Tardos の再標本出力 $U\in F$、
5. Maynard 型の多変数重み $W(A_1,\dots,A_k)$ で傾けた和 $U=A_1\cup\dots\cup A_k$——

**すべて $Q\equiv 1/2$ において高々 $\beta^2/8$（2 次）の矛盾量しか生めない**。本質的な理由は、$\beta=0$ で $r=1/2$ が $h(r)$ の停留点（$h'(1/2)=0, h''(1/2)=-4$）であるため、線形項 $-\beta r$ を足しても最大値の持ち上がりが $\frac{(-g_\beta'(1/2))^2}{2|g_\beta''(1/2)|}=\frac{\beta^2}{8}$ に抑えられることである。対照的に、冪集合 $2^{[n]}$ の真の頻度余裕 $p(\beta)-1/2=\frac{\beta}{4}+O(\beta^3)$ は **1 次**である。

### 壁の定理 W2（積分布のスカラー評価の上限、紙の証明）

1 座標の条件付き独立 $k$ 標本結合（$k\ge 2$、任意の対称カーネル $r_k(x_1,\dots,x_k)=\mathbb{E}_S[\prod_{j=1}^k a(x_j,S)]$、$\mathbb{E}_S[a(x,S)]=x$、$a\in[0,1]$）の 1 座標寄与は $\Delta_k(\nu)=\mathbb{E}_{Q_1,\dots,Q_k\sim\nu^{\otimes k}}[g_\beta(r_k(Q_1,\dots,Q_k))]-\mathbb{E}_{Q\sim\nu}[g_\beta(Q)]$ である。このような結合（任意の $k\ge 2$・任意のカーネル）の**任意の凸結合** $\Delta=\sum_\alpha w_\alpha\Delta_{k_\alpha}$ が「平均 $m\ge m_0$ のすべての $[0,1]$ 上の確率測度 $\nu$ で $\Delta(\nu)\ge 0$」を満たして下界 $q(\beta)=1-m_0$ を与えるならば、すべての $\beta\ge 0$ で必ず
$$q(\beta)\;\le\;q_{\mathrm{wall}}(\beta)\;:=\;1-\max_{q\in[0,1]}\frac{q\big(h(q)-\beta q\big)}{\log(1+e^{-\beta})}. \tag{W2}$$
特に：
- $\beta=0$：$q(0)\le q_{\mathrm{wall}}(0)=1-\max_{q\in[0,1]}\frac{qh(q)}{\log 2}\approx\mathbf{0.38305136}$（極値 $q_0^*\approx 0.703506$。Costa–Sadhu 2026・Jiang 2026 の厳密天井 $0.38288526$ と差 $0.000166$）。
- $\beta=0$ での傾き（包絡線定理）：$q_{\mathrm{wall}}'(0)=\frac{(q_0^*)^2-\frac{1}{2}(1-q_{\mathrm{wall}}(0))}{\log 2}\approx\mathbf{0.26898541}$（定理 1 の $q_{\mathrm{BR}}'(0)\approx 0.275530$ より小さい）。
- **スカラー試験が頻度 $1/2$ を与えられる限界：** $q_{\mathrm{wall}}(\beta)=1/2$ の一意解は
  $$\beta_{\mathrm{wall}}\approx\mathbf{0.42550943},\qquad t_{\mathrm{wall}}=e^{-\beta_{\mathrm{wall}}}\approx\mathbf{0.65343682},\qquad p_{\mathrm{wall}}\approx 0.60480085$$
  （証人 $q^*\approx 0.579869$、$\varepsilon^*=1-\frac{1}{2q^*}\approx 0.137736$）。これより小さい $\beta$（大きい $t$）では、**いかなる $k\ge 2$ 条件付き独立結合の組合せも $1/2$ を証明できない**。

*証明.* $m<m_{\mathrm{wall}}(\beta):=\max_{q\in[0,1]}\frac{q(h(q)-\beta q)}{\log(1+e^{-\beta})}$ とし、最大値を与える $q^*\in(0,1)$ を取る。任意の $q\in[0,1]$ で $h(q)-\beta q=g_\beta(q)\le g_\beta(c(\beta))=\log(1+e^{-\beta})$ なので、$m<m_{\mathrm{wall}}(\beta)=\frac{q^* g_\beta(q^*)}{\log(1+e^{-\beta})}\le q^*$、ゆえに $m<q^*\le 1$ かつ $\varepsilon:=1-m/q^*\in(0,1)$。2 点分布 $\nu:=\varepsilon\delta_0+(1-\varepsilon)\delta_{q^*}$（平均 $m$）を考える。任意の $k\ge 2$ と任意の条件付き独立結合 $r_k$ に対し、$a(0,S)=0$ より $Q_1,\dots,Q_k$ のうち一つでも $0$ なら $r_k=0$ かつ $g_\beta(0)=0$。全 $k$ 標本が $q^*$ を取る確率は $(1-\varepsilon)^k$ であり、そのとき $g_\beta(r_k(q^*,\dots,q^*))\le\log(1+e^{-\beta})$。また $\log(1+e^{-\beta})>0$ と $(1-\varepsilon)^k\le(1-\varepsilon)^2$ より
$$\Delta_k(\nu)=(1-\varepsilon)^k g_\beta(r_k(q^*,\dots,q^*))-(1-\varepsilon)g_\beta(q^*)\;\le\;(1-\varepsilon)^2\log(1+e^{-\beta})-(1-\varepsilon)g_\beta(q^*).$$
$(1-\varepsilon)=m/q^*>0$ で割ると、右辺の符号は $\frac{m}{q^*}\log(1+e^{-\beta})-g_\beta(q^*)<0$ に等しい。よってすべての $k\ge 2$・すべてのカーネルで $\Delta_k(\nu)<0$、ゆえに任意の凸結合でも $\Delta(\nu)<0$。$\square$

（具体証人の検算：$\beta=0.425$、$q=0.58$、$\varepsilon=1-0.5/0.58$ で $(1-\varepsilon)^2\log(1+e^{-\beta})-(1-\varepsilon)(h(q)-\beta q)=-1.050\times 10^{-4}<0$、`exp17_check_all_numbers.py`。）


### 予想（重み付き Reimer 不等式）

任意の非空有限和閉族 $F\subseteq 2^{[n]}$ と任意の $\beta\ge 0$ に対し、次の互いに同値な 3 条件が成り立つか：
$$\mathbb{E}_{\pi_\beta}|A|\;\ge\;\frac{p(\beta)}{h(p(\beta))}\,H(\pi_\beta)\quad\Longleftrightarrow\quad\mathbb{E}_{\pi_\beta}|A|\;\ge\;\frac{p(\beta)}{\log(1+e^\beta)}\log Z_F(\beta)\quad\Longleftrightarrow\quad\frac{d}{d\beta}\left(\frac{\log Z_F(e^\beta)}{\log(1+e^\beta)}\right)\;\ge\;0. \tag{WR}$$
（同値性は $\log Z_F=H+\beta\mathbb{E}|A|$ と $\log(1+e^\beta)-p(\beta)\beta=h(p(\beta))$ から 1 行で従う。）

### 命題 2（重み付き Reimer について今回証明できた 4 事実、紙の証明）

1. **上方閉族での無条件成立（下方閉族では逆向き）：** 任意の非空上方閉族 $U\subseteq 2^{[n]}$ と任意の $r=e^\beta>0$ で $r Z_U'(r)\ge\frac{r}{(1+r)\log(1+r)}Z_U(r)\log Z_U(r)$ が成り立つ（すなわち (WR) が全 $\beta\in\mathbb{R}$ で無条件成立）。また任意の非空下方閉族 $D\subseteq 2^{[n]}$ では逆向きの不等式 $\frac{d}{d\beta}\big(\frac{\log Z_D(e^\beta)}{\log(1+e^\beta)}\big)\le 0$ が全 $\beta\in\mathbb{R}$ で無条件成立する。
   *証明（$n$ に関する帰納法、5 行）.* $U=U_0\sqcup(U_1+\{n\})$ と分けると $U_0\subseteq U_1$ より $A:=Z_{U_0}(r)\le B:=Z_{U_1}(r)$。$c(r):=\frac{r}{(1+r)\log(1+r)}$ と置く。$A=0$ なら $rZ'/Z=1+rB'/B\ge 1+c(r)\log B\ge c(r)(\log r+\log B)$（$(1+r)\log(1+r)\ge r\log r$ より）。$A>0$ なら帰納法より $rZ'-c(r)Z\log Z\ge c(r)B\big[(1+r)\log(1+r)+x\log x-(x+r)\log(x+r)\big]$（$x:=A/B\in(0,1]$）。括弧内の関数 $f(x)$ は $f'(x)=\log\frac{x}{x+r}<0$ かつ $f(1)=0$ なので $[0,1]$ 上で非負。下方閉族では $D_1\subseteq D_0$ より $y:=B/A\in[0,1]$ で $g(y):=(1+r)\log(1+r)\,y+ry\log y-(1+ry)\log(1+ry)$ が $g(0)=g(1)=0$ かつ $g''(y)=\frac{r}{y(1+ry)}>0$（狭義凸）なので $g(y)\le 0$。$\square$
2. **重み付き立方体 Frankl 予想 $\Rightarrow$ (WR)（3 行）：** もし任意の非自明有限和閉族 $F$ で $\max_i\Pr_{\pi_\beta}(i\in A)\ge p(\beta)$（Gendler 2025 の重み付き予想）が成り立つなら、(WR) も成り立つ。
   *証明.* $n$ に関する帰納法。$q_i=\Pr_{\pi_\beta}(i\in A)\ge p(\beta)$ となる座標 $i$ で $F$ を $F_0,F_1$ に分解すると鎖律より
   $$\frac{h(p)}{p}\mathbb{E}|X|-H(X)=\left(\frac{h(p)}{p}q_i-h(q_i)\right)+(1-q_i)\left(\frac{h(p)}{p}\mathbb{E}|X^{(0)}|-H(X^{(0)})\right)+q_i\left(\frac{h(p)}{p}\mathbb{E}|X^{(1)}|-H(X^{(1)})\right).$$
   $x\mapsto h(x)/x$ は狭義減少なので $q_i\ge p\Rightarrow\frac{h(p)}{p}q_i-h(q_i)\ge 0$、残りの 2 項は帰納法の仮定より非負。$\square$
3. **和閉性が本質的（非和閉の Reimer 条件族での明示反例、反例 1）：** $n=4$ 上の 4 成員族 $S=\{\{4\},\{1,2\},\{2,3\},\{3,4\}\}$ は、主フィルタ $\mathcal{F}=\{12,123,124,1234\}$ への全単射 $\{4\}\mapsto 124,\ \{1,2\}\mapsto 12,\ \{2,3\}\mapsto 123,\ \{3,4\}\mapsto 1234$ により Reimer の区間条件（`arxiv_1704.07022.txt` Definition 1）をすべて満たす。しかし $Z_S(\beta)=e^\beta+3e^{2\beta}$ に対し $\beta=2$ で $\mathbb{E}_{\pi_2}|A|\approx 1.9568<\frac{p(2)}{\log(1+e^2)}\log Z_S(2)\approx 2.1297$ となり (WR) が破れる（`exp17_check_all_numbers.py` で区間非交差・フィルタ性・数値を検証済み）。つまり (WR) は Reimer の区間条件だけでは証明できず、和閉性を本質的に使う。
4. **$Q\equiv 1/2$ での 1 次利得（壁 W1 の回避）：** (WR) は $Q\equiv 1/2$（$H=n\log 2,\ \mathbb{E}|A|=n/2$）で座標あたり
   $$\frac{p(\beta)}{h(p(\beta))}\log 2-\frac{1}{2}=\mathbf{+\frac{\beta}{4}}+O(\beta^2)$$
   と **1 次の矛盾量**を生む（一出力変分評価 W1 の $\le\beta^2/8$ と決定的に異なる）。

### 条件付き定理 2（(WR) $\Rightarrow$ 積分布のスカラー評価の普遍壁 W2 を突破、紙の証明）

もし重み付き Reimer 不等式 (WR) がすべての有限和閉族で成り立つならば、定理 1 と全く同じ 5 行の証明（$\frac{1}{2\log 2}$ を $\frac{p(\beta)}{h(p(\beta))}$ に置換するだけ）により、すべての $\beta\ge 0$ で
$$\exists i\in[n],\qquad \Pr_{\pi_\beta}(i\in A)\;\ge\;q_{\mathrm{BWR}}(\beta)\;:=\;1-\frac{1}{\varphi+\beta\,\dfrac{p(\beta)}{h(p(\beta))}}.$$
特に $q_{\mathrm{BWR}}(\beta)=1/2$ となる臨界点は $\beta\frac{p(\beta)}{h(p(\beta))}=2-\varphi=\psi$ の解であり、
$$\beta_{\mathrm{BWR}}\approx\mathbf{0.424110}\;<\;\beta_{\mathrm{wall}}\approx 0.425509,\qquad t_{\mathrm{BWR}}\approx\mathbf{0.654352}\;>\;t_{\mathrm{wall}}\approx 0.653437.$$
すなわち、**従属結合を一切使わずに、積分布に基づくスカラー評価 W2 を突破する**。

**訂正 W3。** 近似和閉族について重みが有利な層を一律に決める案は偽である。$g_\beta(m)-g_\beta(m^2)=m(1-m)(R(m)-\beta)$ は負にもなる。また基準測度が族だけを支持し、和が正の確率で族外に出れば相対エントロピーは無限大となる。重み付き Reimer の一般形は未解決である。
