# Two constructions with a designated pivot

## An infinite family with a constant gap

Fix disjoint sets $U=\{0,1,2,3\}$, $A$, $B$, and two extra coordinates $x,z$, with $|A|=|B|=m\ge5$. For each of $A$ and $B$, order its $M=2^m-1$ proper subsets by size, breaking ties by bit mask. The first 13 form a downset. A row is an outside key, a subset of $U$, and a state on $(x,z)$. Put $T_{ij}=2^{\{i,j\}}\cup\{U\}$.

| Outside key | Trace on $U$ | States on $(x,z)$ |
|---|---|---|
| Empty | $\varnothing,U$ | $00$ |
| $S\cup B$, $S\subsetneq A$ | $T_{01}$ | $00,10,11$, omitting $11$ for $S$ in the downset |
| $A\cup T$, $T\subsetneq B$ | $T_{23}$ | The same rule applied to $T$ |
| $A\cup B$ | Any subset of $U$ | $00,10,11$ |

Within either arm, union preserves the trace rule, and the keys permitting state $11$ form an upset. A union across the arms has the full outside key. Every fibre contains $U$, so union with the bottom row $U$ also stays in the family. This proves closure for every $m$. The least nonempty row avoiding $x$ has size four. The bottom row distinguishes inside points from all outside points. The pair-cube traces distinguish the four inside columns. Varying the proper subsets at state $00$ separates the outside block coordinates from one another and from $x,z$. State $10$ separates $x$ and $z$.

Before the 13 omissions per arm, $N=30M+50$, $b=20M+32$. For each $y\in U$, the weighted count $w_y=3\#\{x\notin R,y\in R\}+\#\{x,y\in R\}$ is $20M+43$. Each pair of omissions reduces $(N,b,w_y)$ by $(10,10,4)$. Thus
$$
N=30M-80,\quad b=20M-98,\quad 2N-3b=134,\quad 4N-3(b+w_y)=1.
$$
The ordinary degree of each $y\in U$ is $12M+25-52<b$. Hence $2ND_{xy}=2N-b-w_y$ and every local test holds. Each point of $A$ occurs in every key of the second arm and in $2^{m-1}-1$ proper-subset keys of the first. Even subtracting all 130 omitted rows, its degree is at least $15M+15(2^{m-1}-1)+48-130>b$. This proves the failure of global maximality throughout the construction. Consequently no lower bound on $2N-3b$ tending to infinity can follow from the local tests alone.

The script checks all pairs of rows for $m=5,6$ and the counts, distinct columns and local tests for each $5\le m\le10$. It evaluates $D_{xy}$ from joint absences and the absolute degree difference, including for an outside point of larger degree. [Executable construction](local_separation.py)

## A finite example from cyclic coordinate blocks

Take four cyclic rotations of the word TAAA. The T block is the full four-bit mask and each A block ranges over $\{0,7,11,13,14,15\}$. On the keys forced full in at least two blocks, use a full four-bit trace. The other keys get one of two opposite pair-cubes according to rotation parity. The script adds the two pivot slices and the bottom rows. Union closure follows from the pair check on the 5,236 key–trace pairs, the closure and nesting of the two auxiliary state sets, and the full trace at each key.

The resulting family has 57,598 distinct rows on 24 points, distinct columns, and least nonempty avoiding-row size four. The pivot occurs in **36,652** rows. Each of sixteen outside points occurs in **43,714** rows. This corrects the suggestion that the finite example verifies pivot maximality. A general asymptotic assertion about constructions with a maximal pivot would require a separate proof. [Generator and all degree checks](phase_example.py)
