# A strict 38.447358% frequency bound

In each finite union-closed family of finite sets with a nonempty member, some element belongs to strictly more than 38.447358% of the members. The Lean theorem *Frankl.frankl_38447358* quantifies over any ground type and proves the strict rational inequality. Frankl's conjectured bound is one half.

[Complete Lean project and certificate](frankl-38447358.zip) · [Companion 38.4462% development and prior work](README.md)

## Certificate and verification

The refined certificate uses 281 grid points and 2,293 rows, comprising 1,466 inequalities and 827 equalities. The column lower bound is −48. The total nonnegative mass is at most 24, which bounds the combined left side below by −1152, while the certificate requires an upper bound of −1196. The low-coordinate argument uses the same 2,828 scalar intervals as the companion proof.

The authors' Lean build reported all 555 project modules compiled or verified from cache. The main theorem depends on *propext*, *Classical.choice*, and *Quot.sound*. The checked-in Lean tables contain all data needed for replay. Separate builds produced byte-identical named exports of this theorem. Both con-ron in verified mode and NanoDa accepted the export, which has SHA-256 `886e393af042ea3c2b5f3043a213c91e5880ab6fb7282e445a675e1c8c48d129`. The companion 38.4462% theorem has passed both con-ron and NanoDa locally.

## Reproduce the Lean check

With Elan installed, extract the archive and run the following in the extracted project.

~~~sh
unzip frankl-38447358.zip
cd frankl-38447358
lake exe cache get
lake build
lake env lean Lean/Main.lean
shasum -a 256 -c PFR-PROVENANCE.sha256
~~~

The project pins Lean 4.37.0-rc1 and Mathlib revision `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`. The input `inputs/curve-281.json` has SHA-256 `3c715d861fd4b573bc41b5355ff198a189ae8740e3751850d349ef94201b09af`.

The ZIP has SHA-256 `3dabe67432829114a42cfc8bbcb160611123d39b9e00409ba81832feab2069c8`.
