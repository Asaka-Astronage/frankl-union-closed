# The cost of exact balance after projection

Assuming the earlier reduction and failure of Q1, first fix any $g(a)\ge1$ with $g(a)=a^{o(1)}$. There is a sequence, depending on $g$, with $h\le a^{2/3+o(1)}$. Every exactly balanced equal-support-size projection on that sequence with mean fibre size at most $g(a)$ has at least $h^{1/4-o(1)}$ distinct 00 traces. A separate projection of the same family can have mean $1+o(1)$ and polylogarithmically many 00 traces. Existence of an exactly balanced projection within the budget remains open.

[Manuscript](PAPER.md) · [Balance](BALANCE.md) · [Proof](PROOF.md) · [Examples](examples.md)

**Verification.** The stated main results passed internal ChatGPT mathematical review. No individual A/B/C rating or Lean formalization is recorded for these new claims. We reran the supplied finite calculations. Priority for the specific conclusions is unconfirmed. The general Frankl conjecture and Q1 remain open.

[Direct lifting obstruction](../lifting-obstructions/PROOF.md) · [Overlap inequality](../../two-arm-bounds/PROOF_overlap.md)

## Reproduction

Run from this directory with Python 3.10 or later.

~~~sh
python3 -B check_erasure.py
python3 -B check_graft.py
python3 -B check_split.py
python3 -B check_window.py
~~~
