# Two dependent control bits in existential P2

This extension of Phase 13 frontal §1.2 uses the same rotation construction. It is a necessary-condition result in a hypothetical sub-half world. It gives neither a universal third bound nor an equivalence for that bound.

## Log-volume criterion

Let a finite UC alphabet K with bottom have active ground and maximum incidence s<1/2. Let S be a nonempty proper set of active bits, π its trace law, T a random trace, and J either plain or weighted best-pair loss. On positive traces define
\[
 D_j=E\log\pi(T)-E\log\pi(T_1\vee\cdots\vee T_j)
\]
for iid copies. The support of π is UC. Include j=∞, meaning replace the second expectation by log of the top trace probability. If D_j>0 for every j≥2 including infinity, the Phase 13 limit with controls erased is still attainable:
\[
 \min\{\min_{i,l\notin S,\ i\ne l}J_{il}(K),(1-s')^2\},
 \qquad s'=\max_{i\notin S}p_i .
\]
An empty inner minimum is infinity. This sufficient criterion permits dependent control bits.

Here are the details that change when higher joins need not monotonically decrease slice sizes. The infimum of the drifts is positive by convergence. For a random iid cyclic string of m traces, every primary rotation indexes a product of the projected slices of sizes |K|π(t), with the same volume. Include all rotation joins as in the source. For each fixed j, all j-tuples of distinct rotations simultaneously have empirical tuple frequencies within o(1) of product probabilities along a sequence. Each pattern indicator depends on j letters, shares one with at most j² other shifts and hence admits a bounded coloring into independent classes. A bounded-differences bound also follows by changing one letter, which changes at most j summands. Exponential concentration beats the polynomial number of choices for every fixed finite list of j's. This gives the expected log-volume drop times m, up to o(m), for joins through a fixed large j₀. Every larger join is all-top outside the positions where some control bit is missing from a chosen j₀-fold join. This exceptional fraction is at most Σ(1−p_i)^{j₀}+o(1). The log-volume error relative to the all-top string is bounded by this fraction times m times the finite log-slice-size range. Choose j₀ large enough to keep the drop at least half the infimum. The number of these strings is at most the sum of binomial coefficients up to that fraction of m, weighted by the trace alphabet size to the number of exceptions. Its exponential rate can be made smaller than a quarter of the infimum. Smaller joins number only polynomially many.

Distinct primary overlaps are contained in their join products (join the same projected row with itself). Thus both overlaps and all extra rows have vanishing relative mass. Within-site row marginals converge to the original ones with S erased. Between different sites every pair of old coordinates becomes asymptotically independent uniformly over lags. Identical maximum types on distinct sites attain the square, and an imbalance penalty cannot reduce it. The construction is UC by slice absorption and is eligible for large m since incidences stay bounded away from one and there are exponentially many rows. Indeed if no residual slice varies then every positive slice has size one and every drift is zero. All rotation volumes then grow exponentially.

## A two-control theorem

The criterion always holds for **any two controls of marginal at most .40**, or for **two nonpositively correlated controls with marginals at most 1−1/√3**. The latter includes a pair with joint avoidance ≤1/3 when both incidences are strictly below 1−1/√3. These thresholds concern the two controls. To draw the graph conclusion below the other incidences also matter.

Write a,b,c,d for probabilities of 00,10,01,11. Put x=b+d, y=c+d, u=a+b and v=a+c. Then a≥1−x−y+d>d>0. Put F(z)=z−z^j (F(z)=z for infinity), A=F(a), U=F(u), V=F(v). Direct summation gives
\[
 D_j/A=\log(a/d)+(U/A-1)\log(b/d)+(V/A-1)\log(c/d).
\]
Zero cells contribute zero in the corresponding products. For z=u or v, the ratio F(z)/A lies between z(1−z)/(a(1−a)) and z/a by the geometric series. Also
\[
 u(1-u)+v(1-v)-a(1-a)=2bc+d(1-d)>0.
\]

* If d≤b,c≤a, the possible negative terms cost strictly less than log(a/d) by these bounds. Indeed the sum of the two positive deficits below one is <1.
* For nonpositive correlation, d≤xy, so b,c>d. If b>a then v(1−v)−a(1−a)=c(b+d−a)>0. Only the b term can hurt. Write r=1−1/√3. Then y=1−a−b>1−2r and y≤r, so U/A≥4y(1−y)>1/2. Also bd≤r(a−(1−2r))<a² since r<4(1−2r). Thus log(a/d)>log(b/d)/2, enough. The c case is symmetric.
* For positive correlation and x,y≤.40 we have b,c≤a and a≥.2+d. Suppose b<d≤c. The b cost is at most b log(d/b)/a≤d/(ae), with e Euler's number. After the c term the amount left before this cost is at least min(1,V/A) log(a/d)≥4d(1−d) log(a/d), since x≥d. This suffices because d≤.2 and a log(a/d)≥.2 (use log z≥1−1/z). Interchange b,c if needed.
* If both b,c<d, it suffices to show a log(a/d)>b log(d/b)+c log(d/c). For d≤1/3, a/d≥1.6 and 1.6 log 1.6>2/e. For 1/3≤d≤.40, each of b,c is ≤.40−d<d/e. The right side is at most 2(.40−d)log(d/(.40−d)), decreasing on this interval (derivative of half is .40/d−log(d/(.40−d))). Its maximum is (2/15)log 5. The left side is at least (.2+d)log(1+.2/d), decreasing to .6 log 1.5, which is larger. Limits handle zeros.

These cases prove the assertion. For a higher cap one must check the actual drifts. For example (.49,.09,.09,.33) gives positive D₂ and negative D₈ and D∞. This is a probability-table warning, not a claimed sub-half UC family.

## Consequence and next test

If a universal existential bound J≤1/3 holds, then in **every** alphabet with s<1−1/√3 the graph of pairs with J≤1/3 cannot be covered by two controls of the above kinds, provided there is another active bit. In particular no **edge of that graph** can cover all edges, and for s≤.40 even a nonadjacent two-vertex cover fails. This strengthens the independent-set restriction without turning the prescribed converse into an existential one. For weighted loss an edge still has q≤1/3. A sub-half alphabet cannot have only two active bits by direct enumeration. Check triple controls next by interval bounds on D₂ through D_j₀ and the explicit all-top tail. A proof that one can remove *arbitrary* covers would have much stronger consequences and is not established. See controls.py and controls.log for finite diagnostics.
