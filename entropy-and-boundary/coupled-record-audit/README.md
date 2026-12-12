# Correction to the 0.389105 obstruction

The project withdraws its earlier inference that 0.389105 is a ceiling for the entire Yang–Zhang method. Its single-record obstruction still applies to the specified pointwise test. Two cuts on the same retained panel constrain which adverse records can occur together. The numerical example below passes the restricted table and fails a separate deletion test. The reference bound for this calculation was Yang and Zhang’s strict 0.38880 theorem. A [later exterior payment](../coupled-exterior/README.md) repairs the specified exterior row. A [separate 0.38890 candidate](../frequency-38890/README.md) uses a different deletion rule and gives the later literature comparison. [Earlier scalar game](../yz_squeeze_hybrid/README.md) · [Yang–Zhang v1](https://hexagonmath.org/2612.01098v1) · [Public audit of the theorem](../yz_exterior_audit/README.md)

## Coupled cuts and an exterior failure

On a common panel with independent priorities, take cuts at 0.537515 and 0.603835. On a fraction at least $\delta/(1+\delta)$ of the coupled records, where $\delta$ is the difference between the cuts, the late predecessor set at the first cut lies inside the early set at the second. Conditional entropy then rules out placing the two strictly adverse unexposed rows together on that fraction.

At $p=0.389105$, the restricted homogeneous, copied and unexposed formulas have a joint score above **0.00000550330 nats** with the stated common prices. At those same prices the B.2 exterior row with $q=0.856$ has score **below −0.00166626 nats**. A frequency theorem would also require intermediate information states and a simultaneous exterior estimate. The proof spells out the three formulas and the interval computation. [Derivation](TWO-CUTS.md) · [Directed certificate](certify_cuts.py) · [Expected output](certify_cuts.log)

## Three different scalar tests

| Test | Conclusion and assumptions |
|---|---|
| Original zero-charge game | A directed exclusion begins at 0.389105 for the specified pointwise test. |
| Frequency-budget game | Charging constructed rows one unit while leaving the homogeneous row free puts the finite-grid crossing between **0.38963486 and 0.38963492**. The all-arity exclusion was checked starting at **0.3897**, through 0.400. The former summary assigning 0.389105 to this test was incorrect. |
| Exterior-price oracle | Its 0.389105 exclusion uses a restriction on admissible prices. The bare receipt and the B.2 exterior test impose different constraints. |

The saved duals and the finite-grid and all-arity checkers reproduce these distinct tests. [Scalar comparisons](SCALAR-CHECKS.md) · [Finite signs](scalar/p10_e2_freq_budget_lp/finite_signs.py) · [All-arity bands](scalar/p10_e2_freq_budget_lp/certify_budget.py) · [Price-constrained oracle](scalar/p11_e1_c1_oracle_390/oracle_in_cone.py)

## Other results of the audit

Of 30 earlier objections re-examined, seven retain their stated force under the hypotheses checked, fifteen had been extended beyond the test that supported them, three used examples violating the uniform setting, and five leave the proposed argument unresolved.

- A conditional construction transfers selected local observations to a uniform family given a strict frequency-cap seed. It controls the existence of those observations. Their population weights remain a separate condition. [Conditional transfer](TRANSFER.md) · [Finite checks](REALIZATION-CHECKS.md)
- On a specified finite family the correction for tilting a deleted bit is positive, while the absolute score remains negative. The numerical margin and the underlying identities are given separately. [Tilt and conditional entropy](HINGE.md)
- A 65,609-row lattice admits an unrestricted edge-flow repair. For the five-block Integer S1 witness, 85 of the 2,300 three-coordinate splits pass the corrected test. The witness has positive S1 slack of 7,828,926. [Definitions, examples and calculations](FLOW-AND-PAIRS.md) · [Nine-point certificate](../integer-s1-nine/README.md)
- For existential weighted two-point avoidance, the conditional two-control lemma excludes specified kinds of vertex covers for the graph of good pairs. The scope includes the stated frequency and dependence hypotheses. [Lemma and proof](CONTROLS.md) · [Finite diagnostics](controls.py)

**Verification.** Grade B scope for conditional deductions and grade C scope for numerical diagnostics. The certificate uses outward-padded 40-digit decimal arithmetic. The scalar duals and numerical examples were rerun. The transfer, tilt and two-control arguments are working proofs awaiting separate review. There is no Lean formalization of these arguments or recorded independent ChatGPT referee decision for the complete audit. The nine-point computation has its own verification record. Priority of the conditional constructions remains unverified.

With Python 3, NumPy and SciPy installed, run the following from this directory in a checkout of the repository. The command uses the adjacent published flow census. The interval certificate alone uses only Python's standard library.

```sh
bash verify.sh
```
