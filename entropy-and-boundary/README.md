# Certificates and limitations for union-closed families

Yang and Zhang’s [10 December 2026 preprint](https://hexagonmath.org/2612.01098v1) claims a strict frequency bound above 0.38880. Our follow-up audit checked the theorem-critical route in v1, including the exterior account, two sets of 135 planes, the early and lower bands, and a byte-for-byte replay of 50 cases in six transcripts. The earlier independent checks covered adjacent and final grids. Three historical digests need correction. None changed the numerical outputs in the tested proof. The result belongs to Yang and Zhang. Our own Lean result remains 0.3850905. [Full v1 audit and reproduction](yz_exterior_audit/README.md) · [Earlier grid audit](../pair-and-boundary/yang-zhang/README.md)

## Resampling and finite-size refinements

The two-experiment certificate and its independent implementation are available alongside a corrected account of the parser finding. A separate note derives finite-size estimates using the subsequent local transfer. [Resampling](resampling-401706/README.md) · [Finite-size estimates](../generator-restrictions/affine-blocks-and-frequency/README.md)

## Tilted cubes, splitting and posterior resampling

The cube proof and the splitting note include corrections to the proposed equality and ordering claims. Companion drafts cover monotone weights, the entropy of unions and an obstruction to an inductive resampling argument. [Research notes and reproducible checks](tilted-cubes/README.md)

## Corrections to the scope of the experiments

An independent Claude Opus review checked the interpretation of the mathematical results. It traced which tests require positivity at each public record, which constrain all site frequencies, and which require the panel chosen by deletion. It did not reprove the component theorems or rerun all the numerical certificates.

* The cutoff 0.389105 concerns a test demanding positivity on **every public record** while leaving the other sites unrestricted. Its adversarial examples use marker or tag coordinates that exceed the proposed global frequency cap. It gives no general impossibility theorem for a signed entropy argument at 0.391 or 0.400.
* A negative exterior for an arbitrary panel need not occur for the panel selected by Yang and Zhang. For example, family code 143 has site frequencies 3/5, 3/5 and 1/5. Substituting the original paper’s prices in its singleton-panel exterior gives about −2.445. Two sites already violate the paper’s cap. This excludes the unrestricted test even at the published parameters. [Independent substitution](singleton_panel.py)
* The 0.39739 homogeneous threshold assumes the specified arity payment. An unconditional 0.400 obstruction to other payments does not follow. A 0.391 fit with rate-dependent prices, or a 0.400 mask-price fit, still needs a compatible exterior estimate.
* Shared clocks, static diagonal clocks and external fields below are tested in specified raw-entropy comparisons for arbitrary input laws. Uniform inputs, monotone laws, or signed accounts with exterior terms impose different hypotheses. Cover-edge duals and nonuniform reference measures remain research directions. No improvement of the uniform frequency bound is claimed here.

## Proofs, counterexamples and reproducible calculations

| Topic | Result and scope |
|---|---|
| [Homogeneous intercept and deletion](yz_ceiling_probe/README.md) | The receiver-free two-arm marginal game fails from 0.38913. At 0.395 the explicit zero/live law breaks the stated first-tier deletion inequality. |
| [Receiving costs and coupled returns](yz_squeeze_hybrid/README.md) | Recordwise adversaries, a directed interval certificate, and a deletion-feature comparison. |
| [Hybrid channels and arity payments](hybrid_k_attack/README.md) | Tests of hidden and disclosed records, multiple arms and the cost of their exterior terms. |
| [Adaptive cuts and partial receipts](adaptive_cut_partial/README.md) | Finite witnesses and a 136-box obstruction for a common-price game. |
| [Gaussian clocks](frankl_statmech_sl/README.md) | The sharp threshold for the specified arbitrary-law raw comparison with a shared scalar clock is (3−√5)/2. |
| [Adaptive clocks and fields](statmech_vector_adaptive/README.md) | Fixed whitening, inverted covers, finite computations and limits of nonuniform witnesses. |
| [Union-coupling duals](coupling_dual_anatomy/README.md) | Finite primal and dual certificates and the relation to monotonicity. |
| [Pair avoidance and the integer boundary](frankl_comb_p2_s1/README.md) | The graph-plus-singletons argument was audited, with 5,005 computational cases. Includes the private-generator extension and an independent eight-point poset search. The unrestricted weighted pair question remains open. |
| [Width bounds and cover-edge flows](frankl_claim_s_flow/README.md) | A rational certificate for the width exponent 1722/625 under the stated hypotheses. The general superpolynomial claim remains open. |
| [Global exterior and static diagonal tests](frankl_global_ext_static/README.md) | Distinguishes tests over arbitrary panels from a deletion-selected panel, and compares static-diagonal counterexamples for nonuniform laws. |

## Running the checks

Each note gives its commands. Use Python 3 with NumPy and SciPy. Keep the sibling directories in the layout shown here. Large four-site census tables are generated locally. For calculations reading the full saved censuses, run `python3 finite.py` and `python3 finite.py --all4` in `hybrid_k_attack`, and `python3 finite_audit.py` in `adaptive_cut_partial`. For the independent integer-boundary search run `python3 orders.py` in `frankl_comb_p2_s1` first. The exterior replay also needs the pinned authors’ source package as described in its note.

The papers and source code distinguish analytic proofs, rational/interval certificates and finite floating-point tests. No separate ChatGPT referee report, formal A/B/C grade, or Lean proof is recorded for these new notes.

## Coupled records and finite checks

The two-cut calculation narrows the earlier 0.389105 obstruction to its pointwise scope. A separate finite certificate treats Integer S1 through nine points. [Correction and two-cut certificate](coupled-record-audit/README.md) · [Integer S1](integer-s1-nine/README.md) · [Identical forecasts with different receiving terms](prefix-records/README.md) · [Deletion-panel census](deletion-panel-census/README.md)

## Two-stage deletion, pair avoidance and integer bounds

The [0.38890 proof candidate](frequency-38890/README.md) and its [independent interval audit](frequency-38890-audit/README.md) give a separate deletion-based route to a one-point bound. Higher numerical bounds already appear in public drafts. The audit checks the stated certificate. External referee acceptance and Lean formalization remain open.

- [Two coupled cuts and exterior entropy](coupled-exterior/README.md) and [joint monotone tilts](joint-deletion-tilts/README.md)
- [Existential pair avoidance via matching entropy](../two-point-avoidance/matching-entropy/README.md) and [the 0.39135 converse](../two-point-avoidance/pair-converse/README.md)
- [Integer S1 terminal reduction](integer-s1-first-band/README.md) and [degree-four and ten-point results](integer-s1-degree-four/README.md)
- [Unrestricted cover flows on fixed supports](unrestricted-cover-flow/README.md)
