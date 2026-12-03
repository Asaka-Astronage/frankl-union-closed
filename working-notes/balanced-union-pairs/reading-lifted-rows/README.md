# Lower bounds for splitting lifted rows

Fix the two observed arm supports from the earlier repeated-chain construction. At small co-occurrence, lifts with mean fibre size tending to one and all coordinates fair require splitting a positive power of the arm supports even if the auxiliary points and all 00 and 11 rows are rebuilt. The example matching the logarithmic order uses a sequence with positive compression rate. Existence of such a sequence is conditional.

[Manuscript](PAPER.md) · [Model](MODEL.md) · [Proof](PROOF.md) · [Readers](READERS.md)

**Verification.** The main claim under the hypotheses above passed internal ChatGPT mathematical review. The finite programs were rerun from the public sources. No Lean proof or individual A/B/C grade is recorded for these results.

Priority for the specific extensions is unconfirmed. [Construction of the input supports](../lifting-obstructions/PROOF.md) · [Entropy counting](https://arxiv.org/abs/1406.7872)

## Reproduction

From this directory, use Python 3.10 or later.

~~~sh
python3 -B check_batches.py
python3 -B check_budget.py
python3 -B check_model.py
python3 -B check_readers.py
python3 -B check_seven.py
~~~
