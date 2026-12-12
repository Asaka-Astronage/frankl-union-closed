# Integer S1 for bounded-degree generators and ten-point families

For generators of size at least three and maximum point degree at most four, the first supporting-line inequality holds in every dimension. It also holds for linear triples of maximum degree at most five and for Steiner triple systems. On ten points an unresolved violation would require 2–12 pairs with the empty row, or 3–12 without it. The report gives the separate no-pair and one-pair exact checks and the enumeration for thirteen or more pairs. [Theorem statements and checks](REPORT.md) · [Earlier terminal and gluing results](../integer-s1-first-band/README.md)

The small-dimension input is the earlier nine-point certificate. Background on weights of union-closed families is given by Balla, Bollobás and Eccles. [Nine-point certificate](../integer-s1-nine/README.md) · [Minimum average sizes](https://www.igorballa.com/nov-30-UC.pdf)

**Verification.** These notes have grade B scope for analytic implications and special cases, and grade C scope for finite diagnostics. The source register records an independent computational replay. A separate ChatGPT manuscript referee decision, external peer review and a Lean formalization of these results remain unrecorded.

From this directory in a scratch checkout of the repository, run the following with Python 3.11 or newer with NumPy and SciPy and a C++17 compiler. The checker writes intermediate results and diagnostics locally.

```sh
bash run.sh
```
