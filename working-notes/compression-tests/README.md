# Three elementary checks on union-closed families

[Identities and proofs](identities.md) gives the minimax certificate for monotone weights and its tensor extension, the entropy bound from the size width of a family, and the boundary identity under coordinate up-compression. The first depends on the previously formalized equality of the monotone and unweighted constants. The three deductions themselves have written proofs and finite checks, with no separate ChatGPT review, Lean formalization or individual A/B/C rating recorded. Counting missing elements of the top set also bounds the size in terms of the width. No general improvement of the maximum point frequency follows. [Weighted equivalence](../../monotone-weights/README.md) · [Bruhn and Schaudt on rising operators](https://arxiv.org/abs/1309.3297)

Run the standard-library checks below. Among all 65,535 nonempty families on four labelled points, 2,303 have maximum frequency below one half. None of these pass the tested Reimer condition even for the natural permutation. This is a finite calculation.

~~~sh
python3 -B frankl_checks.py
python3 -B frankl_reimer_n4.py
~~~

## Random restriction experiments

The four scripts below sample a random coordinate mask, retain the first set on that mask, and resample a second set conditional on the retained coordinates. They compute the entropy of the union. The uniform family consisting of the power set of four points and one disjoint three-point set has maximum frequency $8/17$. A numerical scan on that family, and a separate search over distributions on three points, exhibit restrictions of the sampled entropy-increase criterion. Finite parameter grids and floating-point comparisons do not decide the inequality for every real mask probability. These are controls for proposed generalizations. [Chase and Lovett](https://arxiv.org/abs/2211.11689)

~~~sh
python3 -B test_frankl_rrce.py
python3 -B test_frankl_rrce_adv.py
python3 -B test_frankl_rrce_unif.py
python3 -B test_frankl_rrce_deep.py
~~~
