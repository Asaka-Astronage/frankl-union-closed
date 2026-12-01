# The sharp fourth-frequency bound in Lean 4

Let $F$ be a finite union-closed family. Its support is the union of its members. Suppose that the support has at least seven points and that different support points occur in different subfamilies. Lean checks that the fourth-largest point degree $d$ satisfies $4|F|\le13d$. It also checks a separating union-closed family of 13 sets on seven points whose fourth-largest degree is four. Ties in the degree order are permitted, as is the empty member. [Definitions](Rank/Basic.lean) · [Main theorem](Rank/Main.lean) · [Equality witness](Rank/Sharp.lean)

The proof removes the three most frequent points and writes $k(x)$ for the number of members with projected trace $x$. The four-functions inequality gives $k(x)k(y)\le8k(x\cup y)$. An entropy estimate reduces the case $d/|F|\le4/13$ to $|F|\le99$. A minimal transversal and incidence count then reduce the problem to integer inequalities in four variables, which Lean checks by kernel reduction. [Fiber inequality](Rank/Cells.lean) · [Entropy reduction](Rank/Size.lean) · [Finite reduction](Rank/Finite.lean) · [Integer tables](Rank/Integer.lean)

The ranked-frequencies overview gives the separate computer-assisted proof of strictness on eight or more points and the ten equality types. The Lean results here cover the universal lower bound and one equality family. [Paper proof and equality classification](../../README.md)

This is the $k=4$ case with support size at least seven of the question about the effect of separation on ranked frequencies. Das and Wu proved the sharp $1/9$ lower bound for unrestricted families at rank four. The previous sources and the status of the priority search are listed alongside the paper proof. [Nagel, Question 2.3](https://arxiv.org/pdf/2208.03803v2#page=4) · [Das and Wu, Theorem 1.4](https://arxiv.org/pdf/2412.03862v3) · [Related work](../../README.md)

## Third- and fifth-rank extensions

The third-rank proof bounds the family size by 63 in the possible equality or violation range. Lean checks the entropy estimate across thirteen intervals, reduces to two integer cases and excludes the 14-member case. The remaining case determines the unique equality family up to relabeling. The fifth-rank proof verifies its sharp bound and one equality family. [Third-rank size bound](ThirdRank/Size.lean) · [Third-rank theorem and equality](ThirdRank/Main.lean) · [Fifth-rank theorem and witness](Extension/Main.lean)

## Reproduce

With Elan, Git and Python 3 installed, run from this directory.

~~~sh
lake exe cache get
python3 -B verify.py
~~~

The script uses Lean 4.37.0-rc1 and the Mathlib revision pinned in the manifest. It rebuilds 50 modules in a temporary directory, including the third- and fifth-rank extensions, and shares only the package dependencies. It checks the axiom lists of 17 declarations, including the main fourth-frequency inequality and the equality witness. Each list contains only `propext`, `Classical.choice` and `Quot.sound`. An independent clean rebuild confirmed the main statement. [Axiom audit](Rank/Audit.lean) · [Pinned dependencies](lake-manifest.json) · [Source provenance](Vendor/SOURCES.md) · [Third- and fifth-rank results](../../third-fifth/README.md)
