"""Independent direct power-set enumeration on three points; checks table boundaries."""
from itertools import combinations
from thresholds import rows


def violation(a, b, d, p):
    exponent = 3*a*b-2*p
    return exponent >= 0 and d**(2*a*b) < (a*b)**exponent


def main():
    q = 8
    all_sets = range(q)
    fam = []
    for s in range(2, q+1):
        for r in combinations(all_sets, s):
            f = frozenset(r)
            if all((x|y) in f for x in f for y in f):
                degree = tuple(sum(x >> i & 1 for x in f) for i in range(3))
                fam.append((f, degree))
    lo = {(a,b,p):v for a,b,p,v in rows("low", q)}
    hi = {(a,b,d):v for a,b,d,v in rows("high", q)}
    checks = 0
    for a in range(2,q+1):
        for b in range(2,a+1):
            for d in range(1,q+1):
                for p in range(2*a*b+1):
                    truth = violation(a,b,d,p)
                    assert (p <= hi[a,b,d]) == truth
                    if p<a*b and d<=a*b:
                        assert (d<=lo[a,b,p]) == truth
                    checks += 1
    direct = low = high = sorted_low = 0
    for f, fd in fam:
        for g, gd in fam:
            a,b=len(f),len(g)
            if a<b:
                continue
            p=max(b*x+a*y for x,y in zip(fd,gd))
            d=len({x|y for x in f for y in g})
            assert not violation(a,b,d,p), (f,g)
            direct += 1
            if p<a*b:
                low += 1
                sorted_low += tuple(sorted(fd)) == fd
            else:
                high += 1
    print("Families with at least two rows",len(fam),"table cases",checks)
    print("All labelled pairs counted with a >= b",direct,"low",low,"high",high)
    print("Low count with sorted first degrees",sorted_low)


if __name__ == "__main__":
    main()
