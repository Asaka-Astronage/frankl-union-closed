# Affine blocks and finite-size frequency bounds

The first draft proves a special case of the two-family entropy comparison through blocks of coordinates and Reimer’s average-size theorem. The general comparison was subsequently disproved on fourteen points. The second draft, assuming Note 55’s local resampling inequality and the specified properties of its two experiments, gives maximum frequency above 0.40385 through $2^{1000}$ rows and above 0.40178880 through $2^{43000}$ rows. [Proof and sources](FRANKL.md) · [Counterexample to the general comparison](../resampling-and-generators/afternoon/correction-62/README.md) · [Note 55](../resampling-and-generators/afternoon/55.md)

**Verification.** Grade B scope for the special case and conditional implication, grade C for numerical evaluations. Lean checks the three set-theoretic block lemmas. The entropy argument remains on paper. Exact checks cover the finite block examples and the scalar inequalities. Separate ChatGPT manuscript or external review of the full results is unrecorded. The paper cites the specific digit and projection arguments that inspired the work.

Run `python3 -IB checks/blocks.py` and `python3 -IB checks/frankl_tilt.py` here with Python 3.10+. To check the Lean file use the repository’s four-trace mathlib project (Lean 4.37.0-rc1). From the repository root run:

```sh
cd four-trace-coefficients
lake exe cache get
lake env lean -DwarningAsError=true ../generator-restrictions/affine-blocks-and-frequency/checks/AffineBlocks.lean
```
