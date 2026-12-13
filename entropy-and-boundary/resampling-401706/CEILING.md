# A continuous upper test and its own optimum

This is a separate result about the search space. It is **not** used to prove the family theorem. The reduction discards many inequalities. Its lower bound is feasible in that reduced problem alone.

## Scope

Use the following two tests on a finite nonnegative mixture. A column has \(3/4\le k\le1\), weight \(\omega\), and is either independent (I) or PSD (P). Use \(D=\sum\omega(1+k)\), \(A=\sum\omega(1/2+k)\) and a positive target \(\epsilon\). Keep the Note 42 lift \( (1-q)/(1-\epsilon/A)\) and restrict \(q\le x_*=0.64365873431\). This includes the entire region searched for a new record.

1. The tiny test is \(D+\epsilon\le\sum\omega T_k(q)\), where \(T_k(q)=2q(k+3/4)\) for I and zero for P. This is the linear budget of the proof's tiny estimate with the PSD contribution credited only quadratically. For \(q<4/7\) even the best single column fails this test. We do not assume this budget is necessary for different tiny lemmas.
2. For every \(q\le x\le1\) with \(0.366\le e=(q/x)h(x)\le0.674\), take mass \(p=q/x\) at \(x\), the rest at zero. Require \(\sum\omega F_k(q,x)\ge D+\epsilon\), where \(F_k\) is the best projected score divided by \(e\) described below. Use product pair laws for the upper bound. For PSD transfer this is always an admissible adversary. In column I take \(g=x^2\) on the positive diagonal. In P allow any \(x^2\le g\le x\). For the lower construction we even use one ordinary pivot for the whole interval and check that product minimizes over PSD pair laws.

Then the supremum of the lifted value in these tests lies in
\[
 [0.4017887625,\ 0.4017887627].
\]
The interval applies both to two columns with one pivot and to arbitrary mixtures and PSD ranks **in the reduced problem**. Its upper endpoint is a necessary bound also for the corresponding full proof template that keeps both tests. It gives no upper bound for actual union-closed families. In particular a family need not realize the product adversary at a given coordinate in experiment 1.

## Deriving the projected score

