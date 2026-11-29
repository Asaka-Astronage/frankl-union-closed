# 先行研究と今回の出発点

2026年11月29日に調査した。Frankl / union-closed と flag algebras、semidefinite programming、sum of squares、trace、local configuration、Hadamard、Wójcik、four-point を組み合わせた。

## Frankl 予想への適用として原文を開いたもの

- Pulaj–Raymond–Theis は、台を固定し、各部分集合が成員かを 0–1 変数にした整数計画で族の大きさと最大頻度を結ぶ。Amaral–Dalton–Polakowski–Raymond–Thomas はその線形緩和を扱い、§1.2 で和閉不等式と点頻度不等式に係数を掛けて加えた双対上界を与えた。今回も係数を明示するが、変数を根の上の層の個数にとる。[整数計画の原論文](https://arxiv.org/pdf/1512.00083)・[LP の原論文](https://arxiv.org/pdf/2004.05210)
- Pulaj の cutting planes は局所配置を含む族に使える点重みを計算する。Pulaj–Wood §5 は、指定点以外の部分を一つに固定した層を明示し、許す層のリストを制限する一般化を扱う。層の有限リストに共通な線形証明書を探すこと自体は先行する。今回の追加情報は、正確半数正規形で個数が指定された層、および一つの外点を欠く層から作る異色和の行き先である。[Pulaj](https://arxiv.org/pdf/1702.05947)・[Pulaj–Wood](https://arxiv.org/pdf/2301.01331)
- 三点成員内の平均頻度下界 $4/9$ は既知。Wójcik 原文は未照合（出版社で本文取得不可）。Balla の原稿 p.2 の定理1と直後の値を確認した。今回使う三点不等式には独立な有限証明を付ける。[Wójcik の DOI](https://doi.org/10.1016/0012-365X(92)90148-9)・[Balla](https://arxiv.org/pdf/1106.0369)
- Saintan Wu の修士論文 §3.3 は射影した一様行分布と独立な二標本の和を扱う。そこで追うのは上位 $k$ 番目の頻度とエントロピーである。[Wu, Frequent elements in union-closed set families](https://tdr.lib.ntu.edu.tw/retrieve/72508e8f-2687-4d36-85a9-6ee898136eb2/ntu-113-2.pdf)

この検索範囲では、以下の正規形に対する四点の整数係数、または三色の和の行き先に割り当てる次数2の Gram 行列を与えた論文は見つからなかった。文献全体での優先性は未確認である。

## 関連する先行作業

- 三点の層の欠損 $d(H)$ による $M\ge 10n-12$、等号層の分類、型の個数だけの緩和での達成例は既出である。（第1回の証明）・（整数緩和）
- 通常色の基底を異色の和から復元する十分条件は $2n>6+7b$、ただし $b=M/2-5n+6$。空跡と一点跡 $i$ を同時に持つ基底まで拡大した和閉族 $\mathcal P_i$ と、その異色和の行き先の計数も既出である。係数11では前記の十分条件が一律に通らない。[二層の復元](../four-trace-coefficients/two-layer-reconstruction.md)・（拡大した三色）
- 余単集合を除いた後の同列の点をまとめるだけでは、商の点数は対数規模にもなりうるという条件付き構成がある。点の本数をそのまま Gram 行列の階数の下界にしてはならない。（対数個の出現列）

各色に少なくとも $n-2$ 個の起点が必要なこと、三つの起点の和の層に全8跡が出ることは、指定された仕事で既に証明されている。今回の有限検査には、この起点の計数と、新たに制限した外点マスクの容量との両方が入る。（三色の起点と全8跡）

## 道具の原典

- Razborov, *Flag Algebras*, §3、定理3.14の式 (23) は型付き代数の平方を型を忘れる作用素で送ると正の準同型で非負になることを述べる。ここで用いる有限版の非負性は、条件つき期待値の平方を平均して直接証明する。[原文](https://www.ias.edu/sites/default/files/math/csdm/05-06/arazborov_flag_algebras.pdf)
- Lasserre, *Global Optimization with Polynomials and the Problem of Moments*, §2、式 (2.3) のモーメント行列を確認。今回必要な式は、有限分布の下での二乗の平均の非負性だけである。[原文](https://web.mit.edu/~a_a_a/Public/Publications/refs_for_seb_blog/Lasserre.pdf)
- Delsarte, *An Algebraic Approach to the Association Schemes of Coding Theory*, §3 の内部分布と変換後の非負性を確認。今回の重み付き点集合に対称なアソシエーションスキームは仮定せず、符号距離に関する定理は使わない。[原文](https://users.wpi.edu/~martin/RESEARCH/philips.pdf)

Poonen (1992) の原文は未照合。等号版についての帰着は指定された日本語原稿で確認した。商の列数の上界の証明は、これらの外部定理から独立である。

## 14点までの既知の有限検証

Koňařík–Teska は2025年の著者解説 pp. 7–9 で、14点の場合の全探索を完了し、台が14点以下の任意の有限和閉族（非空成員あり）には半数以上の成員に属する点があると報告している。原文の定理の範囲と計算方法の記述を確認した。元の2024年学位論文の全文および全探索の計算証明書は未照合で、今回その探索を再実行していない。本試行では39点までの非存在をこの結果から独立に証明した。40点から53点は $q\le11$ までを独立に示し、そこから正規形の非存在に進む一歩でこの既知結果を用いる。[Koňařík–Teska, 2025](https://www.dml.cz/bitstream/handle/10338.dmlcz/152929/PokrokyMFA_70-2025-1_1.pdf)

指定サーベイ §3.1 は一般の場合を12点までとしている。13・14点について今回参照したチェコ語の著者報告は、その検索で見つからなかった資料である。また、商の全余単集合が存在することと、異なる商の点数を使う分散評価は既出。今回の (1) は $\gamma$ を含まず有限 $n,M$ に直接成立し、各色の使える類を区別する。（商の余単集合と分散）
