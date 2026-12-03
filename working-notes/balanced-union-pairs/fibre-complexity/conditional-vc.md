# 親を明かした後の VC 次元で測る

同じ点台上で、ラベル $U$ ごとに任意の有限行分布を取り、$X$ をその条件付き法で引く。$H=H(X\mid U)$ とし、$\bar d=\mathbb E_U\operatorname{VC}(\mathrm{supp}(X\mid U))$、$p=\max_i\Pr(X_i=1)$ とする。VC 次元は全ての所属パターンが現れる点部分集合の最大サイズ。独立なコピー $(V,Y)$ に対し
\[
 H(X\cup Y\mid U,V)\ge 2(1-p)H-16\sqrt{\bar d\,H}.                     \tag{1}
\]
親を全て併合した支持の VC 次元ではなく、個々の支持の VC 次元の**平均**が入る。親内部の各点が半数以下であることも、親内部の和閉性も必要ない。

$H>0$ とする。固定順で $e_i=H(X_i\mid X_{<i},U)$、$\omega_i=e_i/H$ とする。任意の親の支持で、$\omega$ によるハミング距離で半径 $\epsilon$ の被覆を取る。その必要ラベルビットは親の VC 次元 $b$ に対して $2b\log_2(16/\epsilon)$ 以下である。自足的には、極大な $\epsilon$ 分離族を $N$ 行とし、$\omega$ から $\lceil3\ln(N)/\epsilon\rceil$ 回座標を引けば正の確率で全対を区別する。Sauer の補題（座標一つで二層に分け、共通部分では VC 次元が1下がる帰納法）より、抽出数 $k\ge b$ なら $N\le(\mathrm e k/b)^b$。$t=\log_2 N/b$ とおけば $N\ge2$ のとき $k\le 4\log_2 N/\epsilon$、従って $2^t\le4\mathrm e t/\epsilon$。$t\ge2\log_2(16/\epsilon)$ なら $2^{t/2}\ge16/\epsilon$ かつ $2^{t/2}\ge t$ で矛盾。$k<b$ なら $t<1$、$N=1$ または $b=0$ は自明。

被覆中心のラベル $C$ を親と行から決定する。$H(C\mid U)\le 2\bar d\log_2(16/\epsilon)$、予測誤差 $\gamma_i=\Pr(X_i\ne C_i)$ は $\sum\omega_i\gamma_i\le\epsilon$。全履歴 $(X_{<i},U,C)$ から見た不在確率を $q$、$e_i'=\mathbb E h_2(q)$、$z_i=\mathbb E[q\,{\bf1}_{q\ge1-\tau}]$ とする。$e_i'\le e_i$、$\sum(e_i-e_i')=H(C\mid U)$。中心ビットが1なら切り捨てた不在は誤予測に含まれ、0なら $q<1-\tau$ における $q$ は $(1-q)/\tau$ 以下。ゆえに $z_i\ge1-p-\gamma_i/\tau$、$\sum e_i'z_i\ge(1-p-\epsilon/\tau)H-H(C\mid U)$。

独立な履歴の二不在確率 $q,r$ について、$0<\tau\le1/32$、$\eta=\log_2 3/[(1-\tau)\log_2(1/\tau)]$ とすると
\[
 h_2(qr)\ge(1-\eta)\{r{\bf1}_{r\ge1-\tau}h_2(q)
                       +q{\bf1}_{q\ge1-\tau}h_2(r)\}.
\]
片方だけの項なら相手ビットを明かせばよい。両方大きい場合は不在の積が0のときの入力が3通りで、$h_2(q)+h_2(r)-h_2(qr)\le(1-qr)\log_2 3$、他方 $rh_2(q)+qh_2(r)\ge(1-\tau)(1-qr)\log_2(1/\tau)$。和の鎖律の各段を両方の全履歴に条件付けてこの式を用いれば、左辺の平均の和は $H(X\cup Y\mid U,V)$ 以下、右辺は $2(1-\eta)\sum e_i'z_i$。$s\ge5$、$\tau=2^{-s},\epsilon=\tau^2$ で $s(\eta+\tau)<2$ なので
\[
 H(X\cup Y\mid U,V)\ge2(1-p)H-4H/s-(16+8s)\bar d.
\]
$H/\bar d\ge25$ なら $s=\sqrt{H/\bar d}$ で誤差は $16\sqrt{\bar dH}$ 以下。$H/\bar d<25$ では (1) の右辺は零以下。$\bar d=0$ は $H=0$ である。
