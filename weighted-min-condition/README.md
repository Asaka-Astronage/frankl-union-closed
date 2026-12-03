# Weighted union-closed families under the minimum condition

Let $w$ be a nonnegative weight on subsets of an $n$-point ground set, with positive total weight and $w(\varnothing)=0$. Assume $w(A\cup B)\ge\min(w(A),w(B))$ for every pair of subsets. Let $\delta(w)$ be the maximum, over ground-set points, of the fraction of total weight carried by sets containing that point. This is the minimum-condition variant considered by Eriksson and Wang. [Eriksson, §7](https://airr.science/papers/ARR-2026-21G0J109ZB9CASZE/versions/v1/) · [Wang](https://arxiv.org/abs/2609.25101)

The minimum ground-set size at which $\delta(w)<1/2$ is possible is **eight**. The seven-point certificate proves $\delta(w)\ge1/2$ for all admissible weights, and an eight-point integer example has maximum frequency $84/169$. Adding unused points carries the seven-point lower bound to every smaller ground set. On four and five points the exact infima are $8/15$ and $16/31$. These results answer Eriksson's Problem 3. [English working paper](note.md) · [LaTeX source](note.tex) · [Seven-point certificate and checkers](certificates/n7/README.md) · [Eight-point witness](witness8.py)

With $\Phi(R)$ defined as the infimum of $\delta(w)$ subject to the ratio of the largest to the smallest positive weight being at most $R$, the working paper proves $\Phi(R)=\Theta(1/\log\log R)$ as $R\to\infty$. This addresses Problem 2 with the stated convention for $R$. The lower bound uses Chase and Lovett's entropy inequality. A block construction supplies the matching upper bound. [Proof and comparison with prior constructions](note.md) · [Chase and Lovett, Claim 4.1](https://arxiv.org/pdf/2211.11689#page=3)

## Reproduce the exact checks

The seven-point check audits all 34,140 root cases and replays 161,949 leaves in 289,758 nodes. The separate minimum-cut implementation also checked all leaves, and an independent orbit enumeration confirmed the root cover. [Seven-point replay and regeneration](certificates/n7/README.md)

From this directory, run the checks for four, five, six and eight points with Python 3.10 or later, NumPy 2 or later, and a C++17 compiler.

~~~sh
cd certificates
python3 -B verify.py
c++ -O2 -std=c++17 verify6.cpp -o verify6
gzip -dc cover6.gz | ./verify6
c++ -O2 -std=c++17 leafcut_claude.cpp -o leafcut
gzip -dc cover6.gz | ./leafcut
~~~

The two six-point checkers replay 71,599 leaves. The independent checker uses integer minimum cuts and branches on violations of union closure. The four- and five-point checker enumerates all nonempty families by their sections at the last coordinate and verifies exact integer inequalities. It also reconstructs the eight-point witness. The finite-ground-set statements are computer-assisted. The dynamic-range theorem has a written proof, with two exact implementations for small parameters. [Integer certificates](certificates/) · [Block construction check](verify_phi.py) · [Independent block check](check_phi_claude.py)

From the directory containing this README, run the small-parameter block checks with Python 3.

~~~sh
python3 -B verify_phi.py
for levels in 2 3 4; do
  python3 -B check_phi_claude.py "$levels"
done
~~~

The note also includes the result for inclusion-monotone weights, whose proof is formalized in Lean. [Monotone-weight theorem and Lean project](../monotone-weights/README.md)

Independent programs recompute $\Theta(5)=16/31$ from the definition and replay the five-point cover. [Independent checks](independent-checks/README.md)

### Ground-set size and positive support size

For large $n$, the infimum on an $n$-point universe satisfies $\Theta(n)=\Theta(1/\log n)$. With at most $s$ positive-weight rows the infimum is $\Theta(1/\log\log s)$. These grade B paper results passed internal ChatGPT review. The derivation was checked separately, and the reviewer enumerated all row pairs at four layers. The rates have no Lean formalization here. Wang already quantifies the ground-set size in Lemma 6.3. [Written argument](ground-set-size.ja.md) · [Updated manuscript](note.tex) · [Exact finite-layer calculation](block_exact.py) · [Wang](https://arxiv.org/abs/2609.25101)
