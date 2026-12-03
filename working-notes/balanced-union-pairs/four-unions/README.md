# Four mixed unions and intersecting rows

In a union-closed family of $2m$ rows in which every point occurs $m$ times, let $h$ count rows containing two designated points and set $a=m-h$. If $h\le m^{2/3+o(1)}$, deleting at most $a^{8/9+o(1)}$ rows from one arm leaves rows intersecting pairwise outside the tags. Failure of recovery from any fixed number of union queries is a conditional construction assuming Q1 is false and using the earlier compression reduction.

[Manuscript and proofs](PAPER.md) · [Finite models](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the scope stated above. No individual A/B/C rating or Lean formalization is recorded. The accompanying finite calculations were rerun. The asymptotic conclusions rely on the written proofs.

The paper builds on the following earlier methods. Priority for the specific result is unconfirmed. [Chase and Lovett](https://arxiv.org/abs/2211.11689) · [Hunter et al., §2](https://arxiv.org/html/2411.13510v1#S2) · [Galvin on projection entropy](https://arxiv.org/abs/1406.7872)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_cells.py
python3 -B check_corners.py
python3 -B check_gadget.py
python3 -B check_obstructions.py
python3 -B check_projection.py
~~~
