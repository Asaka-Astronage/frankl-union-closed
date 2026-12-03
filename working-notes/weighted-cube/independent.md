# 重み付き超立方体（Maxwell–Boltzmann 分布）での和閉族の頻度下界：自己完結の証明

証明の種類：補題 A・定理は紙の証明。補題 B は紙の証明＋補題 C。補題 C は**計算機支援**（厳密な有理数区間演算、`ivcert.py`、浮動小数点は不使用）。外から借りるのは Boppana の不等式だけ。

## 記号

- $h(x)=-x\log x-(1-x)\log(1-x)$（自然対数、$h(0)=h(1)=0$）。$\varphi=\frac{1+\sqrt5}{2}$、$1/\varphi\approx0.618034$、$\psi=1-1/\varphi=\frac{3-\sqrt5}{2}$。
- $F\subseteq 2^{[n]}$ は有限の和閉族（$A,B\in F\Rightarrow A\cup B\in F$）で、$F\ne\varnothing$、$F\ne\{\varnothing\}$。
- $\lambda_i\ge 1$、$\beta_i=\log\lambda_i\ge 0$（$p_i=\lambda_i/(1+\lambda_i)\in[1/2,1)$）。$\pi(A)=\frac1Z\prod_{i\in A}\lambda_i$（$A\in F$）、$Z=\sum_{A\in F}\prod_{i\in A}\lambda_i$。これは積測度 $\mu_{\vec p}$ を $F$ に条件付けた分布に等しい。
- $R(m)=\dfrac{h(m)-h(m^2)}{m(1-m)}$（$0<m<1$）。

## 定理

**定理.** 上の設定で、ある $i\in[n]$ が存在して
$$\Pr_{A\sim\pi}(i\in A)\ \ge\ q_{\rm ind}(\beta_i),$$
ここで $q_{\rm ind}(\beta)=1-m^*(\beta)$、$m^*(\beta)\in(0,1/\varphi]$ は $R(m)=\beta$ のただ一つの解（補題 A）。$q_{\rm ind}$ は $\beta$ について狭義増加で、$q_{\rm ind}(0)=\psi$、$q_{\rm ind}(\log\frac{27}{16})=\frac12$。

**系.** すべての $i$ で $\lambda_i\ge 27/16$（$p_i\ge 27/43$、$\beta_i\ge\log\frac{27}{16}\approx0.523248$）なら、ある $i$ で $\Pr_\pi(i\in A)\ge q_{\rm ind}(\beta_i)\ge\frac12$。

（補集合を取れば、交わり閉族で重み $\prod_{i\in A}t_i$、$t_i=1/\lambda_i\le 16/27$ のとき、ある $i$ で $\Pr(i\notin A)\ge1/2$。一様な $t$ では Zargar の逆温度 $\beta=\log(1/t)$ の Maxwell–Boltzmann 分布。）

## 補題 A（$R$ の単調性）

$R$ は $(0,1)$ で狭義減少、$R(0^+)=+\infty$、$R(1/2)=\log\frac{27}{16}$、$R(1/\varphi)=0$。

*証明.* $h(m^2)=-2m^2\log m-(1-m^2)(\log(1-m)+\log(1+m))$ より
$$h(m)-h(m^2)=m(2m-1)\log m+m(1-m)\log(1-m)+(1-m)(1+m)\log(1+m),$$
$$R(m)=\Big(-2+\frac1{1-m}\Big)\log m+\log(1-m)+\Big(1+\frac1m\Big)\log(1+m).$$
微分すると、有理関数の部分は $\frac{2m-1}{m(1-m)}-\frac1{1-m}+\frac1m=0$ と消えて
$$R'(m)=\frac{\log m}{(1-m)^2}-\frac{\log(1+m)}{m^2}<0 .$$
$m\to0^+$ で $R(m)=-\log m+1+o(1)\to+\infty$。$R(1/2)=4(h(1/2)-h(1/4))=3\log3-4\log2$。$m=1/\varphi$ では $m^2=1-m$ なので $h(m^2)=h(m)$。$\square$

## 補題 B（1 座標の変分問題）

$\nu$ を $[0,1]$ 上の確率測度、平均 $m\in(0,1)$、$Q,Q'\sim\nu$ 独立とし、$J(\nu)=\mathbb E\,h(QQ')-\mathbb E\,h(Q)$ と置く。

