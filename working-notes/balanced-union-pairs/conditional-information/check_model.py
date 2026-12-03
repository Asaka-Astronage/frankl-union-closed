"""Physical four-cell control before taking its three free private bits in product.
Only mixed closure and fairness on the multiplicity markers are relaxed.
"""
from itertools import product
from math import log2
from collections import Counter
from fractions import Fraction

P=31
c=32
R={13,14,15,*range(16,32)}
support={(p,1) for p in range(32)}|{(p,0) for p in R}
# Counts before the exceptional all-ones slot is reassigned in each private word.
base={p:(14 if p in sorted(R)[:9] else 13) if p in R else 0 for p in range(32)}
assert sum(base.values())==256
counts={}
for p in range(32):
    z=base[p]+int(p>=16)
    if z:
        counts[p,0]=z
    counts[p,1]=16-z
assert min(counts.values())>0
extra=sum(counts.values())-len(counts)
markers=((1<<(2*extra))-1)<<6


def make_side(offset):
    out=[]
    j=offset
    for (p,z),n in sorted(counts.items()):
        row=markers|p|z*c
        out.append(row)
        for _ in range(n-1):
            out.append(row ^ (1<<(6+j)))
            j+=1
    assert j==offset+extra
    return set(out)


a=make_side(0)
b=make_side(extra)
d={markers|c|p for p in range(32)}
h=d
for family in (a,b,d):
    assert all(x|y in family for x,y in product(family,repeat=2))
for family in (a,b):
    assert all(x|y in family for x,y in product(family,d))
    assert all(x|y in h for x,y in product(family,h))
    assert Counter(x&P for x in family)==Counter({p:16 for p in range(32)})
for bit in (1,2,4,8,16,c):
    assert sum(bool(x&bit) for cell in (d,a,b,h) for x in cell)==len(a)+len(h)
mix={x|y for x,y in product(a,b)}
assert mix=={markers|p|z*c for p,z in support}
assert all(x|y in mix for x in mix for y in a|b|d|mix)
assert sum(x|y not in h for x,y in product(a,b))==272**2

# Exhaust all subsets of R. Precompute the down-closure of every subfamily as a bit field.
words=sorted(R)
single=[sum(1<<u for u in range(32) if u|v==v) for v in words]
down=[0]*(1<<len(words))
for mask in range(1,len(down)):
    bit=mask & -mask
    down[mask]=down[mask^bit]|single[bit.bit_length()-1]
    assert 32*mask.bit_count()<=19*down[mask].bit_count()
    assert 51*mask.bit_count()<=32*down[mask].bit_count()

private=32*8
arm=len(a)*8
actual=len(mix)*8
split=Fraction(8*(32**2+19**2),32)
assert arm**2==private**3 and private<split<=actual
local_info=sum(n*log2(16/n) for n in counts.values())/512
print('before free factor D,A,B,H,mixed:',*[len(v) for v in (d,a,b,h,mix)],
      'extra points per arm',extra)
print('all designated degrees after free factor',arm+private,
      'auxiliary marker degree',2*(arm+private)-8)
print('conditional entropy of charged bit (t=1)',local_info)
print('nonempty subfamilies of 19 patterns',len(down)-1)
for t in (1,2,3,8):
    hsize,asize=private**t,arm**t
    # One slot per private word; half the private words shift this specified coordinate.
    assert 2*(asize//2-hsize//2)+2*hsize==asize+hsize
    assert (Fraction(51*19,32**2))**t<=1 and hsize<split**t<=actual**t
    print('tensor',t,'h',hsize,'a',asize,'split lower bound',split**t,
          'actual mixed',actual**t)

# A second control has exact half frequencies at *every* point in the proposed table.
# In each two-bit block P contains one representative of the diagonal in D.
def blocks(masks):
    ans={0}
    for j,choices in enumerate(masks):
        ans={x|(v<<(2*j)) for x in ans for v in choices}
    return ans

diag=(0,3)
cube=(0,1,2,3)
for t in (1,2):
    axes=2*t
    diagonal=blocks([diag]*axes)
    left=blocks([cube,diag]*t)
    right=blocks([diag,cube]*t)
    full=(1<<(2*axes))-1
    mix={x|y for x in left for y in right}
    assert mix==set(range(full+1))
    assert all(sum(bool(x&(1<<i)) for f in (diagonal,left,right,diagonal) for x in f)
               ==len(left)+len(diagonal) for i in range(2*axes))
    tests=0
    for picked in product((0,1),repeat=axes):
        p=sum(1<<(2*j+v) for j,v in enumerate(picked))
        tmask=full^p
        while True:
            tables=[]
            for f in (left,right,diagonal):
                groups={}
                for x in f:
                    groups.setdefault(x&tmask,set()).add(x&p)
                tables.append(groups)
            la,rb,candidate=tables
            best={}
            for i,a_patterns in la.items():
                for j,b_patterns in rb.items():
                    z=i|j
                    best[z]=max(best.get(z,0),len(a_patterns)*len(b_patterns))
            assert all(size==len(diagonal)*len(candidate[z]) for z,size in best.items())
            tests+=1
            if tmask==0:
                break
            tmask=(tmask-1)&(full^p)
    print('all-degree control',t,'D,H',len(diagonal),'arm',len(left),
          'actual mixed',len(mix),'cut choices',tests)
