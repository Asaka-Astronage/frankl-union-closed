# 和閉族の共分散と係数11の交わり

## 四点・五点成員の頻度

有限和閉族から成員を一様に選び、ある成員 $S$ 内の全点対の出現指標の共分散を足す。この和が非正なら、四点成員の中には半数以上に現れる点がある。五点成員で同じ仮定から得られる最大頻度の最良の一様下界は $17/37$。有限族がこの下限を達成することはない。族の成員数 $M\ge1729$ なら、五点内の最大度数 $d_*$ に対して $37d_*\ge17M+96$。定数96を達成する例が無限にある。[証明と構成](MEMBER-COVARIANCE.md)

四点・五点の証明は別の ChatGPT レビューで確認された。有限補正で使う五点上の占有層の検査を再実行した。既知の層分解との関係と、半数を割る五点の例を与える Ellis–Ivan–Leader の先行構成は証明中に記載した。局所頻度の定理全体の Lean 形式化と外部査読は未了である。[Ellis–Ivan–Leader](https://arxiv.org/abs/2201.11484)

## 係数11の正規形

$M\le11n$ の [正確半数正規形](PROOF.md) を考える。$n>20$ なら、任意の外点10個の中に正の共分散を持つ点対がある。実際、選んだ10点を $T$、一様な成員と $T$ の交わりの大きさを $Z$、共分散和を $C_T$ とする。$\mathbb E Z=5$ なので
$$
\mathbb E[(Z-4)(Z-5)]=\operatorname{Var}(Z)=5/2+2C_T.
$$
三点成員、$T$ の点を欠く10個の余単集合、全体および残りの余単集合では、それぞれ $Z=0,9,10$。これらの指定行の寄与は $20+10\cdot20+(n-9)\cdot30=30n-50$ であり、整数 $Z$ に対して他の行の寄与も非負。従って $C_T\ge(60n-100-5M)/(4M)>0$。

別の必要条件として、外側の余単集合を除いた後の商で、適切な二色の基底の交わりのうち、商のどの行にも載らないものが少なくとも $(31n-774)/6$ 個ある。基底の包含格子が分配的なら $7M\ge122n-278$。証明は Ahlswede–Daykin の四関数定理を使う。53点までの排除と合わせても、係数11の全点数での排除は未解決である。[異色の交わりの証明](MIXED-INTERSECTIONS.md)・[53点までの排除](53-POINT-EXCLUSION.md)・[四関数定理](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/30.pdf)

## 再現

このディレクトリで `python3 -B check_five_covariance.py` を実行する。2,747,402層を走査し、等号層が10個であることと、有限補正に使う全ての整数不等式を確認する。

異色の交わりでは、三点の局所恒等式、四関数定理の有限分配格子への適用、終端の算術を Lean で再検査した。これらを和閉族の正規形につなぐ全体の議論は手証明である。検査対象の定理の公理は `propext`、`Classical.choice`、`Quot.sound`。[Lean ソース](MixedIntersections.lean)・[三点の依存モジュール](TenLocal.lean)

Elan を用い、リポジトリのルートから実行する。

```sh
cd four-trace-coefficients
lake update
lake exe cache get
proof_dir="$(cd ../coefficient-11 && pwd)"
check_dir="$(mktemp -d)"
cp "$proof_dir/TenLocal.lean" "$proof_dir/MixedIntersections.lean" "$check_dir/"
lake env sh -c 'cd "$1" && export LEAN_PATH="$1:$LEAN_PATH" &&
  lean -o TenLocal.olean TenLocal.lean &&
  lean MixedIntersections.lean' check "$check_dir"
```
