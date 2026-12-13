# Frankl’s union-closed sets conjecture

[Yang–Zhang v1 audit, limitations of pointwise tests, pair avoidance and integer-boundary certificates](entropy-and-boundary/README.md)

Let `F` be a finite union-closed family containing a nonempty set. Both results assert that some element belongs to at least half of the members of `F`.

| Result | Scope | Verification |
| --- | --- | --- |
| **13 elements** | The union of the members contains at most 13 elements. The number of members is unrestricted. | Passed a separate independent check. |
| **68 sets** | The family has at most 68 members. The size of the union is unrestricted. Count the empty set if it belongs to the family. | Passed a separate independent check. |

The 13- and 14-element statements were previously announced by Koňařík and Teska (see Related work).

These AI-assisted research preprints give computer-assisted proofs. Each package contains the manuscript, exact integer certificates, reproduction commands, and an independently written checker. The 68-set proof uses the 13-element result. The full arguments include mathematical reductions and published inputs. They remain open for external review.

See the [two-point and upper-boundary results, including the partial Yang–Zhang audit](pair-and-boundary/README.md).

## Resampling, generator restrictions and a two-family correction

The fixed resampling certificate gives a candidate strict bound above 40.170629% for each family, with an independent integer audit. The original audit failed its zero-defect rule for input parsing; numerical verification of the pinned data passed. A subsequent transfer and its finite-size refinements specify additional hypotheses. [Proof and audit](entropy-and-boundary/resampling-401706/README.md) · [Finite-size and affine-block results](generator-restrictions/affine-blocks-and-frequency/README.md)

Notes 49–70 cover six-generator components, additional lattice classes and finite checks for the weighted one-family question. The proposed two-family inequality in Note 62 is false for a general second family closed under unions with the first. A 14-point pair gives a strictly negative gap. [Notes and verification](generator-restrictions/resampling-and-generators/afternoon/README.md) · [Counterexample](generator-restrictions/resampling-and-generators/afternoon/correction-62/README.md) · [Structural two-point bounds](two-point-avoidance/structural-quarter/README.md) · [Combined replay commands](generator-restrictions/replay-packages/README.md)

## Tilted entropy on the Boolean cube

A draft addresses arbitrary coordinate orders on the full cube. The accompanying notes correct an equality claim and withdraw a proposed five-point counterexample for linear extensions. They give a seven-row obstruction to linear splitting, a single-point versus mixed-weight comparison on the five-cycle, and a failure of one-bit monotonicity for posterior resampling. [Proofs, examples and checks](entropy-and-boundary/tilted-cubes/README.md)

## Prior work on the 13- and 14-element cases

