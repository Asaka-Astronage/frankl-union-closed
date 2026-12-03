# Frequency inequalities for two restricted classes

Let $\mathcal F$ be separating and closed under both union and intersection on its active ground set $U=\bigcup\mathcal F$, with $n=|U|\ge1$ and $m=|\mathcal F|$. If $d_x$ counts the members containing $x$, then $n^{-1}\sum_x2^{d_x}\ge2^{m/2}$. Equality holds for the Boolean lattice. This gives base two in the distributive case of the Duffus–Sands inequality. The optimal base is unknown, and the general separating union-closed question remains open. Grade C, reviewed independently in writing, with exact enumeration through seven points. [Proof](distributive.md) · [Bruhn–Schaudt, §6.5](https://arxiv.org/abs/1309.3297) · [Wiesner’s general question](https://mathoverflow.net/questions/512317)

For a pairwise-intersecting union-closed family on at least two active points, the second frequency exceeds $343/1000$. The existing $7/19$ bound is stronger and applies after identifying twin coordinates when needed. The original attribution to an unsolved numerical question on p. 17 of Nagel is withdrawn. The standalone argument and rational check are retained for comparison. This statement has independent written review and no individual A/B/C rating. No separate ChatGPT review or Lean verification is recorded for either statement. [Comparison proof](intersecting.md) · [Earlier stronger bound](../separating-ranks/NAGEL23.md) · [Nagel](https://arxiv.org/abs/2208.03803) · [Das and Wu](https://arxiv.org/abs/2412.03862)

The rational and enumerative checks and the separate finite optimization for Eriksson’s eight-point weight can be run as follows. The second-base estimates and random probes are numerical.

~~~sh
python3 -B verify_distributive_wiesner.py
python3 -B check26a.py 7
python3 -B cstar26a.py 6
python3 -B verify_f26_inter_f2_rational.py
python3 -B check26b.py
python3 -B enum26b.py
python3 -B eriksson-weight.py
~~~
