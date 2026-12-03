# Frankl の二点版 P2

2026-12-03（JST）

## 結論

- 一般の有限和閉族に対し、$\tau\ge2$ のもとで二点が全成員の $3/4$ 以上と交わるという P2 を、独立に述べた先行文献は調査範囲で見つからなかった。Knill (1994) は Frankl 予想を仮定して回避部分族を繰り返し半減する議論を明記している。一般の P2 は未解決として扱う。
- **台が 6** の場合を、分離性で絞らず全数検査した。対象は空集合の有無ごとに **108,252,222 同型類**（ラベル付き **75,949,056,263 族**）。反例は 0 件。最良の二点の回避率の最大値は、空集合ありで **$1/4$**（等号 10 同型類）、空集合なしで **$5/21$**。
- 一般の $\tau\ge2$ では **$\min_{x\ne y}q_{x,y}<0.380831$** が Costa–Sadhu の一点頻度定理から従う。同定理はプレプリントにある計算機援用の結果で、その数値証明の独立再実行は今回の検査に含まない。 [Costa–Sadhu, Theorem 1.2](https://arxiv.org/html/2610.02295v1)
- Knill の最小横断集合を使う初等的な追加結果として、$t=\tau\ge3$、$m=|\mathcal F\cup\{\emptyset\}|$ のとき、**$m\le 2^t+t+2^{t-2}-1$** なら $P_{t-1}$ が成り立つ。また **$\tau=3$** では族の大きさによらず $\min q_{x,y}<1/3$ が従う。

台を $U=\bigcup\mathcal F$、点集合 $Q$ に対し $q_Q=|\{A\in\mathcal F:A\cap Q=\emptyset\}|/|\mathcal F|$ とする。空集合が成員であれば分子にも分母にも含める。横断集合は非空成員を横断する。

## 先行調査

### 確認した原文

- Knill (1994), *Graph generated union-closed families of sets*, §2, 本文 p. 9 は “Assuming the union-closed sets conjecture, […] one can chose y2 such that y2 covers at least half of the members of F2.” と述べる。$F_2$ は最初の点を避ける部分族。この条件付き議論の二手目が P2。同じ箇所の無条件の Boolean 射影からは $P_\tau$ が従う。Knill の学位論文の $P$-density は、半順序集合 $P$ から半束への順序写像の個数から定まる、単一の結び既約元に関する密度。 [Knill, 1994](https://arxiv.org/pdf/math/9409215#page=10)、[Knill, 学位論文](https://arxiv.org/pdf/math/9411220)
- Das–Wu の Theorems 1.4–1.5 は $k$ 番目に頻出する点の**周辺頻度**の定理。例えば $k=2$ で二位の頻度は少なくとも $1/3$。Cui–Hu の $S$-Frankl と Hu–Shi–Zhou の §3.3 Question 1 も複数の点の周辺頻度を問う。二点のいずれかを含む成員数には、両方を含む成員数が関わる。 [Das–Wu](https://arxiv.org/html/2412.03862v3#Thmtheorem4)、[Cui–Hu](https://arxiv.org/abs/1711.04276)、[Kabela–Polák–Teska](https://arxiv.org/abs/2212.09279)、[Hu–Shi–Zhou](https://arxiv.org/html/2507.11008v1#S3.SS3)
- Bouchard の §§2–4 は $\mathrm{UC}_x$ の段階、貪欲分割、単点頻度の等号を扱う。van der Hout–Roos の Conjecture 6.4 は単点頻度から定まる条件下での偶奇に関する、元の Frankl 予想の同値形。 [Bouchard](https://gradmath.org/wp-content/uploads/2024/09/GJM2024-Bouchard.pdf#page=4)、[van der Hout–Roos](https://pure.tudelft.nl/ws/portalfiles/portal/282508754/JANO2026-1-2.pdf#page=7)
- Tian の §3 の “double-avoidance fiber” は P2 と同じ回避部分族。Theorem 1.3(iii) は高さを制限した最小反例の臨界対で、この部分族の構造と下界を与える。 [Tian](https://arxiv.org/html/2608.25147v1#S3)
- Vučković–Živković (2017) の台 $\le12$ での一点 Frankl の定理を回避部分族にも適用すれば、その範囲で P2 が従う。今回の台 6 はこの既知範囲内の独立検算。 [Vučković–Živković](https://ipsitransactions.org/journals/papers/tir/2017jan/p9.pdf#page=5)

Frankl 全体の解決を称する検索結果も点検した。Scandone は誤りを明記して撤回済み。Demontis の Lemma 6 では、例えば $\mathcal F=\{A\subseteq[3]:3\in A\}$、$i=3$ とすると、仮定 $D^i\ne D$ を満たすが $D^i=\emptyset$ で、定義上の最終削除を実行できない。同論文の Theorem 5 が必要とする「指定した削除対に対する準最小点の存在」も、Theorem 4 の条件文には含まれない。Pfaltz の Proposition 3.3 では $Y\mapsto Y\cup A_1$ の単射性に穴がある。例えば $\mathcal S=\{\emptyset,ab,i,ib,ic,iab,iac,ibc,iabc\}$（文字列は集合）では余原子の共通部分が $I=\{i\}$ で、$A_1=ab$ とすると $i,ib$ の像が一致する。 [Scandone](https://arxiv.org/abs/2302.03484)、[Demontis, pp. 4–8](https://arxiv.org/pdf/2405.03731#page=5)、[Pfaltz, Proposition 3.3](https://www.cs.virginia.edu/`jlp/25.Frankl.pdf#page=7)

### 検索記録

2026-12-03 JST。arXiv のサイト指定と原文検索、MathOverflow のサイト指定、学術文献検索（Google Scholar 相当）、一般ウェブ検索を使用した。以下は主な検索式。ハイフンなしの `union closed` でも照合した。

- `union-closed families Frankl "two elements" "three quarters" sets conjecture pair`
- `union closed sets conjecture "two elements" "3/4" contain either pair Frankl`
- `"union-closed" "cover three quarters"`、`"union-closed" "at least 3/4 of the sets contain" elements`
- `"union-closed" "at least one of two elements" conjecture frequency`、`"union-closed" "two elements" "75 percent" OR "75%" OR "three-quarters"`
- `"union-closed" "neither element" "quarter" "conjecture" sets Frankl`、`"intersection-closed" "two elements" "quarter" "Frankl"`
- `"union-closed" "covering number" Knill "transversal number" Frankl`、`"union-closed" conjecture "partial transversal" OR "partial hitting set" OR "maximum coverage"`
- `site:arxiv.org union-closed "frequent elements" Knill "hitting set" Frankl`、`site:arxiv.org "union-closed" "pair of elements" "fraction" OR "proportion" covers sets Frankl`
- `site:mathoverflow.net union-closed "three quarters" OR "two elements" Frankl conjecture frequency`、`site:mathoverflow.net "union-closed sets conjecture" lattice "principal" pair Frankl meet irreducible`
- `Frankl "pair" "double avoidance" critical pair Tian`、`Hu Shi Zhou "Question 1" "union-closed" two elements frequency`、`Bouchard "union-closed" "Question 2.2" UC_x`
- `"union-closed" "0.38271" Liu theorem arxiv`、`"Dimension-Free Bounds" "0.3823455" union-closed theorem`、`number union closed families six elements exhaustive closure systems`

## 台 2–6 の厳密検査

同型は点の置換による。族の個数は空集合あり・なしそれぞれの値。どのサイズでも空集合の有無にかかわらず反例は 0 件。最後の列は空集合ありの等号同型類数。

| 台の大きさ | 全同型類 | 全ラベル付き族 | $\tau\ge2$ 同型類 | $\tau\ge2$ ラベル付き族 | 最大 $\min q_{x,y}$（∅あり） | 最大 $\min q_{x,y}$（∅なし） | 等号同型類 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 1 | 1 | $1/4$ | $0$ | 1 |
| 3 | 14 | 45 | 8 | 26 | $1/4$ | $1/7$ | 2 |
| 4 | 165 | 2,271 | 137 | 1,952 | $1/4$ | $1/5$ | 4 |
| 5 | 14,480 | 1,373,701 | 14,150 | 1,351,820 | $1/4$ | $7/31$ | 6 |
| 6 | 108,281,182 | 75,965,474,236 | 108,252,222 | 75,949,056,263 | $1/4$ | $5/21$ | 10 |

再現は `python3 check_p2.py`（標準ライブラリと C コンパイラ、この環境で約 3 秒）。C で全探索し、固定分母での比較は整数で行う。分母をまたぐ最大値と $1/4$ との比較には Python の `Fraction` を使う。台 6 で等号を達成した族の大きさは 4, 8, 16, 32, 64。

**列挙の完全性。** 台が $U$ なら $U\in\mathcal F$。空集合の有無は和閉性と横断数に影響しない。$U$ を固定して、非空部分集合の採否を大きい濃度から順に調べる。$S$ を採用した時点で、以後の候補 $T$ に対して $S\cup T\ne S$ なら $|S\cup T|>|S|$ なので、その和集合の採否は確定済み。必要な和集合が欠ける場合に限って候補 $T$ を除く。これで採用された全ての対について和閉性を検査したことになる。

各濃度の層が確定した時点で、それより上の全層を固定する点置換のもとで、その層のビットマスクが最大の枝を残す。上の層から順に最大化すると各軌道に一つのマスクが残り、全層を固定する置換群の位数から軌道サイズ $|U|!/|\mathrm{Stab}(\mathcal F)|$ を求める。全同型類と全ラベル付き族の個数が既知の Table 1 と一致した。台 2–4 では、同型除去や途中の枝刈りを使わない Python 列挙とも照合した。 [Brinkmann–Deklerck, Table 1](https://arxiv.org/pdf/1701.03751#page=5)

**検査条件。** どの点にも、その点を欠く非空成員があることが $\tau\ge2$ と同値。条件を満たした族の全 $\binom{|U|}{2}$ 対を調べた。空集合を加えると全対の回避数と族の大きさがともに 1 増える。空集合なしの大きさ $m_0$ の族については、空集合を加えた族に P2 を使うと、元の族で $\min q_{x,y}\le(m_0-3)/(4m_0)$ が従う。右辺は $m_0\le2^{|U|}-1$ に対して増加し、非空冪集合が上限を達成する。

## 一般上界 $0.380831$ の証明

**命題。** 任意の有限和閉族 $\mathcal F$ で $\tau(\mathcal F)\ge2$ なら、相異なる $x,y\in U$ で次式を満たすものがある。

$$
q_{x,y}\le (1-0.3828852549667978)^2
=0.38083060853739415937398038608484<0.380831.
$$

**証明。** 一点頻度の普遍下界を $p$ とする。$\mathcal F$ に一点定理を適用し、少なくとも $p|\mathcal F|$ 個の成員に含まれる点 $x$ を取る。$\mathcal H=\{A\in\mathcal F:x\notin A\}$ は和閉である。$\tau(\mathcal F)\ge2$ なので $\mathcal H$ に非空成員があり、一点定理を再適用できる。得られる点 $y\in\bigcup\mathcal H$ は $x$ と異なり、$\mathcal H$ の成員の少なくとも $p$ の割合に含まれる。従って

$$
q_{x,y}
=\frac{|\mathcal H|}{|\mathcal F|}
 \frac{|\{A\in\mathcal H:y\notin A\}|}{|\mathcal H|}
\le (1-p)^2.
$$

Costa–Sadhu の Theorem 1.2 の $p=0.3828852549667978$ を代入する。 $\square$ [原定理と計算機援用箇所](https://arxiv.org/html/2610.02295v1)

比較として $p=0.3823455$ を代入すると $0.38149708137025$ なので、丸めた $0.3815$ はわずかに下回る。上の値はこれを約 $0.00066647$ 改善する。Liu の Theorem 13 の $0.382709\ldots$ には二つの仮説が明記されている。Costa–Sadhu は別のプロトコルの組合せでこれを越え、補遺 A の計算機援用を含む無条件の定理として述べている。 [Liu, Theorem 13](https://arxiv.org/html/2306.08824v1#Thmtheorem13)、[Costa–Sadhu, Theorems 1.1–1.2](https://arxiv.org/html/2610.02295v1)

### 二点の同時回避を使う独立コピー法の障害

独立同分布の $A,B$ では、各対 $Q$ について $\Pr((A\cup B)\cap Q=\emptyset)=q_Q^2$。ただし $1_{A\cap Q=\emptyset}$ は対の四つの所属パターンのうち、少なくとも片方が入る三つを一つにまとめる。この指標だけでは元の所属パターンの条件付きエントロピーを復元できない。

実際、任意の分布について、全対で $q_{x,y}>c$ なら $H(A\cup B)>H(A)$ という主張は、$c<r=(3-\sqrt5)/2$ で破れる。各点が独立に確率 $r$ で入る積分布では、全対で $q_{x,y}=(1-r)^2=r$。和集合の各点の所属確率は $1-(1-r)^2=1-r$ で、点間の独立性が保たれる。二値エントロピーの対称性から $H(A\cup B)=H(A)$。この積分布は和閉族上の一様分布という制約を満たさない。 [Gilmer](https://arxiv.org/abs/2211.09055)、[Chase–Lovett](https://arxiv.org/abs/2211.11689)、[Sawin](https://arxiv.org/abs/2211.11504)

## Knill の一段下の証明

$\mathcal G=\mathcal F\cup\{\emptyset\}$、$m=|\mathcal G|$、$t=\tau(\mathcal F)$ とし、最小横断集合 $T$ を固定する。$S\subseteq T$ に対して $a_S=|\{A\in\mathcal G:A\cap T=S\}|$ とする。以下で「跡」は $A\cap T$ を指す。

各 $i\in T$ について $T\setminus\{i\}$ は横断集合でないので、跡が $\{i\}$ の成員がある。それらの和集合で全ての非空跡が実現する。$T$ が横断集合なので空の跡を持つ成員は $\emptyset$ だけである。従って

$$
a_\emptyset=1,\qquad a_S\ge1,\qquad
d:=m-2^t=\sum_{S\subseteq T}(a_S-1)\ge0.
$$

これは Knill の射影で、$P_t$ は $q_T(\mathcal G)=1/m\le2^{-t}$ から従う。空集合を追加した場合、同じ点集合を元の族で使うと回避率は増えない。 [Knill, §2](https://arxiv.org/pdf/math/9409215#page=10)

**補題。** $t\ge3$ とし、$b=\min_{i\in T}a_{\{i\}}$ とする。$b\ge2$ なら

$$
d\ge t(b-1)+2^{t-2}.
$$

**証明。** 跡が同じ $\{i\}$ で $z\in A\setminus B$ となる二成員 $A,B$ を取る。$z\notin T$ である。$T'=T\setminus\{i\}$ とし、その中で「跡 $\{j\}$ を持つ成員がすべて $z$ を含む」点 $j$ の集合を $R$ とする。$r=|R|$、$s=t-1-r$ とおく。

- $j\in T'\setminus R$ には $z$ を欠き、跡が $\{j\}$ の成員がある。
- 相異なる $j,k\in R$ に対し、$(T\setminus\{j,k\})\cup\{z\}$ の大きさは $t-1$ なので横断集合でない。これを避ける非空成員の跡は $\{j,k\}$ である。跡は非空で $\{j,k\}$ の部分集合であり、$R$ の定義から単点跡は不可能だからである。

従って、$\emptyset\ne V\subseteq T'$ で $|V\cap R|\ne1$ なら、上の成員の和で、跡が $V$ で $z$ を欠く成員 $C_V$ を作れる。$V\cap R$ が二点以上ならその内部の全対を使う。$A\cup C_V$ と $B\cup C_V$ は跡 $\{i\}\cup V$ を共有し、$z$ の有無が異なる。こうして $(2^r-r)2^s-1$ 個の、少なくとも二点を持つ跡が重複する。また $|V\cap R|\ge2$ なら、$V$ の各点の単点跡を持つ成員の和は $z$ を含むため、$C_V$ と合わせて跡 $V$ 自体も重複する。この追加は $(2^r-r-1)2^s$ 個で、先の跡とは $i$ の有無で区別できる。

$r=0$ なら合計は $2^{t-1}-1\ge2^{t-2}$。$r\ge2$ なら合計は $(2^{r+1}-2r-1)2^s-1\ge3\cdot 2^{t-3}-1\ge2^{t-2}$ である。最初の不等式には $(2r+1)/2^r\le5/4$ を使った。$r=1$ の場合、得られた $2^{t-2}-1$ 個の重複跡はいずれも $R=\{j\}$ の点 $j$ を避ける。$a_{\{j\}}\ge2$ なので、今度は $j$ を $i$ の役にして最初の構成を繰り返す。その構成で $j$ を含む重複跡の数は $(2^{r'}-r')2^{s'}-1$。$r'+s'=t-1$、$r'\le 2^{r'-1}$（$r'\ge1$）より、この数は $r'=0$ も含めて $2^{t-2}-1\ge1$ 以上。従ってこの場合も二点以上の重複跡が合計で少なくとも $2^{t-2}$ 個ある。

単点跡の余剰が別に少なくとも $t(b-1)$ 個ある。これらを足すと補題の結論になる。 $\square$

**帰結。** $q_{T\setminus\{i\}}(\mathcal G)=(1+a_{\{i\}})/m$。$m\le2^t+t+2^{t-2}-1$ なら補題より $b=1$ である。従って

$$
\min_{i\in T}q_{T\setminus\{i\}}(\mathcal F)\le\frac{2}{m}\le2^{-(t-1)}.
$$

また $t=3$ では単点跡以外の五つの跡が全て実現するので $\sum_{i\in T}a_{\{i\}}\le m-5$。従って

$$
\min_{x\ne y}q_{x,y}(\mathcal F)
\le\frac{1+\lfloor(m-5)/3\rfloor}{m}
\le\frac{m-2}{3m}<\frac13.
$$

$t=2$ では横断集合 $T$ 自体で $q_T\le1/m\le1/4$。空集合なしの族ではその対の回避率は 0。

## 自己点検

- 一点頻度の二度目の適用には回避部分族に非空成員が必要で、$\tau\ge2$ がこれを保証する。例えば $\{\emptyset,U\}$ では $\tau=1$ で、台に二点あっても回避率は $1/2$。
- Knill の一段下では、$z$ で二点を置き換えるために $T$ の**最小濃度**が必要。包含極小だけで足りるのは Boolean 射影まで。証明で使う和は全て元の和閉族内にあり、重複跡は跡の違いで区別した。一般の $P_{t-1}$ には、補題が与える余剰の下界と $1+b\le m/2^{t-1}$ の間に未処理の範囲がある。
- 台 6 の検査は浮動小数を使わず、ラベル付き総数と同型類総数を既知値と照合した。一般上界が依拠する Costa–Sadhu の一点定理は、この検査と独立。
- 一般 P2 の証明と、P2 から Frankl 予想への逆向きの含意は確認できなかった。検索記録は調べた範囲を示す。

**検証段階**　台6までの整数全数検査と既知の同型類数との照合。一般の二点回避命題は未解決。格B相当の計算・紙の作業で、専用の ChatGPT 査読、別系統による全数再走および Lean 証明の記録はない。
