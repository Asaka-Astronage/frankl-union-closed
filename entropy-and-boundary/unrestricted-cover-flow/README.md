# Cover flows on a fixed union-closed support

For the unrestricted cover-flow game, the report gives a value above 0.39 through 2²⁰ rows and above 0.38911 through 2²³ rows, using a scalar entropy inequality of Costa and Sadhu. It gives half certificates for specified lattice classes and proves that, even for generator incidence at most two, every fixed cap on the number of priced coordinates can fail. The report includes exact dual checks and separating examples. [Definitions and proofs](REPORT.md) · [Previous flow census](../frankl_claim_s_flow/README.md)

Read the paper’s use of [Costa–Sadhu](https://arxiv.org/abs/2610.02295) and [Yang–Zhang](https://hexagonmath.org/2612.01098v1) with the later one-point comparison at the start of the report. The finite-flow formulation and its explicit prices are the objects verified here.

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy and a C++17 compiler. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```

The script regenerates the two largest JSONL certificate tables, census.jsonl and stress.jsonl. Their exact values and witness consistency are checked by verify.py.
