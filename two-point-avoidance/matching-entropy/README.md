# An entropy converse for existential two-point avoidance

Let Q and E be, respectively, the minimum joint omission probability and the minimum joint omission probability plus half the frequency imbalance, each over distinct pairs. A universal upper bound of one third for either quantity on eligible families forces the ordinary one-point constant to be at least 0.3906. The proof uses a matching, deletion of its endpoints and conditional entropy. A later certificate strengthens the necessary bound to 0.39135. [Proof and conventions](REPORT.md) · [Stronger converse](../pair-converse/README.md)

Earlier work in this repository defines the weighted pivot loss and proves bounds for specified avoiding rows. The entropy argument is related to Chase and Lovett’s union inequality. The proofs here give their own scalar estimates where the report specifies no external input. [Weighted pivot bounds](../weighted-pivot-fibres/README.md) · [Chase–Lovett](https://arxiv.org/abs/2211.11689)

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy and a C++17 compiler with zlib. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```

The default script builds the six isomorphism-representative tables in a temporary directory. The six-point table alone is about 1 GB compressed. Set CENSUS_DATA to an absolute path containing families1.bin.gz through families6.bin.gz to use previously generated inputs. Both paths run the same census checker.