1. $0<m\le1/\varphi$ なら $J(\nu)\ge h(m^2)-h(m)$。
2. $m\ge1/\varphi$ なら $J(\nu)\ge0$。さらに $m>1/\varphi$ で $\nu$ の台が $\{0,1\}$ に入らなければ $J(\nu)>0$。

*証明.*

**(i) 最小化測度の存在.** 平均 $m$ の確率測度の全体は弱位相でコンパクト、$h(xy)$ と $h(x)$ は連続なので $J$ は連続。最小化測度 $\nu_*$ がある。

**(ii) 一階条件.** 平均 $m$ の任意の $\mu$ に対し $\nu_\varepsilon=(1-\varepsilon)\nu_*+\varepsilon\mu$ も平均 $m$ で、
$$J(\nu_\varepsilon)=J(\nu_*)+\varepsilon\Big(\int f\,d\mu-\int f\,d\nu_*\Big)+O(\varepsilon^2),\qquad f(x):=2\,\mathbb E_{Z\sim\nu_*}h(Zx)-h(x).$$
よって $\nu_*$ は平均 $m$ の測度の中で線形汎関数 $\mu\mapsto\int f\,d\mu$ を最小にする。$f$ は $[0,1]$ で連続なので、その最小値は $f$ の下側凸包 $\check f$ の $m$ での値。$m$ は内点なので $\check f$ の $m$ での支持直線 $\ell$ があり、$\ell\le\check f\le f$、$\int f\,d\nu_*=\check f(m)=\ell(m)=\int\ell\,d\nu_*$。ゆえに $\nu_*$ の台は接触集合 $K=\{x: f(x)=\ell(x)\}$ に入る。

**(iii) $f$ の形.** $h''(y)=-\frac1{y(1-y)}$ より、$0<x<1$ で
$$g(x):=x(1-x)f''(x)=1-2\,\mathbb E\Big[\frac{Z(1-x)}{1-Zx}\Big],\qquad g'(x)=2\,\mathbb E\Big[\frac{Z(1-Z)}{(1-Zx)^2}\Big]\ge0 .$$
$\nu_*$ が $(0,1)$ に質量を持つなら $g'>0$ で $g$ は狭義増加。すると $f''$ の符号は高々 1 回、負から正へ変わる。つまりある $a\in[0,1]$ があって $f$ は $(0,a)$ で狭義凹、$(a,1)$ で狭義凸。$f-\ell\ge0$ なので、$K$ は狭義凹の区間の内点を含めず、$[0,a]$ では端点 $0$ と $a$ だけ、$[a,1]$ では高々 1 点。$a\in K$ なら $a$ は $[a,1]$ での $f-\ell$ のただ一つの零点になる。結局 $K\subseteq\{0,q\}$（ある $q\in(0,1]$）。$\nu_*$ が $(0,1)$ に質量を持たないなら台は $\{0,1\}$ で、これも $q=1$ の形。

（Sawin 2022 `arXiv:2211.11504` Lemma 3 の証明と同じ論法。あちらは $p=1-Q$ で書かれ、汎関数は $\mathbb E H(p+q-pq)-\lambda\,\mathbb E H(p)$。$\lambda=1$、制約を等式にしただけで、(ii)(iii) の計算は 1 行ずつ対応する。平均の制約は線形なので混合で保たれ、論法はそのまま通る。）

**(iv) 2 点分布への帰着.** 台が $\{0,q\}$、平均 $m$ なら $q$ の質量は $w=m/q$（$m\le q\le1$）で
$$J(\nu_*)=w^2h(q^2)-w\,h(q)=m\,\psi_m(q),\qquad \psi_m(q):=\frac{m\,h(q^2)}{q^2}-\frac{h(q)}{q}.$$
$\psi_m(m)=\frac{h(m^2)-h(m)}{m}$、$\psi_m(1)=0$。

**(v) $m\ge1/\varphi$ の場合.** Boppana の不等式 $h(q^2)\ge\varphi\,q\,h(q)$（$0\le q\le1$）より
$$\psi_m(q)\ \ge\ \frac{(m\varphi-1)\,h(q)}{q}\ \ge0 .$$
よって $\inf J\ge0$。$m>1/\varphi$ で $J(\nu)=0$ なら $\nu$ は最小化測度なので台は $\{0,q\}$ に入り、$q<1$ だと上式から $J(\nu)>0$ で矛盾。ゆえに台は $\{0,1\}$。これで 2 が示された。

