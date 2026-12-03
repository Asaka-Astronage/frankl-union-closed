# VC dimension and Boolean covers of projection fibres

Write $L=\log_2 a$. Suppose a projection has mean trace entropy at most $\log_2 h+o(L)$. If either its row-weighted mean fibre VC dimension or its row-weighted mean logarithm of the minimum internal Boolean cover size is $o(L)$, then $\liminf \log_2 h/L\ge(5+\sqrt5)/10$. The two criteria are separate averages. The existence of such a projection for every critical candidate remains open.

[Manuscript](PAPER.md) · [Proof](PROOF.md) · [Finite obstructions](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the hypotheses above. No individual A/B/C grade or Lean formalization is recorded. Six programs reproduced the saved outputs. The minimum-cover test checked 20,152 projections of 2,519 three-point pairs. The seven-point obstruction was independently reconstructed from its row masks. The critical exponent uses the limiting argument in the proof.

The proofs use earlier entropy and projection inequalities. Priority for the specific results is unconfirmed. [Sawin’s multiplier as cited by Das and Wu, Lemma 2.5](https://arxiv.org/html/2412.03862v3#S2.L5) · [Cambie, Girão and Kang](https://arxiv.org/abs/1808.02352) · [Conditional VC inequality and proof](conditional-vc.md) · [Earlier Boolean-cover inequality](../semilattice-covers/PROOF_covers.md)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_balanced.py
python3 -B check_cubes.py
python3 -B check_fibre_covers.py
python3 -B check_information.py
python3 -B check_seeds.py
python3 -B check_seven_points.py
python3 -B check_transport.py
~~~
