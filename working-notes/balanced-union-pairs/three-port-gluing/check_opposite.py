"""All labelled ordered pairs of nonempty union-closed supports on at most four private bits."""
from collections import defaultdict
from fractions import Fraction
from check_extremes import families


def test(k):
    groups=defaultdict(list)
    for f in families(k):
        frequencies=tuple(Fraction(sum(x>>j&1 for x in f),len(f)) for j in range(k))
        groups[frequencies].append(f)
    count=unequal=compress=critical=0
    best=None
    for probabilities,fs in groups.items():
        for a in fs:
            for b in groups.get(tuple(1-p for p in probabilities),()):
                count+=1
                unequal+=len(a)!=len(b)
                j=len({x|y for x in a for y in b})
                product=len(a)*len(b)
                compress+=j*j<product
                critical+=j**3<product
                if product>1:
                    ratio=Fraction(j*j, product)
                    if best is None or ratio<best:best=ratio
    print(k,'opposite pairs',count,'unequal lengths',unequal,'strict compression',compress,
          'critical',critical,'min J^2/(AB), AB>1',best)


if __name__=='__main__':
    for k in range(1,5):test(k)
