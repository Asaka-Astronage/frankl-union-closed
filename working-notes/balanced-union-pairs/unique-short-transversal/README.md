# Reduction to a unique short transversal

If a strict counterexample to Frankl exists, it has a sequence of strict counterexamples with a unique minimum transversal of size three. Every other inclusion-minimal transversal has size $\Theta(\log N)$, where $N$ is the number of members. The best possible maximum-frequency bound is preserved as an infimum. A separate sequence preserves the exponent for Q1 under the earlier exponent reduction. The constant and exponent must work uniformly over the specified class. The construction does not determine Frankl or Q1. [Main statements and proof map](PAPER.md) · [Prior exponent reduction](../../two-arm-bounds/PROOF_rate_transfer.md)

The three structural and frequency claims passed internal ChatGPT mathematical review. The Q1 equivalence passed with the earlier reduction as a hypothesis. The logarithmic upper bound is due to Knill. The priority of the combined reduction is undetermined. The ten finite checkers were rerun and matched their recorded outputs. The five-point count of 5,345,550 concerns the degree test. Zero configurations entered its nontrivial exponent branch. There is no separate A/B/C grade or Lean formalization of this reduction. [Knill](https://arxiv.org/pdf/math/9409215#page=10) · [Roberts–Simpson](https://ajc.maths.uq.edu.au/pdf/47/ajc_v47_p265.pdf)

From this directory with a checkout of the repository, run `for f in check_*.py; do python3 -B "$f"; done`. The two census programs import the earlier published [enumerator](../../fiber-entropy/finite-probes/check_f1.py).

A separate seeded sample of nine-point families tabulates transversal and co-occurrence statistics. Run `python3 -B sample_transversals.py 1`. [Sample output](sample-transversals-results.txt)
