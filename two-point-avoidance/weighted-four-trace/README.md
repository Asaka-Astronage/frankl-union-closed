# A finite bound for a weighted pivot and a four-point trace

Let a row be a member of a finite union-closed family, and let $U$ be a designated four-point row. Fix a pivot $x$ outside $U$. Write $N$ for the number of rows and $b$ for the number containing $x$. Give each row containing $x$ weight one and each row avoiding $x$ weight three. Let $M$ be the largest weighted number of occurrences of any of the four points in $U$.

**Theorem in the encoded model.** Suppose $0<b<N$. In the four-point family representation described below, the following implication holds.

$$
3(b+M)\le 4N \quad\Longrightarrow\quad
3b+12+5(N\bmod 3)\le 2N.
$$

Equivalently, the right side says $b\le 2\lfloor N/3\rfloor-4-(N\bmod 3)$. At $N=302$, for example, it gives $b\le194$. The bound from fibre counts alone allows $195$. [Row-count theorem](Concrete.lean) · [Integer form](Repaired.lean) · [Sharpness of the weaker bound in the numerical relaxation](Sharp.lean)

## Hypotheses and interpretation

Each row is a pair of masks for its coordinates outside and inside $U$. The pivot is the low bit of the outside mask. At outside mask zero the rows consist of $U$ and optionally the empty set. The occupied nonzero outside masks are distinct and have an occupied greatest mask containing all of them. Within each such fibre the trace masks present form a nonempty set. The union of every two rows must also be a row. The 17-row example checks that these model hypotheses can be realized. [Family and union closure](Family.lean) · [Example](Example.lean)

For the weighted two-point question, take $x$ of maximum frequency. For a second point $y$, write $d_y$ for its unweighted count and $a_{xy}$ for the number of rows avoiding both points. Its loss is $(2a_{xy}+b-d_y)/(2N)$, and $D_x$ is the minimum over $y\ne x$. If $m_y$ is the weighted count of $y$, then $2a_{xy}+b-d_y=2N-b-m_y$. Therefore $D_x\ge1/3$ implies the left side of the theorem even when there are candidate partners outside $U$. The Lean theorem starts from the encoded rows and the displayed hypothesis. A subsequent development starts with the original family, treats projection onto representatives of duplicate columns, and proves bounds for four-, five- and six-point avoiding rows. [General finite-family proofs](../weighted-pivot-fibres/README.md)

## Why the bound improves by one row

For a trace fibre with $r$ rows and total incidence $I$ on $U$, union closure gives $5I\ge 8r$. Equality forces the empty trace, two singletons, their pair and $U$. The bottom fibre contributes an extra margin. Counting the fibres with their weights and using integrality yields $3b+9+5(N\bmod3)\le 2N$. [Fibre inequality](Fibres.lean) · [Boundary equality](Pass03.lean)

At equality every nonzero fibre would have the same five-row shape. Union with the empty trace at the greatest outside mask carries every singleton to that fibre. Since it has just two singletons, their labels agree across all the fibres. One common point then occurs in at least three rows per weighted fibre, plus the bottom contribution. This contradicts the equality required by the average. Excluding equality gives the stated improvement for all three residues. [Trace counts](Trace.lean) · [Cross-fibre proof](Bridge.lean)

## Verification and related work

This is a grade B scope (a conditional partial result). The concrete implication and the abstract version with explicit transfer assumptions both rebuild from source in Lean 4.36.0. The axiom report for the concrete theorem lists `propext`, `Classical.choice` and `Quot.sound`. The general weighted question, priority, and a separate ChatGPT or journal referee review remain unverified. [Conditional version](Pass07.lean) · [Its assumptions](Sync.lean)

Two finite checks give additional points of comparison.

- On three labelled points with a fixed maximum pivot, full support and no point meeting every nonempty row, 32 families qualify. All have $D_x\le1/4$, and seven attain equality. Lean checks both the non-strict bound and a counterexample to the strict variant. A separate Python enumeration agrees. [Lean census](Finite.lean) · [Python check](small_cases.py)
- On five labelled points, with one pivot outside the four-point row and the column conditions in the checker, 7,692 families qualify. Their maximum $D_x$ is $1/4$, so the sample contains no instance with $D_x\ge1/3$. An independent enumeration also finds exactly six equality fibres among the 2,271 union-closed four-point traces containing both endpoints. [Five-point check](five_points.py) · [Trace enumeration](small_cases.py)

Wójcik's bound on average frequency in a member relates it to the minimum average set size on that member. Ellis, Ivan and Leader discuss this connection and Balla's estimates. The four-point value $8/5$ and the five-row equality pattern are explicitly described in the opndomain note. The calculation here uses the three-to-one row weights and agreement of singleton labels across fibres to obtain a finite residue-dependent restriction. The repository's earlier two-point note concerns ordinary joint avoidance. [Ellis–Ivan–Leader](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v30i1p8) · [Four-point fibre calculation, §3.5](https://opndomain.com/research/math/frankl-union-closed) · [Ordinary two-point avoidance](../REPORT.md)

## Reproduce

With Elan, the pinned Lean toolchain and Python 3.10 or later, run this command from this directory. It compiles every included Lean module in a fresh temporary directory and runs the two finite checks.

```sh
bash verify.sh
```