**(vi) $m\le1/\varphi$ の場合.** $xh'(x)-h(x)=\log(1-x)$ を使うと $\frac{d}{dq}\frac{h(q)}{q}=\frac{\log(1-q)}{q^2}$、$\frac{d}{dq}\frac{h(q^2)}{q^2}=\frac{2\log(1-q^2)}{q^3}$ なので
$$\psi_m'(q)=\frac{-\log(1-q^2)}{q^3}\,\big(F(q)-2m\big),\qquad F(q):=\frac{q\log(1-q)}{\log(1-q^2)}\quad(0<q<1).$$
前の因子は正なので、$\psi_m'$ の符号は $F(q)-2m$ の符号。

- $m\le1/2$：$x=1-q$ と置くと $F(q)>1\iff \gamma(x):=\log(2-x)+x\log x>0$。$\gamma(1)=\gamma'(1)=0$、$\gamma''(x)=\frac{(4-x)(1-x)}{x(2-x)^2}>0$ より $(0,1)$ で $\gamma>0$。よって $F>1\ge2m$、$\psi_m$ は $[m,1)$ で狭義増加、最小は $q=m$。
- $1/2<m\le1/\varphi$：$F(m)\ge2m\iff\log(1-m)\le2\log(1-m^2)\iff(1-m)(1+m)^2\ge1\iff m(1-m-m^2)\ge0\iff m\le1/\varphi$。補題 C より、$[m,1)$ 上で集合 $\{q:F(q)\ge2m\}$ は $m$ から始まる区間 $[m,q_1]$ である（$[m,3/4]$ では $F$ が増加して $F\ge F(m)\ge2m$、$[3/4,17/20]$ では $F>2/\varphi\ge2m$、$[17/20,1)$ では $F$ は狭義減少）。したがって $\psi_m$ は $[m,q_1]$ で非減少、$[q_1,1]$ で非増加となり、$[m,1]$ での最小値は端点で取られる：$\min\{\psi_m(m),\psi_m(1)\}=\min\{\frac{h(m^2)-h(m)}m,0\}=\frac{h(m^2)-h(m)}m$（$1/2<m\le1/\varphi$ では $m^2\le1-m<\frac12$ なので $h(m^2)\le h(1-m)=h(m)$）。

どちらでも $J(\nu)\ge J(\nu_*)=m\min_{q}\psi_m(q)=h(m^2)-h(m)$。$\square$

## 補題 C（$F$ の形、計算機支援）

$a=-\log(1-q)$、$b=\log(1+q)$ と置くと $F=\dfrac{qa}{a-b}$、$F'(q)=\dfrac{N(q)}{(a-b)^2}$、
$$N(q)=a(a-b)+\frac{qa}{1+q}-\frac{qb}{1-q}.$$
次が成り立つ。

- (A) $q\in[1/2,3/4]$ で $N(q)>0$（$F$ は狭義増加）。
- (B) $q\in[3/4,17/20]$ で $F(q)>1.23607>\sqrt5-1=2/\varphi$。
- (C) $q\in[17/20,1)$ で $N(q)<0$（$F$ は狭義減少）。

*証明.* (A)、(B)、および (C) の $[17/20,99/100]$ の部分は、`ivcert.py` の区間演算による（端点は有理数、$2^{-80}$ の格子へ外向き丸め、$\log$ は $2\,\mathrm{artanh}$ 級数と幾何級数の剰余評価で包む）。結果は `ivcert_results.txt`：(A) 64 箱・最悪余裕 $1.36\times10^{-2}$、(B) 32 箱・$2.3\times10^{-3}$、(C) 64 箱・$1.26\times10^{-1}$。

(C) の $q\in[99/100,1)$ は手で示す。$x=1-q\in(0,1/100]$ とすると、$0<a-b<a$、$\frac q{1+q}<1$ より
$$(1-q)N(q)=x\,a(a-b)+\frac{q\,x\,a}{1+q}-qb\ \le\ x\log^2x+x\log\frac1x-\frac{99}{100}\log\frac{199}{100}.$$
$x\log^2x$ は $(0,e^{-2}]$ で増加、$x\log\frac1x$ は $(0,e^{-1}]$ で増加、$\frac1{100}<e^{-2}$ なので右辺は $\frac{\log^2100}{100}+\frac{\log100}{100}-\frac{99}{100}\log\frac{199}{100}\approx-0.4231<0$ 以下（この 3 定数も `ivcert.py` で包んである）。$\square$

（注：数値では $F'$ の符号変化は $(0,1)$ でただ 1 回、$q\approx0.804136$、$\max F\approx1.260281$。候補の「$F$ は凹」「$1/F$ は凸」は数値では成り立って見えるが、ここでは使わないし、証明もしていない。）

