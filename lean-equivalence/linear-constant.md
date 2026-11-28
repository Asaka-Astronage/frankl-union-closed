# 正確半数族の線形定数

**作業草稿・著者の計数のみ。** 厳密反例から得た種族の成員数を $2a+1$ とする。既存の構成で使える最小の整数係数は、この種族と構成を固定すれば $C=4a+5$。論文中の $2[8(4a+3+4^{4a+3})+3]$ は過大評価だった。$a\ge4$ なので、一桁に到達するには構成を変える必要がある。反例の存在、全構成に対する最適性、一様な数値上限を主張するものではない。元の同値は著者が Lean で検証した。以下の改善は未形式化である。

## A　構成を固定したときの定数

$K=4a+3,\ h=|U|-1,\ H=h^{K-1},\ J=h^{K-2},\ P=(h+1)^K-h^K=KH+R$。`UniqueTripleEquivalence.lean` の `triple_stage_input` が使う `TripleBudget.lean` の等式を整数で読むと、ゲートの行数 $g$ と二段の拡大に用いる整数 $c,m$ は
$$g=1+5KH+8R,\quad m+4c=5H+1,\quad m\ge12+6c,\quad
0\le R\le4^KJ,\quad 0\le c\le(4\cdot4^K+3)J.$$
最初の式は $g+3KH=1+8P$。後の二つの上界は `gateRemainder_upper` と `triple_budget` 内の `hcu`。`first_triple_stage_offset` は $6(c+1)$ 行、`maximal_outer_shell` は $m-6$ 行を加え、最後の台は $3+(m-6)$ 点。よって最終的な点数 $n$ と成員数 $M$ に対し
$$n=m-3,\quad M=g+6c+m,\quad
M-(K+1)n=8R+(4K+6)c+2K+4>0. \tag{1}$$
特に同じ構成の**全例**が $M/n>K+1$。一方 $m\ge12+6c$ を $m+4c=5H+1$ に代入すれば $n\ge3H$。$J\ge1$ より
$$0<\frac{M}{n}-(K+1)\le\frac{D}{3h},\qquad
D=8\cdot4^K+(4K+6)(4\cdot4^K+3)+2K+4. \tag{2}$$
任意の希望する間隔 $N$ に対して構成を $N'=\max(N,D^2)$ で実行する。`triple_stage_input` にある $N'\le K|X|\le h^2$ より $h\ge D$。間隔 $N'$ の族は間隔 $N$ の条件も満たし、(2) より $M\le (K+2)n$。同様に $N'\to\infty$ として比は $K+1$ に収束する。実数係数の下限 $K+1$ はこの構成では達成されない。最小の整数係数は $K+2=4a+5$。$a$ は種族で決まり $N$ に依存しない。

## B　任意の帰着先が満たす下界

$\mathcal F$ は空集合なし、全点がちょうど半数に現れ、全余単集合と全体を含み、特別な三元成員 $S$ の外点を落とす余単集合はすべて結び既約とする。以下 $N>3,\ n\ge5$。全余単集合により分離的。空集合を加えた族は $M+1$ 成員で、頻度はなお $M/2$。この**厳密反例**に Maßberg 定理2.1を適用して
$$M+1>2\left(n+\frac{n}{\log_2n-\log_2\log_2n}\right).$$
$w(\mathcal F)=nM/2$ と分離族の重み定理 $w\ge {n\choose2}$ だけでは $M\ge n-1$。全体と全余単集合を明示的に数え、さらに $S$、残り $M-n-2$ 行のサイズ下限 $N$ を入れると $nM/2\ge n^2+3+(M-n-2)N$。同値定理は $n/N$ に上限を置かないので、この式だけから矛盾は出ない。[Maßberg、補題1.3・定理2.1](https://arxiv.org/pdf/1508.05718) · [Falgas-Ravry、定理3](https://arxiv.org/pdf/1101.2589)

$k=n-3$ 個の外側余単集合を一度に取り去り、空集合を加える。残る二成員の和が削除行になるなら、その行は二つの真の部分集合の和であり、既約性に反する。全体が残るので非自明。新しい族の成員数は $M-k+1$、$S$ の点の頻度は $M/2-k$、外点では $M/2-k+1$。一般の頻度下界 $\alpha<1/2$ を適用すれば
$$M\ge\frac{2(1-\alpha)}{1-2\alpha}(n-4). \tag{3}$$
Chase–Lovett の $\alpha=(3-\sqrt5)/2$ なら係数は $3+\sqrt5$。$n$ は $N$ とともに非有界なので、この正規形を全 $N$ で実現する整数 $C$ は少なくとも6。余単集合の全削除後の族に分離性を仮定していない。(3) は存在を排除せず、6〜9の候補が残る。[Chase–Lovett](https://arxiv.org/abs/2211.11689)

## 先行との区別

Hu 定理2は、$c>2$ の疎な分離族で半数定理を仮定すれば、全族で頻度比 $(c-2)/(2(c-1))$ が得られるという含意。$0.38$ に対応するのは $31/6$。Hu は $p$ 新点に対し新台の余単集合を $p-1$ 個と新台自身を加える。旧点は追加した $p$ 成員すべてに入る。こちらはゲートの内外の頻度を予め調整し、最後の余単集合追加後に全点で正確半数を達成する。最小反例への Hu 定理1や、大密度の Karpas の定理からは、ここでの正規形の矛盾は得られていない。[Hu、定理1・2](https://arxiv.org/pdf/1706.06167) · [Karpas](https://arxiv.org/abs/1708.01434)

2026-11-29、英語の一般検索、GitHub・arXiv・hexagonmath.org・Zenodo のドメイン検索で “regular union-closed”, “exactly half”, “separating”, “unique triple”, “coatoms”, Hu・Maßberg と直近60日の結果を確認した。Gebendorfer は最小正則反例の余単集合を除いた残余や、回避部分族に一般頻度下界を適用する議論を先に報告している。このため手法自体の初出は主張しない。(1)–(2) は手元の具体的なゲートの計数、(3) はこの正規形の外側の既約性から直接得た評価。検索は索引の範囲に限られる。[Gebendorfer、著者公開原稿](https://www.researchgate.net/publication/411040817_Structure_Residual-Degree_Bounds_and_Target_Capacity_for_Minimal_Regular_Counterexamples_to_Frankl's_Union-Closed_Sets_Conjecture)
