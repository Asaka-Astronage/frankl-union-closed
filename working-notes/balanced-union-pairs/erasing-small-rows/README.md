# Erasing small rows of the 00 cell

When $h\le a^{2/3+o(1)}$ and each arm has $a^{1-o(1)}$ leaves, the union of all singleton and doubleton 00 rows has size $o(\log a)$. The general power saving $\delta/2$ requires that erasing $W$ preserves both arms and that $W$ contains at least $a^\delta$ rows of the 00 cell.

[Manuscript and proofs](PAPER.md) · [Finite models](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the scope stated above. No individual A/B/C rating or Lean formalization is recorded. The accompanying finite calculations were rerun. The asymptotic conclusions rely on the written proofs.

The paper builds on the following earlier methods. Priority for the specific result is unconfirmed. [Das and Wu, §3](https://arxiv.org/html/2412.03862v3#S3) · [Hunter et al., §2](https://arxiv.org/html/2411.13510v1#S2)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_cells.py
python3 -B check_erasure.py
python3 -B check_moments.py
python3 -B check_translations.py
~~~
