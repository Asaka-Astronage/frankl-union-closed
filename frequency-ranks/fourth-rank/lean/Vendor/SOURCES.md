# Source provenance

These files reuse finite probability, entropy and certified real-number estimates from the repository's [Lean proof of the 38.494648% bound](../../../../palomar-frankl384-38494648/README.md). The original Apache 2.0 license accompanies these files. [License](LICENSE)

- `Law`, `Transition`, `Rounding`, `Conditioning`, `Interpolation`, `FiniteEntropy`, `OutputEntropy`, `Family`, `History` and `LogBounds` are copied from modules with the same names.
- `ScalarEnvelope` extracts the binary-entropy interval estimates from `Scalar`. `DiagonalMean` adapts the concavity and weighted-mean argument from `Diagonal`.
- `ProductStep` extracts the independent product and one-coordinate chain rule from `Spectral`, `BitBudget`, `LowStrategy` and `Independent`.
- [Binary.lean](../Rank/Binary.lean) uses entropy and logarithm estimates from `ScalarEnds`. [Parents.lean](../Rank/Parents.lean) adapts a lemma on unions of nonempty subfamilies from the [minimal-parents formalization](../../../../MINIMAL-PARENTS-7.md).
