# Working note on extending the coefficient test through 63

The conditional equivalence in [the four-trace proof note](PROOF.md) extends by the following finite computation to every real $10<C\le63$. The test evaluates each candidate at its actual coefficient $c=M/n$ and targets $u=p_c=(M-2n)/(2(M-n))$. The endpoint is $p_{63}=61/124$. The existence of the normal form and the corresponding universal frequency guarantees remain open.

## Reduction

Use the same core as the original proof and retain the target $u=r/t$ while recursing. A state corresponds to a union-closed family containing the empty set, with $s$ rows, largest degree $a$, and at most $D$ points. The original core has $s=M-n+4$, $a=M/2-n+4$, and $D=\lfloor(n+3)/2\rfloor$ after identifying identical outer incidence columns. The interval is $27\le n\le87$ and $10n+2\le M\le63n$ with even $M$. The normal-form lower bound and the exclusion through $26$ points are the ones used in the original proof.

1. If $s>2^D$, the state is impossible. When $D\le14$, apply the [14-point theorem](https://theses.cz/id/fun2n4/) to get $2a\ge s$. If $a/s\le u$, the state itself gives the frequency witness, using the strict one-point improvement when there is equality.
2. Otherwise put $z=us/a$ and $\theta=1-z$. For any point of degree $b$ with $0<b<s/2$, split the family at that point. Its pure-box maximum average is at most $za/s=u$, even if the selected point does not have maximum degree. The mixing estimate uses the selected degree $b$, so it suffices to verify $(zb/s)(1-zb/s)\log((s-b)/b)>\theta\log(s-b)$. Strictness lets $z$ decrease slightly.
3. Choose a maximum-degree point $x$ and let $y$ be a highest-frequency point in the $x$-absent layer. If the layer already has maximum frequency at most $u$, use step 1. Otherwise, with degree $b$ of $y$ in the current family and co-degree $d$, require $b-d\ge\lfloor u(s-a)\rfloor+1$. If $D-1\le14$, also require $2(b-d)\ge s-a$. The four counts are $s-a-b+d,b-d,a-d,d$. Each is positive by the empty row, the top row, $a\ge b$, and the frequency condition. Bound $b$ by $a$ in every state. At the initial state $b\in\{a,a-1\}$.
4. Apply the four-trace test against $u$ when the two singleton-cell counts are at least $d$. Collapse smaller $d$ only when all of the monotonicity hypotheses in the original proof are verified. Otherwise pass to the actual $x$-absent layer, whose new parameters are $(s-a,b-d,D-1)$ as $y$ was chosen to maximize frequency there. The certificate closes every branch within its prescribed depth.

For $n\ge88$, the one-point criterion applies because $\log(63n/2)<8(n-4)/81$. At $88$ the strict inequality follows from a finite Taylor lower bound for the exponential. Thereafter the increments are bounded by $1/88$. The existing construction from $\gamma<u$ then gives arbitrarily large gaps at coefficient at most $c\le C$.

## Reproduction and status

```sh
python3 -B check_absence_recursion.py
```

The replay checks 92,125 initial parameter pairs, makes 152,900 successful individual four-cell checks, covers 35,356,753 inner integer values by monotonicity, and enters the absence layer in 223 branches. It uses the existing rational log enclosures. This extension is a working proof supported by that exact certificate. The recursive application and endpoint 63 have not been checked end to end in Lean or covered by the separate coefficient-11 review.
