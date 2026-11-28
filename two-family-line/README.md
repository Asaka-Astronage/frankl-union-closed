# The two-family line and Frankl's conjecture

Tom Eccles proposed the off-diagonal formulation in Polymath11 in 2016.
Timothy Gowers recorded the equal-size threshold and asked for a frequency
bound in terms of the three family sizes. At equal sizes and growth ratio
one, the frequency threshold below is the same. [Eccles's original proposal](https://gowers.wordpress.com/2016/01/21/frankls-union-closed-conjecture-a-possible-polymath-project/) · [Gowers, FUNC1 §3](https://gowers.wordpress.com/2016/01/29/func1-strengthenings-variants-potential-counterexamples/)

Let $A$ and $B$ be finite union-closed families on the same finite ground
set, with at least two members in each family. Define

$$
D=\{a\cup b:a\in A,\ b\in B\},\qquad
\lambda=\max_x\frac{p_A(x)+p_B(x)}2,\qquad
R=\frac{2\log |D|}{\log |A|+\log |B|},
$$

where $p_A(x)$ is the fraction of members of $A$ that contain $x$.
Frankl's conjecture is equivalent to $4\lambda+R\ge3$ for every such pair.
This is a reformulation of the conjecture, whose truth remains open.

The diagonal $A=B$ gives the implication to Frankl's conjecture. The other
direction takes a strict violation of the line and uses exact permutation
counts and finite Cartesian powers to construct a union-closed family in
which every point occurs in fewer than half the members. The product pair
$A\times B,B\times A$ reduces unequal sizes to equal sizes. [Proof](PROOF.md)

The literature search found Eccles and Gowers's off-diagonal precursor
and an equality example. It did not locate the exact logarithmic line
or the equivalence proof. [Prior work and search coverage](PRIOR-WORK.md)

## Lean verification

[`TwoFamilyLine.frankl_iff_two_family_line`](Equivalence.lean) checks both
implications for arbitrary finite ground sets and both family sizes. The
formal statement writes the maximum inequality as existence of a witnessing
point. Codex and Claude contributed to the Lean formalization.

From this directory, install the pinned Lean toolchain through Elan and run

```sh
lake update
lake exe cache get
sh check.sh
```

The last declaration prints only `propext`, `Classical.choice`, and `Quot.sound`.
