# Large fibres after observing atom representatives

In the critical range $a\to\infty$, $h\le a^{2/3+o(1)}$, assume that the 00 cell is a Boolean lattice. Keep one arbitrary private point per atom and every data point outside the 00 support. In at least one arm, at least $a/100000$ of the $a$ rows belong to fibres of size at least $a^{1/100000}$. The normalisation selects a sequence approximating the extremal rate. The type-count conclusion requires a further bound on the drop in fibre sizes in both arms.

[Manuscript](PAPER.md) · [Proof](PROOF.md) · [Frequency types](PROOF_profiles.md) · [Finite obstructions](examples.md)

**Verification.** The paper passed internal ChatGPT mathematical review with the hypotheses above. No individual A/B/C grade or Lean formalization is recorded. Five standard-library programs reproduced the saved outputs. The 927,580 five-point choices include orbit multiplicities. The asymptotic lower bound for an arbitrary type assignment rests on the written proof.

The proofs use earlier entropy and projection inequalities. Priority for the specific results is unconfirmed. [Madiman and Tetali](https://arxiv.org/abs/0901.0044) · [Polyanskiy and Wu](https://people.lids.mit.edu/yp/homepage/data/itbook-export.pdf) · [Earlier multi-sample lemma](../../../frequency-ranks/staircase/independent-samples/PROOF.md)

## Reproduction

Run from this directory with Python 3.10 or later and its standard library.

~~~sh
python3 -B check_fibres.py
python3 -B check_models.py
python3 -B check_noise.py
python3 -B check_shared.py
python3 -B check_transport.py
~~~
