# Sharp third- and fifth-frequency bounds for separating families

For a finite union-closed family on its support, write $f_k$ for its $k$th-largest point frequency. The family is separating if its distinct points have distinct membership patterns.

| Rank | Support size | Sharp lower bound | Equality |
| --- | --- | --- | --- |
| Third | At least five | $4/11$ | One isomorphism type on five points and 11 members |
| Fifth | At least nine | $5/22$ | 38 isomorphism types on nine points and 22 members |

Lean proves both inequalities and verifies an equality example at each rank. It also proves the third-rank equality classification. The fifth-rank classification uses the written reduction and an exact orbit count. [Written proof in Japanese](PROOF.ja.md) · [Fifth-frequency theorem and witness](../fourth-rank/lean/Extension/Main.lean) · [Third-frequency theorem and equality classification](../fourth-rank/lean/ThirdRank/Main.lean) · [English paper](../paper/paper.md)

The results address two instances of Nagel's question about the effect of separation. Without the separation and support-size hypotheses, Das and Wu's sharp bounds at ranks three and five are respectively $1/5$ and $1/17$. Priority for the bounds here remains unconfirmed. [Nagel, Question 2.3](https://arxiv.org/pdf/2208.03803v2#page=4) · [Das and Wu, Theorems 1.4 and 1.5](https://arxiv.org/html/2412.03862v3#S1.SS2)

## Reproduce

From this directory, run the exact certificates, equality count, and two small-support censuses with Python 3 and a C++17 compiler.

~~~sh
python3 -B verify.py
python3 -B equality.py
c++ -O3 -std=c++17 census.cpp -o census
./census
c++ -O3 -std=c++17 flags.cpp -o flags
./flags
~~~

The [shared Lean project](../fourth-rank/lean/README.md#reproduce) builds both rank extensions and checks that their audited declarations depend only on `propext`, `Classical.choice` and `Quot.sound`.
