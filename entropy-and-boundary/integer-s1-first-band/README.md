# Integer S1 on the first sparse band

Write N for the number of rows and e for the number of upward cube edges leaving the family. The first supporting-line inequality is e − N ≤ 2ⁿ⁻². The terminal reduction reaches nine sites using the existing certificate. A gluing theorem allows arbitrarily many components of at most nine points plus graph attachments. Two exhaustive computations on ten points give e − N ≤ 253 for pure triples with bottom and ≤ 244 without bottom. A separate construction defeats every fixed bound on split arity for the specified test. [Proofs and examples](REPORT.md) · [Later ten-point results](../integer-s1-degree-four/README.md)

The small-dimension input is the earlier nine-point certificate. Background on weights of union-closed families is given by Balla, Bollobás and Eccles. [Nine-point certificate](../integer-s1-nine/README.md) · [Minimum average sizes](https://www.igorballa.com/nov-30-UC.pdf)

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy and a C++17 compiler. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```
