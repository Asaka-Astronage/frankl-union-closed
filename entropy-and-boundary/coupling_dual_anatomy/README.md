# Union-coupling duals and exact finite certificates

The accompanying scope review covers the interpretation of these results. It does not constitute a second proof of every calculation. No A/B/C grade or separate ChatGPT referee report is recorded for this release. No Lean formalization is claimed for these additions. [Scope and corrections](../README.md)

**A single comparable pair decides whether a gain exists.** On a finite union-closed positive support, the diagonal is optimal exactly when the atom probabilities are nondecreasing under inclusion. In that case it is the unique optimizing coupling. On a nonmonotone law a reversible exchange on two atoms gives a strict, computable surplus. The frequency threshold has disappeared from the coupling construction. It survives entirely in the combinatorial question of which monotone laws can have small marginals.

**No new universal frequency bound above \(0.389105\) follows.** There are explicit gains through maximum marginal \(0.49\) on the nonstationary test laws. The uniform 100-member lift has exactly zero unrestricted surplus, while forbidding its diagonal costs exactly \(\log 25\). The billion-bit scalar-clock adversaries admit a blockwise coupling with an absolute analytical optimality gap below \(10^{-370}\) on every tested size, including the separate 30,000-bit example. All gains here are **nats per complete word**. The number \(0.389105\) is a marginal frequency and an archived local-method exclusion.

