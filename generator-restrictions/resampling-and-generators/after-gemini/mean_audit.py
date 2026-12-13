"""Cross-check Note 46 separately. Uses Decimal.ln with outward bracketing
and a single supporting line per segment, chosen near the stationary point.
No import from move.py. Only the eight integer triples are shared.
"""
import ast, math, hashlib, sys
from decimal import Decimal, localcontext
from fractions import Fraction as R
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
TREE=ast.parse((HERE/'move.py').read_text())
TRIPLES=next(ast.literal_eval(st.value) for st in TREE.body
             if isinstance(st,ast.Assign) and getattr(st.targets[0],'id',None)=='PLANES')
Y=R(11966729,20000000)
gap=R(29917,50000)-Y
price=1+R(191,250)+R(11,500)*(1+R(17,20))+R(1,100000000)

@lru_cache(None)
def minuslog(x):
    with localcontext() as ctx:
        ctx.prec=65
        # The probability is rational. Enclose it first, then apply
        # monotonicity and directed neighbors around the rounded logarithm.
        y=Decimal(x.numerator)/Decimal(x.denominator)
        return (-R(y.next_plus().ln().next_plus()),
                -R(y.next_minus().ln().next_minus()))

def lower(x):
    if x==0 or x==1:return R(0)
    return x*minuslog(x)[0]+(1-x)*minuslog(1-x)[0]

def check_line(l,r,ul,ur,coeff):
    a,b,c=coeff
    if c>=0:
        for x,z in ((l,ul),(r,ur)):
            assert a+b*x+c*lower(x) >= z
    else:
        slope=(ur-ul)/(r-l)
        # This float only suggests where to take the tangent to h.
        t=float((slope-b)/c)
        seed=1/(1+math.exp(max(-35,min(35,t))))
        x0=min(r,max(l,R(round(seed*10**14),10**14)))
        x0=max(R(1,10**14),min(1-R(1,10**14),x0))
        left=minuslog(1-x0)[1]
        right=minuslog(x0)[1]
        for x,z in ((l,ul),(r,ur)):
            assert a+b*x+c*((1-x)*left+x*right)>=z,(x,z,coeff)

def run(path):
    raw=path.read_bytes()
    assert hashlib.sha256(raw).hexdigest()=='f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb'
    data=list(map(int,raw.split()))
    ptr=0
    def get():
        nonlocal ptr
        ptr+=1
        return data[ptr-1]
    def many(k,scale=10**10):
        return [R(get(),scale) for _ in range(k)]
    def lin():
        return [R(0)]+many(len(idx))+[R(0)]
    def poly(e):
        a,b,c,d,f,g=coeff
        return a+Y*(2*b+c*Y)+e*(2*d+2*f*Y+g*e-price)
    low=[]
    high=[]
    count=0
    grid=many(get(),10**8)
    sig=many(get(),10**8)
    assert len(grid)==len(sig)
    idx=[get() for _ in range(get())]
    for _ in range(get()):
        l,r,trial=many(3,10**8)
        coeff=many(6)
        a,b,c,d=many(4)
        v=many(len(idx))
        ptr+=2*len(grid)
        M=max([0]+[math.ceil(t/lower(grid[j])) for j,t in zip(idx,v)])
        assert coeff[-1]<=0 and d<=0
        for e in (R(1,4000),R(183,500)):
            for u in (l,r):
                low.append((poly(e)+u*(2*a+2*b*Y+2*c*e+d*u))/e-2*M*gap)
    prev=366
    for level in range(get()):
        grid=many(get(),10**8)
        rho=get()
        assert rho==[0,0,11500000,22000000][level]
        for _ in range(get()):
            left,right=get(),get()
            assert left==prev and right>left
            prev=right
            l,r=R(left,1000),R(right,1000)
            ptr+=2*len(grid)
            idx=[get() for _ in range(get())]
            coeff=many(6)
            W,plus,minus=lin(),lin(),lin()
            assert min(plus+minus)>=0 and coeff[-1]<=0
            knots=[R(0)]+[grid[k] for k in idx]+[R(1)]
            for end,T in enumerate([minus,plus]):
                e=[l,r][end]
                if left in TRIPLES:
                    # Use the opposite sign from the correction in (3).
                    vals=[w-z*(r-l)/gap for w,z in zip(W,T)]
                    abc=[R(k,10**6) for k in TRIPLES[left][end]]
                    for j in range(1,len(knots)):
                        check_line(knots[j-1],knots[j],vals[j-1],vals[j],abc)
                        count+=1
                    a,b,c=abc
                    loss=max(a+b*Y+c*u for u in (l,r))
                else:
                    loss=max(W)
                high.append(((poly(e)-2*gap*loss)/e,left,end))
        ptr+=14*sum(range(len(grid)))
    assert ptr==len(data) and prev==674 and count==896
    assert len(low)==92 and len(high)==68 and min(low)>R(1,5000)
    assert min(high)==(R(5255115009416691,800000000000000000000000),600,0)
    print('PASS 92 lower and 68 upper endpoints, 896 segments')
    print('minimum upper-band surplus',*min(high))
    print('low-band surplus > 1/5000 after rounding every M up to an integer')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    run(Path(sys.argv[1]) if len(sys.argv)>1 else Path('weights.txt'))
