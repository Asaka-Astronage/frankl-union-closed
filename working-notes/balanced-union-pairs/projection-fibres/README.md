# Reversal of projection-fibre sizes

If $a\ge72h$, projecting away the entire support of the 00 cell forces a lower fibre to exceed an upper fibre by a factor of at least $(a/h)^{4/95}$. A separate projection away from singleton and doubleton rows has monotone fibre sizes and yields the bound $(1/6+o(1))\log_2 m$ on their combined support in the critical regime. The finite checks contain no all-point-balanced example with $a\ge72h$.

[Manuscript and proofs](PAPER.md) · [Finite models](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the scope stated above. No individual A/B/C rating or Lean formalization is recorded. The accompanying finite calculations were rerun. The exponent and the critical coefficient rely on the written proof.

The paper builds on the following earlier methods. Priority for the specific result is unconfirmed. [Madiman and Tetali](https://arxiv.org/abs/0901.0044) · [Gilmer](https://arxiv.org/abs/2211.09055) · [Yuster](https://arxiv.org/html/2302.12276#S5) · [Ho](https://arxiv.org/html/2601.19327v1)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_bottom.py
python3 -B check_lifts.py
python3 -B check_masks.py
python3 -B check_projection.py
~~~
