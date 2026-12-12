# The remaining exterior tilt

## A sign check and an absolute test

Use 12b §3, equation (5), with full baseline U uniform, P proportional to U exp(F), visible V, exterior E and full output law Q for one arm. Let Δ denote output expectation less tilted native expectation, and write b for the nonnegative arm weights. The held correction K is the weighted sum of A_j times twice the native visible total correlation less A_j times the count total correlation, minus the conditional total correlation of each pooled high word given the visible counts. Use the actual receipt, including the exterior OR. Put g(v)=log E_U[exp(F)|v]. Then

\[
 S+\mathcal D=\sum b\Delta(-\log U_V)-K+R
 =\sum b[H_P(E|V)-\operatorname{CE}_{Q}(P_{E|V})]-K,
 \qquad R=\sum b\Delta(F-g).
\]

This follows by subtracting the visible log density from the full log density. For each arm the contribution to R before weighting is exactly

\[
 E_{Q_V}\{D(Q_{E|V}\Vert U_{E|V})-D(Q_{E|V}\Vert P_{E|V})\}
 -E_{P_V}D(P_{E|V}\Vert U_{E|V}).
\]

It has no universal zero sign. For visible-only tilts it vanishes. For a uniform fibre the baseline log surprise is log fibre size. The most one could save at fixed output is its excess over conditional entropy, with the last two KL penalties still to pay. In particular the base arm alone has CE at least H(Z_E|Z_V) ≥ Σ u_i by conditioning also on both native histories in the chain. Whenever every deleted site satisfies the strict product-entropy comparison (allow zero-entropy ties), this arm cannot give a net positive absolute contribution. The common and return arms and K still have to be analyzed together. Adding the **exact** opposing exterior to the local score always gives zero. This last identity also holds for a successful contradiction argument under its assumed counterexample. The proof objective is to bound both sides below under incompatible hypotheses.

### A stronger floor for monotone laws

For each v let H↑(Q|v) be the maximum entropy over laws on the same exterior fibre that can be coupled above Q(E|v) pointwise by inclusion. The conditional surprise of any positive monotone native law is decreasing along this order. Replacing the output by a coupled larger one can only lower that expectation, which in turn is at least the new entropy by Gibbs' inequality. Consequently
\[
 S+\mathcal D\le\sum b[H_P(E|V)-E_{Q_V}H^\uparrow(Q|V)]-K.
\]
For a one-bit two-row fibre with output presence y the floor is h(max(y,1/2)). For a singleton it is zero. This is sharp if one can freely choose that fibre's monotone reference in isolation. The upper bound allows different choices for every channel. A common physical tilt can only face more constraints. For powers with product outputs the lower-bound couplings tensor. If the actual joint output on n copies is o(1) in TV from the product, condition on the actual high word and apply the same upward transition kernels. At null input states use the identity. The new joint law is o(1) from the coupled product and its conditional entropy differs by o(n) by finite-alphabet continuity. No continuity assumption on log loss is needed for this upper bound.

## A computable repeated-family tilt

Here is a way to test joint tilts beyond P11's visible hinge. Fix a **finite** UC family U and fixed panel. Fix prices, cut and finite menu. Suppose all one-copy full outputs Q tensor at baseline, and under TV-small changes to the input the full output laws remain o(1) in TV from these powers. This holds for independent OR, fixed-count returns with the literal disintegrated receipt, and iid mask resampling with independent native completions by the conditional-TV bound in TRANSFER §3. For the one-bit exterior used below it also holds for the shared-sign continuation at threshold 1/2. Couple high draws first, then use common signs and private uniforms at each step. The expected sum of the absolute errors in one-arm conditional probabilities is O(n TV) by the mean conditional bound at every prefix. The map x to x ± min(x,1−x) is 2-Lipschitz. This gives o(1) for the exponentially small perturbations below. It makes no assertion for a discontinuous optimizer switching between different continuations.

