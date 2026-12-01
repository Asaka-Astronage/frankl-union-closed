# The optimal Frankl constant with monotone weights

For any real threshold $c$, the universal maximum-frequency bound $c$ for finite union-closed families is equivalent to the same bound with nonnegative inclusion-monotone weights on the members. In both statements the family has a nonempty member, and the weighted statement assumes a positive total weight. Hence the infimum of the maximum point frequency is the same in both settings, $c_{\mathrm{mon}}=c_{\mathrm{UC}}$, regardless of whether the infimum is attained. Lean also checks that allowing or excluding the empty member gives the same constants. [Definitions](lean/CMonDefs.lean) · [Threshold equivalence and infimum equality](lean/FranklCMon.lean) · [Empty-member conventions](lean/CMonConventions.lean)

For each $k\ge1$, normalize the weights to a probability law and take its $k$-fold product. The product law is a mixture of uniform laws on symmetric upper level sets, each itself a union-closed family on $k$ copies of the support $X$. Averaging the squared error over the levels gives a single level with $\sum_{x\in X}(q_x-p_x)^2\le |X|/(4k)$, where $p_x$ is the input weighted frequency and $q_x$ is the ordinary frequency of any copy of $x$ in the selected level. This gives a finite unweighted witness below every threshold that the input violates. [Finite approximation in Lean](lean/CMonApprox.lean) · [Written proof and related statements (Japanese)](PROOF.ja.md)

## Related work

Eriksson's Problem 1 asks whether the monotone and ordinary constants coincide. Estereg's Theorem A covers the threshold $1/2$. Theorem B gives the equality of optimal constants when the ordinary infimum is attained, and Remark 5.1(3) raises the general case. The decomposition into upper level sets is already present in Fritz's Polymath11 comment. The full equivalence leaves the value of the common constant at $1/2$ as the original conjecture. [Eriksson, Problem 1](https://airr.science/papers/ARR-2026-21G0J109ZB9CASZE/versions/v1/) · [Estereg, Theorems A and B and Remark 5.1(3)](https://github.com/Estereg/math-results/blob/59827708af8d3e7dae6229cc5dc3220b5d919f5f/frankl-lean/paper/weighted-union-closed.pdf) · [Fritz's comment](https://gowers.wordpress.com/2016/02/13/func3-further-strengthenings-and-variants/#comment-154704)

The qualitative equality also follows from Csiszár's conditional limit theorem. On the positive support of the input law $P$, take the uniform law $U$ and condition its product on the empirical mean of $\log P$ being at least $\mathbb E_P\log P$. The admissible probability measures form a half-space in the simplex on which $P$ uniquely minimizes $D(\cdot\Vert U)$. The conditioned first-coordinate law thus tends to $P$. For a uniform $P$ the conclusion holds directly. The elementary proof here gives the explicit finite bound above. [Csiszár, *Sanov Property, Generalized I-Projection and a Conditional Limit Theorem* (1984)](https://doi.org/10.1214/aop/1176993227)

## Reproduce

With Elan and Git installed, run from this directory.

~~~sh
cd lean
lake exe cache get
sh verify.sh
~~~

The script rebuilds the eight Lean modules with the pinned Mathlib and prints the axiom dependencies of 16 declarations. The proof was also rebuilt independently. The audited declarations use only `propext`, `Classical.choice` and `Quot.sound`. [Axiom audit](lean/Audit.lean) · [Pinned dependencies](lean/lake-manifest.json)

From this directory, Python 3 runs the exact rational checks and the five-member example.

~~~sh
python3 -B verify_codex.py
python3 -B check_claude.py
python3 -B transfer_demo.py
~~~
