# Compression on opposite chains

For any fixed $q\ge3$ and $s\ge1$, one may require opposite prefix/suffix chains of at least $q$ levels, with arbitrary levels on up to $s$ blocks and all remaining blocks full. The supremal compression rate, with zero included, still equals $1/\Gamma$ under the earlier reductions (20) and (23). This gives a test class for Q1. Constructing a fair family from a prescribed pair is a separate lifting problem.

[Manuscript](PAPER.md) · [Proof](PROOF.md) · [Examples](examples.md)

**Verification.** The stated main results passed internal ChatGPT mathematical review. No individual A/B/C rating or Lean formalization is recorded for these new claims. We reran the supplied finite calculations. Priority for the specific conclusions is unconfirmed. The general Frankl conjecture and Q1 remain open.

[Earlier reduction, (20) and (23)](../../two-arm-bounds/PROOF_rate_transfer.md) · [Galvin on entropy counting](https://arxiv.org/abs/1406.7872)

## Reproduction

Run from this directory with Python 3.10 or later.

~~~sh
python3 -B check_catalog.py
python3 -B check_completion.py
python3 -B check_levels.py
python3 -B check_local_covers.py
python3 -B check_sorting.py
~~~
