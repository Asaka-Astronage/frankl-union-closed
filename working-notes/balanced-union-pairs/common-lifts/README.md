# Fair lifts with shared mixed rows

For a fixed finite alphabet in the earlier repeated construction and fixed slack $j\le S^{1-\delta}$, all coordinates can be made fair without changing either observed support. Mean fibre size, averaged over the distinct words of each pure arm, is $1+o(1)$. The two tags realize minimum co-occurrence. Under the previous reduction, failure of Frankl would give a sequence in which the join-irreducible, two-points-missing rows make up $1-o(1)$ of the joint rows for every minimum pair simultaneously.

[Manuscript](PAPER.md) · [Generators](GENERATORS.md) · [Proof](PROOF.md) · [Repair](REPAIR.md)

**Verification.** The main claim under the hypotheses above passed internal ChatGPT mathematical review. The finite programs were rerun from the public sources. No Lean proof or individual A/B/C grade is recorded for these results.

Priority for the specific extensions is unconfirmed. [Prior simultaneous reduction](../../regular-counterexamples/REDUCTION_CHECK.md) · [Earlier lifting obstruction](../lifting-obstructions/PROOF.md)

## Reproduction

From this directory, use Python 3.10 or later.

~~~sh
python3 -B check_generators.py
python3 -B check_lift.py
python3 -B check_repair.py
python3 -B check_sharing.py
~~~
