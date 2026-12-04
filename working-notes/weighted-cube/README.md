# Coordinate frequencies under positive product tilt

Condition a product measure on a finite union-closed family containing a nonempty set. Write $\lambda_i=p_i/(1-p_i)$ and $\beta_i=\log\lambda_i\ge0$. The independent-sample argument gives a coordinate with marginal at least $q_{\rm ind}(\beta_i)$. It guarantees a marginal of at least one half when all inverse activities $1/\lambda_i\le16/27$. A shared-threshold coupling gives the half-frequency conclusion when every inverse activity is at most $8/13$. [Independent samples and coordinate bound](independent.md) · [Shared-threshold proof](threshold-coupling.md)

**Prior result.** The Hexagon manuscript *Frankl’s frequency inequality at positive tilt, after Gilmer and Sawin* already gives the independent-sample threshold, and guarantees one half at inverse activity up to approximately 0.62925, beyond $8/13$. We record these as independently checked proofs and certificates. We withdraw novelty for the half-frequency thresholds. Zargar’s Corollary 1.4 covers discrete parameters and Gendler studies the weighted cube. [Hexagon, Theorem 1.1 and §6](https://hexagonmath.org/pdf/2612.00261v1) · [Zargar](https://arxiv.org/abs/2305.19338) · [Gendler](https://arxiv.org/abs/2504.13347)

**Verification.** Grade B paper result. Internal ChatGPT high review accepted both thresholds and the coordinate-specific result. The independent-sample proof includes a rational interval certificate for the range where the preliminary monotonicity argument had a gap. Both rational certificates were rerun and returned `ALL CERTIFIED`. The supplemental random-family checks use NumPy. There is no Lean formalization of these claims in this release. The unweighted limit remains open.

~~~sh
python3 -B ivcert.py
python3 -B cert.py 813
python3 -B cert.py 35
python3 -B check_families.py
~~~

[Reimer’s theorem at positive tilt, the product-law obstruction and the false approximate-closure extension](reimer-tilt/README.md)
