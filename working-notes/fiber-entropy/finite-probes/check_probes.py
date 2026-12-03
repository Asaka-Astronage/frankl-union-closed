#!/usr/bin/env python3
"""A single selectable principal ideal after conditioning on size and height."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2
from check_f1 import parameters, rows, six, statistic


def fixed_rational_check(mask, t, scale, use_height):
    f = rows(mask)
    counts, above, moment, height, _ = parameters(f)
    probe = above if t is None else {x: int(x | t == t) for x in f}
    expected = sum(counts[x]*probe[x] for x in f)
    if t is not None:
        assert expected == sum(probe.values())**2
    else:
        assert expected == moment
    # This ratio is 2^(M^2 * increment_in_bits).
    ratio = scale ** expected
    groups = defaultdict(list)
    for x in f:
        groups[x.bit_count(), height[x] if use_height else 0].append(x)
    for group in groups.values():
        mass = sum(counts[x] for x in group)
        ratio *= (len(group) / sum(scale**probe[x] for x in group)) ** mass
    assert ratio > 1
    print("exact ratio > 1; mask,probe,exp(lambda),gain in bits",
          hex(mask), t, scale, (log2(ratio.numerator)-log2(ratio.denominator))/len(f)**2)


def main():
    stats = defaultdict(Counter)
    best = None
    worst_fraction = 1.0
    for mask, weight, degree in six():
        f = rows(mask)
        counts, above, moment, height, exact = parameters(f)
        m = len(f)
        groups = defaultdict(list)
        for x in f:
            groups[x.bit_count(),height[x]].append(x)
        residual = any(len({counts[x] for x in group}) > 1 for group in groups.values())
        sign, base, _, _ = statistic(f,counts,above,moment,height,True)
        assert sign == 0
        optimum = (0.0, 0, 0., 0)
        for t in f:
            indicator = {x: int(x | t == t) for x in f}
            expectation = sum(indicator.values())**2
            assert expectation == sum(counts[x]*indicator[x] for x in f)
            direction, baseline, gain, tilt = statistic(f,counts,indicator,expectation,height,True)
            assert abs(base-baseline)<1e-12
            optimum = max(optimum,(gain, t, tilt, abs(direction)))
        gain, t, tilt, strict = optimum
        assert bool(strict) == residual and base + gain <= exact + 1e-11
        separated = len({tuple(x >> i & 1 for x in f) for i in range(6)}) == 6
        out = stats[separated]
        out["all"] += weight
        out["strict"] += strict * weight
        out["orbits"] += 1
        out["strict_orbits"] += strict
        if residual:
            fractional = gain/(exact-base)
            worst_fraction = min(worst_fraction, fractional)
            detail = (gain, hex(mask), m, degree, t, tilt, base, exact, separated)
            best = max(best, detail) if best is not None else detail
        for key, value in (("min_norm_before",base/log2(m)),("min_norm_after",(base+gain)/log2(m))):
            out[key] = min(out.get(key,float("inf")),value)
    for separated,out in stats.items():
        print("separated",separated, dict(out))
    print("max gain,mask,M,degree,t,lambda,base,full,separated",best)
    print("minimum recovered fraction on nonzero residuals",worst_fraction)
    fixed_rational_check(0x9999999999999991, None, Fraction(3,5), False)
    fixed_rational_check(0x9999999899999999, 31, Fraction(7,6), True)


if __name__ == "__main__":
    main()
