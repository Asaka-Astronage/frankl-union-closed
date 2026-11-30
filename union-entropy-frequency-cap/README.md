# Union entropy under a fixed point-frequency cap

For every fixed real number $1/2<u<1$, the supremum of $H(A\cup B)/\log |F|$ is $1$ over finite union-closed families $F$ with at least two members and with each point in at most a fraction $u$ of the members. Here $A$ and $B$ are independent, uniform members of $F$. Union closure bounds the entropy by $\log |F|$. The construction makes the ratio arbitrarily close to $1$ with the cap $u$ held fixed.

The construction arranges chains and blocks of marker points around a cyclic tournament. The union of two members of the main part retains the height on at least one chain. This bounds the number of input pairs that produce a single union. A separate paper proof gives the additive estimate $\log |F|-H(A\cup B)=O_u(\log\log |F|)$ along an explicit sequence. The endpoint $u=1/2$ is outside the theorem's hypotheses. [Paper proof in Japanese](PROOF.ja.md)

## Lean verification

The theorem `lambda_u_eq_one` constructs such a family for every $1/2<u<1$ and every real $\lambda<1$, with $H(A\cup B)\ge\lambda\log |F|$. The Lean file defines the law by counting ordered input pairs. The theorem depends on `propext`, `Classical.choice` and `Quot.sound`. The additive estimate is supplied by the paper proof. [Entropy definition and Lean proof](LambdaU.lean)

With Elan installed, run these commands from this directory. The project pins Lean 4.37.0-rc1 and the Mathlib revision in `lake-manifest.json`. The optional Python check enumerates four small examples and checks their counts, frequencies and entropy lower estimate.

~~~sh
lake exe cache get
lake env lean LambdaU.lean
python3 verify_construction.py
~~~

## Related work

Anthony Quas answered the unrestricted version in December 2022 using initial segments of a chain. In that example one point occurs in every member. Raffaele Scandone then proposed that a fixed common frequency cap $u<1$ should force a strict gap. This theorem rules out that gap for every $1/2<u<1$. Priority for the fixed-cap result remains unconfirmed. [Quas's answer](https://mathoverflow.net/a/437287) · [Scandone's follow-up](https://mathoverflow.net/questions/437282/entropy-upper-bound-for-the-union-of-uniform-distributions-over-union-closed-fam#comment1127192_437287)

Gilmer's equation (9) connects the additive entropy deficit with relative entropy against the uniform law on $F$. Sawin's Proposition 6 gives related examples with a small relative entropy for general input distributions under marginal caps. Here the input law is uniform on a finite union-closed family. [Gilmer, equation (9)](https://arxiv.org/pdf/2211.09055) · [Sawin, Proposition 6](https://arxiv.org/html/2211.11504)
