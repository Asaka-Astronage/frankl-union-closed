# Member count in a fixed-width union-closed family

Working note, 30 November 2026. Codex developed the proof. Claude and a separate ChatGPT review checked the entropy argument. The theorem uses a written argument and a finite rational certificate. Expert review and full Lean formalization are pending.

Fix $D>0$. Remove the empty set from a finite union-closed family and call the resulting family $\mathcal F^+$. If its ground set has $n$ elements, every member has at least $n/2-D$ elements, and each ground-set element occurs in at most half of its members, then $|\mathcal F^+|>n^{11/4}$ for all sufficiently large $n$. The threshold can depend on $D$. For a strict Frankl counterexample, integrality preserves the weak frequency bound after removal. A weak frequency bound imposed before removal alone does not suffice, as shown by $\{\varnothing,A,B,A\cup B\}$ for complementary halves $A,B$.

The result gives a fixed exponent for a restricted class of families. Frankl's conjecture remains open.

## Proof and reproduction

1. [One-point labeling and the basic entropy inequality](FIXED-WIDTH-POINT-LABEL.md).
2. [Entropy correction](FIXED-WIDTH-ENTROPY-CORRECTION.md) and [the budget within a fiber](FIXED-WIDTH-FIBERS.md).
3. [Exchanging the order of the two groups of coordinates](FIXED-WIDTH-READING-ORDERS.md).
4. [The kernel estimate and the exponent $11/4$](FIXED-WIDTH-11-4.md).

Use Python 3.10 or later. The checker uses only the standard library, rational arithmetic, and explicit remainder bounds for logarithms.

```sh
python3 -B fixed_width_quarter.py
```

The four domain subdivisions use 254, 30, 290, and 22 rectangles, respectively. The smallest reported rational lower bound on the margin is $588780/10^{12}$. The script ends with `PASS beta 11/4`. A separate Claude implementation also obtained positive interval bounds for the finite inequality. Its interval computation assumes the stated accuracy of the platform logarithm functions. The published Python checker uses rational logarithm bounds.

## Related work

Gilmer introduced the entropy argument based on the union of two independent sampled members. Chase–Lovett and Alweiss–Huang–Sellke gave the golden-ratio entropy bounds used here. Their results concern element frequencies. The present note uses the entropy bounds with the fixed-width hypothesis to restrict the number of members. [Gilmer](https://arxiv.org/abs/2211.09055) · [Chase–Lovett, §3](https://arxiv.org/html/2211.11689v1#S3) · [Alweiss–Huang–Sellke, Appendix A](https://arxiv.org/html/2211.11731v4#A1)

Bruhn–Schaudt survey normalization and lower bounds on the number of members in a minimal counterexample. Ellis–Ivan–Leader give examples that control frequencies of elements within one smallest set. The searches recorded for this note did not find an earlier bound with the same hypotheses and conclusion. Priority is undetermined. [Bruhn–Schaudt](https://arxiv.org/abs/1309.3297) · [Ellis–Ivan–Leader](https://arxiv.org/abs/2201.11484)
