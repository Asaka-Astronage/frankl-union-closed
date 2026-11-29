# Independent verification of the coefficient-11 reduction

For an exact-half normal form as defined in [the proof note](PROOF.md), the following are equivalent: existence of a normal form with $M\le11n$, existence with $M\le11n$ and arbitrarily large gaps between the distinguished three-set and all other members, and $\gamma<9/20$, where $\gamma$ is the infimum of the largest point frequency in finite nontrivial union-closed families. The corresponding proposed universal frequency guarantee is 45%. The value $4/9$ is the limit of $p_C=(C-2)/(2(C-1))$ as $C$ decreases to 10. The equivalence leaves the existence question and the universal frequency guarantee open.

An independent Claude review rederived the forward reduction and the reverse construction. The reverse review checked the input and output of the exact rational-frequency regularization, the singleton-activation counts, both duplications and their join-irreducibility conditions, and the order of the size parameters. In particular the first duplication requires $c+1$ to be at least the original number of coordinates, which grows linearly while $c$ grows exponentially. The second duplication requires at least $6(c+1)$ final outer points. This follows from the strict limiting inequality in the construction. The old rows miss entire duplicate fibers, so neither augmentation counts them a second time. The rational-frequency regularization was recompiled with its dependencies. The mixed three-trace construction remains a written proof.

The [original coefficient-11 certificate](check_coefficient_11.py) uses integer powers to enclose base-two logarithms. The [second exact certificate](check_coefficient_11_independent.py) forms the ordered-pair counts by the bitwise union of traces and uses a rational natural-log series with a rigorously bounded tail. Both check 134,320 tables without a violation. The smallest certified lower bounds occur at $(n,M)=(26,286)$ with trace counts $(78,65,65,56)$. The two lower bounds, in their respective log bases, are $57184087/23987814400$ and $5595836656313830735387/3375984749789769315123200$.

[Coefficient11Arithmetic.lean](Coefficient11Arithmetic.lean) verifies the frequency-gap identity and the strict logarithmic inequality used in the one-point argument for $n\ge62$. Its axiom audit reports propext, Classical.choice and Quot.sound. The finite certificates and the full equivalence have not been formalized in Lean. The exclusion through 26 points uses the compression argument and the 14-point theorem reported in [Koňařík's thesis record](https://theses.cz/id/fun2n4/). The original computational proof of that external theorem was not rerun in this audit.

Run in the pinned Mathlib environment for this directory.

```sh
lake env lean Coefficient11Arithmetic.lean
python3 -B check_coefficient_11.py
python3 -B check_coefficient_11_independent.py
```
