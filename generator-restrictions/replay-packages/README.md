# Replaying two-point, antichain, boundary and cover-flow results

| Package | Statements and scope |
|---|---|
| Two-point and antichain | [Structural quarter bound and equality](../../two-point-avoidance/structural-quarter/README.md), [existential converse and conditional majority](../../two-point-avoidance/pair-converse/README.md), [antichain restriction](../antichain-retention/README.md), [dense-generator boundary](../resampling-and-generators/dense.md). |
| Integer S1 and cover flows | [Terminal reduction and gluing](../../entropy-and-boundary/integer-s1-first-band/README.md), [bounded degree and ten points](../../entropy-and-boundary/integer-s1-degree-four/README.md), [unrestricted cover-flow classes and finite bounds](../../entropy-and-boundary/unrestricted-cover-flow/README.md). |

For S1, $e$ counts upward cube edges that leave the family and $N$ counts rows. The supporting line under study is $e-N\le2^{n-2}$. Total element incidence is a separate quantity. Each linked page records the extent of replay, external dependencies, and review status.

In a scratch checkout run `sh run.sh pairs` or `sh run.sh boundary` with the dependencies given on the linked pages. The pairs run regenerates all eight seven-generator streams. These runners write the individual checkers’ outputs in their respective folders.
