# Frankl's conjecture and the classification of half-frequency families

Lean verifies the equivalence of the following statements over all finite ground sets.

1. Every finite union-closed family with nonempty ground set has an element in at least half of its members.
2. If a nonempty finite union-closed family has every point in at most half of its members, then identifying points with identical membership columns gives the full power set of the resulting classes.

The proof uses finite products and permutation counts. Assuming the first statement, strict inequality below one half at one active point, or negative correlation between two active points of frequency one half, gives an explicitly constructed union-closed family with all frequencies strictly below one half. The two resulting restrictions give the empty member and all singletons after identifying identical columns. Union closure then supplies the entire power set. The first statement remains open. [Combinatorial proof in Japanese](PROOF.ja.md) · [Lean proof](FranklClassificationFull.lean)

## Related work

Poonen's strengthening asks for a point in strictly more than half the members of a separating union-closed family unless it is a power set. Bouchard proved that the strengthening implies the usual conjecture. Van der Hout and Roos gave the corresponding clean-family formulation and left the implication from Frankl to the power-set classification open. Carvalho and Machiavelo relate different formulations of the strengthening. [Bruhn–Schaudt, Conjecture 14](https://arxiv.org/abs/1309.3297) · [Bouchard, Theorem 4.4](https://arxiv.org/html/2310.02482v2) · [van der Hout–Roos, §6](https://jano.biemdas.com/issues/JANO2026-1-2.pdf#page=6) · [Carvalho–Machiavelo, §5](https://arxiv.org/html/2408.11213v2#S5)

Allgeier's 2008 workshop note already describes a lattice version with the Boolean equality case as equivalent to Frankl. We did not locate a proof of the relevant implication in that note or in its cited lattice reference. Schlesinger formalizes a related power-set classification with intersection closure as an additional assumption. The implication here is proved from the usual Frankl statement for all finite grounds. Priority is uncertain and human expert review is pending. [Allgeier, problem 7](https://dwest.web.illinois.edu/regs/08probl2.pdf#page=3) · [Schlesinger, formalization and scope](https://samuelschlesinger.github.io/open-conjecture-formalizations/combinatorics/frankl/)

Estereg's parallel Lean development proves equivalence with monotone-weighted formulations and uses an amplification based on Fritz's fibre-bundle construction. Its weighted transfer works from strict frequency inequalities and does not state the half-frequency classification proved here. [Estereg, weighted formulations](https://github.com/Estereg/math-results/tree/main/frankl-lean) · [Polymath 11, weighted FUNC](https://gowers.wordpress.com/2016/02/22/func4-further-variants/)

## Verification

The theorem *FranklClassification.theorem_T* builds with Lean 4.37.0-rc1 and pinned Mathlib. Its axiom dependencies are *propext*, *Classical.choice*, and *Quot.sound*. With Elan installed, run:

~~~sh
lake exe cache get
lake env lean FranklClassificationFull.lean
~~~

The separate C++ program enumerates full-support families up to isomorphism for ground sets of at most six points. It checks the classification for each family meeting the frequency hypothesis. Among the 216,562,364 isomorphism classes on six points, eleven meet the hypothesis and all eleven have a power-set quotient. The enumeration is supplementary to the theorem. [C++ checker](verify.cpp) · [Census counts](census-results.txt)

~~~sh
c++ -O3 -std=c++17 verify.cpp -o verify
./verify 5
./verify 6
~~~

An independent C implementation checked the classification for 2,771,103 nonempty union-closed families on five ambient points and reported zero violations. The code also tests a related inequality numerically. [Independent five-point checker](check5.c)

~~~sh
cc -O2 -std=c11 check5.c -lm -o check5
./check5
~~~

The argument and Lean proof were developed with Codex. Claude and a separate ChatGPT review checked the written argument. The main Lean declaration was rebuilt from the published source.

## Stability near half frequency

A working note studies the distance to a power set when the largest frequency exceeds one half by a small amount. It gives sharp bounds in the high-density regime and a counterexample to a uniform approximation across all ground sizes. [Proofs and finite checks](stability/README.md)
