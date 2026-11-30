# A strict 38.494648% frequency bound

Every finite union-closed family of finite sets with at least one nonempty member has an element in **strictly more than 38.494648%** of its members. The ambient type may be infinite. The empty set may be a member of the family. The Lean statement compares the two cardinalities over the rationals. [Independent theorem statements](Challenge.lean) · [Solutions](Solution.lean)

| Public theorem in `FranklFrequency` | Strict frequency |
|---|---:|
| `union_closed_38494648` | 38494648 / 100000000 |
| `union_closed_38447358` | 38447358 / 100000000 |
| `union_closed_384462` | 384462 / 1000000 |

The first theorem follows from a 96-stage entropy argument and a 33,810-row certificate. The other two are immediate consequences using the same witness. The proof uses `propext`, `Classical.choice` and `Quot.sound`. The original numeric certificate and all Lean sources needed for its proof are included. [Main proof](Lean/Main.lean) · [Proof guide and row inventory](PROOF.md) · [Certificate](certificate/frankl-38494648.json)

## Verification status

Stock Lake built all 1,087 project modules from an empty project build directory. Two independent builds produced byte-identical named challenge and solution exports. Lean's stock Comparator, con-ron in verified mode, and NanoDa each accepted the solution and exited with status zero. The NanoDa run treated unpermitted axioms as errors. The stock Comparator also rejected three altered challenge statements, which changed the threshold, the strict inequality, and the nonempty-member assumption respectively. The official Palomar preflight for the public repository is pending. [Export digests](EXPORTS.sha256) · [Earlier 38.4462% package](../palomar-frankl384/README.md)

## Reproduce the check

Use the version in `lean-toolchain` and the exact package revisions in `lake-manifest.json`. The proof builds with Lean and Mathlib, and needs neither an LP solver nor a Python generator. From this directory run

```sh
lake build
lake env lean Solution.lean
lake comparator --config comparator.json
```

The stock Comparator uses its Linux sandbox when available. On macOS, its documented local invocation adds `--inadvisably-no-sandbox`. A clean build on a memory-constrained host can first compile independent modules in bounded batches.

```sh
python3 scripts/lake_batches.py . Solution Challenge --batch 6
lake build
```

For a named proof export, the stock Comparator, con-ron, NanoDa and three changed-statement controls, run the following with the pinned checker toolchain and Python 3.11 or later. Add `--local-macos` for the macOS Comparator. The scratch directory holds the proof exports. To compare a second build, run the supplied comparison script with the first build’s .work/evidence/EXPORTS.sha256.

```sh
python3 scripts/verify_palomar.py . --logs .work/evidence --artifacts .work/exports
```

The original JSON has SHA-256 `99b629221a5ee80a4260a874f13d0358dfb047648e53ad90a077187c6e5156c5`. An additional check reads its row identifiers and weights and compares the numerical kernels and profiles with the Lean inputs. An independent parser also decodes the emitted tables, matches each of the 6,112 bids to the original candidate and allowed alternatives, and compares the accumulated columns. The regeneration command reconstructs all 904 compact certificate modules from the supplied JSON and the checked geometry tables in a temporary directory, then compares the files byte by byte. These scripts use the Python standard library.

```sh
python3 scripts/audit_input.py
python3 scripts/audit_materialization.py
python3 scripts/check_regeneration.py
shasum -a 256 -c SHA256SUMS
```

## Provenance

Asaka's previous work supplied the entropy argument and the 96-stage numerical certificate. This development proves the coupling and rounding estimates and checks the numerical inequalities in Lean. Among sources reviewed on 2026-11-30, Quantavane reported 0.38325025996679779… in an unrefereed update, Wei formalized 0.3830 in Lean, and Costa–Sadhu reported 0.3828852549667978. The prior-art search is incomplete and priority is unconfirmed. [Quantavane](https://github.com/arhancanli/quantavane-union-closed) · [Wei](https://github.com/nuki019/union-closed-03830) · [Costa–Sadhu](https://arxiv.org/abs/2610.02295)

The entropy of a finite law is defined directly in the proof. The earlier companion development consulted the Apache-2.0 PFR library. This package distributes the finite-law development and contains zero PFR modules. The theorem statements of Yoo and Wei served as comparison points. Project author and responsible maintainer are both **Asaka (GitHub: Asaka-Astronage)**. [Finite-law entropy](Lean/FiniteEntropy.lean) · [PFR reference](https://github.com/teorth/pfr/tree/e41b48166c47ec1bbd9af95cb500a8f69b7bd7a8) · [License](LICENSE) · [Metadata](formalization.yaml)
