# Two cuts sharing a retained panel

Use natural logarithms, Bernoulli entropy $h$, $s=1-p$, $g=2s-1$, $B=T-1+s/(8g)$ and $L=Tg$. The weight of the low cut is $r$.

**Coupling at two cuts.** For independent priorities, parameterize the focal priority by u uniform on [0,1] so another bit has been exposed with probability u. At cut t the early predecessor set comprises already copied bits. The late predecessor set additionally contains all later-exposed sites. Conditional on u, across other sites the three membership classes are iid, with early inclusion tu and late inclusion 1−(1−t)u. The sets are nested. This gives a coupling **between** two experiments on the same panel, even if their actual random coins would have been sampled independently. Assign each other site one uniform and use these two cutoffs. Complete the conditional internal orders and masks from their correct laws. Scores use each experiment's original marginal. Information arguments use only the coupled predecessor sets.

Write Hₑ,Hₗ for native conditional entropy of the focal bit given the corresponding set, for a fixed order and mask pattern, averaged over input values. For t₁<t₂, put δ=t₂−t₁. On u≥1/(1+δ) the late set at t₁ is contained in the early one at t₂. Thus
\[
 H_{\ell,1}\ge H_{e,2}\qquad\text{on a coupled mass }\delta/(1+\delta).
\]
In particular both experiments cannot be unexposed adverse rows there, since these have Hₑ=h(m) and Hₗ=(m/q)h(q)<h(m) at the **same** focal m, q>m. This remains true with small errors whenever their entropy gaps exceed those errors. For two equally weighted cuts the missing fraction is at least δ/[2(1+δ)]. More generally for cuts uniformly spread over width w, fix a threshold between the early and late entropies that define a bad class. For fixed u and uniforms the set of cuts straddling that threshold strictly has diameter ≤(1−u)/u. Integration forces a missing fraction at least 1−log(1+w)/w. This uses no UC assumption. The script also gives a weaker bound by averaging the entropy drop, and a single-cut finite-size bound. At .541116, an early-to-late drop ≥.10 misses mass ≥.04328085/√(n−1) for n≥2. Indeed near u=1 the TV of the two Bernoulli product subset laws is at most √(n−1)(1−u)/.6 by Pinsker and binary χ², since the late parameter times its complement exceeds .18 for u≥.8. Multiply by log 2 to bound the expected nonnegative drop, apply Markov, and integrate the triangular remainder.

**Why this evades the old Jensen test.** [The single-row hybrid calculation](../hybrid_k_attack/README.md) proves concavity for the **same chosen row** across the cuts. A proof demanding positivity at each such record still loses. But actual high-gap unexposed rows cannot occupy the entire coupled population at either of two different cuts simultaneously. A second experiment can be used rarely to exploit the incompatibility. The inequalities concern a common fixed panel with independent priorities and cuts, not arbitrary adaptive orders.


### A certified positive sign at .389105 in a restricted coupled game

**Restricted table.** Restrict each arm of the two-cut population to exactly the three disclosed **score formulas** in the [scalar record calculation](../yz_squeeze_hybrid/README.md). Allow all s≤m≤q and e≥.295, including q=m. This ideal adversary assumes homogeneous, fully copied or fully unexposed reads and their stated limiting coefficients. It omits intermediate forecast refinements, other receivers, and other score vectors. It is not a lower comparison for arbitrary real records. Use the same focal m across the cuts and impose only the preceding entropy constraint on the separated fraction. Even the other records can choose the two rows independently.

Use pure j=4, p=.389105, T=4.57964, t₁=.537515 with probability r=.96129, and t₂=.603835 otherwise. Write a=1/16, v=(m/q)², z=2mq/(m+q), e=(m/q)h(q), u=vh(q²), d=h(m²)−h(m), and J(t)=h(tm+(1−t)m²)−t h(m)−(1−t)h(m²). For clarity the tested formulas are
\[
\begin{aligned}
 O&=-2e+2m(1-m)\log 2+u+v(1-q^2)h(2q/(1+q))+(1-v)h(z),\\
 F&=v h(q^2+2a q(1-q))+(1-v)h(az)-e-h(a)O/\log 2,\\
 H&=h(m^2+2am(1-m))-h(m),\\
 U(t)&=t(Bd+H)+(1-t)((B+L)(u-e)+F)+LJ(t),\\
 C(t)&=B(u-e)+F+L(1-t)m(1-q)\log(q/(1-q)).
\end{aligned}
\]
U is the unexposed formula. At q=m it is exactly the homogeneous formula. C is the copied one. [cuts.py](cuts.py) found the tuple numerically and [certify_cuts.py](certify_cuts.py) independently enclosed it by outward intervals with automatic first derivatives and the mean-value theorem. Since e≤h(q), q<.92. Bisection discards infeasible boxes using q≥m and the decreasing h(q)/q, or checks all four lower bounds together. Decimal precision is 40 digits, elementary results are below 10¹⁰ in magnitude, and outward padding 10⁻²² dominates rounding. There were 9,861 derivative boxes, 21 direct and 37 domain exclusions. [Directed log](certify_cuts.log) · [Optimization log](cuts.log)

| Component | Strict lower bound |
|---|---:|
| U(t₁) | −.00002298 |
| U(t₂) | −.00047875 |
| C(t₂), hence also C(t₁) | +.01868 |
| Homogeneous at t₁ | +.0007496 |

On the unrestricted fraction the weighted floor is −.0000406228567. On the separated fraction either the low-cut row is homogeneous, the high-cut row is copied, or the low-cut row is itself copied. This last case costs even more on the low cut. Indeed a strictly informative low-cut late history cannot precede a high-cut history of full entropy h(m). Thus the separated floor is the lesser of r(.0007496)−(1−r).00047875 and −r(.00002298)+(1−r).01868, namely +.0007010123558. Weighting by 1/(1+δ) and δ/(1+δ) gives **>+.00000550330**. At the old single density the numerical sign near the fitted prices is −.00002155. The coupled test breaks the old dual placement in this particular model, even allowing all the indicated m,q. It does not contradict the old fixed-row Jensen calculation. No estimate here bounds the weight or possible loss of rows outside the three formulas.

**Failure of immediate promotion.** B≈3.923938 exceeds the bare pure-four receipt 3.375. But on the unconditional B.2 middle law m=s, q=.856, e=.29414218, no three-return stock, apply the deleted-row price test in [the interval certificate](certify_cuts.py). Only the live-live cell contributes, its independent gate P=h(q²) is optimal in that scalar comparison, D=2qh(q)−P, J=2(1−q)h(q). The necessary T is
\[
 a[(1-\gamma)D/\gamma-J]/(\gamma P-D)>5.47449.
\]
The site value at the chosen T is below −.00166. Thus the exact same prices fail the inherited scalar exterior. This is a deliberately narrow positive result worth following because it supplies a verifiable new population constraint and a specific obstacle, not because it certifies .389105 for uniform families.
