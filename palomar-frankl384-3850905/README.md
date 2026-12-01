# A strict 38.50905% frequency bound for finite union-closed families

Let F be a finite union-closed family of finite sets with at least one nonempty member. There is an element whose frequency in F is strictly greater than 770181/2000000. The ambient type may be infinite, and the empty set may belong to F.

The public theorem is `FranklFrequency.union_closed_3850905` in [Solution.lean](Solution.lean). It applies the research theorem `Frankl.frankl_3850905`. The three earlier public bounds follow by rational comparison. The [challenge](Challenge.lean) states all four claims with the same family hypotheses. The challenge declares the comparison targets separately from the proof in Solution.lean.

## Reproduce

Use the toolchain and dependency revisions in this directory. Run these commands from the package root.

```sh
lake exe cache get
lake build
lake env lean Solution.lean
```

A resource-limited machine can build the same Lake targets in smaller batches first.

```sh
python3 scripts/lake_batches.py . Challenge Solution --batch 6
```

For an empty offline build, set `FRANKL_PACKAGES` to a local directory containing the pinned dependency checkouts and their compiled Mathlib cache. Use an empty destination for the copied sources and build products.

```sh
python3 scripts/build_snapshot.py . .work/clean --offline-packages "$FRANKL_PACKAGES" --batch 6
```

The mathematical solution uses the usual Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The kernel checks the integer and rational certificate inequalities with exact arithmetic.

A clean local Lake build compiled all 3,177 project modules. The sources and configuration used for that build have SHA-256 fingerprint `45bb92f61782c0dfb0f49a777eb457619d906839c6178d365c436f3f15167278`, computed by the snapshot script. The four comparison statements matched and the exported solution's axiom check passed. The separate Comparator kernel replay and human expert review are pending. [Source snapshot script](scripts/build_snapshot.py) · [Comparison configuration](comparator.json) · [Formalization metadata](formalization.yaml)

## Proof and provenance

The [proof outline](PROOF.md) links the finite probability argument, the certificate checks and the final strict inequality. The [input](certificate/clock0905.json.gz) is supplied for independent inspection. The build uses the checked numerical tables already present in the Lean source.

The literature comparisons reflect sources examined on 2026-11-30. Those sources report 0.38325… for Quantavane (unrefereed), 0.3830 for Wei (Lean), and 0.38288525… for Costa and Sadhu. Completeness of that search and priority remain unconfirmed. Bibliographic details and review status are in [formalization.yaml](formalization.yaml).

Asaka (Asaka-Astronage) is the author and maintainer. The finite probability development reuses the earlier Lean proof in this repository. [Apache License 2.0](LICENSE) · [Earlier Lean proof](../palomar-frankl384-38494648/README.md) · [Working paper and independent rational replay](../frequency-3850905-draft/README.md)
