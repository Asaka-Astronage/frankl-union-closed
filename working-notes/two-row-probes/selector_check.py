"""An independent row expansion for the construction with a least 11 row."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def predicted(s, copies, ell):
    zero = 3**s - 2**(s+1) + 1
    d = s*copies + 3**s - 2**s - s
    observed_core = Q(1,2) + Q(copies+3**(s-1)-1,6*d)
    flag = Q(6*copies+2*(2**(s-1)-1)+4*(3**(s-1)-1),6*d)
    influence = Q(comb(ell-1,ell//2),2**(ell-1))
    nonzero = 6*d-4*zero
    # Each raw tag is absent at exactly one positive singleton row (weight 6).
    bias = (nonzero-12)*influence/(12*d)
    cube_zero = zero.bit_count()==1
    upper = Q(1,2) + bias + (0 if cube_zero else Q(2*zero,6*d))
    return d, observed_core, flag, upper


def rows(s, copies, ell):
    tags = s*(copies-1)
    assert ell%2 and tags and 2**tags >= 3**s-2**(s+1)+1
    unit=1<<((ell-1)*tags)
    nphys=tags*ell
    zero=3**s-2**(s+1)+1
    size0=zero*unit
    flagall=(1<<s)-1
    tagall=(1<<tags)-1
    classes=Counter()
    members=set()
    for bits in range(1<<nphys):
        decoded=sum(( ((bits>>(i*ell))&((1<<ell)-1)).bit_count()>ell//2 )<<i
                    for i in range(tags))
        for flags in range(1<<s):
            if not flags:
                permitted = bits<size0 if zero.bit_count()==1 else (
                    bits==0 or bits>(1<<nphys)-size0)
            else:
                missing=tagall^decoded
                permitted=not missing or (missing.bit_count()==flags.bit_count()==1 and
                                          (missing.bit_length()-1)//(copies-1)==flags.bit_length()-1)
            if not permitted:
                continue
            ext=(flags|(bits<<s)) << (2+2*s)
            classes[flags]+=1
            members.update((ext,ext|((1<<(2+2*s))-1)))
            for selected in range(1<<s):
                if selected & ~flags: continue
                members.update((ext|1|(flagall<<(2+s))|(selected<<2),
                                ext|2|(flagall<<2)|(selected<<(2+s))))
    return members,classes,unit


def run():
    for s,n,ell in ((2,2,1),(2,2,3),(3,3,1),(2,2,7)):
        f,h,unit=rows(s,n,ell)
        d,core,flag,upper=predicted(s,n,ell)
        assert len(f)==6*d*unit
        assert Counter(x%4 for x in f)=={0:d*unit,1:2*d*unit,2:2*d*unit,3:d*unit}
        least=(1<<(2+2*s))-1
        assert least in f and all((x&least)==least for x in f if x%4==3)
        num=max(f).bit_length()
        counts=[Q(sum((x>>i)&1 for x in f),len(f)) for i in range(num)]
        assert counts[2:2+2*s]==[core]*(2*s)
        assert counts[2+2*s:2+3*s]==[flag]*s
        assert max(counts[2+3*s:])<=upper
        if len(f)<=1000:
            assert all(x|y in f for x,y in combinations(f,2))
        point=counts.index(max(counts))
        assert any(x^(1<<point) in f for x in f)
        if len(f)<1000:
            signatures={tuple(x>>i&1 for x in sorted(f)) for i in range(num)}
            assert len(signatures)==num
        else:
            assert all(any((x^(1<<j)) in f for x in f) for j in range(num))
        print('selectors: s,N,L,points,rows,Lambda_2,largest physical-tag frequency:',
              s,n,ell,num,len(f),max(counts),max(counts[2+3*s:]))
    for s in (2,3,5,8):
        n=10**6*(3**s)
        d,core,flag,upper=predicted(s,n,4001)
        assert max(core,flag,upper)==core
        print('large exact-count check: s, core frequency, limiting value:',s,core,Q(1,2)+Q(1,6*s))


if __name__=='__main__':
    run()
