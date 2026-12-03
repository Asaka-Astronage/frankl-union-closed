# Boolean semilattice covers and rectangles of leaves

In the critical range $h\le a^{2/3+o(1)}$, the sum of the two fractions covered by $a^{o(1)}$ Boolean join-semilattices per arm is at most $5/3+o(1)$. A separate result for leaves needs $O(\log a)$ data points and $a^{1-o(1)}$ leaves per arm. A typical independent pair then lies in a large monochromatic rectangle of leaves.

[Manuscript and proofs](PAPER.md) · [Finite models](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the scope stated above. No individual A/B/C rating or Lean formalization is recorded. The accompanying finite calculations were rerun. The asymptotic conclusions rely on the written proofs.

The paper builds on the following earlier methods. Priority for the specific result is unconfirmed. [Chase and Lovett](https://arxiv.org/abs/2211.11689) · [Hunter et al., §2](https://arxiv.org/html/2411.13510v1#S2) · [Galvin on projection entropy](https://arxiv.org/abs/1406.7872)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_centres.py
python3 -B check_covers.py
python3 -B check_leaf_rectangles.py
python3 -B check_witness_tree.py
~~~
