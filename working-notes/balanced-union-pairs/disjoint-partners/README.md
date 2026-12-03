# Disjoint partners and repeated centres

If $j$ is the number of distinct mixed unions, the numbers of rows having disjoint partners in the two arms have product at most $j^3\le h^3$. If $a^{o(1)}$ centres cover all but $o(a)$ rows of one arm by disjointness, then $h\ge a^{(5-\sqrt5)/4-o(1)}$. The latter exponent does not apply to arbitrary centres.

[Manuscript and proofs](PAPER.md) · [Finite models](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the scope stated above. No individual A/B/C rating or Lean formalization is recorded. The accompanying finite calculations were rerun. The asymptotic conclusions rely on the written proofs.

The paper builds on the following earlier methods. Priority for the specific result is unconfirmed. [Chase and Lovett](https://arxiv.org/abs/2211.11689) · [Hunter et al., §2](https://arxiv.org/html/2411.13510v1#S2) · [Galvin on projection entropy](https://arxiv.org/abs/1406.7872)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_model.py
python3 -B check_rectangles.py
python3 -B check_stars.py
~~~
