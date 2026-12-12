# Weighted two-point bounds for union-closed families

Let $F$ be a finite union-closed family of $N$ distinct sets, let $b$ count the sets containing a specified point $x$, and let $U$ be an inclusion-minimal nonempty member avoiding $x$. Write $k=|U|$, $p_y=\deg(y)/N$, and $D_{xy}=\Pr(x,y\text{ both absent})+|p_x-p_y|/2$. A local hypothesis requires $p_x\ge p_y$ and $D_{xy}\ge1/3$ for every $y\in U$. The global version requires both inequalities for every other point. These conditions give the following bounds on the pivot degree.

| Size of $U$ | Hypotheses | Conclusion, with $t=N\bmod 3$ |
|---|---|---|
| 4 | Local | $3b+12+5t\le 2N$ |
| 4 | Global and $N\ge877$ | $3b+27+5t\le 2N$ |
| 5 | Local | $21b+63+25t\le19N$ |
| 6 | Local | $b+3+t\le N$ |

The Lean statements take the rows of the original family as input. The projection lemmas show how degrees and joint losses are preserved for representatives of equal columns. Decomposing rows by their coordinates outside $U$ gives a union-closed trace in each occupied fibre. The earlier four-point bound began with the fibres already encoded. [Projection](GeneralUC.lean) · [Fibre decomposition](FiberDecomp.lean) · [Four-point theorems](K4Main.lean) · [Five- and six-point theorems](K5K6Main.lean) · [Earlier four-point theorem](../weighted-four-trace/README.md)

**Why the global hypothesis matters.** For arbitrarily many rows, all four local tests can hold with $2N-3b=134$. External points in this construction occur more often than the pivot. A separate 57,598-row example also has a nonmaximal pivot, as a direct degree count shows. [Construction, proof and degree counts](examples.md)

**Incidence bounds.** Write $r$ for a fibre's size and $I$ for the sum of its row sizes. For every union-closed fibre, $2r\le I+4$. When $k\ge6$ and the fibre contains the full $k$-set, $2r\le I$. With four or five points and the full set present, the sharper bounds are $5I\ge8r$ and $5I\ge9r$. Equality in either of the latter two occurs on a two-point cube together with the full set. The four-point classification is formalized. On five points the checker enumerates all 2,747,402 fibres, finds exactly ten equality types on labelled coordinates and checks the constants for all other fibres. Overlapping distinct pairs force slack at least 8 on four points and 4 on five, while a six-point example achieves zero. [Four-point proof](K4Fibers.lean) · [Five-point census](five_fibres.cpp) · [Six-point examples](overlapping_pairs.py)

Two independent four-point enumerations agree on 4,542 fibres. One checks the extremal bit deficit $-13/8$ and the other checks singleton and size inequalities, including $r^r\le5^r 2^{5I-8r}$. Three additional arithmetic lemmas concern row weights and their slack. [First enumeration](four_fibres.py) · [Second enumeration](localcheck.py) · [Arithmetic lemmas](Tilt.lean)

**Entropy draft.** Under the global hypotheses the accompanying argument gives polynomial lower bounds on the gaps $2N-3b$ for $k=4$ and $19N-21b$ for $k=5$. It uses the incidence bounds above and the distribution of outside coordinates. The entropy argument is a working paper proof. [Proof and exponents](entropy.md)

**Prior work and verification.** The scope is grade B for the conditional mathematics and grade C for numerical diagnostics. The four- and five-point minimum average sizes and extremal shapes appear in §§3–4 of the opndomain note. Balla, Bollobás and Eccles study minimum total weight at fixed family size. These earlier results concern the fibre averages. Here the bounds on the pivot also use the distribution of fibres and the residue of $N$ modulo three. Sources checked 2026-12-12. Priority of the refinements remains open. [Earlier fibre values](https://opndomain.com/research/math/frankl-union-closed) · [Balla–Bollobás–Eccles](https://www.igorballa.com/nov-30-UC.pdf)

The five Lean modules were independently rebuilt in a clean directory with Lean 4.36.0. The axiom lists for 25 named results and the three additional arithmetic lemmas contain only standard axioms. Both the archived independent replay and the publication replay passed the finite checks. No separate ChatGPT or journal referee acceptance is recorded. The infinite example and the entropy argument are paper proofs. The numerical tables use rounded decimal arithmetic. Frankl's half-frequency conjecture remains open here. [Axiom audit](VerifyAll.lean)

To reproduce the checks, run the following from this directory with Elan, Python 3.11 or newer, and a C++20 compiler. The script compiles into a temporary directory.

```sh
bash verify.sh
```
