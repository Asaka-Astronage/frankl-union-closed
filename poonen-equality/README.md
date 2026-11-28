# Frankl's conjecture and Poonen's equality case

Call a finite union-closed family **tight** if every point occurs in at
most half of its member sets. A block is an equivalence class of active
points that occur in exactly the same member sets.

The ordinary Frankl conjecture holds if and only if every block of every
tight family is itself a member of that family. Assuming Frankl's conjecture,
a tight family with distinct active columns is the full power set of its
ground set. In general, the members are all unions of the blocks. These
statements give a conditional classification of the equality case.

The main Lean results are [`TightEquality.ordinary_iff_blocks` and
`TightEquality.separating_powerset`](PoonenEquality.lean). The proof uses a
finite construction that turns certain inequalities among one-point and
two-point trace sizes into strict Frankl counterexamples. [Japanese proof note](PROOF.md)

## Prior work

[Poonen (1992)](https://doi.org/10.1016/0097-3165(92)90068-6) formulated the
strengthened equality question. In §6, [Van der Hout and Roos](https://pure.tudelft.nl/ws/portalfiles/portal/282508754/JANO2026-1-2.pdf#page=16)
state the clean power-set result as Conjecture 6.1 and all-point half
frequency as Conjecture 6.3. Propositions 6.1–6.3 establish the equivalence
with even cardinality in Conjecture 6.4 and relate the power-set and
complement-closure versions. They leave the implications from the ordinary
conjecture to 6.1–6.3 open. Separately, [arXiv:2408.11213, Theorem 5.3](https://arxiv.org/abs/2408.11213)
shows that it suffices to prove the power-set classification under the
restriction that the *maximum* frequency is exactly one half to obtain
Poonen's strengthened conjecture. The present construction derives the
power-set classification from the ordinary conjecture. The sources were
checked for these specific implications, and no priority claim is made.

## Verification

With Elan installed, run `lake update`, `lake exe cache get`, and
`sh check.sh` in this directory. The final two axiom reports contain only
`propext`, `Classical.choice`, and `Quot.sound`.
