"""Exhaust the continuous two-order kernel inequality by rational rectangles."""
import json
import sys
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
from certify_exponent import archive
from verify_kernel import local_data

def certify(beta):
    data=json.loads(Path(__file__).with_name(sys.argv[2] if len(sys.argv)>2 else 'multipliers_dense.json').read_text())
    scale=10**6
    v,nu=Q(data['v'],scale),Q(data['nu'],scale)
    delta=Q(data.get('asym',0),scale)
    assert abs(delta)<=v-1
    knots=data['knots']
    sa,sb=(tuple(zip(knots,data[tag])) for tag in ('sa','sb'))
    cuts=[(Q(a,scale),Q(b,scale)) for a,b in zip(data['cuts'],data['eta']) if b]
    assert min(data['sa']+data['sb']+data['eta'])>=0 and (archive.RATIO-2)**2<5 and 1<v<2
    archive.prepare()
    archive.tighter_lines()
    lib=archive.original
    lib.ELL=list(map(Q,data['ell']))
    lib.coeffs.cache_clear()
    # For q <= 1/2, h(q)/q decreases. The global c*q line suffices on this interval.
    assert all(c+2*ell*lib.entropy(Q(1,2)).lo>=lib.C for c,ell in lib.coeffs())
    @lru_cache(None)
    def envelopes(lo,hi):
        a=(lo+hi)/2
        slope,off,h1,h0,ma,ba=local_data(lo,hi,sa)
        *_,mb,bb=local_data(lo,hi,sb)
        ends=[(x,h1*x+h0*(1-x),ma*x+ba,mb*x+bb) for x in (lo,hi)]
        return slope,off,(ends[0][1]+ends[1][1])/2,ends
    def gap(lo,hi,p,q,sign,rev):
        a=(lo+hi)/2; r=(p+q)/2
        j,k=(r,1) if rev else (1,r)
        eta=sum(w for cut,w in cuts if cut<=lo) if sign>0 else 0
        s,b,H,ends=envelopes(lo,hi)
        # Each triple represents a globally valid bound at every corner.
        AA=[(s,b,0)]+[(c,0,l) for c,l in lib.coeffs()]
        BB=[(-lib.C,lib.C,0)]+[(-c,c,l) for c,l in lib.coeffs()]
        sa0,ba0,ea=min(AA,key=lambda z:z[0]*a+z[1]+z[2]*j*H)
        sb0,bb0,eb=min(BB,key=lambda z:z[0]*a+z[1]+z[2]*k*H)
        A=sa0*a+ba0+ea*j*H; B=sb0*a+bb0+eb*k*H
        d=sign*delta
        y=max(Q(1,10**7),lib.root(k*B/(j*A)),eta*archive.RATIO-(v-1+d))
        ca=v-1+d-eta*archive.RATIO+y; cb=v-1-d+1/y
        assert min(ca,cb)>=0
        values=[]
        for x,H,sA,sB in ends:
            for z in (p,q):
                j,k=(z,1) if rev else (1,z)
                A=sa0*x+ba0+ea*j*H; B=sb0*x+bb0+eb*k*H
                values.append((1+z)/beta+(sign*nu-(2-v)*(2*x-1))*(j-k)
                              +d*(2*x-1)*(j+k)+sign*(sA*j+sB*k)-eta*j-ca*j*A-cb*k*B)
        return min(values)
    splits=sorted({Q(x,100) for x in knots}|{a for a,w in cuts})
    for sign in (-1,1):
        for rev in (False,True):
            todo=[(a,b,Q(0),Q(1),0) for a,b in zip(splits,splits[1:])]
            leaves=depth=0; margin=Q(1)
            while todo:
                a,b,p,q,d=todo.pop()
                val=gap(a,b,p,q,sign,rev)
                if val>0:
                    leaves+=1; depth=max(depth,d); margin=min(margin,val)
                elif d>=36:
                    raise ArithmeticError((a,b,p,q,sign,rev,val))
                elif 3*(b-a)>=(q-p):
                    m=(a+b)/2; todo.extend([(a,m,p,q,d+1),(m,b,p,q,d+1)])
                else:
                    m=(p+q)/2; todo.extend([(a,b,p,m,d+1),(a,b,m,q,d+1)])
            print(sign,rev,leaves,depth,int(margin*10**12),flush=True)
    print('PASS beta',beta)
if __name__=='__main__':
    certify(Q(sys.argv[1]) if len(sys.argv)>1 else Q('2.7552'))