Consider the three forecast pairs \(A_0=(x,x), M=(x,0), O=(0,0)\), and the reversed \(M\). Use normalized weights satisfying all the norms in PROOF `5. The following necessary constraints also allow arbitrary nonnegative unit-mean symbol densities and any finite vector feature replacing \(ff'\) by an inner product. Indeed for each nonzero label make a vector
\[
 z_j\ell_j\otimes (1,f,f^{\otimes2}/\sqrt{2!},\ldots),
\]
where the symbol space uses uniform averaging. The inner products are exactly the corresponding coefficients by the exponential series. The projection on the constant unit vector in degree zero is \(z_j\).

Let \(\mathbf a\) sum the three vectors at \(A_0\), and \(\mathbf o\) be just the vector for label 3 at \(O\). Their projections are \(b_A,b_O\). Put \(z=z_0(A_0)^2,\ X=2^{1/k}\). The all-ones self test gives \(z\le1\). Setting all four pattern parameters to \(1/2\) at the \(A_0\) self test gives \(\|\mathbf a\|^2\le X-z\). All zeros at the \(O\) self test and the cross test give \(\|\mathbf o\|^2\le1,\ \langle\mathbf a,\mathbf o\rangle\le1\), since omitted terms are nonnegative. Thus
\[
 b_O\le1,\qquad b_A+t b_O\le\sqrt{X-z+2t+t^2}\qquad(t\ge0). \tag{C1}
\]
At \(M\) only one mixed label and label 3 have positive probability. In its self test give the corresponding singleton parameter value \(1/2\), the others zero. The sum of the two vectors has squared norm at most \(2^{1/(4k)}\). Grouping the log score by divergence therefore gives the following upper scores, also for the reversed pair:
\[
 J_A=2k[h(g)+\tfrac12g\log z+(1-g)\log b_A],\quad
 J_O=2k\log b_O,\qquad J_M=\tfrac14\log2 .
\]
**Define** the relaxation by allowing these scores with any positive \(z\le1,b_A,b_O\) satisfying (C1). Discard every other restriction on the trials, including compatibility between different \(x\)'s. The product score divided by \(e\) is
\(F=[p^2J_A+2p(1-p)J_M+(1-p)^2J_O]/e\).
For two atoms a PSD perturbation of product adds a nonnegative multiple of \(J_A+J_O-2J_M\) to the numerator.

Write \(P=p^2,\ v=(1-p)^2,\ W=P+v,\ a=Pg,\ u=P-a,\ Y=X+2t+t^2,\ L=\log2\).
Weighted arithmetic-geometric mean in (C1), at any \(t>0\), gives
\[
 Fe/k\le 2P h(g)+a\log z+(u+v)\log\frac{Y-z}{(u+v)^2}
       +2u\log u+2v\log(v/t)+p(1-p)L/(2k). \tag{C2}
\]
Indeed split the upper sum in proportions \(u:v\). For given \(g\) maximize at \(z=\min(1,aY/W)\). This formula gives the fixed-parameter obstruction in `obstruction.py`. For free \(g\), relax even the admissible range to \([0,1]\). The first terms with \(a,u\) become
\(2P\log P+2a\log(\sqrt z/a)+2(W-a)\log(\sqrt{Y-z}/(W-a))\).
Maximize over the split of \(W\), and then over \(z\le1\). Since \(Y\ge2\), the maximum uses \(z=1\). Thus replace all terms before the mixed contribution in (C2) by
\[
 2W\log[(1+\sqrt{Y-1})/W]+2P\log P+2v\log(v/t). \tag{C3}
\]

## A dual bound over all prices

Fix \(q_*=0.5982112373,\ x=x_*,\ w=0.00796013319176,\ p_*=q_*/x\).
The test at this \(x\) is in range throughout \(4/7\le q\le x\), by the two endpoint checks. Write \(y=1/k,\ M_0=L/(2h(x))\). With \(i=1\) for I and zero for P define
\[
 B_i(y)=(1+w)(1+y)-2i wq_*(1+3y/4).
\]
At \(q_*\) the upper claim for each column is \(F/k\le B_i(y)\).
The script `ceiling_verify.py` divides (C2) or (C3) by \(e\), adds the appropriate mixed term \((1-p_*)M_0 y\) if using (C3), and checks the following tangents.

| Column | \(t\) | Tangency point in \(y\) |
|---|---:|---:|
| I | 0.0144473973393 | 1.30615134922 |
| P | 0.0118143846458 | 1.02279538925 |

For I, the branch \(z=1\) is concave in \(y\) since \(\log(2^y-c)\) is concave for \(c=1-2t-t^2>0\). The other branch has nonlinear part \(W\log(2^y+2t+t^2)\), convex. The transition lies between 1 and the tangency point, by monotonicity and the tests. A tangent upper bound on the first branch and a direct test at 1 on the second therefore suffice, using continuity at the transition. For P, \(\log(1+\sqrt{2^y-c})\) is concave. Its derivative is proportional to \((r^2+c)/(r(1+r))\), \(r=\sqrt{2^y-c}\), whose derivative has sign \(r^2-2cr-c<0\) for \(0.9\le c\le1,\ 1\le r<1.5\). The script tests each affine tangent against \(B_i\) at \(1,4/3\).

For \(p=q/x<p_*\), keep the same \(g,z,b_A,b_O\) in the analytical test at \(p_*\). This is legal for the relaxation regardless of how the trials were selected. With \(r_p=(1-p)/p\),
\[
 F/k=p(J_A+r_p^2J_O)/(k h(x))+(1-p)M_0y .
\]
Since \(J_O\le0\) and \(B_i>M_0y\), the upper bound at \(p_*\) still holds. The tiny contribution can only decrease. Summing \(F+w T_k(q)\le(1+w)(1+k)\) over columns forbids positive \(\epsilon\).

For \(p\ge p_*\), the bound at \(r_p=0\) is
\[
 J_A/(k h(x))\le2\log(1+\sqrt{2^y-1})/h(x)
 \le (1+y)L/h(x)\le [B_i-(1-p_*)M_0y]/p_*+0.021y .
\]
The first step is (C3) at \(p=1,t\downarrow0\). The second uses the tangent at \(y=1\), and the last is checked at both prices' endpoints using the smaller \(B_1\). Interpolate linearly in \(r_p^2\) from zero to \(r_{p_*}^2\). The coefficient \(p[1-r_p^2/r_{p_*}^2]\) is concave in \(p\), zero at \(p_*\) with derivative \(2/(1-p_*)\). Thus
\[
 (F+wT_k(q))/k\le(1+w)(1+y)+(q-q_*)\left[
 (B_0-M_0y)/q_*+0.042y/(x-q_*)+2w(1+3y/4)\right].
\]
The bracket is at most \((1+y/2)/(1-q_*)\) by two endpoint comparisons. Weighted summation yields \((1+w)\epsilon\le A(q-q_*)/(1-q_*)\), sufficient for the claimed cap \(1-q_*\).

## Lower side for the relaxation

Use \(q=0.5982112375\), independent and PSD columns of weights \(1,0.024118511659\), prices \(0.765608059585,0.977712659355\), with \(d=0.62,\rho=0.394758272642\) in the second. Take the same \(t\)'s as above and in each column choose
\[
 z=1,\quad b_A=(X-1+t)/\sqrt{Y-1},\quad b_O=(1+t)/\sqrt{Y-1}.
\]
These projections give the tangent line **below** the convex square root in (C1) since \(X\ge2\). They also satisfy \(b_O\le1\). We check a strictly positive tiny margin and the continuous two-point test. Multiplying the latter by \(x^2e\), the residual at \(\epsilon=0\) is
\[
 f(x)=\sum\omega\left[2k\{q^2(h(g)+(1-g)\log b_A)+(x-q)^2\log b_O\}
       +q(x-q)L/2-(1+k)qx h(x)\right].
\]
Here \(g=x^2\) or \(x^2+\rho a_d(x)^2/(d(1-d))\) as in the proof. It suffices to check through \(0.81\) since \(qh(x)/x\) is decreasing (derivative \(q\log(1-x)/x^2\)) and is then below 0.366. On each side the second derivative has summands
\[
 \omega\left[2kq^2\{g''(h'(g)-\log b_A)-(g')^2/[g(1-g)]\}
 +4k\log b_O-(1+k)q(2h'(x)-1/(1-x))\right].
\]
The script proves negative curvature on \([q,d]\) and positive curvature on \([d,0.81]\) by subdivision, checking \(J_A+J_O-2J_M>0\) as well. It tests \(f\) at the left interval endpoints and the lower tangent at \(x_*\) over the right interval. Strict margins on this compact interval permit positive \(\epsilon\). This establishes the lower side in the defined relaxation.

The rational script uses intervals rounded to multiples of \(10^{-20}\), integer square roots with one upper unit, and the degree-28 exponential series on \([0,1]\) with tail at most \(3/29!\). The latter uses \(\exp(1)<3\) from the factorial series. Logs in `obstruction.py` reduce by reciprocation and powers of two to \([1,2]\). The atanh series through degree 45 has remaining error below \(10^{-22}\). Truncation costs another \(10^{-22}\). At most 80 multiples of the log of two are needed for these checked arguments, so the added \(10^{-18}\) allowance covers all reductions. In `ceiling_exact.log` negative upper numerators are successful tests. The smallest lower tangent margin for \(f\) is bounded below by \(6338766286/10^{20}\).