## 定理の証明

$|F|=1$ なら $F=\{A\}$、$A\ne\varnothing$ で、$i\in A$ の頻度は $1$。以下 $|F|\ge2$。

**(1) KL の非負性.** $X,Y\sim\pi$ を独立に取り $U=X\cup Y$ とする。和閉性から $U\in F$ で、$\pi$ は $F$ 全体に正の質量を持つので $D(P_U\|\pi)$ は有限で非負：
$$0\le D(P_U\|\pi)=-H(U)-\mathbb E\log\pi(U)=-H(U)+\log Z-\sum_i\beta_i\Pr(i\in U).$$
同じく $H(X)=-\mathbb E\log\pi(X)=\log Z-\sum_i\beta_i\Pr(i\in X)$。$m_i:=\Pr(i\notin X)$ とすると $\Pr(i\in U)-\Pr(i\in X)=m_i-m_i^2$ なので
$$H(U)-H(X)+\sum_i\beta_i\,m_i(1-m_i)\le0.\tag{1}$$

**(2) 鎖律.** $Q_i:=\Pr(i\notin X\mid X_{<i})$、$Q_i'$ を $Y$ についての同じ量とする。$Q_i,Q_i'$ は独立同分布、平均 $m_i$。$H(X)=\sum_i\mathbb E\,h(Q_i)$。$U_{<i}$ は $(X_{<i},Y_{<i})$ の関数で、独立性から $\Pr(i\notin U\mid X_{<i},Y_{<i})=Q_iQ_i'$ なので
$$H(U)=\sum_iH(U_i\mid U_{<i})\ge\sum_iH(U_i\mid X_{<i},Y_{<i})=\sum_i\mathbb E\,h(Q_iQ_i').$$
(1) と合わせて、$\nu_i$ を $Q_i$ の分布として
$$\sum_i\Delta_i\le0,\qquad\Delta_i:=J(\nu_i)+\beta_i\,m_i(1-m_i).\tag{2}$$

**(3) 矛盾.** すべての $i$ で $\Pr_\pi(i\in A)<q_{\rm ind}(\beta_i)$、すなわち $m_i>m^*(\beta_i)$ と仮定する。

- $m_i\ge1/\varphi$（$m_i=1$ も含む）：補題 B-2 より $J(\nu_i)\ge0$、よって $\Delta_i\ge\beta_im_i(1-m_i)\ge0$。
- $m^*(\beta_i)<m_i<1/\varphi$：補題 B-1 と補題 A より $\Delta_i\ge m_i(1-m_i)\big(\beta_i-R(m_i)\big)>0$（$R$ は狭義減少、$R(m^*(\beta_i))=\beta_i$）。

よってすべての $\Delta_i\ge0$。$|F|\ge2$ で $\pi$ は $F$ 上で正なので $H(X)>0$、ゆえに $\mathbb E\,h(Q_j)>0$ となる $j$ がある。この $j$ では $0<m_j<1$ で、$\nu_j$ の台は $\{0,1\}$ に入らない。$m_j<1/\varphi$ なら上で見たように $\Delta_j>0$。$m_j\ge1/\varphi$ で $\beta_j>0$ なら $\Delta_j\ge\beta_jm_j(1-m_j)>0$。$\beta_j=0$ なら $m^*(0)=1/\varphi$ なので仮定から $m_j>1/\varphi$、補題 B-2 の後半より $\Delta_j=J(\nu_j)>0$。どの場合も $\sum_i\Delta_i>0$ となり (2) に反する。$\square$

系は $q_{\rm ind}$ の単調性（$R$ が狭義減少）と $R(1/2)=\log\frac{27}{16}$ から従う。

## 補足

- $\beta\to\infty$ で $R(m)=\log\frac1m+1+o(1)$ なので $1-q_{\rm ind}(\beta)=(e+o(1))e^{-\beta}$。
- 例：$q_{\rm ind}(\log2)\approx0.538465$、$q_{\rm ind}(\log\frac53)\approx0.497172$、$q_{\rm ind}(\log\frac52)\approx0.587891$、$q_{\rm ind}(\log3)\approx0.626803$。
- $\beta_i\equiv0$ では Gilmer–Sawin らの $\psi$ に一致する（新しい内容はない）。
- 借りた事実：Boppana の不等式 $h(x^2)\ge\varphi\,x\,h(x)$（Alweiss–Huang–Sellke `arXiv:2211.11731`、Boppana `arXiv:2301.09664`）。
