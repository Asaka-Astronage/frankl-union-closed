# A strict 38.4462% frequency bound

Let F be a finite union-closed family of finite sets with a nonempty member. Some element belongs to strictly more than 384462/1000000 of its members. The ground type may be infinite. The statement permits either choice about including the empty set. [Challenge](Challenge.lean) · [Solution](Solution.lean)

The proof numbers the finite union of the family, samples a uniform member and constructs two coupled histories with the prescribed marginals. Reading the coordinates in three randomized stages gives entropy bounds for the whole family and for two tails. The analytic low-coordinate estimate uses 2,828 rational intervals. For the other coordinates the proof independently rounds the two histories to adjacent grid nodes, verifies the finite kernels and bounds the rounding loss. [Finite support](Lean/Family.lean) · [Row validity](Lean/RowSound.lean) · [Low coordinates](Lean/LowBlend.lean)

The certificate has 754 inequalities and 435 equalities on a 141-node grid. Lean checks the rational coefficients, multiplier signs, 40,044 unordered stage/pair columns and all transport and remaining columns. Every coefficient is at least −4096, and the normalized nonnegative variables have total mass at most 24. Their weighted sum is therefore at least −98304. The rows require it to be at most −650793. Entropy evaluations use rational enclosures proved from a finite logarithm expansion with a remainder bound. [Certificate](Lean/CertificateAcceptance.lean) · [Logarithm](Lean/FastLog.lean) · [Assembly](Lean/Main.lean)

## Verification status

The authors' build of all 388 Lean files from an empty local output directory passed. NanoDa and con-ron accepted the exported proof. A second build of the same package reproduced both named export hashes. The public repository's full Linux preflight remains pending. The submitted theorem in Solution depends on the three standard Lean axioms. [Local proof entry point](Solution.lean)

## Reproduction

Use Lean 4.37.0-rc1 and the pinned Mathlib revision in the manifest. From this directory run

```sh
lake exe cache get
lake build
lake env lean Solution.lean
lake comparator --config comparator.json
```

For a first build with limited memory, run `python3 scripts/lake_batches.py --batch 4 . Solution Frankl384 Challenge` after fetching the pinned dependency cache. The script calls stock Lake on bounded groups of targets and then on the complete targets. The recorded clean build uses this procedure.

The independent statement file contains one intentional theorem hole. The solution imports the proof directly. Its axiom output is `propext`, `Classical.choice`, and `Quot.sound`. The package includes all certificate tables as Lean source. Rechecking does not require a solver or a Python generator. [Comparator configuration](comparator.json)

The hashes in `EXPORTS.sha256` identify the full named proof exports, including their transitive dependencies. To regenerate and compare these hashes after a build, use Python 3.11 or newer.

```sh
python3 scripts/compare_clean_exports.py . EXPORTS.sha256
```

To reproduce the complete local audit, including the two changed-statement controls and the con-ron and NanoDa checks, run the following from this package on Linux with bubblewrap available. On macOS add `--local-macos` for the local unsandboxed Comparator mode. The scratch exports can be removed after checking their hashes.

```sh
python3 scripts/verify_palomar.py . --logs .work/evidence --artifacts .work/exports
```

## Refined bound

[38.447358% Lean proof and reproduction](REFINED.md)

## Sources and provenance

Asaka's earlier manuscript already proposed this constant. Among sources checked on 2026-11-30, Quantavane reports 0.38325025996679779… in an unrefereed update, Wei formalizes 0.3830 in Lean, and Costa–Sadhu report 0.3828852549667978. The comparison is incomplete, and priority is unconfirmed. [Earlier manuscript](https://github.com/Asaka-Astronage/frankl-union-closed#materials-for-independent-review) · [Quantavane](https://github.com/arhancanli/quantavane-union-closed) · [Wei](https://github.com/nuki019/union-closed-03830) · [Costa–Sadhu](https://arxiv.org/abs/2610.02295)

The companion entropy modules import 26 files from teorth/pfr, retained verbatim with their notices and Apache-2.0 license. The principal proof constructs the entropy of its finite laws directly. Yoo's and Wei's declarations were consulted for comparison. [PFR at the pinned revision](https://github.com/teorth/pfr/tree/e41b48166c47ec1bbd9af95cb500a8f69b7bd7a8) · [Upstream file hashes](PFR-PROVENANCE.sha256) · [PFR license](Lean/LICENSE-PFR) · [Project license](LICENSE) · [Metadata](formalization.yaml)

The original certificate has SHA-256 `381295b9277dd518819d03c6c4da050e9ddcb467cd228c9d2c3b1fcc43327756`. [Certificate JSON](certificate/curve2-384462.json)

For the W columns, a binary lookup selects the required table entry. Lean proves equality of this lookup and the original tables for every argument, including the default cases, and transports each Boolean check through that equality. [Lookup equivalence](Lean/CertData/Fast/Equiv.lean)