The qualitative equivalence and the two-cell exchange have direct prior art. Theorem 9.1 and its proof in *Frequent elements in union-closed families via random prefixes and coupled unions* give the all-threshold equivalence and the monotonicity characterization, including nonclosed supports. The local project also has a formalization of the monotone-to-uniform frequency reduction. The contributions of this investigation are the quantitative certificates, optimal-face measurements, and comparisons on the specified inputs. [Theorem 9.1, p. 14](https://hexagonmath.org/pdf/2612.00255v1#page=14) · Local formalization

## 1. The exact test at the diagonal

Write \(J(A,B)=A\cup B\), \(q=J_\#P\), \(I=\operatorname{diag}(p)\), and \(p_i=\Pr(i\in X)\). Assume a nonempty finite support \(\mathcal F\) closed under union, with \(p_A>0\) at each member. For the frequency conjecture require a nonempty ground-set member, or equivalently in the strict sub-half question exclude the point mass at the empty set. That point mass alone falsifies the literal unqualified strict-gain statement.

For any \(P\in\Pi(p,p)\) and \(0\le t\le1\), the output of \((1-t)I+tP\) is \(q_t=p+t(q-p)\). Differentiation gives
\[
 L(P)=\left.\frac{dH(q_t)}{dt}\right|_{0+}
 =-\sum_C(q_C-p_C)\log p_C
 =\sum_{A,B}P_{AB}\log\frac{p_A}{p_{A\cup B}}.
\]
The terms from differentiating the linear part sum to zero. More precisely,
\[
 H(q_t)-H(p)=t L(P)-D_{\rm KL}(q_t\|p).
\]
The divergence is \(O(t^2)\) as \(t\downarrow0\). A positive slope therefore suffices, and any strictly positive endpoint gain forces a strictly positive slope. No interiority of \(I\) in the transport polytope is needed. Positivity of its **output** supplies differentiability. If the positive support misses a join, an exchange creating that atom has a positive \(t\log(1/t)\) term instead.

The requested LP is
\[
 D_+(p)=\sum_A p_A\log p_A-\min_{P\ge0}
 \left\{\sum_{A,B}P_{AB}\log p_{A\cup B}:
       \ \sum_B P_{AB}=p_A,\quad\sum_A P_{AB}=p_B\right\}.
\]
Thus \(0\le\Delta H^*\le D_+\), with identical strict-positivity sets. The LP value generally differs from the optimal entropy gain. The normalization here matters. The unrestricted tangent cone consists of balanced directions with nonnegative off-diagonal entries, allowing arbitrary positive rescaling. Its supremum is infinity whenever there is an improving direction. The displayed finite LP uses directions \(P-I\) whose unit step is feasible.

The transport minimum has dual \(\max E_p[u+v]\) with \(u_A+v_B\le\log p_{A\cup B}\). At stationarity the diagonal is optimal, so \(u_A+v_A=\log p_A\) at every atom by complementary slackness. Substitution gives precisely
\[
 u_A-u_B\le \log p_{A\cup B}-\log p_B .
\]
Adding the reversed inequality yields \(p_{A\cup B}^2\ge p_Ap_B\). For \(A\subset B\) this forces \(p_A\le p_B\). Conversely inclusion monotonicity gives the feasible symmetric choice \(u=v=\tfrac12\log p\), with equality on the diagonal. The asymmetric choice \(u=\log p,v=0\) works as well.

For a decreasing comparable pair \(A\subsetneq B\), let \(a=p_A>b=p_B\). Subtract \(t\) from each of \(P_{AA},P_{BB}\) and add \(t\) to each of \(P_{AB},P_{BA}\), starting from \(I\). The new union masses are \(a-t,b+t\). Writing \(\eta(x)=-x\log x\), the best step on this segment and its exact gain are
\[
 t_*=\min\{b,(a-b)/2\},\qquad
 G(a,b)=\eta(a-t_*)+\eta(b+t_*)-\eta(a)-\eta(b)>0 .
\]
The transition probabilities are \(K_{AB}=t_*/a,\ K_{BA}=t_*/b\), with the remaining mass on the diagonal. Following a saturated inclusion chain finds a decreasing cover whenever there is any inversion. A cover in this poset can add several physical bits. Taking the best comparable pair proves the quantitative bound \(\Delta H^*\ge\max G(a,b)\).

For monotone \(p\), \(L(P)\le0\). Equality of entropies forces \(q=p\) by the KL identity. Since the union contains both arms and has the same expected cardinality as each, it equals both arms almost surely. This proves uniqueness of \(I\), including for uniform \(p\).

### Where Frankl enters

Fix a proposed threshold \(c\le1/2\). A uniform counterexample to the frequency statement contradicts the strict-gain statement. Conversely it is enough to rule out monotone laws with every marginal below \(c\). Here is a direct product proof of the reduction. Express the product law \(p^{\otimes k}\) as a mixture of uniform laws on its nonempty probability superlevel sets by integrating indicators of the layers. Each layer is an upper set in \(\mathcal F^k\), hence union-closed, and invariant under permutation of the \(k\) blocks. For each coordinate \(i\), the conditional mean of its empirical frequency given the layer is exactly its single-block frequency on that layer. The variance of this conditional mean is at most \(p_i(1-p_i)/k\). Summing over the finitely many coordinates shows that some layer has all its frequencies within \(O(k^{-1/2})\) of the original marginals. Every nonempty layer contains the nonempty top word in each block. A strict gap below \(c\) survives for large \(k\). This proves the threshold equivalence without assuming an infimum is attained. A statement about a single given \(p\) becomes a Frankl statement only **after** universal quantification.

## 2. Global KKT system and numerical certificates

The feasible output laws form a compact convex polytope. Strict concavity makes the optimal output \(q^*\) unique. It is positive on every reachable output, since mixing with a feasible plan positive on that output would give infinite right derivative at a missing atom. In the unrestricted problem \(I\) already covers the entire support. For a forbidden diagonal use the reachable output alphabet of that face.

Put \(\psi_C^*=-\log q_C^*\). The exact KKT conditions, in a gauge absorbing the entropy derivative's constant, are
\[
 \alpha_A+\beta_B\ \ge\ \psi_{A\cup B}^*,\qquad
 P^*_{AB}>0\ \Longrightarrow\ \alpha_A+\beta_B=\psi_{A\cup B}^* .
\]
Include both marginal constraints, \(P^*\ge0\), and \(q^*=J_\#P^*\). Necessity follows by maximizing the supporting linear functional over the transport polytope and applying LP duality. Sufficiency follows from the entropy tangent. Symmetry allows \(P=P^\top\), \(\alpha=\beta\) by averaging with the transpose. Equality of the potentials on a cell permits mass there and does not force positive mass.

For a positive reference law \(r\), define \(\psi_r=-\log r\). Every \(\alpha_A+\beta_B\ge\psi_r(A\cup B)\) provides the bound \(H^*\le E_p[\alpha+\beta]\). In particular
\[
 E_p[\alpha+\beta]-H(q)
 =D_{\rm KL}(q\|r)+\sum P_{AB}\big[\alpha_A+\beta_B-\psi_r(A\cup B)\big].
\]
Its infimum over \(r,\alpha,\beta\) is attained at KKT. This gives both a variational certificate and an explicit gap for a feasible candidate. It bounds \(D_{\rm KL}(q\|q^*)\) as well, since the entropy tangent at \(q^*\) is nonpositive in the direction \(q-q^*\). A certified objective gap does not establish that every small entry of a computed plan is present in an exact optimizer.

The solver first tests an attainable uniform output, stationarity and an isotonic relaxation. Its general path solves successive sparse transport LPs with supporting lines to \(-z\log z\), polishes the output on a proposed affine face by Newton steps, and calls separate feasibility and pricing LPs. The optimizer proposes numbers. The certificate uses an exactly repaired rational symmetric plan, rational marginals and normalized reference law, and explicit feasible real potentials. Seventy-digit decimal evaluations include absolute guards. A separate 95-digit implementation checks every allowed dual inequality and recomputes both gaps from the serialized witnesses. No termination flag or change of objective is used as a substitute for a gap.

There are **140 finite entropy certificates**. The largest certified absolute upper gap is \(6.728769\,10^{-11}\) nats. The largest upper gap on their unrestricted diagonal-derivative LPs is \(2.808459\,10^{-12}\). Each JSON gives \(P,p,q,\psi\), the reference law, upper potentials, primal and dual objectives, and the individual gap. For the slope LP it also gives the separate plan and lower potentials. The exact gap expression is the display above with the stored data. Decimal upper endpoints, including the rounding allowance, appear in the appendix. Potentials on generic numerical rows are approximate KKT solutions with certified objective error. Exact symbolic examples are given below. [Solver](solve_coupling.py) · [Per-law certificates](certificates) · [Independent replay](verify.py) · Verification log

## 3. How close to stationarity, and how much can the arms move?

Every strictly positive monotone reference law \(r\) satisfies
\[
 H(q)-H(p)\le D_{\rm KL}(p\|r)-D_{\rm KL}(q\|r).
\]
Indeed \(E_q[-\log r]\le E_p[-\log r]\). This bounds the surplus by the KL distance to the class of monotone laws. Equality with \(D(p\|r)\) holds if \(r\) is attainable and the upward transfers used have zero change in \(\log r\). For a full-support monotone limit \(r\) and \(p=r+\epsilon s+O(\epsilon^2)\), the upper bound is \(O(\epsilon^2)\). A first-order inversion inside a tied comparable pair gives a matching \(\Omega(\epsilon^2)\) by the exchange formula, with pair contribution \((p_A-p_B)^2/(4r_A)+O(\epsilon^3)\). A strictly isotone law has a neighborhood of zero gain.

One can relax the output polytope by allowing arbitrary upward transfers \(e_B-e_A,\ A\subset B\). Every coupled union satisfies this relaxation. Projecting the origin onto \(p+\operatorname{cone}\{e_B-e_A\}\) in Euclidean norm gives a monotone vector by first-order optimality. A positive flow in the projection joins equal levels, so it preserves expected log fitted mass. The fit averages \(p\) within connected components of those equal-level flows, hence is positive. The previous bound makes the fit the entropy maximizer on the relaxed probability polytope. A transport feasibility check is still essential. In the .85 zero/live row the fit is uniform and a rare atom cannot supply enough arm mass to realize it.

For the \(C_5\) size tilt \(p_\epsilon\propto e^{-\epsilon |A|}\), the optimal output is uniform for all sufficiently small \(\epsilon>0\). The levels \(0,2,3,4,5\) are each single rotation orbits. A comparable pair exists between every two consecutive levels. Its rotation average transports uniform probabilities on those levels. The tilted rank is stochastically smaller than uniform rank by the decreasing likelihood ratio. Route the rank deficits upward on consecutive levels, whose required masses are \(O(\epsilon)\). Symmetric exchanges realize these transfers, since the incident transfer at every atom is \(O(\epsilon)\) and every diagonal capacity tends to \(1/17\). Thus
\[
 \Delta H^*=\log17-H(p_\epsilon)
 =\tfrac12\operatorname{Var}_{\rm unif}(|A|)\epsilon^2+O(\epsilon^3)
 =\tfrac{195}{289}\epsilon^2+O(\epsilon^3).
\]
At \(\epsilon=.01,.001,.0001\), the gains divided by \(\epsilon^2\) are .677679, .675034, .674770. The corresponding \(D_+\) values are .02066454, .00205958, .00020589. The optimal surplus is quadratic here while the best normalized slope is linear.

Define the expected upward progress \(g=E(|X\cup Y|-|X|)=E|X\triangle Y|/2\). It is positive for every nondiagonal plan. On uniform input the entropy drop is exactly \(D(q\|p)\). If the only constraint is \(P\ne I\), the infimum drop is zero and no nondiagonal plan attains it for a monotone input with at least two members. A zero-diagonal plan exists iff \(\max_A p_A\le1/2\), an **atom** constraint. Necessity follows from the available mass outside an atom. For sufficiency place the atoms as intervals on a unit circle and pair a uniform point with its half-turn. Forcing strict expansion of the first arm almost surely is impossible on a finite positive UC support, since the top has positive mass.

There is a sharp price of progress even on a nonuniform monotone input. Define
\[
 \lambda_c=\min_{A\subsetneq B}
 \frac{\log p_B-\log p_A}{|B|-|A|}.
\]
It suffices to minimize over poset covers by telescoping. For \(\lambda\le\lambda_c\), the entropy identity bounds \(H(q)-H(p)+\lambda g\le-D(q\|p)\). For \(\lambda>\lambda_c\), a sufficiently small exchange along a minimizing pair gives a positive value. Its linear term is \(t(\lambda-\lambda_c)(|B|-|A|)\) and its divergence is quadratic. Thus every positive price works for uniform laws, and the exact threshold for \(p\propto e^{\theta |A|}\), \(\theta\ge0\), is \(\theta\). Paying this price changes the objective; it establishes no frequency bound for the unpriced entropy problem.

## 4. The 100-member lift and its four-word projection

The source uses fibre counts \(41,21,21,17\). Each fibre contains one intact word and otherwise words each missing its own private tag. Every private tag is missing at exactly one atom. Under any weighting at most one private tag is missing on a draw, so **some tag has frequency at least \(95/96\)**. Under uniform weighting each frequency is \(99/100\). It is impossible to tilt this full support to a global maximum of .40, .45, or .48. The following tilts match the two retained marginals. [Original construction](../hybrid_k_attack/witnesses.py)

| Retained marginal | Full max, retained-field tilt | Full surplus | Projection surplus | Full surplus, doubled hole weights |
|---:|---:|---:|---:|---:|
| .38 | .990000 | 0 | .064034415 | — |
| .40 | .990574 | 0 | .046331385 | .006155411 |
| .45 | .991940 | 0 | .016409571 | .006423087 |
| .48 | .992712 | 0 | .007882445 | .006580197 |

The retained-field tilt is proportional to \(\exp(h|A_{\rm ret}|)\), uniform within fibres. The fitted \(h\) is positive above .38. This is monotone on the full support. A full-cardinality tilt \(\exp(h|A|)\) fitted to those same retained frequencies also gave zero throughout. As a specified nonmonotone control, multiply the retained-field weights of all words missing a tag by two and refit \(h\). A transport inside each fibre can equalize all its atom masses by exchanging holes with its intact word. If each hole has mass \(2v\) and the intact word has mass \(v\) in a fibre of size \(s\), each exchange has size \(v/s\), totaling \((s-1)v/s<v\). The pooled per-atom masses are monotone across fibres at all three reported tilts. Their logs are constant within fibres, so the KL bound above is attained.

On the uniform lift, distinct words always restore all private tags. Under zero diagonal the union has only four possible values. The following retained-pair matrix in units of \(1/100\) has the right marginals and a uniform union:
\[
 \begin{pmatrix}25&8&8&0\\8&9&4&0\\8&4&9&0\\0&0&0&17\end{pmatrix}.
\]
For different retained words, sample each physical word uniformly in its fibre. Within the same fibre pair by a cyclic shift by one, optionally averaging with its reverse. This has zero physical diagonal. It attains \(\log 4\), proving the minimum drop \(\log(100/4)=3.218875824868\ldots\), with physical progress \(1.20\). Independent union loses \(3.1932680174\) with progress \(1.4216\), and uses the diagonal with probability .01. Requiring a derangement can increase the loss even when its cardinality progress is smaller.

On the four-word projection at .38 the unrestricted optimum has uniform output. The exact diagonal range among its optimal plans is \([13/25,17/25]\). On the full lift unrestricted optimality forces diagonal mass one. Projection has changed the feasible entropy question.

## 5. Zero/live rows, twins and the three-word chain

The archive specifies a one-site conditional **omission** rate \(s\) with probability \(b=m/s\), and zero otherwise. There is no unique full law associated with a scalar record. The finite UC realization used in the scalar-clock track is the chain \(0,1,3\) with masses \((m,b-m,1-b)\). We used the original decimal inputs as rationals, and also took the product of the two independently realized rows. Long parity blocks, limiting receipts and arbitrary exterior lifts are different completions. A single global \(P^*\) for all completions of a record is undefined. The full uniform tagged lift above illustrates how strongly a completion can change the answer. [Zero/live parameters](../yz_squeeze_hybrid/witnesses.py) · [Finite realization and parity limits](../frankl_statmech_sl/README.md) · [Directed-certificate rates](../yz_squeeze_hybrid/certify_records.py)

| Input \(m=.61089196495\) | \(D_+\) | Optimal gain | Gain fixing live status | Optimal output on \(0,1,3\) |
|---|---:|---:|---:|---|
| \(s=.68446366804\) | .404840572 | .166936877 | .062197553 | .392511894, .392511894, .214976211 |
| \(s=.85\) | .405144639 | .167012545 | .135226481 | .392195536, .215608929, .392195536 |
| Independent product of the rows | .809985211 | .333949422 | .197424033 | Product of the displayed outputs |

Each row has maximum occurrence \(1-m=.38910803505\). At the exact boundary \(m=.610895\), the gains with the same rates are .166938159 and .167015026. The decimal rates .6845 and .8499 used in the directed-certificate rate list give .166949561 and .167035069 at that boundary. At maximum occurrence .40, .45 and .49 the original two-rate products give .319169044, .230157307 and .179559485. The sum identity is exact for independent blocks. Under any coupling the entropy of the whole union is bounded by the sum of the block optima by subadditivity, and the product of block-optimal plans attains the sum.

**Exact support and dual on the two source rows.** Write \(a,b_1,c\) for the three atom masses. On the first row the top output has mass at most \(2c\) since one input must be the top. Entropy under this constraint alone is maximized at \((d,d,2c)\) with \(d=(1-2c)/2\). It is attained by the symmetric plan with \(P_{00}=d,\ P_{01}=d/2,\ P_{02}=a-3d/2,\ P_{12}=b_1-d/2\), all other upper-triangular entries zero. On the second row the middle atom is scarce, so \(q_1\le2b_1\). The maximizing triple is \((d,2b_1,d)\) with \(d=(1-2b_1)/2\), attained by \(P_{00}=d,\ P_{01}=b_1,\ P_{02}=a-d-b_1,\ P_{22}=c-P_{02}\). Direct substitution gives nonnegative entries in both cases. A symmetric exact potential in either case is \(-\tfrac12\log d\) on ordinary atoms and \(-\log q_{\rm scarce}+\tfrac12\log d\) on the scarce atom. The scarce union requires a scarce arm. This verifies all inequalities and equality on every displayed positive cell. The same second formula gives exact \(q^*=(.41,.18,.41)\) for the archive chain \((.64,.09,.27)\).

Holding the marker fixed and coupling two live targets optimally gives \(b[h(\min(1/2,2(1-s)))-h(1-s)]\). This is a legal positive gain without any sampled orientation. The actual optima above do more. In both rows, the top output has strictly more mass than the input top. Consequently *every* optimal plan changes marker status between arms with positive probability. On a different three-word construction with an already majority-one live target, fixing the marker fails outright.

**Twins and union-preserving encodings.** If \(E\) is injective and \(E(a\cup b)=E(a)\cup E(b)\), pushing a plan forward and pulling it back is a bijection that preserves both entropies. Repetition therefore changes physical Hamming distances and preserves the optimization exactly. In particular, twins agree within every arm and change as one logical bit across arms. A coupling does not have to copy this logical bit across arms. For a Bernoulli bit of rate \(z\), choose disagreement mass per orientation \(t=\min\{z,1-z,(1/2-z)_+\}\). The table \(P_{00}=1-z-t,\ P_{01}=P_{10}=t,\ P_{11}=z-t\) realizes \(z+t\), the entropy-maximizing union rate on \([z,\min(1,2z)]\). Taking products solves any independent heterogeneous bit law exactly. For the duplicated-bit plus singleton example at .40, both logical bits can reach .50. The eight copies move together and the one singleton moves independently in this explicit optimizer. Its diagonal mass is \(.8^2=.64\); another optimal plan in the certificate has diagonal .69.

| Global maximum | One logical twin block | Eight twins plus one independent bit | Repeated live-marker chain | Small \(3\times2\) tag encoding |
|---:|---:|---:|---:|---:|
| .385 | .026688280 | .053376560 | .166586169 | .105107485 |
| .40 | .020135514 | .040271027 | .156974443 | .085179416 |
| .45 | .005008367 | .010016734 | .129163277 | .038997241 |
| .49 | .000200013 | .000400027 | .111609850 | .024030208 |

The chain masses are \((1-z,z/4,3z/4)\) on \(0,255,511\). Removing marker duplicates gives exactly the same optimum on \(0,1,3\). In this sweep \(q^*=((1-z/2)/2,z/2,(1-z/2)/2)\) by the scarce-middle certificate. The original late-chain instance at \(z=.30\) is also in the appendix. The small tag encoding uses three product bulk bits, two independent markers of rate .002 and all six OR probes. Bulk rates were set to \((z-.002)/.998\), giving **physical** maximum \(z\). The archived calibration \(b=.395\) is included at physical maximum .39621. The next section treats the hard rare **upper layer** that is absent from this small product calibration. [Finite parameter and tag checks](../frankl_statmech_sl/witnesses.py) · [Finite fixtures](../statmech_vector_adaptive/probe.py)

## 6. The large rare-marker adversary, without a support cutoff

The raw word has law \(p_X=(1-e)\mathrm{Ber}(b)^{\otimes n}+e\,\mathrm{Unif}(T)\), \(T=\{x:|x|\ge k\}\). All tested bulk rates have \(1/4<b<1/2\). Use one shared mixture label for the pair. On the product component use the preceding one-bit coupling independently, with \(t=1/2-b\). On the upper-layer component copy the word. This gives the exact output
\[
 q_X=(1-e)\mathrm{Unif}(\{0,1\}^n)+e\,\mathrm{Unif}(T).
\]
As a Markov kernel given \(X\), draw the label from its posterior under \(p_X\) and apply the conditional branch. The markers are independent of this experiment. On each marker use the Bernoulli table with \(t=\tau\), which yields the maximum feasible union rate \(2\tau<1/2\). Reconstruct all \(x_i\lor z_j\) probes from the two logical arms. A split marker's ability to reveal an unordered pair in the **old receipt** places no restriction on this self-coupling.

Here is an explicit dual. Put \(u=|T|/2^n,\ v_b=\Pr_{\mathrm{Ber}(b)^n}(T)\). The bulk surprise \(\psi=-\log q_X\) takes values \(\psi_L>\psi_T\) outside and inside \(T\). Since \(T\) is upward closed, the symmetric potentials \(\alpha_X=\beta_X=\psi/2\) dominate \(\psi(x\cup y)\). The exact gap for this primal–dual pair is
\[
 G_{\rm bulk}=(1-e)(u-v_b)\log\!\left(1+\frac{e}{(1-e)u}\right).
\]
It is nonnegative since \(b<1/2\). A marker's exact optimal input potential is
\(\alpha_Z(z)=\psi_0/2+(\psi_1-\psi_0)z\), where \(\psi_j=-\log\Pr(Z\cup Z'=j)\). Indeed \(\psi_1>\psi_0\), and the construction never pairs two ones. Add the potentials across all logical components and pull back under the encoding. This is a whole-word certificate. In particular
\[
 G_{\rm total}=G_{\rm bulk}\le
 [n\log 2-\log(1-e)]\exp[-2n(k/n-1/2)^2].
\]
The bound is absolute, independent of marker count. It does not rely on resolving a tiny tail by subtracting two floating-point entropies.

| Source cap | Bulk bits \(n\) | Markers \(M\) | Actual source max | Source gain (nats) | Gain at exactly matched max | Upper bound on \(\log_{10}G\) |
|---:|---:|---:|---:|---:|---:|---:|
| .385 | 5,364,476,782 | 27,754 | .383635640 | 146,984,015.934078 | 146,984,349.056740 | −65,112,440 |
| .40 | 103,512,990 | 3,888 | .391867843 | 2,478,185.572084 | 2,478,373.011027 | −1,274,445 |
| .45 | 5,649,746 | 884 | .419054830 | 79,929.680539 | 80,031.336400 | −72,401 |
| .49 | 2,161,214 | 528 | .440548026 | 17,706.811671 | 17,781.209444 | −28,371 |
| 30,000-bit bulk fixture | 30,000 | 0 | .395225053 | 665.783425 | — | −370 |

For the first four rows we independently evaluate the parameter choices in the scalar-clock proof, including its integer ceilings. They produce strict caps. The matched variant changes only the marker rate to \((c-p_x)/(1-p_x)\), with \(p_x=E|X|/n\). The displayed optima are given to the shown precision by our feasible gains. No exact equality between the two-level bulk output and the true optimum is needed or asserted. Component repetitions preserve the value; for an assembly with \(N\) independent copies its exact optimum is \(N\) times the single-block optimum plus the chain optima, and the exhibited gap scales by \(N\). The source leaves the number of copies and their speeds as proof choices, so it does not specify a single additional numerical whole-assembly optimum.

For numerical evaluation, both input and output mixture entropies equal label entropy plus average component entropy minus conditional label entropy. Classifying by membership in \(T\) misclassifies only the lower component. Its error is at most \(e^{-s}\), \(s=2n(k/n-1/2)^2>800\). Conditional label entropy is at most \((1+s)e^{-s}\). In particular the bulk surplus equals \((1-e)n[\log2-h(b)]\) to the printed accuracy. The marker surplus is exactly \(M[h(2\tau)-h(\tau)]\). The table computes \(\log|T|\) using the first binomial coefficient and successive-ratio summation, with decreasing ratios and bounded geometric remainder. The log-factorial expansion through \(n^{-9}\) has error bounded by its first omitted term for these positive integers. The diagonal probability of the exhibited plan is \(\big(e+(1-e)(2b)^n\big)(1-2\tau)^M\). Most of the bulk product branch moves many bits. The layer branch copies the entire bulk. Full encoded progress and the exact parameters are in the CSV. [Compressed calculation](rare_blocks.py) · [Numerical rows](rare_results.csv) · [Source obstruction, §5](../frankl_statmech_sl/README.md)

## 7. Small supports, derangements and support of optimizers

The finite suite includes the original archived exterior minima (codes 13, 65, 129, 143, 36352 and 57523), the full-public minima of each of the four archived ledger columns, the six-member example 235, \(C_5,C_6\), the four-cube, and the five-element nondistributive diamond \(M_3=\{0,3,5,6,7\}\). The cycle-edge families include the empty union and have transversal numbers 3 on both cycles when hitting all nonempty members. The diamond's transversal number is 2. We use the original integer weighting \(1+((7x+3)\bmod11)\) for archived tilted rows. Extra cap-matched rows use \(e^{-\beta|A|}\). The uniform cubes and two-point examples attain marginal \(1/2\); the sweep includes .499. These are selected hard supports, not a census of every five- or six-bit family. [Exact selection from prior tables](selected_witnesses.json) · Archived exterior minima · [Family construction](experiments.py)

| Family and input | \(\Delta H^*\) | Independent gain | Diagonal of one optimal plan | From \(X\), one bit | From \(X\), two or more bits | From \(X\), strict poset cover |
|---|---:|---:|---:|---:|---:|---:|
| \(C_5\), max .40 | .289076287 | .2154976 | .286403 | .118537 | .297930 | .168200 |
| \(C_5\), max .45 | .160428565 | −.0084934 | .393487 | .198421 | .183955 | .247987 |
| Four-cube, iid .40 | .080542054 | −.0783739 | .566992 | .216585 | .087750 | .216585 |
| Four-cube, iid .45 | .020033467 | −.3006845 | .771628 | .122737 | .038631 | .122737 |
| \(M_3\), max .40 | .165493185 | .1246276 | .490990 | .018020 | .245495 | .172525 |

These are unconditional masses for one representative plan. The remainder in the two Hamming columns is zero change from the first arm, including off-diagonal pairs whose first arm contains the second. For the \(C_5\) .40 solution, unconditional off-diagonal mass one bit above **either** arm is .214239, and mass more than one bit above **both** arms is .041646. These events do not exhaust the off-diagonal pairs. All metrics and counts of entries above \(10^{-12}\) are in the data. Tiny entries introduced by exact marginal repair have no asserted combinatorial significance.

A single heatmap can give a misleading impression of rigidity. The following ranges optimize diagonal mass over the **entire** optimal face. Uniform output is attainable in each case. The endpoint plans and LP duals were recovered and checked over the rationals, yielding exact zero gaps for the archived input weights.

| Input | Least diagonal | Greatest diagonal |
|---|---:|---:|
| Projection, .38 | .52 | .68 |
| \(C_5\), .40 | \(1/17\) | .498731840 |
| \(C_5\), .45 | .095007447 | .641213946 |
| Four-cube, .40 | .227900 | .734275 |
| Four-cube, .45 | .600000 | .87150625 |

For these uniform-output rows, \(\alpha=\beta=\tfrac12\log|\mathcal F|\) and \(\psi=\log|\mathcal F|\) are exact optimal potentials. The special \(C_5\) source tilt \(\beta=.8\) gives a global gain .568366787 versus .504892224 for independent union. The three-word chain \((.64,.09,.27)\) gives .183915328 versus .123385161. The archive's exact shared-clock endpoint comparisons answer a more restricted optimization. The heterogeneous independent cube with rates \((.07,.19,.33,c)\) gives .408269758 and .393142612 at \(c=.40,.45\), respectively. [Exact face certificates](optimal_faces.json) · [Restricted channel results](../frankl_statmech_sl/README.md)

### Minimum loss with a forbidden diagonal

| Input | Minimum loss | Progress there | Independent loss | Independent progress |
|---|---:|---:|---:|---:|
| Uniform lift | 3.218875825 | 1.200000 | 3.193268017 | 1.421600 |
| Uniform \(C_5\) | .193419442 | .647059 | .720170123 | 1.211073 |
| Uniform \(C_6\) | .146223232 | .615877 | .835975648 | 1.455411 |
| Uniform four-cube | .152049416 | .500000 | .523248144 | 1.000000 |
| Uniform \(M_3\) | .496981330 | .800000 | .410892632 | .720000 |
| Uniform three-bit code 143 | .277258872 | .600000 | .236230733 | .640000 |
| Uniform four-bit code 33023 | .187897989 | .583333 | .350488959 | .839506 |
| Monotone \(C_5,\ \beta=-.15\) | .290943704 | .628668 | .917579325 | 1.169593 |

The four-cube has an explicit deranged optimizer. Flip one uniformly chosen coordinate of a uniform input. Each output of size \(k>0\) has probability \(k/32\) and progress is \(1/2\). An exact dual depends only on input rank. Write \(s_k=\log(32/k)\). Set \(a_2=a_3=s_3/2,\ a_1=s_2-a_2,\ a_0=s_1-a_1,\ a_4=s_4-a_3\). For distinct ranks \(i<j\), the largest possible surprise is \(s_j\); the decreasing sequence \(a_i\) and \(a_{j-1}+a_j=s_j\) suffice. For two distinct sets of equal rank \(i\), the union rank is at least \(i+1\), and \(2a_i\ge s_{i+1}\). Equality holds on all edges used by the flip. This certifies the exact loss \(\sum_{k=1}^4 {4\choose k}(k/32)\log(k/2)\). For uniform inputs the loss column is also the minimum KL divergence to input on the zero-diagonal face.

## 8. What a frequency proof would still have to show

On a **fixed** support there is a separate, genuinely linear frequency certificate. Minimize \(t\) over \(p_A\ge0,\sum p_A=1,\ p_A\le p_B\) on every cover, and \(\sum_{A\ni i}p_A\le t\) for every coordinate. Allowing zeros takes the closure of full-support laws and computes the same infimum by mixing with uniform. Its optimum is the least maximum frequency compatible with stationarity on this support. A dual consists of a probability vector \(w\) on coordinates and nonnegative prices \(f_{AB}\) on covers such that at every atom
\[
 \sum_{i\in A}w_i+\sum_{A\lessdot B}f_{AB}-\sum_{B\lessdot A}f_{BA}\ge c .
\]
Multiply by any normalized monotone \(p_A\) and sum. The flow term is nonpositive, so some coordinate frequency is at least \(c\). LP strong duality makes the certificate necessary as well. Equivalently there is **one** coordinate mixture whose mean weighted cardinality on every nonempty upper set is at least \(c\), by decomposing monotone laws into uniform upper-set layers. A support-independent construction of such prices above .389105 would give the requested global improvement.

| Support | Exact stationary frequency floor |
|---|---:|
| Full lift | \(99/100\) |
| Projected four words, cube, logical twins | \(1/2\) |
| Three-word chain and product of the two chains | \(2/3\) |
| \(3\times2\) tag geometry | \(3/4\) |
| \(C_5,\ C_6\) | \(10/17,\ 17/29\) |
| \(M_3\), family 235 | \(3/5,\ 5/8\) |
| Archived four-bit 33023, 34959, 61177 | \(5/9,\ 5/7,\ 7/12\) |

For the lift there is a short counting proof of \(99/100\). A private tag is missing precisely on its own hole word. To make every tag frequency strictly below .99 would require every hole to have more than .01 mass. Each of the four intact words contains a hole in its own fibre and must also have more than .01 mass by monotonicity. The total would exceed one. Uniform attains equality. For family 235 the floor \(5/8\) is strictly below the uniform maximum \(2/3\). Hence testing just uniform input on the same finite support can miss its hardest monotone weighting. All 27 distinct ordered supports used for this LP have exact rational primal and dual certificates. [Fixed-support certificates](stationary_frequencies.json) · [Rational verification](structure.py)

**Kill-gate verdict.** The best decreasing-pair kernel has a positive gain on every tested nonmonotone law, at any frequency, by theorem. It gives zero on the uniform lift and its increasing tilts. Independent unions, marker-frozen moves, and an assumption that the monotone fit is always attainable each have an explicit failure below. The tests settle the local constructions named here. A universal \(0.40\) or \(1/2\) bound for stationary laws remains open in this analysis. One-line counterexamples

## Reproduction

To regenerate the input census first run `python3 finite.py` and `python3 finite.py --all4` in `../hybrid_k_attack`. Run these commands from this directory using Python 3. The code reads the neighboring witness tables and writes only within this directory. Saved rational weights define each finite certificate exactly. Decimal target frequencies on numerically fitted size tilts denote their displayed values. Input levels on the rare-block matched rows are defined by the analytic equation in §6. The entropy solver accepts any finite positive UC support as a JSON list of integer masks and a weight vector under keys **words** and **p**, including rational strings. Append **--no-diagonal** for the constrained face. Null output surprises in those files denote unreachable outputs of probability zero.

~~~sh
PY=python3
"$PY" experiments.py > finite.log
"$PY" rare_blocks.py > rare.log
"$PY" structure.py > structure.log
"$PY" verify.py > verify.log
"$PY" solve_coupling.py certificates/chain_source.json
~~~

The finite driver reuses saved certificates when present. The last command above illustrates the standalone solver taking an existing law as input. [All finite measurements](results.csv) · [Compressed measurements](rare_results.csv) · Numerical solver log


## Appendix. Every finite solver result

Each row links to the complete feasible plan, output and matching dual certificate. Values of the two gains are nats. Progress is the expected number of additional physical coordinates relative to the first arm. The last two columns round the certified upper bounds **up**. A dash means that the diagonal is forbidden, so a derivative at that point is inapplicable. Very small signed last-place errors in the descriptive CSV are rounded to zero here. On the uniform and monotone unrestricted inputs the exact optimum gap is zero by the proof in §1.

| Law | Atoms | Global max | Optimal gain | Independent gain | Diagonal | Progress | Best single exchange gain¹ | Diagonal LP slope | Entropy gap ≤ | Slope gap ≤ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| [lift_0.38](certificates/lift_0.38.json) | 100 | 0.99 | 0 | -3.193268 | 1 | 0 | 0 | 0 | 1.03E-48 | 1.03E-48 |
| [lift_0.38_deranged](certificates/lift_0.38_deranged.json) | 100 | 0.99 | -3.2188758 | -3.193268 | 0 | 1.2 | — | — | 2.91E-29 | — |
| [projection_0.38](certificates/projection_0.38.json) | 4 | 0.38 | 0.064034415 | 0.0064186958 | 0.68 | 0.24 | 0.051179234 | 0.34826853 | 1.36E-32 | 8.90E-17 |
| [projection_0.38_deranged](certificates/projection_0.38_deranged.json) | 4 | 0.38 | -0.22374733 | 0.0064186958 | 0 | 0.58 | — | — | 1.98E-15 | — |
| [lift_0.4](certificates/lift_0.4.json) | 100 | 0.99057394 | 0 | -3.2172605 | 1 | 0 | 0 | 0 | 3.70E-16 | 1.66E-16 |
| [projection_0.4](certificates/projection_0.4.json) | 4 | 0.4 | 0.046331385 | -0.036775426 | 0.7270634 | 0.2 | 0.03565383 | 0.28532143 | 9.17E-34 | 5.31E-17 |
| [lift_0.45](certificates/lift_0.45.json) | 100 | 0.99193964 | 0 | -3.2792178 | 1 | 0 | 0 | 0 | 2.38E-16 | 1.15E-16 |
| [projection_0.45](certificates/projection_0.45.json) | 4 | 0.45 | 0.016409571 | -0.14740968 | 0.81952504 | 0.1 | 0.011267968 | 0.13518561 | 4.15E-34 | 9.09E-17 |
| [lift_0.48](certificates/lift_0.48.json) | 100 | 0.99271213 | 0 | -3.3162923 | 1 | 0 | 0 | 0 | 1.60E-16 | 2.08E-16 |
| [projection_0.48](certificates/projection_0.48.json) | 4 | 0.48 | 0.007882445 | -0.21416844 | 0.89652594 | 0.05173703 | 0.0058126723 | 0.089858658 | 3.06E-16 | 2.84E-17 |
| [lift_fullsize_0.4](certificates/lift_fullsize_0.4.json) | 100 | 0.99059297 | 0 | -3.2176049 | 1 | 0 | 0 | 0 | 1.40E-16 | 1.21E-16 |
| [lift_hole_favored_0.4](certificates/lift_hole_favored_0.4.json) | 100 | 0.99044892 | 0.0061554113 | -3.2080326 | 0.98010888 | 0.019891117 | 0.00096182892 | 0.67870491 | 1.74E-15 | 3.52E-16 |
| [lift_fullsize_0.45](certificates/lift_fullsize_0.45.json) | 100 | 0.99200142 | 0 | -3.2795647 | 1 | 0 | 0 | 0 | 2.31E-16 | 3.60E-16 |
| [lift_hole_favored_0.45](certificates/lift_hole_favored_0.45.json) | 100 | 0.99183103 | 0.0064230867 | -3.2693697 | 0.97924988 | 0.020750125 | 0.0011884873 | 0.67805715 | 4.36E-15 | 2.18E-16 |
| [lift_fullsize_0.48](certificates/lift_fullsize_0.48.json) | 100 | 0.99279626 | 0 | -3.3159372 | 1 | 0 | 0 | 0 | 5.20E-16 | 4.41E-16 |
| [lift_hole_favored_0.48](certificates/lift_hole_favored_0.48.json) | 100 | 0.99261293 | 0.0065801974 | -3.3060202 | 0.97874577 | 0.021254226 | 0.0013343578 | 0.67767666 | 6.82E-15 | 2.83E-16 |
| [twins_0.385](certificates/twins_0.385.json) | 2 | 0.385 | 0.02668828 | -0.0032704126 | 0.77 | 0.23 | 0.02668828 | 0.18032589 | 2.01E-34 | 3.01E-18 |
| [twins8plus1_0.385](certificates/twins8plus1_0.385.json) | 4 | 0.385 | 0.05337656 | -0.0065408251 | 0.74355 | 1.035 | 0.051976702 | 0.36065178 | 3.37E-33 | 3.20E-16 |
| [livechain_0.385](certificates/livechain_0.385.json) | 3 | 0.385 | 0.16658617 | 0.095884018 | 0.5775 | 1.805 | 0.13337282 | 0.39682492 | 9.62E-17 | 9.94E-17 |
| [chainratio_0.385](certificates/chainratio_0.385.json) | 3 | 0.385 | 0.16658617 | 0.095884018 | 0.5775 | 0.32625 | 0.13337282 | 0.39682492 | 9.62E-17 | 9.94E-17 |
| [twins_0.4](certificates/twins_0.4.json) | 2 | 0.4 | 0.020135514 | -0.019593472 | 0.8 | 0.2 | 0.020135514 | 0.16218604 | 1.26E-33 | 1.64E-17 |
| [twins8plus1_0.4](certificates/twins8plus1_0.4.json) | 4 | 0.4 | 0.040271027 | -0.039186944 | 0.69 | 0.9 | 0.039470814 | 0.32437209 | 3.00E-33 | 3.94E-16 |
| [livechain_0.4](certificates/livechain_0.4.json) | 3 | 0.4 | 0.15697444 | 0.078483154 | 0.6 | 1.7 | 0.13170729 | 0.3871201 | 4.11E-16 | 3.35E-16 |
| [chainratio_0.4](certificates/chainratio_0.4.json) | 3 | 0.4 | 0.15697444 | 0.078483154 | 0.6 | 0.3 | 0.13170729 | 0.3871201 | 4.11E-16 | 3.35E-16 |
| [twins_0.45](certificates/twins_0.45.json) | 2 | 0.45 | 0.0050083668 | -0.075171124 | 0.9 | 0.1 | 0.0050083668 | 0.090301813 | 2.01E-34 | 3.98E-17 |
| [twins8plus1_0.45](certificates/twins8plus1_0.45.json) | 4 | 0.45 | 0.010016734 | -0.15034225 | 0.8475 | 0.45 | 0.0099667329 | 0.18060363 | 5.57E-34 | 3.26E-17 |
| [livechain_0.45](certificates/livechain_0.45.json) | 3 | 0.45 | 0.12916328 | 0.01647678 | 0.675 | 1.35 | 0.12269364 | 0.34335263 | 4.96E-17 | 1.99E-16 |
| [chainratio_0.45](certificates/chainratio_0.45.json) | 3 | 0.45 | 0.12916328 | 0.01647678 | 0.675 | 0.2125 | 0.12269364 | 0.34335263 | 4.96E-17 | 1.99E-16 |
| [twins_0.49](certificates/twins_0.49.json) | 2 | 0.49 | 0.00020001334 | -0.11978568 | 0.98 | 0.02 | 0.00020001334 | 0.019602614 | 1.56E-34 | 9.21E-19 |
| [twins8plus1_0.49](certificates/twins8plus1_0.49.json) | 4 | 0.49 | 0.00040002667 | -0.23957136 | 0.9699 | 0.09 | 0.00039994667 | 0.039205228 | 1.27E-33 | 1.15E-16 |
| [livechain_0.49](certificates/livechain_0.49.json) | 3 | 0.49 | 0.11160985 | -0.036481138 | 0.735 | 1.07 | 0.11134492 | 0.29514683 | 7.39E-17 | 4.25E-17 |
| [chainratio_0.49](certificates/chainratio_0.49.json) | 3 | 0.49 | 0.11160985 | -0.036481138 | 0.735 | 0.1425 | 0.11134492 | 0.29514683 | 7.39E-17 | 4.25E-17 |
| [chain_source](certificates/chain_source.json) | 3 | 0.36 | 0.18391533 | 0.12338516 | 0.54 | 0.37 | 0.13513522 | 0.40957174 | 2.37E-17 | 6.46E-17 |
| [zero_0.68446366804_0.61089196495](certificates/zero_0.68446366804_0.61089196495.json) | 3 | 0.38910804 | 0.16693688 | 0.15799749 | 0.39251189 | 0.32586818 | 0.13517715 | 0.40484057 | 1.60E-15 | 3.81E-17 |
| [zero_0.85_0.61089196495](certificates/zero_0.85_0.61089196495.json) | 3 | 0.38910804 | 0.16701255 | 0.099668502 | 0.56260714 | 0.32958839 | 0.13522648 | 0.40514464 | 2.38E-15 | 1.44E-16 |
| [zero_product_0.61089196495](certificates/zero_product_0.61089196495.json) | 9 | 0.38910804 | 0.33394942 | 0.257666 | 0.37782789 | 0.65545657 | 0.083101457 | 0.80998521 | 9.85E-15 | 3.74E-16 |
| [zero_0.68446366804_0.610895](certificates/zero_0.68446366804_0.610895.json) | 3 | 0.389105 | 0.16693816 | 0.15799878 | 0.39251633 | 0.32586234 | 0.13517704 | 0.40483892 | 1.87E-15 | 1.76E-16 |
| [zero_0.85_0.610895](certificates/zero_0.85_0.610895.json) | 3 | 0.389105 | 0.16701503 | 0.099673034 | 0.5626 | 0.329595 | 0.13522715 | 0.40514777 | 7.69E-16 | 6.63E-17 |
| [zero_product_0.610895](certificates/zero_product_0.610895.json) | 9 | 0.389105 | 0.33395318 | 0.25767181 | 0.37784104 | 0.65545734 | 0.083102387 | 0.80998669 | 9.76E-15 | 2.45E-16 |
| [zero_0.68446366804_0.6](certificates/zero_0.68446366804_0.6.json) | 3 | 0.4 | 0.16070095 | 0.15210624 | 0.37659876 | 0.34680249 | 0.1338263 | 0.40934514 | 8.11E-17 | 1.81E-17 |
| [zero_0.85_0.6](certificates/zero_0.85_0.6.json) | 3 | 0.4 | 0.15846809 | 0.083227367 | 0.58823529 | 0.30588235 | 0.13281545 | 0.39335476 | 7.05E-17 | 6.10E-17 |
| [zero_product_0.6](certificates/zero_product_0.6.json) | 9 | 0.4 | 0.31916904 | 0.23533361 | 0.33048454 | 0.65268484 | 0.080295779 | 0.8026999 | 9.07E-15 | 6.26E-16 |
| [zero_0.68446366804_0.55](certificates/zero_0.68446366804_0.55.json) | 3 | 0.45 | 0.10218942 | 0.099926354 | 0.39290228 | 0.35354886 | 0.087178115 | 0.39858587 | 1.55E-32 | 1.58E-16 |
| [zero_0.85_0.55](certificates/zero_0.85_0.55.json) | 3 | 0.45 | 0.12796789 | 0.0043636922 | 0.70588235 | 0.19705882 | 0.12174749 | 0.324929 | 3.26E-17 | 5.98E-17 |
| [zero_product_0.55](certificates/zero_product_0.55.json) | 9 | 0.45 | 0.23015731 | 0.10429005 | 0.32084346 | 0.55060768 | 0.06696112 | 0.72351487 | 3.85E-14 | 2.69E-16 |
| [zero_0.68446366804_0.51](certificates/zero_0.68446366804_0.51.json) | 3 | 0.49 | 0.06642243 | 0.038576982 | 0.50978211 | 0.25510894 | 0.051925305 | 0.35884531 | 6.16E-33 | 1.58E-16 |
| [zero_0.85_0.51](certificates/zero_0.85_0.51.json) | 3 | 0.49 | 0.11313706 | -0.060611337 | 0.8 | 0.11 | 0.11289313 | 0.25329257 | 1.49E-15 | 6.98E-17 |
| [zero_product_0.51](certificates/zero_product_0.51.json) | 9 | 0.49 | 0.17955949 | -0.022034355 | 0.40702133 | 0.36510894 | 0.057575496 | 0.61213787 | 1.08E-13 | 1.66E-16 |
| [certificate_row_0.6845](certificates/certificate_row_0.6845.json) | 3 | 0.389105 | 0.16694956 | 0.15801513 | 0.39246896 | 0.32595709 | 0.1351845 | 0.40488454 | 2.63E-15 | 1.23E-16 |
| [certificate_row_0.8499](certificates/certificate_row_0.8499.json) | 3 | 0.389105 | 0.16703507 | 0.099739698 | 0.56243087 | 0.32967956 | 0.13524015 | 0.40522883 | 1.36E-15 | 4.52E-17 |
| [certificate_rows_product](certificates/certificate_rows_product.json) | 9 | 0.389105 | 0.33398463 | 0.25775482 | 0.37770395 | 0.65563665 | 0.083105163 | 0.81011336 | 1.58E-13 | 4.18E-16 |
| [late_chain_source](certificates/late_chain_source.json) | 3 | 0.3 | 0.23231935 | 0.18009774 | 0.45 | 2.4 | 0.13437777 | 0.4228899 | 2.05E-16 | 4.28E-17 |
| [tag3x2_0.385](certificates/tag3x2_0.385.json) | 32 | 0.385 | 0.10510748 | 0.017435509 | 0.42032502 | 1.0546974 | 0.050811518 | 0.57009269 | 9.61E-13 | 2.81E-12 |
| [tag3x2_0.4](certificates/tag3x2_0.4.json) | 32 | 0.4 | 0.085179416 | -0.031572209 | 0.468846 | 0.91960721 | 0.043112954 | 0.51594292 | 1.48E-12 | 1.39E-14 |
| [tag3x2_0.45](certificates/tag3x2_0.45.json) | 32 | 0.45 | 0.038997241 | -0.19855414 | 0.72709915 | 0.46930661 | 0.011603887 | 0.30109097 | 1.11E-12 | 2.21E-14 |
| [tag3x2_0.49](certificates/tag3x2_0.49.json) | 32 | 0.49 | 0.024030208 | -0.33270662 | 0.94055301 | 0.10906613 | 0.0015516666 | 0.089535343 | 8.46E-13 | 1.49E-13 |
| [tag3x2_0.39621](certificates/tag3x2_0.39621.json) | 32 | 0.39621 | 0.089946224 | -0.019120934 | 0.45297529 | 0.95374 | 0.045332078 | 0.53006652 | 2.15E-12 | 3.12E-14 |
| [source_36352](certificates/source_36352.json) | 4 | 1 | 0 | -0.31637702 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [source_36352_deranged](certificates/source_36352_deranged.json) | 4 | 1 | -0.69314718 | -0.31637702 | 0 | 0.75 | — | — | 1.02E-48 | — |
| [source_weighted_36352](certificates/source_weighted_36352.json) | 4 | 1 | 0.029547659 | -0.32089846 | 0.82608696 | 0.086956522 | 0.029547659 | 0.12054734 | 1.50E-16 | 4.02E-17 |
| [source_57523](certificates/source_57523.json) | 8 | 0.75 | 0 | -0.33361818 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [source_57523_deranged](certificates/source_57523_deranged.json) | 8 | 0.75 | -0.2131775 | -0.33361818 | 0 | 0.69636721 | — | — | 1.37E-14 | — |
| [source_weighted_57523](certificates/source_weighted_57523.json) | 8 | 0.75 | 0.046532313 | -0.33880576 | 0.8 | 0.16666667 | 0.032495999 | 0.23091986 | 7.46E-16 | 1.51E-16 |
| [source_57523_0.4](certificates/source_57523_0.4.json) | 8 | 0.4 | 0.31744774 | 0.29811269 | 0.33421015 | 0.6278057 | 0.09233156 | 0.75631646 | 3.70E-15 | 1.64E-15 |
| [source_57523_0.45](certificates/source_57523_0.45.json) | 8 | 0.45 | 0.27660624 | 0.24372199 | 0.35467193 | 0.65690255 | 0.077443042 | 0.73688158 | 7.84E-15 | 1.72E-15 |
| [cube4_heterogeneous_0.4](certificates/cube4_heterogeneous_0.4.json) | 16 | 0.4 | 0.40826976 | 0.33383797 | 0.3024288 | 0.53 | 0.066487697 | 0.8524573 | 1.99E-13 | 1.55E-15 |
| [cube4_heterogeneous_0.45](certificates/cube4_heterogeneous_0.45.json) | 16 | 0.45 | 0.39314261 | 0.27826032 | 0.28338048 | 0.48000141 | 0.061885422 | 0.78057307 | 2.53E-11 | 3.34E-15 |
| [archive_3_13_tilted](certificates/archive_3_13_tilted.json) | 3 | 0.71428571 | 0.058773485 | -0.12811344 | 0.71428571 | 0.14285714 | 0.058773485 | 0.18156383 | 2.55E-17 | 5.43E-17 |
| [archive_3_65_tilted](certificates/archive_3_65_tilted.json) | 2 | 0.33333333 | 0.056633012 | 0.050447408 | 0.66666667 | 0.33333333 | 0.056633012 | 0.23104906 | 1.09E-33 | 7.02E-17 |
| [archive_3_169_tilted](certificates/archive_3_169_tilted.json) | 4 | 0.81818182 | 0.0032578878 | -0.46888671 | 0.95454545 | 0.045454545 | 0.0032578878 | 0.039229374 | 9.83E-17 | 1.01E-16 |
| [archive_3_208_tilted](certificates/archive_3_208_tilted.json) | 3 | 1 | 0.10625883 | -0.10769822 | 0.80952381 | 0.095238095 | 0.10625883 | 0.19341714 | 4.87E-17 | 3.00E-17 |
| [archive_3_129_uniform](certificates/archive_3_129_uniform.json) | 2 | 0.5 | 0 | -0.13081204 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [archive_3_129_uniform_deranged](certificates/archive_3_129_uniform_deranged.json) | 2 | 0.5 | -0.69314718 | -0.13081204 | 0 | 1.5 | — | — | 1.02E-48 | — |
| [archive_3_129_0.4](certificates/archive_3_129_0.4.json) | 2 | 0.4 | 0.020135514 | -0.019593472 | 0.8 | 0.3 | 0.020135514 | 0.16218604 | 1.25E-33 | 2.78E-17 |
| [archive_3_129_0.45](certificates/archive_3_129_0.45.json) | 2 | 0.45 | 0.0050083668 | -0.075171124 | 0.9 | 0.15 | 0.0050083668 | 0.090301813 | 1.43E-33 | 1.85E-17 |
| [archive_3_143_uniform](certificates/archive_3_143_uniform.json) | 5 | 0.6 | 0 | -0.23623073 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [archive_3_143_uniform_deranged](certificates/archive_3_143_uniform_deranged.json) | 5 | 0.6 | -0.27725887 | -0.23623073 | 0 | 0.6 | — | — | 8.07E-16 | — |
| [archive_3_143_0.4](certificates/archive_3_143_0.4.json) | 5 | 0.4 | 0.13245068 | 0.10365009 | 0.66253845 | 0.39895901 | 0.085057493 | 0.50830979 | 9.95E-15 | 4.13E-16 |
| [archive_3_143_0.45](certificates/archive_3_143_0.45.json) | 5 | 0.45 | 0.083648766 | 0.023334388 | 0.69046839 | 0.3757765 | 0.068802797 | 0.42571183 | 8.70E-15 | 5.98E-16 |
| [archive_4_32837_tilted](certificates/archive_4_32837_tilted.json) | 4 | 0.82608696 | 0.061534713 | -0.33432128 | 0.82608696 | 0.086956522 | 0.061534713 | 0.10893591 | 3.68E-17 | 1.16E-16 |
| [archive_4_45841_tilted](certificates/archive_4_45841_tilted.json) | 7 | 0.79166667 | 0.033316782 | -0.36085986 | 0.86111111 | 0.083333333 | 0.02324412 | 0.10738697 | 2.39E-15 | 1.36E-16 |
| [archive_4_61177_tilted](certificates/archive_4_61177_tilted.json) | 12 | 0.70149254 | 0.074253195 | -0.65082127 | 0.79104478 | 0.16044776 | 0.033305008 | 0.34248706 | 6.43E-16 | 3.73E-16 |
| [archive_4_32769_uniform](certificates/archive_4_32769_uniform.json) | 2 | 0.5 | 0 | -0.13081204 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [archive_4_32769_uniform_deranged](certificates/archive_4_32769_uniform_deranged.json) | 2 | 0.5 | -0.69314718 | -0.13081204 | 0 | 2 | — | — | 1.02E-48 | — |
| [archive_4_32769_0.4](certificates/archive_4_32769_0.4.json) | 2 | 0.4 | 0.020135514 | -0.019593472 | 0.8 | 0.4 | 0.020135514 | 0.16218604 | 1.26E-33 | 1.64E-17 |
| [archive_4_32769_0.45](certificates/archive_4_32769_0.45.json) | 2 | 0.45 | 0.0050083668 | -0.075171124 | 0.9 | 0.2 | 0.0050083668 | 0.090301813 | 9.88E-34 | 4.02E-17 |
| [archive_4_33023_uniform](certificates/archive_4_33023_uniform.json) | 9 | 0.55555556 | 0 | -0.35048896 | 1 | 0 | 0 | 0 | 1.03E-48 | 1.03E-48 |
| [archive_4_33023_uniform_deranged](certificates/archive_4_33023_uniform_deranged.json) | 9 | 0.55555556 | -0.18789799 | -0.35048896 | 0 | 0.58333333 | — | — | 3.35E-14 | — |
| [archive_4_33023_0.4](certificates/archive_4_33023_0.4.json) | 9 | 0.4 | 0.11422124 | 0.038088369 | 0.55323567 | 0.42992854 | 0.050870718 | 0.60411064 | 3.19E-14 | 3.76E-15 |
| [archive_4_33023_0.45](certificates/archive_4_33023_0.45.json) | 9 | 0.45 | 0.058131757 | -0.090225024 | 0.59817439 | 0.35447763 | 0.038110973 | 0.45011826 | 4.95E-14 | 5.88E-16 |
| [archive_4_34959_uniform](certificates/archive_4_34959_uniform.json) | 7 | 0.71428571 | 0 | -0.22832435 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [archive_4_34959_uniform_deranged](certificates/archive_4_34959_uniform_deranged.json) | 7 | 0.71428571 | -0.19804205 | -0.22832435 | 0 | 0.57142857 | — | — | 5.47E-15 | — |
| [archive_4_34959_0.4](certificates/archive_4_34959_0.4.json) | 7 | 0.4 | 0.25526834 | 0.24124937 | 0.38373187 | 0.55647386 | 0.089249933 | 0.683727 | 9.91E-15 | 2.37E-15 |
| [archive_4_34959_0.45](certificates/archive_4_34959_0.45.json) | 7 | 0.45 | 0.21466305 | 0.18639403 | 0.35409804 | 0.5725424 | 0.077812326 | 0.65060975 | 1.69E-14 | 1.73E-15 |
| [cycle5_uniform](certificates/cycle5_uniform.json) | 17 | 0.58823529 | 0 | -0.72017012 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [cycle5_uniform_deranged](certificates/cycle5_uniform_deranged.json) | 17 | 0.58823529 | -0.19341944 | -0.72017012 | 0 | 0.64705882 | — | — | 5.16E-14 | — |
| [cycle5_0.385](certificates/cycle5_0.385.json) | 17 | 0.385 | 0.3343596 | 0.27667856 | 0.25362676 | 1.0161765 | 0.059017947 | 1.2012687 | 1.48E-30 | 4.64E-16 |
| [cycle5_0.4](certificates/cycle5_0.4.json) | 17 | 0.4 | 0.28907629 | 0.21549764 | 0.28640255 | 0.94117647 | 0.055730382 | 1.1669218 | 7.47E-30 | 2.48E-16 |
| [cycle5_0.45](certificates/cycle5_0.45.json) | 17 | 0.45 | 0.16042857 | -0.0084933729 | 0.3934865 | 0.69117647 | 0.041312748 | 1.0003559 | 3.33E-32 | 2.32E-15 |
| [cycle5_0.48](certificates/cycle5_0.48.json) | 17 | 0.48 | 0.1002403 | -0.15507046 | 0.5217054 | 0.54117647 | 0.033677274 | 0.81751262 | 1.53E-32 | 1.62E-15 |
| [cycle5_0.49](certificates/cycle5_0.49.json) | 17 | 0.49 | 0.083123261 | -0.20550367 | 0.57921183 | 0.49117647 | 0.0317924 | 0.75107446 | 3.06E-32 | 1.16E-15 |
| [cycle5_0.499](certificates/cycle5_0.499.json) | 17 | 0.499 | 0.069009627 | -0.25144952 | 0.57723464 | 0.44617647 | 0.029502011 | 0.68918296 | 7.43E-33 | 1.50E-15 |
| [cycle5_beta_0.8](certificates/cycle5_beta_0.8.json) | 17 | 0.31927293 | 0.56836679 | 0.50489222 | 0.058823529 | 1.3448118 | 0.083097132 | 1.2770917 | 5.38E-29 | 1.61E-15 |
| [cycle5_beta_0.01](certificates/cycle5_beta_0.01.json) | 17 | 0.58552752 | 6.7767889e-05 | -0.7059978 | 0.98888459 | 0.013538873 | 3.6924765e-05 | 0.020664538 | 1.18E-32 | 6.84E-16 |
| [cycle5_beta_0.001](certificates/cycle5_beta_0.001.json) | 17 | 0.58796531 | 6.7503366e-07 | -0.71875834 | 0.99888759 | 0.0013499207 | 3.6780904e-07 | 0.002059585 | 2.15E-33 | 4.25E-16 |
| [cycle5_beta_0.0001](certificates/cycle5_beta_0.0001.json) | 17 | 0.5882083 | 6.7476984e-09 | -0.720029 | 0.99988879 | 0.00013495249 | 3.6766327e-09 | 0.00020588997 | 1.78E-33 | 5.83E-16 |
| [cycle5_beta_-0.15](certificates/cycle5_beta_-0.15.json) | 17 | 0.62681214 | 0 | -0.91757933 | 1 | 0 | 0 | 0 | 3.07E-16 | 7.31E-17 |
| [cycle5_beta_-0.15_deranged](certificates/cycle5_beta_-0.15_deranged.json) | 17 | 0.62681214 | -0.2909437 | -0.91757933 | 0 | 0.62866753 | — | — | 2.18E-14 | — |
| [cycle6_uniform](certificates/cycle6_uniform.json) | 29 | 0.5862069 | 0 | -0.83597565 | 1 | 0 | 0 | 0 | 1.03E-48 | 1.03E-48 |
| [cycle6_uniform_deranged](certificates/cycle6_uniform_deranged.json) | 29 | 0.5862069 | -0.14622323 | -0.83597565 | 0 | 0.61587661 | — | — | 3.03E-13 | — |
| [cycle6_0.385](certificates/cycle6_0.385.json) | 29 | 0.385 | 0.38372387 | 0.32595138 | 0.22132512 | 1.2072414 | 0.045073319 | 1.4069288 | 2.76E-32 | 1.59E-15 |
| [cycle6_0.4](certificates/cycle6_0.4.json) | 29 | 0.4 | 0.33075513 | 0.25300646 | 0.21218803 | 1.1172414 | 0.041668618 | 1.363147 | 2.90E-31 | 7.70E-15 |
| [cycle6_0.45](certificates/cycle6_0.45.json) | 29 | 0.45 | 0.18119898 | -0.012828816 | 0.39656507 | 0.81724138 | 0.029143334 | 1.1197149 | 1.46E-32 | 1.27E-14 |
| [cycle6_0.48](certificates/cycle6_0.48.json) | 29 | 0.48 | 0.11192278 | -0.18584259 | 0.49752901 | 0.63724138 | 0.022872285 | 0.91301471 | 9.31E-33 | 7.98E-15 |
| [cycle6_0.49](certificates/cycle6_0.49.json) | 29 | 0.49 | 0.092348454 | -0.24521927 | 0.53568656 | 0.57724138 | 0.021043235 | 0.83987678 | 4.28E-34 | 8.46E-15 |
| [cycle6_0.499](certificates/cycle6_0.499.json) | 29 | 0.499 | 0.076266536 | -0.29925144 | 0.54103076 | 0.52324138 | 0.01935525 | 0.77207938 | 4.53E-32 | 1.30E-15 |
| [cube4_uniform](certificates/cube4_uniform.json) | 16 | 0.5 | 0 | -0.52324814 | 1 | 0 | 0 | 0 | 1.03E-48 | 1.03E-48 |
| [cube4_uniform_deranged](certificates/cube4_uniform_deranged.json) | 16 | 0.5 | -0.15204942 | -0.52324814 | 0 | 0.5 | — | — | 6.73E-11 | — |
| [cube4_0.385](certificates/cube4_0.385.json) | 16 | 0.385 | 0.10675312 | -0.01308165 | 0.51728524 | 0.46 | 0.03104929 | 0.72130356 | 2.38E-32 | 2.47E-15 |
| [cube4_0.4](certificates/cube4_0.4.json) | 16 | 0.4 | 0.080542054 | -0.078373889 | 0.56699231 | 0.4 | 0.028916927 | 0.64874417 | 3.61E-33 | 1.26E-15 |
| [cube4_0.45](certificates/cube4_0.45.json) | 16 | 0.45 | 0.020033467 | -0.3006845 | 0.77162844 | 0.2 | 0.0098702907 | 0.36120725 | 7.50E-32 | 1.91E-16 |
| [cube4_0.48](certificates/cube4_0.48.json) | 16 | 0.48 | 0.0032008539 | -0.43476273 | 0.90166408 | 0.08 | 0.0015966019 | 0.153682 | 1.52E-32 | 1.80E-16 |
| [cube4_0.49](certificates/cube4_0.49.json) | 16 | 0.49 | 0.00080005334 | -0.47914272 | 0.9533945 | 0.04 | 0.00039978691 | 0.078410456 | 7.86E-33 | 4.28E-16 |
| [cube4_0.499](certificates/cube4_0.499.json) | 16 | 0.499 | 8.0000053e-06 | -0.51885198 | 0.995248 | 0.004 | 3.9999787e-06 | 0.0079840106 | 5.25E-33 | 3.80E-16 |
| [M3_uniform](certificates/M3_uniform.json) | 5 | 0.6 | 0 | -0.41089263 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [M3_uniform_deranged](certificates/M3_uniform_deranged.json) | 5 | 0.6 | -0.49698133 | -0.41089263 | 0 | 0.8 | — | — | 1.01E-15 | — |
| [M3_0.385](certificates/M3_0.385.json) | 5 | 0.385 | 0.19014112 | 0.15707234 | 0.37 | 0.645 | 0.10334984 | 0.61417613 | 1.86E-33 | 4.33E-16 |
| [M3_0.4](certificates/M3_0.4.json) | 5 | 0.4 | 0.16549318 | 0.12462761 | 0.49098982 | 0.6 | 0.099384369 | 0.57765663 | 7.21E-32 | 1.61E-16 |
| [M3_0.45](certificates/M3_0.45.json) | 5 | 0.45 | 0.095218843 | 0.0062058145 | 0.55 | 0.45 | 0.075373074 | 0.45295574 | 3.88E-32 | 1.43E-16 |
| [M3_0.48](certificates/M3_0.48.json) | 5 | 0.48 | 0.061928009 | -0.071346925 | 0.64 | 0.36 | 0.051863671 | 0.37440357 | 9.20E-34 | 1.86E-16 |
| [M3_0.49](certificates/M3_0.49.json) | 5 | 0.49 | 0.052339538 | -0.098102686 | 0.67 | 0.33 | 0.044275717 | 0.34732945 | 2.51E-32 | 1.39E-16 |
| [M3_0.499](certificates/M3_0.499.json) | 5 | 0.499 | 0.044364955 | -0.12252582 | 0.697 | 0.303 | 0.037867872 | 0.32251173 | 2.56E-32 | 3.47E-16 |
| [family235_uniform](certificates/family235_uniform.json) | 6 | 0.66666667 | 0 | -0.39241813 | 1 | 0 | 0 | 0 | 1.02E-48 | 1.02E-48 |
| [family235_uniform_deranged](certificates/family235_uniform_deranged.json) | 6 | 0.66666667 | -0.32293424 | -0.39241813 | 0 | 0.66666667 | — | — | 9.47E-16 | — |
| [family235_0.385](certificates/family235_0.385.json) | 6 | 0.385 | 0.3857093 | 0.33930973 | 0.24147353 | 0.63205294 | 0.11404069 | 0.73048241 | 3.65E-15 | 6.16E-16 |
| [family235_0.4](certificates/family235_0.4.json) | 6 | 0.4 | 0.36670478 | 0.32166061 | 0.22506829 | 0.64986342 | 0.11251984 | 0.73163959 | 6.99E-15 | 1.47E-15 |
| [family235_0.45](certificates/family235_0.45.json) | 6 | 0.45 | 0.28350941 | 0.24558342 | 0.17673951 | 0.69652098 | 0.10066867 | 0.71427492 | 4.83E-15 | 2.92E-16 |
| [family235_0.48](certificates/family235_0.48.json) | 6 | 0.48 | 0.22061668 | 0.18700664 | 0.17474252 | 0.6476392 | 0.087703355 | 0.68593576 | 6.06E-33 | 6.68E-16 |
| [family235_0.49](certificates/family235_0.49.json) | 6 | 0.49 | 0.20059952 | 0.16530123 | 0.20143892 | 0.61718123 | 0.085173291 | 0.67306895 | 9.55E-33 | 5.90E-16 |
| [family235_0.499](certificates/family235_0.499.json) | 6 | 0.499 | 0.18319239 | 0.14483071 | 0.22548311 | 0.58941601 | 0.084281441 | 0.65990409 | 1.47E-32 | 6.43E-16 |

¹ Single exchanges start from the diagonal. The CSV includes the selected pair and its transfer size. Atom masks in each JSON use the same order as its probability vector.

[Selected verification output](checked-output.txt)
