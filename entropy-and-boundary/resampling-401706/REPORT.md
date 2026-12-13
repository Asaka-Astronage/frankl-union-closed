# Phase 19 research and audit report

The theorem, its finite witness and the exploration have separate roles. [PROOF.md](PROOF.md) gives the argument from entropy identities to the strict family result. [CEILING.md](CEILING.md) solves a continuous relaxation to within \(2\cdot10^{-10}\). The full reoptimized resampling problem remains open. All frequency comparisons here are to the supplied benchmarks. No assertion of worldwide priority or independent peer review is intended.

## 1. Hostile audit of the supplied base

**BASE_AUDIT_PASS** for the two-experiment theorem with the stated \(\epsilon=1/200000\) and Note 42's lift. I found no invalid implication or false acceptance in the supplied calculation. The checks below describe the scope of that conclusion. This was a mathematical and code review plus machine replay, without a proof assistant.

The inputs included [Long’s two-experiment draft and certificate](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md) and [Note 42](../../generator-restrictions/resampling-and-generators/ceiling/42.md). The local `mira.md` is the reweighted **single** experiment draft by Long, which invokes the [Mira-Cult manuscript](https://raw.githubusercontent.com/Mira-Cult/math/f2954b0fe94cafe25e3cf38589cd565d60e69d44/notes/combinatorics/union-closed-families/paper/paper.tex). The two-experiment draft corresponds to [Long's mixture proof](https://github.com/long-mathematics/frankl-union-closed-sets/blob/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/mixture/proof.md). I used the manuscript to check the inherited lemmas, then included derivations in the new proof. Only the mixture certificate is needed for the quoted base. I did not reverify an additional, separate numerical single-experiment table.

### Analytic checks

* The single-experiment conditional entropy identity follows by counting the common record once in the two posterior draws. The chain rule on the four rows and the signals drops **past signals** on the upper-bound side. The one-pair marginal given its own two histories gives the label probabilities, even though conditioning on all four histories changes them. Binary entropies of cross outputs go in the other direction by conditioning. The prior density correction has sign \(-E[(1-T)ff']\) in the negative log score. The indicator belongs to the shared record. This is essential for the posterior square.
* For the single-experiment low estimate I checked the disjoint event lemma including the interior stationary case, the binary divergence sum and the product estimate for the trial feature. [PROOF ``3–4](PROOF.md) include independent algebra and two rational Bernstein tests to make these dependencies auditable. The identity with a positive trial prior is an expectation identity. Replacing it by the true prior with zeros is legitimate on the conditional support. The single-experiment tangent for \(e\le0.001\) uses the increasing function \(qh(r)/(1-r)\), derivative \(q\log(1/r)/(1-r)^2\). For the tangent argument, under the probability measure \(x\,d\mu/q\) assign \(r=1-x\) on the high tail and zero elsewhere. The mean of \(h(r)/(1-r)\) is \((e-z)/q\). The derivative of \(\sqrt{2\log2\,r}/(1-r)\) with respect to that variable is the stated \(c_0\). It decreases while \((1-r)\log(1/r)>2(1+r)\), then increases. This calls for checking the far endpoint of the tangent argument. On \([r_0,0.1]\) its maximum is at an endpoint, and the derivative at 0.1 is below 1, whereas \(c_0(r_0)>4\). This establishes the claimed tangent throughout. At \(q=0.59844\) the constants give \(2\alpha q=1.81087944\), \(\eta\simeq0.96649\), \(B^2/e<0.087\), and \(0.548\cdot0.087=0.047676\). After substituting the tangent, the derivative in \(z\) is nonpositive by \((\alpha-\eta)c_0>\alpha\). This particular tangent is dispensable for the mixture.
* In the mixture a feasible conditional bit law alone would be insufficient. Bounding the kink by \(x(1-d)\) on one side and \(d(1-y)\) on the other proves both upper bounds, and product gives the lower Fréchet bound. For the joint prefix probability matrix, write a next-step function as its conditional mean plus a centered bit times a history function. The two mixed terms vanish. The remaining increment is a positive multiple of the old quadratic form applied to the history function times the kink. This proves PSD inductively **on whole histories**. Pull back forecast functions and center them to get \(\nu_1-\mu\otimes\mu\succeq0\). A zero present rate does not remove history dependence. The marginal entropy \(e\) used to choose the rate is deterministic before sampling. The comparison kernel's additive part cancels and its Gram part has the required sign. The argument also proves PSD on final words, as needed in Note 42.
* The rate-zero low calculation uses \(E_b(1-xy)\), which may differ between experiments. It is at least \(1-q\). Only the independent experiment uses \(1-q^2\). At a positive rate the correlated label entropy must be \(H(\pi)\), as implemented. At a mesh tie one can make symmetric rectangle choices by using the same index rule on both coordinates. On the diagonal the signal densities for the two mixed labels coincide. The new proof uses the average of the four entropies directly and allows separate deterministic tie choices.
* In `tiny.py` the parameters \(2.7,2.1\) lead to bounds \(4.39,2.65,0.472\) with the required directions. All square comparisons use positive quantities or guard the sign. The odd series remainder for \(\log 2\) starts at 21. The series bound on \(\exp(1/20)\) implies \(\log10>2.3\). On a tenth interval the exponential is taken at the upper end, the denominator and square root at the lower. The tail beyond 14 contributes zero to the positive part. The loss per entropy is at most \(25/4000\). The exact residual was \(20463/25000000\). The additional tail and binary estimates used before this numerical step are established in the new proof without relying on the old tiny script.

### Code checks on Long's `check.cpp`

* At scale \(2^{45}\) the base table includes the odd atanh powers through 39 at argument at most \(1/3\). The omitted tail is below one unit. Mantissa truncation to the 4096 buckets leaves a residual argument at most \(1/8192\). After the linear term the tail costs at most \(2\cdot2^{45}/[3\cdot8192^3(1-8192^{-2})]<44\) units. The integer floor costs less than one more. Thus the 45-unit allowance is adequate. It is a residual allowance, separate from the interval widths already propagated in the table and the exponent times \(\log2\). Two unsigned normalized mantissas add without wrap. Signed division corrects truncation on negative inputs. Signed C++20 right shifts implement floor. `root` bisects against an exact squared integer with a strict upper sentinel \(2^{54}\). The scaled radicand is at most \(2^{106}\), and the lower clipping to zero is justified by the analytic radicand sign.
* `low_entropy` checks a single mesh and continuous interpolation of the same \(\sigma\). Its coefficient of \(h(x)\) in \(B\) is convex in \(y\) between knots since \(c_5\le0\). Therefore a node **upper** cap \(k_0+3/4\) leaves at least \(k_0-3/4\) to offset the concave entropy subtracted in the score. The second derivative of \(h(x)-h(xy)\) is \(-1/[x(1-x)]+y/[x(1-xy)]\le0\). In the two means, both square coefficients are nonpositive. Mixed terms and bilinear transfer terms cause no separate curvature. Every low rectangle uses one fixed prior through its four checks.
* `large_score` takes an entropy of separately affine probabilities on each pivot-aligned cell. The entropy makes the score separately concave. Clipping the probabilities to the known unit interval and omitting uncertain endpoint entropy terms is safe on the lower side. The coefficient cap \(2k_0\) and convexity between nodes prove the independent gap's sign of curvature. Plane corrections have nonnegative product mean because \(V_\pm\ge0\) and \(e\) is in the interval. The two rectangle fees must use the same interval, exactly what the loop minimizing their sum does. Rescaling by the exponential of minus the lower fee divided by \(2k\) has the correct sign even for a negative fee.
* `majorants` groups four singleton terms, the all-ones term, and the five remaining terms into the empty pattern. All factors before the log are nonnegative. Both the flat product and the pure overlap product are rounded up, and their interpolation with denominator \(2^{20}\) is rounded up again. A zero amplitude avoids division by a zero cut. A mixed overlap can vanish, while the whole empty coefficient stays positive. Inputs cap each label numerator at \(2^{41}\). The mixed product with a cut difference is at most \(2^{123}\) and the code widens before multiplying. Positive log masses, denominator checks, and range limits prevent hidden invalid intervals.
* In `Test::box` the entropy tangent uses an arbitrary positive reference and odds. The remainder of the five-cell reference is positive. The terms added to the upper logs use upper rounding and logs with a minus sign use lower rounding. The exact inequality tests an affine function against a constant **plus** \((4B-A)h(t)\), a concave right side. Equivalently their difference is convex in the order used in PROOF `6. Endpoints suffice even if a proposed reference is poor. Failure at the depth limit is fatal. With log inputs between one and \(2^{61}+2^{40}\) in dyadic units, absolute logs are below 32, so the six scaled logs and signed tangent accumulators fit 64 bits. The limit after narrowing is at most \(2^{61}\) in magnitude, and adding the entropy contribution stays in range. Products for the endpoint tests use wide integers. Floating approximations affect only the selection of rational trials.
* Mesh order, pivot presence, consecutive intervals from 0.366, Jensen endpoint, self-pairs and final token exhaustion were all checked. Transposing a cell permutes patterns. Diagonal cells include the full square. I compiled the original source locally and replayed its table and rational tiny script. [base.log](base.log) records the successful result, including 23 low planes, 1,098,020 corners per experiment and minimum low gap \(788464/2^{45}\). The original single-threaded run took about 260 seconds. The copy `base.txt` and original `weights.txt` have the same SHA-256, `f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb`.

### Family lift

The ordinary common-mask proof works on the image of the full family and mask spaces, of size at most \(N^m2^{nk}\). The mixing with an empty row is strictly entropy-increasing relative to the scaled uniform entropy by strict concavity. In Note 42 a different point needs care. There is one fixed/normal choice for the entire word. A tag group has 11 coordinates, with a uniform subset conditional on the chosen size. The \(2^k\) possible masks **per point** affect the support cost, while there are \(k\) replicated bits per body coordinate. There is no requirement that the tagged support itself be closed, and adjoining either full fixed tag to a normal word could violate that. Entropy upper bounds follow by disclosing the tags, types and masks, then using closure only on the original row unions. The zero-mask probability lies in \([q,1]\), so all original bits are recoverable except with probability at most \(nc^k\).

For both experiments the shared union determines \(C\) because two sizes at most five cannot fill 11 bits and a normal second group cannot be empty. The first-pair fixed-fixed probability is at least \(\delta^2\) by completed-word PSD. The four cross choices have fixed-fixed probability averaging \(E C^2/4\) without any unconditional independence assumption. Only the original independent pair incurs the additional strict entropy deficit on normal-normal unions. Latent variables can be restored by independent posterior sampling for each word, preserving that independence. The order of limits is first \(m\), then \(k\), for fixed \(n,N\). At the old parameters \(\delta=1/258740\), recovering \(259813771/646847500\). The optional larger epsilon mentioned in Note 42 was only a mean-endpoint diagnostic. It was not used in the base verdict.


## 2. Locating the old bottleneck

The decisive quantity in the supplied mean tests is \(P(q,q,e,e)/e-D\) in a high interval. [search/audit.py](search/audit.py) recovers the scaled polynomial coefficients and evaluates this expression rationally, in agreement with the slack diagnostic after removing the prescribed \(5\cdot10^{-6}\). The old `planes.py` diagnostic prints only left endpoints and a derivative with the planes fixed. Changing \(q\) also moves the pointwise corrections and the price constraints, so extrapolating that derivative alone does not give a new certificate.

| Entropy endpoint | Smallest incident high-plane excess before the target \(\epsilon\), in \(10^{-6}\) units |
|---:|---:|
| 0.480 | 15.528296 |
| 0.585 | 11.248224 |
| 0.595 | 9.391628 |
| 0.600 | **8.768751** |
| 0.605 | 8.998207 |
| 0.610 | 13.386585 |
| 0.674 | 366.564598 |

The minimum \(131531262226417/15000000000000000000\) is at the left endpoint of \([0.600,0.605]\). It leaves about \(3.769\cdot10^{-6}\) over the old target. A three-point numerical adversary there puts masses about \(0.07564177,0.78424538,0.14011285\) on \(0,0.647,0.649\). With the old trials normalized at the exact corner minima the apparent excess is \(8.768754\cdot10^{-6}\). This last figure is numerical. The heavily weighted contacts are the positive-positive cluster, then positive-zero, with a small but consequential zero-zero contact. The two-point curve \(e=qh(x)/x\) explains why a narrow range of positive forecasts controls the high calculation. The near-Jensen endpoint at 0.674 has considerable slack.

At \(x=0.647\), the old pivot gives unit-rate diagonal increment about \(0.20331\). Multiplication by 0.22 moves \(g\) from about 0.419 to about 0.463. The pivot yields the same simple affine pieces for both axes and reduces the increment at larger \(x\). The first price is near the optimum of the independent projected test. The second price and rate trade the high gain against a tiny-entropy cost and all off-support constraints. This is an explanation by the constraints. I cannot infer the author's actual parameter-selection history.

## 3. Search across formulations

There were two stages. First I used point laws, support reductions, individual norm searches and the full grid LPs to select a feasible certificate. After the certificate passed I sharpened the obstruction search into the continuous comparison [CEILING.md](CEILING.md). This distinction matters because optimizing the much smaller problem alone suggests prices at which I have no full certificate.

### A. Two experiments

The first numerical self-test used `search/ceiling.py`, varying the aggregated mixed weight and its second moment on the positive-positive pair. For example the independent price 0.764 at \(q=0.59834\) had estimated excess \(-125\) and \(-58\) in millionths at \(x=0.64,0.65\). This SLSQP search with added stationary-point cuts omits cross-cell constraints and can miss other stationary points. Only its guidance was used.

The full numerical optimization used the following cycle.

1. Starting with the four forecast grids in `base.txt`, compute corner scores for both experiments. For each pair of cells numerically maximize the six-pattern expression by the mass update \(p_i\gets\) the normalized weight of patterns containing bit \(i\). Include the all-ones endpoint. Start extra iterations near the active faces. `search/norms.cpp` uses threads for this approximate calculation.
2. Treat a sampled \(2k\log N_{ij}\) as a demand on two scalar cell fees. A deficit \(M_{ij}-d_i-d_j\) can be split in arbitrary nonnegative proportions. Allocate increments preferentially off the active support and take maxima over neighbors. With feasible fees, replacing each by half the sum of itself and \(\max_j(M_{ij}-d_j)\) maintains feasibility by combining the two cross inequalities. This reduces overpayment.
3. Charge each cell its fee, take the lower envelope at the vertices and solve sparse linear programs in the polynomial coefficients, all nodal corrections, additive transfer and common excess. For fixed Gram vector these constraints are linear. Near the positive support I interpolated toward \(v(x)=\sqrt{(J_1(0,0)+J_1(x,x)-2J_1(0,x))_+}\), the two-atom contact formula after shifting the feature to vanish at zero. The stored transfer is allowed to vary by plane. In the exact proof **all fees are recomputed** from the final corner minima and the entire norm domain is covered. Approximate maxima never serve as upper bounds.
4. Tighten LP slack allowances, repair the low-grid resolution, and separately validate against integer rounding. The search oracle underestimated some boundary norms, including high forecasts in the 0.480–0.530 block. The exact checker caught the failures. I increased iterations on thin faces and charged an additional diagonal floor on a subset there (see `polish.py` and `finalize_mid.py`). A development version stored separately rounded subdivisions of \(\sigma\). Those need not define the same continuous mean. I replaced them by one common 155-node function with enforced refinements and interval interpolation in every low plane. Neither issue remains in the replay.

The principal parameter changes are as follows.

| Quantity | Supplied | Certified |
|---|---:|---:|
| \(q\) | 0.5983400 | 0.5982945 |
| \(k_0,k_1\) | 0.764, 0.850 | 0.764, 0.850 |
| \(s\) | 0.022 | 0.025 |
| Pivot | 0.62 | 0.62 |
| Rates in the last two blocks | 0.115, 0.220 | 0.115, 0.225 |
| End of analytic tiny argument | 0.00025 | 0.00010 |
| Square combination \((U,V)\), integrand cap | (2.7, 2.1), 5 | (2.1, 1.8), 3.7 |
| Independent high feature in the last block, where positive | 0.01 | 0.007 through 0.018 |
| \(\epsilon\) in millionths | 5 | 2.55294542145… |

Increasing \(s\) leaves a tiny linear budget \(2q(k_0+3/4)-D=0.001385746\). Keeping the old loss \(25/4000\) would exceed this. The new loss is at most \(13.69/10000\). To bridge to the grid calculation I split the first mean range at 0.0004, used \(\lambda=0.00028,0.00094\) on the first two parts and added geometric grids at both ends for selected ranges. The largest has 383 nodes. The extra resolution is particularly valuable when one probability is very close to one.

In the uppermost block, at midpoint forecasts \(x,y\), write \(R^2=((x-0.646)^2+(y-0.646)^2)/2\). Replace positive independent features by \(0.007+0.011\min(1,R^2/0.05^2)\) and multiply nonzero-label trial weights by \(\exp((f_{\rm old}^2-f_{\rm new}^2)/2)\) before rounding. This preserves the nonzero self coefficients before rounding while changing cross coefficients. For the 0.480–0.530 block replace the old zero feature by \(-0.53\) if the larger midpoint is below 0.065, \(0.035\) if the smaller exceeds 0.26, zero otherwise. The signal cuts and amplitudes themselves were retained. These are changes to the posterior-square comparison. They do not require transmitting a new symbol.

For a representative full-grid scan at \(q=0.59830,s=0.025\) on \([0.585,0.590]\), the same trial fee perturbation with distance slope 10 gave excesses \(+0.7802,+0.1970,-0.9147\) millionths for rates \(0.225,0.230,0.235\). Slope 40 gave \(-4.8361\) at 0.225. These figures in [tune2.log](search/tune2.log) illustrate the sensitivity to price allocation. Subsequent local reallocation improved feasibility. The largest gains came from moving \(q\) while restoring the low-entropy inequalities and high-entropy contacts together. The final lift contributes about \(0.00000079024\) above \(1-q\).

### B. Ranks and pivots

On a finite support, a symmetric transfer has the form \(u_i+u_j+\langle v_i,v_j\rangle\). Centering the vectors absorbs the linear terms into \(u\), so two atoms have at most one effective Gram dimension and three have at most two. For an LP diagnostic I constrained \(C\le J_1\) and maximized \(E_{\mu\otimes\mu} C\) with additive terms and nonnegative multiples of fixed outer products, successively using the fitted vector, \(x\) and \(x^2\). Losses on the old and new three-point laws are in [audit.log](search/audit.log).

| Law | Additive only | One direction | Two | Three |
|---|---:|---:|---:|---:|
| Old, \(e=0.600\) | 0.0041576682 | within \(3\cdot10^{-16}\) of zero | same | same |
| New, \(e=0.585\) | 0.0058511482 | within \(3\cdot10^{-16}\) of zero | same | same |

These are raw experiment-1 score losses. The LP uses fixed directions, so in general it would only test part of the PSD cone. Here product itself is the dual obstruction to **every** rank and the new witness below proves saturation exactly. Ranks could still help with reallocating fees or with a refitted signal on a different support.

For a sum of nonnegative pivot kernels it suffices that the rates sum to at most one. More generally, a Gram increment satisfying the Fréchet bounds preserves the history argument, including signed off-diagonals. Negative diagonal increments are excluded by PSD. In the \(\{0,x\}\) test all increments involving zero vanish and only the positive diagonal matters. Giving a column free choice over the entire feasible diagonal interval therefore covers any number of pivots, even a pivot chosen separately for every such law. The matching construction for this relaxation uses one fixed pivot already. An opposite sign between two distinct positive atoms could matter to the full problem, which is outside that optimality statement.

### C. Many columns and the numerical frontier

[explore.py](search/explore.py) first compares the cheaper projected tests. It uses differential evolution with \(k_0\in[0.75,0.79], k_1\in[0.75,1], s\in[0,0.029],d\in[0.5,0.72],\rho\in[0,0.6]\), against \(x=0.601,0.6015,\ldots,0.705\). A second LP chooses arbitrary nonnegative column proportions with unit output budget. Independent prices step by 0.0005, PSD prices by 0.005, and the diagonal correlation is optimized pointwise in steps of 0.006 up to 0.72. The LP allows a third or many more experiments. The log reports the active dual rows. These finite scans did not by themselves establish upper bounds on the continuous optimum.

| \(q\) | Optimized one-pivot minimum, millionths | Many-column LP minimum per unit budget, millionths |
|---:|---:|---:|
| 0.5982945 | 186.48 | 102.82 |
| 0.5982600 | 109.17 | 60.21 |
| 0.5982200 | 19.64 | 10.80 |
| 0.5982000 | −25.17 | −13.90 |

The LP consistently used neighboring independent columns at 0.7655 and 0.766 plus a PSD column at 0.975, with the tiny row and the two rows \(x=0.6435,0.644\) active. The neighboring prices suggested a single intermediate price. [resolve.py](search/resolve.py) solves the stationary equations including the dual multiplier, and gives \(k_0\simeq0.76560806,k_1\simeq0.97771266,s\simeq0.02411851,g(x,x)\simeq0.49608117\). A kink at 0.62 and rate about 0.394758 achieves that positive diagonal. The test law at \(x=0.64365873431\) has positive mass about 0.929392 and entropy about 0.605298.

[CEILING.md](CEILING.md) replaces this numerical evidence by a rationally checked upper and lower comparison for the continuous projected problem, including the tag lift. Its objective lies between **0.4017887625 and 0.4017887627**. This includes mixtures of arbitrary finite size, all prices in \([3/4,1]\), arbitrary PSD ranks, unrestricted diagonal correlation in the PSD columns, and \(q\le0.64365873431\) with the stated tiny budget and high score template. The upper test discards most norm constraints and keeps only two-atom high laws and the tiny budget. The matching lower construction is feasible for those tests. Thus the gap from the certified result to the optimum of the **full** template in this range lies between zero and \(0.000082472459789\). It is not justified to identify the full optimum with the projected one. A claim above 0.4018 in this range needs to escape at least one hypothesis of the upper test.


### D. Other mechanisms

**Signal and orientation.** I tested a two-class signal parametrization with balanced opposite tilts, a smooth rank-one overlap model, and the unequal orientation weights \((1\pm\Delta)/4\) inspired by [Long's alignment calculation](https://raw.githubusercontent.com/long-mathematics/frankl-union-closed-sets/994880815ee4f4b3d89914a1dbd5e693a732693c/research/frequency/resampling/alignment.md). In the search oracle the latter use exponents \((1\pm\Delta)/(4k)\) and a multiplier \(1+\theta\theta'\), testing both relative orientations. The multiplier is a Gram kernel with constant component. The exponent cannot be changed freely while holding the entropy weights fixed. The cross-entropy calculation must pay exactly the chosen coefficient of each binary entropy or prove a valid new comparison. The parity-weighted exponents perturb the whole optimization, including the low part.

There was a real numerical incentive to investigate alignment. In a high block diagnostic at \(s=0.02255,q=0.59830\), plane index 5 and the `high` feature, the best tested symmetric fee sweep was about \(-17.108\) millionths. With the second arm at \(\Delta=0.60\) it was about \(+1.808\) millionths ([symmetric](search/symmetric.log), [asymmetric](search/asymmetric.log)). These were sampled norms. A low-range trial charging the asymmetry by replacing the common-event coefficient \(3/4\) by \(3/4-\Delta/4\) and multiplying the feature benefit by \(1-\Delta\) lost \(0.003276\) in the first plane at \(s=0.022,\Delta_1=0.65\) on the old mesh. That is evidence of a tradeoff in that trial, not a no-go theorem. Choosing different output entropy weights after observing the coordinate would also require a new chain-rule argument. The optional `align` columns in the discrete LP use a conjectural mixed-contact allowance \(L/4+k\log\cosh(\Delta L/(4k))\), \(L=\log2\), as a sensitivity test. They did not enter the optimum there. No asymmetric comparison is used in the proof.

**More outputs and rounds.** A pure first union credited only its conditional entropy \(E h(g)\) can achieve at most \(q\log2/(xh(x))\simeq0.98913\) per unit input entropy on the projected dual law with product histories. Its dependent tiny credit is zero in the conservative test. Adding that column left the LP unchanged. An independent two-row union scores about 0.96806 there. For a direct union of three independent rows the ratio from conditioning on all three histories is \(p^2h(x^3)/h(x)\simeq0.76911\), \(p=q_*/x_*\). These numbers concern the chain-rule **lower estimates**, and do not upper bound the actual output entropies. Independent draws from the same posterior in a third round have the same pair marginals for every cross choice. A mere average of those pair inequalities therefore reproduces the existing score. A new joint entropy bound exploiting a triple of posterior labels may change it. For a cross-experiment union there is no common \(T\) in general. Sharing it would require matching the two union distributions, already incompatible for distinct single-coordinate \(g\)'s. Independent cross-experiment arms from independent experiments reduce to the independent two-row estimate. I did not obtain an inequality for more general Correia-style dependent cross-unions, an optimized multisample posterior, or an improved tiny linear budget. The continuous cap does not exclude those routes.

**Tags.** No refinement of a two-type tag can improve the fixed-fixed saving **solely by revealing more information about the two type counts**. For any coupling of the two pairs with equal count marginals \(C,C'\), the averaged cross saving is \(E[CC']/4\le E[C^2]/4\) by \(E(C-C')^2\ge0\). The two tag groups attain this bound exactly. Any number of groups, nonuniform product encodings or longer tags are subject to the same comparison. For \(k\) mask copies the recoverability loss is at most \(nc^k\), tending to zero. An \(o(m)\) tag length still costs zero in the first limit. Keeping a positive tag entropy rate would require a separate accounting of the outputs. The strict independent-union surplus is \(k_0 r^2(\log N-h_0)>0\) per row. Without a uniform lower bound on its ratio to \(\log N\) it supplies strictness but no additional absolute frequency constant here. This argument leaves more general mixtures of row distributions open.

## 4. Exact obstruction for the certified tables

In the following statement the trials are the fixed ones from `cert.txt`, rescaled using the **exact** four-corner minima in PROOF `5. Choose the \([0.585,0.590]\) plane at \(e=0.585\). There is a worst-case law even allowing arbitrary continuous forecast laws and all symmetric PSD forecast-pair laws with the prescribed marginals. This is a statement about the local comparison (3) and the normalized score tables, without requiring the histories to come from any particular family.

Let \(x=0.657,y=0.663,\ e=0.585,\ \Delta=xh(y)-yh(x)\). Set
\[
 \mu_x=(qh(y)-ye)/\Delta,\qquad
 \mu_y=(xe-qh(x))/\Delta,\qquad
 \mu_0=1-\mu_x-\mu_y.
\]
These give the exact moments by substitution. In the order \(0,x,y\) the masses are approximately \(0.089863999137,\ 0.854278095373,\ 0.055857905490\). Take \(\nu_1=\mu\otimes\mu\). For a fixed deterministic choice of incident rectangle at each forecast pair, use the following zero-based cell numbers in the last block, numbered by \(i(i+1)/2+j\) with \(i\ge j\). Reverse the mixed labels for reversed pairs.

| Pair | Experiment 0 | Experiment 1 |
|---|---:|---:|
| 0,0 | 0 | 0 |
| \(x,0\) | 2485 | 2485 |
| \(x,x\) | 2626 | 2627 |
| \(y,0\) | 2850 | 2850 |
| \(y,x\) | 2920 | 2921 |
| \(y,y\) | 2924 | 2925 |

[obstruction.py](obstruction.py) confirms the signs of the mass numerators and the remaining numerator with slack \(10^{-6}\), and all 12 unique minimizing corners with next-corner differences exceeding \(10^{-9}\) in the rational log approximations. The per-log error is at most \(10^{-18}\) as proved in CEILING. In each slack the sum of the absolute coefficients multiplying the two binary entropies, allowing the product term by the difference-of-products identity, is below 10000 from the 500 cap. The four probability coefficients in the label score sum to \(2k\). Thus even \(10^{-13}\) per computed slack is conservative. The ordering and mass signs are strict. The script separately tests exact mean equality and zero \(V_-\) at the three atoms.

Consequently the normalized scores satisfy \(J_0+sC=B,\ J_1=C\) on every support pair. At \(e=l\) the \(V_+\) mean correction vanishes, as does the \(V_-\) correction by its support values. The \(W\) terms cancel by the mean constraint. Hence
\[
 \frac{E_{\mu\otimes\mu}J_0+s E_{\nu_1}J_1}{e}-D
 =\frac{P(q,q,e,e)}{e}-D
 =\frac{26550632383127709}{10400000000000000000000}.
\]
The lower bound on this expression is valid on every plane for all admissible laws and incident choices, with the tiny range handled separately. This proves **zero gap for the frozen local scores with the indicated tie rule**, also for their worst allowed ties. Atoms occur exactly at rectangle edges. The claim does not impose the same answer for a different tie policy or trial rescaling. In particular there is no assertion of equality for the entropy of an actual resampled vector. Arbitrary Gram rank alone cannot improve the comparison while keeping these scores and this adversary. The support is one explicit extremizer. The floating search in [frozen.log](search/frozen.log) also found near ties at 0.590 and on other supports. Numerical roundoff there is larger than the differences between some candidate endpoint values.

A different upper bound allows completely refitting the equal-orientation norm weights, densities and PSD features, while holding the certified \(q,k_0,k_1,s\) and coupling fixed. Take \(x=0.6474,p=q/x\). In (C2) use \(t=0.017042,0.015810\) respectively and upper bounds \(X=2.47752656,2.26023157\), verified by integer powers. The clipped maximum is at \(z=1\) for these upper bounds. The script allows \(10^{-14}\) additive score error and \(10^{-16}\) denominator error, much larger than the log errors in (C2). It proves \(\epsilon<0.0000862\), hence a lifted value below \(4170506501/10381310400\simeq0.4017321841181052\). The gap to that upper bound is less than \(0.000025894\). This is a necessary test on the proof method. Its attainment is unknown.

## 5. Verified calculation and reproducibility

[replay.log](replay.log) is the full replay with the exact endpoint comparison. [sanitizer.log](sanitizer.log) records another successful C++ run with `-fsanitize=undefined -fno-sanitize-recover=all`. The latter checks the exercised arithmetic for undefined behavior and shares the source of the main checker. It does not provide an independent mathematical verification.

| Check | Result |
|---|---|
| Product and binary Bernstein minima | \(175844/1001,\ 8/3\) |
| Tiny residual per unit entropy | \(147607767616872291/10400000000000000000000\) |
| Low planes, corners per experiment | 24, 2,767,448 |
| Minimum low corner gap | \(47332/2^{45}\) |
| Minimum low mean gap | \(701672/2^{45}\) |
| Minimum curvature allowance across both ranges | \(70336/2^{45}\) |
| High endpoints | 68 exact tests, one equality |
| Unordered cell pairs, both experiments | 104,963,546 |
| Tangent intervals visited, including parents | 767,074,420 |
| Maximum depth | 21 |
| Minimum scaled tangent gap | \(21448/2^{45}\) |

The tangent gap is in the scaled log inequality, with pair-specific subdivisions. It is not the final gain per entropy. The final endpoint margin is **exactly zero**, which is allowed because strictness comes from the independent-union entropy deficit. The trusted proof replay needs only C++20, threads, a compiler with signed 128-bit integers and Python's standard library. The mathematical reductions and certificate layout are in [PROOF.md](PROOF.md). The numerical tools require NumPy and SciPy only for exploration. [search/README.md](search/README.md) documents the fit snapshots, commands, logs and limits of numerical reproducibility. I checked that reassembly from the stored fit outputs reproduces the 2,995,794-byte certificate byte for byte.