Koňařík and Teska reported in 2025 that Frankl’s conjecture holds for arbitrary finite union-closed families on ground sets of at most 14 elements, covering both the 13- and 14-element cases. Theorem 2.7.1 of Koňařík’s 2024 bachelor’s thesis states the 14-element result and credits it as joint work with Jana Chrastinová, Adam Kabela, and Jakub Teska. Our 13- and 14-element packages are independently developed proofs with integer certificates and checking code. [2025 article, pp. 6–9](https://www.dml.cz/bitstream/handle/10338.dmlcz/152929/PokrokyMFA_70-2025-1_1.pdf#page=7) · [2024 thesis record](https://dspace.zcu.cz/items/603f1fe0-eb71-4a91-b6e5-be0af5d82396/full)

The [14-element proof package and verification materials](RESEARCH-2026-11-28.md) are available in the research update.

A comparison with Chen and Zhang evaluates four entropy constraints on the single-survivor model for the frequency bound. It gives separate numerical margins for the explicit and limiting models and records the unresolved joint-distribution condition. [Comparison and independent decimal check](working-notes/chen-zhang-comparison/README.md)

## Downloads

- [At most 13 elements](frankl-13-publication.zip) includes an English proof overview and the full Japanese manuscript.
- [At most 68 sets](frankl-68-publication.zip) includes an English proof outline and the full Japanese manuscript.

Download and extract the relevant ZIP. Run the commands in its README from the extracted directory. The Python checkers use the Python 3.10+ standard library. The additional local-inequality audit in the 13-element package uses a C++20 compiler.

| Archive | SHA-256 |
| --- | --- |
| `frankl-13-publication.zip` | `2d8a895219478cd3812e3bf360295c00de73659a0564a5ec07084304a6c389e2` |
| `frankl-68-publication.zip` | `f7e75ecc6ff641c8a7ae377516c8c9034d949ff32aafbac073b13159072ab3a7` |

## Related work

- **Correction (2026-11-29).** Koňařík and Teska reported in 2025 that the conjecture holds for ground sets of at most 14 elements, by a linear-programming relaxation with case analysis, in joint work with Chrastinová and Kabela. We were not aware of this when the 13-element package was first posted. The proofs here were obtained independently and by a different method. They come with exact integer certificates and a separately written checker. [Koňařík–Teska, Pokroky Mat. Fyz. Astron. 70 (2025)](https://dml.cz/dmlcz/152929) · [Koňařík, bachelor’s thesis, 2024](https://hdl.handle.net/11025/57294)

- Vučković and Živković proved the conjecture for ground sets of at most 12 elements. [Paper](https://ipsitransactions.org/journals/papers/tir/2017jan/fullPaper.pdf)
- **Symmetric families.** Albanese proved the rotation-invariant cases on 13–15 elements and the point-transitive cases through 15 elements. The single-generator construction in Aaronson, Ellis, and Leader applies to families generated by the cyclic translates of a fixed set. [Albanese, cyclic](https://github.com/simone-albanese/frankl-cyclic-sat) · [Albanese, point-transitive](https://github.com/simone-albanese/frankl-transitive-sat) · [Aaronson–Ellis–Leader](https://arxiv.org/abs/2010.08795)
- **Bounds on the number of member sets.** Deep Bhattacharjee and Ushashi Bhattacharya reported the bound of 54. The previously reported 14-element theorem also gives 58 by the Roberts–Simpson lower bound of 4q − 1 for the least counterexample ground size q. [Roberts–Simpson](https://ajc.maths.uq.edu.au/pdf/47/ajc_v47_p265.pdf) Koňařík’s thesis combines the 14-element result with Lo Faro’s bound to obtain 58 in Corollary 2.7.1.1. Yancheng Jason Peng reports 62 in Theorem 1.1 of his 2026 preprint. [Bhattacharjee–Bhattacharya](https://zenodo.org/records/23645724) · [Koňařík thesis record](https://dspace.zcu.cz/items/603f1fe0-eb71-4a91-b6e5-be0af5d82396/full) · [Peng, Zenodo DOI](https://doi.org/10.5281/zenodo.24386036)

AI tools contributed to the arguments, certificates, checking, and writing. The two checkers were developed separately and replay the certificates with exact arithmetic.

## Formalized frequency lower bounds

Every finite union-closed family containing a nonempty member has a point in **strictly more than 38.50905%** of its members. The Lean proof checks the 122-stage entropy argument and exact certificates. A clean Lake build rebuilt the full public proof package. [38.50905% theorem, proof, and reproduction](palomar-frankl384-3850905/README.md)

Every finite union-closed family containing a nonempty member has a point in strictly more than 38.494648% of its members. The proof is checked in Lean. The 96-stage entropy argument uses a 33,810-row exact certificate. [38.494648% proof, certificate and reproduction](palomar-frankl384-38494648/README.md)

Earlier Lean proofs give the strict bound of 38.447358%. The Lean sources prove the result for all finite families, with no bound on the ground size. A separate project formalizes the earlier strict bound of 38.4462%, with a challenge statement and checkable solution. [38.447358% proof and reproduction](palomar-frankl384/REFINED.md) · [38.4462% Lean project](palomar-frankl384/README.md)

Xuyang Peng’s preprint and its accompanying Lean formalization give a theorem for the same class of finite families, with strict frequency threshold $c_*+0.001636$, or approximately **38.452126%**. This implies the historical 38.4462% and 38.447358% bounds above. The current 38.50905% threshold is higher. Publication priority is undetermined. [Peng, Theorem 1.1](https://hexagonmath.org/pdf/2612.00255v1) · [Lean theorem and numerical enclosure](https://github.com/Galuisss/frankl-verification/blob/14c879b343409e44bdc7128fb42756f1dab1cc56/README.md#frequent-elements-in-union-closed-families)

The working paper for the 38.50905% bound includes two independent rational replays of the finite certificate. Expert peer review is pending. [Working paper and replay code](frequency-3850905-draft/README.md)

## Two-stage deletion, pair avoidance and integer bounds

The [0.38890 proof candidate](entropy-and-boundary/frequency-38890/README.md) and its [independent interval audit](entropy-and-boundary/frequency-38890-audit/README.md) give a separate deletion-based route to a one-point bound. Higher numerical bounds already appear in public drafts. The audit checks the stated certificate. External referee acceptance and Lean formalization remain open.

- [Two coupled cuts and exterior entropy](entropy-and-boundary/coupled-exterior/README.md) and [joint monotone tilts](entropy-and-boundary/joint-deletion-tilts/README.md)
- [Existential pair avoidance via matching entropy](two-point-avoidance/matching-entropy/README.md) and [the 0.39135 converse](two-point-avoidance/pair-converse/README.md)
- [Integer S1 terminal reduction](entropy-and-boundary/integer-s1-first-band/README.md) and [degree-four and ten-point results](entropy-and-boundary/integer-s1-degree-four/README.md)
- [Unrestricted cover flows on fixed supports](entropy-and-boundary/unrestricted-cover-flow/README.md)

## Generator restrictions and resampling

A draft proves the half-frequency conclusion when a restriction retains at least half the enlarged family and each intersection component has at most five union-irreducible generators. A second draft bounds the number of retained rows when the generators form an antichain. Both specify the remaining assumptions and finite checks. [Five-generator proof](generator-restrictions/resampling-and-generators/after-gemini/47.md) · [Antichain proof and replay](generator-restrictions/antichain-retention/README.md)

The companion notes give a one-point frequency bound above 40.166355% using Long’s local resampling estimates, and above 42.50% through $10^{15}$ rows using Correia’s entropy inequality. For the specified maximum-frequency pivot, they also include the nine-generator enumeration and a conditional bound below $2/7$ assuming Frankl’s conjecture. [Statements, proofs and reproducible checks](generator-restrictions/resampling-and-generators/README.md)

## Union entropy under a fixed point-frequency cap

For every fixed $1/2<u<1$, there are finite union-closed families with all point frequencies at most $u$ in which the entropy of the union of two independent uniform members, divided by $\log |F|$, comes arbitrarily close to $1$. Lean verifies the existence statement. [Statement, Lean proof, and relation to Scandone's question](union-entropy-frequency-cap/README.md)

## Bouchard's two-point cover conjecture

A six-point, 33-member union-closed family refutes Bouchard's Conjecture 3.3. Lean verifies the counterexample. Removing one member gives a counterexample with a unique maximum-frequency point. [Counterexamples, Lean source, and ground-set census](bouchard-3-3/README.md)

## Intersecting union-closed families

A working proof shows that the best universal maximum-frequency bound is the same for general and pairwise-intersecting union-closed families. It also covers every fixed intersection order. [Proof, Nagel's question, and finite checks](intersecting-union-closed/README.md)

## Large intersecting subfamilies

Every inclusion-maximal intersecting subfamily contains at least half the members of a nontrivial union-closed family, answering Nagel's Question 3.16. Lean verifies the bound. A separate proof classifies equality for the maximum. [Proof, Ahlswede–Daykin attribution, and Lean source](nagel-3-16/README.md)

## Ranked frequencies

Lean verifies the sharp bounds $4/11$, $4/13$ and $5/22$ at ranks three, four and five for separating families on at least five, seven and nine points, respectively. A separate result identifies the asymptotic best lower bound at any fixed rank with the best universal bound at rank one. [Proofs, source attribution, and replay code](frequency-ranks/README.md)

## Monotone-weighted frequencies

Lean verifies that the best universal maximum-frequency bound is the same for families with inclusion-monotone member weights and for ordinary union-closed families. The equality holds even when the infimum is approached only in a limit. [Written proof, Lean source, and prior work](monotone-weights/README.md)

## Weighted families under the minimum condition

For nonnegative member weights satisfying the minimum condition for union, the least ground-set size admitting a maximum weighted frequency below one half is eight. The written note also gives the asymptotic order of the smallest maximum frequency in terms of the ratio of the positive weights. [Working paper, integer certificates, and checkers](weighted-min-condition/README.md)

## Census of small union-closed families

An exhaustive census on 4 to 6 points, and on 7 and 8 points within the band relevant to the fourth-frequency bound, reproduces the known family counts and tabulates the minimum ranked frequencies of separating families. All ten 4/13 equality classes on 7 points are a three-point power set extended by a five-member family on the other four points. [Tables, data and code](small-families-census/README.md)

## Equivalence with the half-frequency classification

Lean verifies that the usual Frankl conjecture is equivalent to the following classification. A nonempty finite union-closed family in which each point appears in at most half the members becomes a full power set after points with identical memberships are identified. [Proof, related work, and reproduction](half-frequency-classification/README.md)

## At most seven inclusion-minimal parents

The Frankl conclusion holds when the number of distinct inclusion-minimal parents is at most seven. A point's parent is the union of the members omitting that point. Lean checks the mathematical reduction and both propositional certificate replays. [Statement, proof package, and reproduction](MINIMAL-PARENTS-7.md)

## Fixed-width families

For fixed $D>0$ and sufficiently large $n$, a union-closed family has more than $n^{11/4}$ nonempty members if all those members have size at least $n/2-D$ and each point occurs in at most half of them. Frequencies are measured after removing the empty set. The working note includes a written entropy proof and a reproducible rational check for its finite inequality. [Statement, proofs, and certificate](FIXED-WIDTH.md)

A separate conditional transfer shows that an infinite sequence of fixed-width families with at most $n^E$ members and all element frequencies at most $1/2$ would force the universal frequency guarantee to be at most $E/(2E+1)$. For $E=3$ the threshold is $3/7$. The note states the size condition on every member and includes the written proof and finite checks. [Frequency transfer](FIXED-WIDTH-FREQUENCY-TRANSFER.md)

## 2026-11-28 research updates

- **General families through 14 elements.** Includes the full Japanese proof, integer certificates, alternate checker and a verification log. This range was previously announced by Koňařík and Teska. The proof here is independent. **Conditionally passed a separate independent check.** The final 406 leaves were replayed. The avoidance lemma, the two four-set moment bounds and the minimum-size-five theorem have author checks only. [Download the proof package](frankl-14-publication.zip)
- **A Lean reduction for the general conjecture.** Any strict counterexample would yield exactly-half families with one three-element member, an arbitrary size gap and a uniform linear bound on the number of members. Verification by the authors only, including a Lean check of the reduction. The coatoms omitting points outside the triple are join-irreducible. [Statement and Lean sources](lean-equivalence/README.md) · [Source archive](frankl-lean-reductions.zip)
- **Point-transitive families through 19 elements and cyclic families through 21 elements.** Includes exact-integer reproduction and the earlier public results. For the specified separating 21-point families, the sharp frequency gap is 19. Verification by the authors only. [Download the two proof packages](frankl-symmetry-publication.zip)

- **Two-family equivalence of Frankl’s conjecture (Lean-checked).** The logarithmic inequality $4\lambda+R\ge3$ is equivalent to Frankl’s conjecture for arbitrary finite union-closed pairs with at least two members per family. The off-diagonal precursor is due to Tom Eccles and was recorded by Timothy Gowers in Polymath11. [Statement, Lean sources, and prior work](two-family-line/README.md)

- **29 November research notes and checks.** Includes Lean sources for the fixed-type cross-union identity and the box-model dimension inequality, an explicit five-point inclusion-matching obstruction, finite checks, and working proof notes. [Notes and sources](research-notes-2026-11-29/README.md)

### Materials for independent review

- **Coefficient-11 equivalence.** An exact-half normal form with $M \le 11n$ exists if and only if such forms exist for every prescribed gap $N \ge 4$ under the same bound, and each statement is equivalent to $\gamma < 9/20$. Here $M$ counts members, $n$ counts points, and $\gamma$ is the infimum of the maximum point-frequency ratio over finite union-closed families with nonempty support. This conditional equivalence leaves open the universal 45% frequency guarantee, the nonexistence of such a normal form, and Frankl’s conjecture. [Proof and verification records](coefficient-11/README.md)
- **38.4462% frequency bound (author-checked draft).** The audit identifies the constraint excluding the product measure in Quantavane’s Proposition P and corrects three rounding terms. The corrected certificate retains a strict margin. Independent verification of the complete argument is pending. [Audit and verifier specification (Japanese)](verification-notes/38.4462監査.md) · [Certificate](verification-notes/curve2-384462.json) · [Rounding correction](verification-notes/meshUcurve.patch)
- **15-element case (working note).** The note examines how two inequalities from Koňařík’s thesis and bounds on sets sharing fixed points apply to the remaining cases. [Research note (Japanese)](verification-notes/15点への適用メモ.md)

### Archive checksums

| Archive | SHA-256 |
| --- | --- |
| frankl-14-publication.zip | a97f4a705a7096aa44dfa7e240707db60f2c4550a3043382504cb48265c4a634 |
| frankl-lean-reductions.zip | efd0ad4c0a5c70fec032222f2534a01d6aec40d471f51469650ccf6a9c006e42 |
| frankl-symmetry-publication.zip | 73bc1e80f80e040c742749387471ea71d425304c5b1645af256b90a442757db3 |

## Fixed-support frequency and transversal results

[Sharp staircase and rank-five certificate](frequency-ranks/staircase/) · [Weighted ground-set and support-size bounds](weighted-min-condition/ground-set-size.ja.md) · [Fractional transversal counterexamples](fractional-transversals/) · [Two-point avoidance and its six-point census](two-point-avoidance/REPORT.md) · [Weighted four-point trace bound with Lean proofs and finite checks](two-point-avoidance/weighted-four-trace/README.md)

[Working manuscripts, proofs, certificates, prior work and verification status](WORKING-NOTES.md)

[Verified Hall and principal-ideal counterexamples, withdrawn variants, and priority corrections](finite-obstructions/)

[Staircase manuscript v3, rank-six certificates and second-term bounds](frequency-ranks/staircase/README.md#rank-six-and-the-second-term) · [Finite mixed-union and entropy tests](working-notes/fiber-entropy/finite-probes/README.md)

[The sharp second-term coefficient for the staircase threshold](frequency-ranks/staircase/second-term/README.md) · [Rank, Boolean intervals and partition reductions for balanced pairs](working-notes/balanced-union-pairs/README.md)

[Five reviewed results on balanced union pairs](working-notes/balanced-union-pairs/README.md#further-reviewed-results) · [343-member counterexample to upward injection](finite-obstructions/two-point-injection/README.md) · [Minimax, entropy and compression identities](working-notes/compression-tests/README.md)

[Atom representatives, conditional information and the fibre-complexity bound](working-notes/balanced-union-pairs/README.md#atom-representatives-and-fibre-complexity)

[Opposite chains, gluing at two or three shared coordinates, and the cost of lifting](working-notes/balanced-union-pairs/README.md#opposite-chains-gluing-and-lifting) · [Entropy equality and finite controls](working-notes/entropy-controls/README.md)

[Fair lifts, reuse of mixed rows and separation from tag coordinates](working-notes/balanced-union-pairs/README.md#lifts-of-fixed-supports) · [Product tilt and prior thresholds](working-notes/weighted-cube/README.md) · [Distributive and intersecting families](working-notes/lattice-and-intersecting-frequencies/README.md) · [Finite coefficient-11 normal-form check through 57 points](coefficient-11/extension-57.md)

[Dedicated verification package for the 38.494648% result](https://github.com/Asaka-Astronage/frankl-38494648/tree/9836e9067d73d434fc34d89cae2b79a0813af022)

[38.50905% paper and Lean scope](papers/strict-frequency-bound/README.md) · [Unique short transversal](working-notes/balanced-union-pairs/unique-short-transversal/README.md) · [Positive tilt and the Reimer bound](working-notes/weighted-cube/reimer-tilt/README.md) · [Pairwise and higher intersection under admissible weights](working-notes/intersecting-subfamilies/README.md)

[Half frequency at density 127/256 and a matching for the upper shadow](working-notes/karpas-density/README.md) · [Karpas Conjecture 6.1 through five points and L4 counterexamples](working-notes/karpas-density/normalized-bounds.md) · [Corrected weighted samples with and without the empty set](working-notes/weighted-cube/reimer-tilt/README.md)

[Local union closure, the external shadow and finite rare-coordinate families (including the complete six-point bound)](working-notes/karpas-density/local-closure/README.md) · [Forty sixth-frequency search runs](working-notes/sixth-frequency-search/README.md). Exact finite results and the separate heuristic search have individual review and reproduction notes.

[Cartesian powers and the limits of size-layer and projection certificates, with corrected finite counts](working-notes/karpas-density/local-closure/product-powers/README.md).

[Eight-point fourth-frequency solver evidence](frequency-ranks/staircase/rank-four-milp/README.md) accompanies the exact 20-set witness for $7/20$.

[Two-cut correction and exterior test](entropy-and-boundary/coupled-record-audit/README.md) · [Integer S1 through nine points](entropy-and-boundary/integer-s1-nine/README.md) · [Prefix counterexamples](entropy-and-boundary/prefix-records/README.md) · [Deletion-panel census](entropy-and-boundary/deletion-panel-census/README.md)

[Weighted two-point bounds for four-, five- and six-point avoiding sets, with Lean proofs, a constant-gap construction and entropy estimates](two-point-avoidance/weighted-pivot-fibres/README.md).
