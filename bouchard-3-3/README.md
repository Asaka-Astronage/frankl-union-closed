# A six-point counterexample to Bouchard's Conjecture 3.3

Bouchard conjectured that if two points $y,z$ together meet every member of a finite union-closed family and $y$ has maximum degree, then at least twice as many members contain $y$ as avoid it. A family on six points has 21 members containing $y$ and 12 avoiding it. Lean verifies this counterexample. Bouchard's Theorem 3.6 uses Conjecture 3.3 as a sufficient condition for Frankl's conjecture. Both examples below satisfy Frankl's half-frequency condition. [Bouchard, Graduate Journal of Mathematics 9 (2024), p. 55 and §3](https://arxiv.org/html/2310.02482v2#S3) · [Published version](https://gradmath.org/wp-content/uploads/2024/09/GJM2024-Bouchard.pdf#page=5)

## Construction

Partition the ground set into the two points $y,z$ and disjoint two-point sets $U=\{u_1,u_2\}$ and $V=\{v_1,v_2\}$. Include every set that contains $y$ or $z$, meets $U$ whenever it contains $y$, and meets $V$ whenever it contains $z$. If a union contains either of the two points, the input containing that point also supplies the required intersection. The family is therefore union-closed.

| Count | Only $y$ | Only $z$ | Both | Total |
|---|---:|---:|---:|---:|
| All members | 12 | 12 | 9 | 33 |
| Members containing $y$ | 12 | 0 | 9 | 21 |
| Members containing $u_1$ | 8 | 6 | 6 | 20 |

Symmetry gives degrees $(21,21,20,20,20,20)$. Thus $y$ is a maximum-degree point and its degree is strictly less than $2(33-21)=24$. The maximum frequency is $7/11$.

Deleting the inclusion-minimal member $\{z,v_1\}$ preserves union closure. The new degrees are $(21,20,20,20,19,20)$, so $y$ is the unique maximum-degree point and still fails the conjectured bound, with $21<2(32-21)=22$.

## Verification

`BouchardConj33` states the conjecture on `Fin n`, with every point required to occur and the members represented as a `Finset` of distinct finite sets. `not_bouchardConj33` evaluates the 33-member family and proves the negation. Its axioms are `propext`, `Classical.choice` and `Quot.sound`. The 32-member variant is checked by the Python script.

The C++ enumeration checks that six is the minimum ground-set size for a counterexample. A one-point ground set satisfies the claim directly. For sizes two through five, the program generates every empty-set-free union-closed family of exact support in increasing set-mask order. The union of two already selected members is forced. It then checks whether a maximum-degree point and another point meet every member. The eligible family counts are 4, 44, 2,015 and 856,734, with zero violations. The minimality calculation concerns the size of the ground set. [Lean source](Bouchard33.lean) · [Finite examples](verify_cover.py) · [Ground-set census](check_cover.cpp)

With Elan installed, run the Lean check from this directory. The project pins Lean 4.37.0-rc1 and the Mathlib commit in its manifest. Python 3 and a C++17 compiler suffice for the separate finite checks.

~~~sh
lake exe cache get
lake env lean Bouchard33.lean
python3 -B verify_cover.py
c++ -O3 -std=c++17 check_cover.cpp -o check_cover
./check_cover
~~~

## The sharp universal lower bound

Every family satisfying the two-point cover condition with $y$ of maximum degree has maximum frequency greater than $1/2$. With $M$ members, the full ground set is a member, so $2d(y)\ge d(y)+d(z)\ge M+1$. The infimum is $1/2$, as witnessed by the following construction.

Use two disjoint $d$-point sets instead of $U,V$. On each use the same increasing event $D$ of uniform probability $u$, and retain a row if it contains at least one of $y,z$ and satisfies $D$ on the side of each point it contains. The classes containing just $y$, just $z$, and both have counts proportional to $u,u,u^2$. Both $y$ and $z$ therefore have frequency $p=(1+u)/(2+u)$.

On each side let $D$ be the event that at least one of $q$ disjoint $k$-point blocks is full, so $d=kq$, $v=2^{-k}$ and $u=1-(1-v)^q$. A data point conditioned on $D$ has frequency $1/2+v(1-v)^{q-1}/(2u)$, by separating its block from all other blocks. This conditioning applies to a fraction $p$ of all rows. On the remaining rows its frequency is $1/2$. The resulting frequency is at most $p$ exactly when $v\le u^2$.

For $k=2s$ and $q=2^{s+1}$ with integer $s\ge1$, the bounds $qv/(1+qv)\le u\le qv$ imply $u\ge\sqrt v$. The maximum frequency is therefore $p$. As $s$ increases, $p-1/2=\Theta(2^{-s})$ and $\log M=\Theta(s2^s)$. This gives $p-1/2=\Theta(\log\log M/\log M)$ along this explicit sequence. The infimum and asymptotic construction have paper proofs.

## Related work

The prior-art check located related work by Eymen Utku Genç on Bouchard's Questions 2.2 and 2.5. The counterexamples in that paper concern Marigo and Schipani's conjectures. The sources checked did not yield a prior counterexample to Bouchard 3.3. Priority remains unconfirmed. [Genç, §1](https://aixiv.online/abs/2611.03403)
