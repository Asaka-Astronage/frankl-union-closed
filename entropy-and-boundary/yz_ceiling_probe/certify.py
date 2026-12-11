"""Directed upper bounds over continuous s for the three intercept LPs."""
from intervals import I,Dec,h,ln,ln2


def pieces(s):
    g=2*s-1
    D=ln2-h(s)
    d=h(s*s)-h(s)
    return g,D,d,d+g*D


def cover(lo,hi,ok):
    queue=[(Dec(lo),Dec(hi))]
    count=0
    while queue:
        a,b=queue.pop()
        if ok(I(a,b)):
            count+=1
        else:
            mid=(a+b)/2
            assert a<mid<b and b-a>Dec('1e-18'),(a,b)
            queue.extend(((a,mid),(mid,b)))
    return count


def bare(s,sign=False):
    g,D,d,bc=pieces(s)
    b=2*s*(1-s)
    top=h(s*s+b/4)
    bot=h(s*s+b/8)
    slope=8*(top-bot)
    star=g/(2*s)
    f=bot+(star-I('.125'))*slope-h(s)
    if sign:return f
    return (f.hi<0 and bc.hi<0 and (slope-2*s*D).lo>0 and (g*slope+2*s*d).hi<0)


def floor_upper(s,policy,pure=False):
    g,D,d,bc=pieces(s)
    if bc.hi>=0 and not pure:return False
    for j in ([2] if pure else [2,3,4]):
        a=I(1)/2**j
        # Last cell includes every j >= 4. The zero limit is harmless.
        if j==4:
            pool=h(s*s+2*a*s*(1-s))-h(s)
            bound=pool+g*D+(3*bc if policy=="charge" else 0)
        else:
            floor=(j-1)*(1+2*a) if policy=="charge" else h(a)/ln2
            pool=h(s*s+2*a*s*(1-s))-h(s)
            bound=pool+(g-2*s*a)*D+floor*bc
        if pure:return bound
        if bound.hi>=0:return False
    return True


def fixed(s):
    g,D,d,bc=pieces(s)
    a=I('.12875')
    B=I('9.55')+2*s*a/g-1
    f=sum(w*h(s*s+2*aa*s*(1-s)) for w,aa in ((I('.03'),I('.25')),(I('.97'),I('.125'))))-h(s)
    # theta*s+(1-theta)*s^2 simplifies at the author's cut.
    return f+B*d+I('9.55')*g*(h(I('.5')-I('.014')*s*(1-s))-h(s))


if __name__=="__main__":
    one=Dec(1)
    for name,low,high in (("bare",".41305186273",".41305186275"),
                          ("orientation",".40319596207",".40319596210"),
                          ("charge",".39739318587",".39739318590"),
                          ("fixed",".38886295489",".38886295492")):
        sl=one-Dec(low)
        sh=one-Dec(high)
        if name=="bare":
            val=bare(I(sl),True)
            blocks=cover(".5",sh,bare)
        elif name=="fixed":
            val=fixed(I(sl))
            blocks=cover(one-Dec(".41305186275"),sh,lambda s:fixed(s).hi<0)
        else:
            val=floor_upper(I(sl),name,True)
            blocks=cover(one-Dec(".41305186275"),sh,lambda s:floor_upper(s,name))
        assert val.lo>0
        print(name,"supremum bracket",low,high,"left witness",val,"global excluded boxes",blocks)
