"""Directed witnesses and brackets for sharp zero/live deletion obstructions."""
from intervals import Dec,I,h,ln


def at(p,q):
    s=1-I(p)
    b=s/q
    return b*h(q),b*b*h(q*q)


def compare(p,e):
    lo,hi=Dec('.8'),Dec('.90')
    e=Dec(e)
    for _ in range(65):
        mid=(lo+hi)/2
        estimate=at(p,I(mid))[0]
        if estimate.lo>e:lo=mid
        elif estimate.hi<e:hi=mid
        else:raise ArithmeticError("increase arithmetic precision")
    ent,u=at(p,I(lo,hi))
    return u/I(e)


if __name__=="__main__":
    for e,pl,pr in (('.295','.39209651143','.39209651146'),('.350','.38890046911','.38890046914')):
        l=compare(pl,e);r=compare(pr,e)
        assert l.lo>1 and r.hi<1
        print("cutoff, root bracket, ratios",e,pl,pr,l,r)
    e,u=at('.395',I('.854'))
    print("rational witness e,u,u/e",e,u,u/e)
    assert e.hi<Dec('.295') and u.hi<e.lo
