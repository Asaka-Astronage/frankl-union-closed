# 38.50905% frequency bound — working proof and certificate

The draft gives a computer-assisted argument for the following statement. Every finite union-closed family containing a nonempty member has an element in strictly more than $770181/2000000=38.50905\%$ of its members. Frequency is measured over the entire family, including the empty set if present. A one-member family containing a nonempty set satisfies the bound directly.

Two implementations replayed the finite certificate using rational arithmetic with outward-rounded logarithm bounds. The analytic reduction and the new row types were separately reviewed with AI assistance. The 38.50905% proof awaits Lean formalization and expert peer review. The latest Lean-checked bound in this repository is 38.494648%. [Lean proof for 38.494648%](../palomar-frankl384-38494648/README.md)

## Proof notes

Assume that every element has frequency at most $770181/2000000$. The entropy argument converts this assumption into necessary constraints on the conditional absence probabilities of a uniformly sampled member. The proof rounds these probabilities to nearby grid points with the correct conditional means. It averages the resulting rows over 122 intervals of unequal length and checks the resulting finite system on 233 probability nodes. [Base reduction and low-coordinate estimates](proof/BASE-PROOF.ja.md) · [Row relaxation](proof/ROW-RELAXATION.ja.md) · [One-coordinate histories](proof/BASE-RELAXATION.ja.md) · [Shared-time rows](proof/TIME-ROWS.ja.md)

The new constraints use the fact that points that can each be added to a trace in a union-closed projection can be added together. The entropy of the resulting random trace is bounded using a reverse prediction that reads the original coordinates in order. In the certificate, the 72 `adaptiveCharge` inequalities come from this prediction. The 80 `pairOrder` inequalities use convex one-variable hinge functions of the conditional absence probabilities. The probability process of any putative counterexample satisfies these rows without a terminal absence restriction or a bound on the number of coordinates. [Projection argument](proof/PROJECTION.ja.md) · [Ordered prediction, rounding, and unequal intervals](proof/ORDERED.ja.md)

The 49,374 rows comprise 49,131 inequalities and 243 equalities. The rounded binary replay gives a lower bound of about $-1.48662\times10^{-11}$ for the same normalized expression whose certificate upper bound is $-10^{-7}$. The decimal replay independently gives a lower bound of about $-1.48662\times10^{-11}$. The strict separation excludes the assumed frequency cap.

## Replay

Use Python 3.9 or newer with assertions enabled. The checkers use the standard library. They run sequentially in the commands below. Allow several minutes per checker.

~~~sh
shasum -a 256 -c SHA256SUMS
gzip -dc clock0905.json.gz > clock0905.json
printf '%s  %s\n' 8a00e5ceb95ac345b3eeb73dddd8208b988e04e8c78731c6ab049b01fc7bdde9 clock0905.json | shasum -a 256 -c -
python3 -B replay/check_extended.py clock0905.json
python3 -B replay/check_extended_decimal.py clock0905.json
~~~

The binary checker ends with `ACCEPT`. The decimal checker ends with `strictly larger frequency than 770181/2000000`. The certificate contains the multipliers and inputs for replay. [Compressed certificate](clock0905.json.gz) · [Binary verifier](replay/check_extended.py) · [Decimal verifier](replay/check_extended_decimal.py)

## Related work

Gilmer introduced the entropy approach to the conjecture. Sawin, Yu and Liu developed bounds and coupling variants. Costa and Sadhu reported the general bound 0.3828852549667978. Jiang studied the connection between local entropy bounds and couplings of whole sets. Quantavane's repository reports a separate computer-assisted bound of 0.38325025996679779… before peer review. The 38.50905% draft uses ordered prediction inside actual projections in addition to entropy budgets from couplings. Priority for this value is unconfirmed. [Gilmer](https://arxiv.org/abs/2211.09055) · [Sawin](https://arxiv.org/abs/2211.11504) · [Yu](https://arxiv.org/abs/2212.00658) · [Liu](https://arxiv.org/abs/2306.08824) · [Costa–Sadhu](https://arxiv.org/abs/2610.02295) · [Jiang](https://arxiv.org/abs/2609.08291) · [Quantavane](https://github.com/arhancanli/quantavane-union-closed)
