# A strict 0.38890 frequency bound by two-stage deletion

For every finite union-closed family of at least two distinct sets, the proposed proof gives an element in strictly more than 38.890% of the sets. One cut at 0.523 and a second, feature-dependent deletion pass lead to a local lower margin above 0.000025464 nats per surviving site and a positive exterior bound. The proof covers arbitrary forecast laws, including continuous ones. [Argument and certificate inputs](REPORT.md) · [Independent integer-interval audit](../frequency-38890-audit/README.md)

Yang and Zhang’s earlier preprint gives the 0.38880 bound for this deletion method. Their 12 December preprint reports a strict two-fifths bound by a different conditional resampling argument. Correia reports a higher one-point constant, 0.40111, by resampling labelled unions. Long’s 12 December draft reports 0.4016611. These comparisons refer to the statements in the cited versions. The present numerical bound carries no claim to a record. [Yang–Zhang, deletion](https://hexagonmath.org/2612.01098v1) · [Yang–Zhang, two fifths](https://hexagonmath.org/2612.01413v1) · [Correia](https://doi.org/10.5281/zenodo.25113498) · [Long](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md)

A later parameter adjustment gives a candidate at 0.388901 with the same cut. The decimal and scaled-integer replays check its local and exterior inequalities. [Adjusted parameters and verification](../../generator-restrictions/resampling-and-generators/after-gemini/45.md)

**Verification.** Grade C in the project’s numerical-bound classification, with a new analytic argument. A separate Astra session reviewed the argument and wrote a 72-decimal-place integer interval checker. The audit found no gap in the specified certificate. Both computational replays passed. External mathematical review, a separate ChatGPT referee decision and Lean verification remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```
