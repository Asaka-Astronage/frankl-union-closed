"""Check the top-slice bound without assuming global block factorization."""
from collections import Counter
from functools import cache
from itertools import combinations
from math import log2, prod
from pathlib import Path
import sys

sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


@cache
def partitions(mask):
    if not mask:return [()]
    first=mask&-mask
    other=mask^first
    result=[]
    sub=other
    while True:
        result.extend((first|sub,)+p for p in partitions(other^sub))
        if not sub:break
        sub=(sub-1)&other
    return result


def test(n):
    top=(1<<n)-1
    need=sum(1<<(top^(1<<i)) for i in range(n))|1<<top
    counts=Counter()
    for mask,w,_ in (six() if n==6 else census(n)):
        if mask & need != need:continue
        f=rows(mask)
        fair=[1<<i for i in range(n) if 2*sum(r>>i&1 for r in f)==len(f)]
        if n==6 and len(fair)!=n:continue
        counts['full and all cosingletons']+=w
        for x,y in combinations(fair,2):
            a=sum(bool(r&x) and not r&y for r in f)
            h=sum(bool(r&x) and bool(r&y) for r in f)
            assert a*a<=h*2**(n-2)
            free=top^(x|y)
            s=free
            while True:
                fixed=x|y|s
                upper={r&~fixed for r in f if r&fixed==fixed}
                for parts in partitions(free^s):
                    if len(upper)!=prod(len({r&b for r in upper}) for b in parts):continue
                    counts['top slice product']+=w
                    lower=prod(b.bit_count()+1 for b in parts)
                    assert h>=len(upper)>=lower
                    if all(b.bit_count()<=5 for b in parts):
                        assert h**5>=6**((free^s).bit_count())
                    if h>lower:counts['strict']+=w
                    # Check if any other nonempty fixed word fails the same product test.
                    cells={}
                    for r in f:cells.setdefault(r&fixed,set()).add(r&~fixed)
                    if any(len(cell)<prod(len({r&b for r in cell}) for b in parts) for cell in cells.values()):
                        counts['top only']+=w
                if not s:break
                s=(s-1)&free
    print(n,dict(counts),flush=True)


if __name__=='__main__':
    for n in (3,4,5,6):test(n)
    g=log2(6)/5
    print('width 5: exponent',2*g/(1+g),'necessary exceptional points / log2(a)',4/3-2/(3*g))
