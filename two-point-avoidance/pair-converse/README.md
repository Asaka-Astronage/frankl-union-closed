# A 0.39135 converse and a conditional majority bound

A universal one-third upper bound for either existential two-point quantity implies an ordinary one-point constant of at least 0.39135 without an external one-point theorem. In the other direction, assuming Frankl’s conjecture, every eligible family and every maximum-frequency pivot x satisfy Dₓ < 0.297. The majority calculation settles the 2,304-row remainder of the preceding argument. The report also treats the unconditional range where the pivot frequency is at least 9/10. [Proof, eligibility and certified curve](REPORT.md) · [Earlier converse](../matching-entropy/README.md)

Earlier work in this repository defines the weighted pivot loss and proves bounds for specified avoiding rows. The entropy argument is related to Chase and Lovett’s union inequality. The proofs here give their own scalar estimates where the report specifies no external input. [Weighted pivot bounds](../weighted-pivot-fibres/README.md) · [Chase–Lovett](https://arxiv.org/abs/2211.11689)

A later draft strengthens the maximum-pivot conclusion under the same global Frankl assumption to $D_x<2/7$. [Conditional proof and finite checks](../../generator-restrictions/resampling-and-generators/after-gemini/43.md)

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy and a C++17 compiler. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```