Choose a bounded increasing one-copy f and b₀>log E_U exp(f). On n copies tilt by exp of
\[
 F_n=(\sum_{i=1}^n f(X_i)-nb_0)_+ .
\]
The excess mass is at most exp(−n[b₀−log E exp f]). With strict initial cap slack it stays capped. Strict legal panel tests survive on repeated blocks by binary conditional continuity as in TRANSFER §4. The native tilt is monotone. Let g(v)=log E_U[exp f|v]. For each v-string the conditional exponential moment of F_n lies between max(1,exp(Σg−nb₀)) and 1+exp(Σg−nb₀). Thus its log differs from (Σg−nb₀)₊ by at most log 2 **even at atypical prefixes**. The law of large numbers and boundedness per copy give
\[
 \lim R_n/n=\sum_Y b_Y\big[(E_{Q_Y} f-b_0)_+-(E_{Q_Y} g-b_0)_+\big].
\]
Both native positive parts vanish by Jensen. The same limit holds for the change per copy of the allocated score. The baseline visible surprise is O(n), and K varies by o(n) by entropy continuity and exponential smallness. This evaluates the gain using only the original finite outputs, without constructing powers or assuming a tag-free Bernoulli product baseline. It tests **fixed panels**. It suffices to check threshold breakpoints and the limiting lower endpoint for a fixed f.

## Independent results

[tilt.py](tilt.py) enumerates all 49² ordered pairs, 64 common masks, literal return posteriors, held terms, entropy tests and conditional surprises. It checks the two identities to 10⁻¹¹. At comparison .390, T=9.55, weights .03/.97, θ=(.5−s²)/(sp)−.014, k=11 and F=.0005 J(1+.5 X₀), bit J was actually deleted. Its omission, e and feature are .61208870, .31123208, .16324452. The six survivors have conditional entropy at least .36462043. The physical maximum **.77549604** is far above .390. [Log](tilt.log)

| S | stock | R | S + stock | baseline | change |
|---:|---:|---:|---:|---:|---:|
| −3.49904755 | .00210092 | .00129409 | −3.49694663 | −3.49813642 | +.00118979 |

At .005 the change is +.01194367. [repeated.py](repeated.py) tests the hinge above on the same unperturbed channels. For each allowed bit i search f=J(a+cX_i), a,c in {0,1/8,…,3}, with thresholds at least .0001 above the log moment. Floating results per copy follow. The upper bounds are from the analytical relaxation, evaluated numerically, independent of the hinge grid. They cover any monotone perturbations whose native and output laws have the stated TV convergence on this fixed panel.

| k | baseline | best hinge gain found | resulting absolute score | upper allowing arbitrary conditional references | monotone upper |
|---:|---:|---:|---:|---:|---:|
|4|−3.20654|1.06384|−2.14270|−1.66194|−1.89092|
|10|−3.63667|1.02596|−2.61070|−2.27932|−2.47069|
|11|−3.49814|.95662|−2.54152|−2.25205|−2.43585|

At k=11 the choice is f=J X₅, b₀=.4894193547144. The exact first-moment threshold is log E exp(f), below this choice. The base conditional entropy .4994324 and its monotone floor .5176709 already exceed native .3112089. [Full channel table](repeated.log). These are real uniform baselines and monotone changes. **None is a capped control.** The catalogues in 12b L198–204 cannot supply one. The formal .02 to .04 companion there gives +.33246539 as a tilt difference and −1.48030615 as literal biased full credit. Uniformity of the starting law matters.

In contrast, 12b L210–233 gives a conditional capped theorem. Add an enabled d-cube above the top of a large power of a strict seed with appended fraction ε small but bounded below, and use F=.2(k−.625d)₊. Every new bit has entropy below .09. Their disappearance holds under maximal-first deletion. The exponential-moment gap is .02000831. Two added donors join at typical weight .75d. The resulting lower bound on both R/d and the change per d is B·.2·ε²·.125 in the limit. This construction genuinely rules out a universal cancellation conditional on strict slack. Its guarantee depends on the seed. For an illustrative fair old cube with d+7 bits, ε=1/129 and d=512, my residual lower estimate is +.00712566 while the baseline **base arm alone** loses 25.28852 in high surprise. The fair control's maximum is .503876. Its numbers cannot be used for a strict seed.

**Decision.** Keep the deleted tilt as a conditional tool. Test the monotone floor first on any proposed family of channel laws. A nonpositive upper kills positivity for that fixed limiting experiment. A positive upper still needs a single increasing full tilt, actual cap slack, legal selection and a simultaneous exterior proof at the new prices. There is no demonstrated path to a numerical improvement from the small positive increment alone.
