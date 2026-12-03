# The second term of the staircase threshold

Put $h=k-1$, $C=2^h$, and $L=\log_2 h$. For all sufficiently large $h$ the reviewed bounds are
$$
\frac{C+1}{h-L+5}\ \le\ b^*(k)\ \le\ \frac{C}{h-5L-6}.
$$
In particular $b^*(k)-C/h=\Theta(CL/h^2)$. These are grade B paper proofs. Internal ChatGPT reviews accepted both bounds. Exact finite checks cover the four parameter choices in the upper-bound table. The asymptotic argument has no Lean formalization. The coefficient of the second term remains open. A proposed upper coefficient of 3 awaits independent review.

[Lower-bound proof, §4](../rank-six/PROOF.md) · [Upper-bound proof and integer table](PROOF.md) · [Threshold definition and first-order proof](../paper_stairs_v3.pdf)

The construction counts rows obtained by adjoining special points with prescribed subsets of the head, followed by a chain. The lower bound combines the cost of realizing the traces of a minimal hitting set with an iterated entropy inequality. Related estimates for minimal hitting sets and logarithmic denominators appear in Maßberg, equations (8)–(18). The fixed-support setting also uses the ranked-frequency inequalities of Das and Wu. Priority for the second-term estimates has not been established by a comprehensive literature search. [Maßberg](https://arxiv.org/abs/1508.05718) · [Das and Wu](https://arxiv.org/abs/2412.03862)

Run the following commands with Python 3 from this folder.

~~~sh
python3 bound.py
python3 formula_check.py
python3 phi_check.py
~~~

The first command computes exact integer upper bounds at $h=64,128,256,512$. The other two compare the counting formulas with enumeration of small cases. For the restricted principal-ideal construction with at most six special points and $k=6$, enumeration gives the smallest improving $b=17$. This is a finite statement about that construction. [Enumeration](k6_principal.py) · [Floating-point first-moment search](first_moment.py) · [Mean model](asym_model.py) · [Small construction search](play_rd.py)
