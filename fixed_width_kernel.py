"""Two-dimensional rational certificate using the same kernel in both budgets."""
from fractions import Fraction as Q
from functools import lru_cache
import fixed_width_fiber as original
from fixed_width_two_orders import prepare

BETA=Q(274,100)
V=Q(18653,10000)
NU=-Q(3225,100000)
RATIO=Q(4236,1000)
# Piecewise linear entropy transfer: (hundredths of a, millionths of shift).
SHIFTS=[(50,4000),(58,12000),(60,15500),(62,15000),(70,7700),(74,4500),
        (78,2000),(81,300),(83,0),(90,0),(94,4000),(100,12000)]
CUTS=[(Q(60,100),Q(135,1000)),(Q(62,100),Q(68,1000))]


@lru_cache(None)
def local_data(lo,hi,shifts):
    a=(lo+hi)/2
    slope,off=original.linear_upper(a)
    h1,h0=original.h_tangent(a)
    line=next(((x,s,y,t) for (x,s),(y,t) in zip(shifts,shifts[1:]) if Q(x,100)<=a<=Q(y,100)))
    x,s,y,t=line
    rate=Q(t-s,(y-x)*10000)
    return slope,off,h1,h0,rate,Q(s,10**6)-rate*Q(x,100)


def gap(lo,hi,rlo,rhi,late,reverse,beta,v,nu,shifts,cuts):
    a,r=(lo+hi)/2,(rlo+rhi)/2
    s,t,h1,h0,shift_rate,shift_constant=local_data(lo,hi,shifts)
    weight=sum(w for x,w in cuts if lo>=x) if late else Q(0)
    sign=1 if late else -1
    j,k=(r,Q(1)) if reverse else (Q(1),r)
    H=h1*a+h0*(1-a)
    linear_a=[(s,t,Q(0))]+[(c,Q(0),ell) for c,ell in original.coeffs()]
    linear_b=[(-original.C,original.C,Q(0))]+[(-c,c,ell) for c,ell in original.coeffs()]
    aa,ab,ac=min(linear_a,key=lambda p:p[0]*a+p[1]+p[2]*j*H)
    ba,bb,bc=min(linear_b,key=lambda p:p[0]*a+p[1]+p[2]*k*H)
    A=aa*a+ab+ac*j*H
    B=ba*a+bb+bc*k*H
    y=max(Q(1,10**7),original.root(k*B/(j*A)))
    # Apply Young to the actual kernel norms before replacing their squares by upper bounds.
    y=max(y,weight*RATIO-(v-1))
    ca=v-1-weight*RATIO+y
    cb=v-1+1/y
    assert ca>=0
    worst=Q(1)
    for x in (lo,hi):
        H=h1*x+h0*(1-x)
        d=sign*nu-(2-v)*(2*x-1)
        for z in (rlo,rhi):
            j,k=(z,Q(1)) if reverse else (Q(1),z)
            A=aa*x+ab+ac*j*H
            B=ba*x+bb+bc*k*H
            val=(1+z)/beta+d*(j-k)+sign*(shift_rate*x+shift_constant)*j-weight*j-ca*j*A-cb*k*B
            worst=min(worst,val)
    return worst


def verify(beta=BETA,v=V,nu=NU,shifts=SHIFTS,cuts=CUTS):
    shifts=tuple(shifts)
    starts=sorted({Q(x,100) for x,_ in shifts}|{x for x,_ in cuts}|{Q(1)})
    total=0
    minimum=Q(1)
    for late in (False,True):
        for reverse in (False,True):
            pending=[(a,b,Q(0),Q(1),0) for a,b in zip(starts,starts[1:])]
            leaves,deepest,margin=0,0,Q(1)
            while pending:
                a,b,r,s,d=pending.pop()
                low=gap(a,b,r,s,late,reverse,beta,v,nu,shifts,cuts)
                if low>0:
                    leaves+=1; deepest=max(deepest,d);margin=min(margin,low)
                    continue
                if d>=34:
                    raise ValueError(('unresolved',late,reverse,a,b,r,s,low))
                if 3*(b-a)>=s-r:
                    m=(a+b)/2
                    pending.extend([(a,m,r,s,d+1),(m,b,r,s,d+1)])
                else:
                    m=(r+s)/2
                    pending.extend([(a,b,r,m,d+1),(a,b,m,s,d+1)])
            total+=leaves
            minimum=min(minimum,margin)
            print('late,reverse / rectangles,depth / floor(1e12 margin):',late,reverse,leaves,deepest,(10**12*margin).__floor__(),flush=True)
    print('total rectangles',total)
    return minimum


if __name__=='__main__':
    assert (RATIO-2)**2<5
    prepare()
    print('entropy upper slopes',original.coeffs())
    verify()
    print('PASS beta',BETA)
