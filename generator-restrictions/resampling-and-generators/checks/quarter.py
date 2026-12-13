"""Note 19, exact integer replay for an external coordinate charged at 1/4."""
from fractions import Fraction as Q
from itertools import product
from functools import cache
def check(ok,*data):
    if not ok:raise ArithmeticError(data)

S=1<<32
@cache
def cube(v):
    n=(v.numerator*S**3)//v.denominator
    a=0;b=1<<((n.bit_length()+2)//3)
    while a+1<b:
        t=(a+b)//2
        if t**3<=n:a=t
        else:b=t
    check(a**3*v.denominator<=v.numerator*S**3<b**3*v.denominator)
    return a if a**3*v.denominator==v.numerator*S**3 else (a,b)

def upper(x):
    y=cube(Q(x));return y if isinstance(y,int) else y[1]
def lower(x):
    y=cube(Q(x));return y if isinstance(y,int) else y[0]

def single(mode,a,b,c):
    def value(i,j):
        if mode=='triangle':return b**(i+j+h)
        if mode=='private' and not h and i+j==2:return b
        return b**i*c**j
    if mode=='triangle':check((a*b*b)**9>=2**16)
    if mode=='mixed':check(a**18*b**12*c**9>=2**32)
    if mode=='private':check((a*b)**9>=2**16)
    check(a*b*c*(b if mode=='triangle' else 1)<=8)
    count=0
    for i0,j0,h in product(range(2),repeat=3):
        if mode=='mixed' and h:continue
        if mode=='private' and h and i0+j0!=2:continue
        base=1+i0+j0+h
        states={base:value(i0,j0)}
        for k in range(base,512):
            if k not in states:continue
            count+=1
            check(states[k]**3<=k**4,mode,i0,j0,h,k)
            for i,j in product(range(2),repeat=2):
                if mode=='mixed' and j>j0:continue
                if mode=='private' and (i>i0 or j>j0):continue
                m=k+1+i+j
                states[m]=max(states.get(m,0),states[k]+a*value(i,j))
    print('no additional low coordinate',mode,'states',count,flush=True)

def step(z,base,items,d):
    # items = (cost, scaled upper bound on added weight).
    # Increase z until offset d, allowing the final jump to cross d.
    dp={0:base}
    for a in range(d):
        if a not in dp:continue
        for v,w in items:
            dp[a+v]=max(dp.get(a+v,0),dp[a]+w)
    for n,t in dp.items():
        check(t<=lower((z+n)**4),'sum',z,n,t/S)
    for v,w in items:
        check(w+upper((z+d)**4)<=lower((z+d+v)**4),'increment',z,d,v,w/S)
    return len(dp),len(items)

def mixed():
    A,B,F,G=Q(37,25),Q(59,20),Q(287,200),Q(43,25)
    check((A*F)**9*B**4>=2**16 and G**2>=F**3)
    check((A*F)**3*(G*B)**2 < Q(20,3)**3)
    count=sizes=0
    for k in range(124):
        for m,i,j in product(range(k+1),range(2),range(2)):
            z=1+k+m+int(i or j)
            if z>=125:continue
            P=upper(F**(3*i)*(G**j+B*(k+(G-1)*m))**2)
            items=[]
            for r in range(k+1):
                if z*(1+r)>=125:break
                for f in range(2):
                    v=1+r+f
                    if z*v>=125:continue
                    R=upper((A*F**f)**3*(G**j+B*(r+(G-1)*min(r,m)))**2)
                    items.append((v,R))
            a,b=step(z,P,items,3);count+=a;sizes+=b
    print('one additional low coordinate',count,'sum states',sizes,'increments',flush=True)

def two():
    A=Q(1519,1000);B=Q(5,2)
    check(A**9*B**8>=4**8)
    check((Q(3,4)*A)**3*B**4*11**2<=21**3)
    for k in range(20):
        check(A**3*(1+B*k/2)**4<=(Q(20,3)*(k+1))**3)
    count=sizes=0
    for z in range(1,125):
        for k0 in range(z):
            m0=z-1-k0
            if 4*m0>k0**2:continue
            P=upper((1+B*k0+B*B*m0)**2)
            items=[]
            for k in range(min(k0+1,20)):
                for m in range(min(k*k//4,m0)+1):
                    R=upper(A**3*(1+B*k+B*B*m)**2)
                    items.append((1+k,R))
            a,b=step(z,P,items,5);count+=a;sizes+=b
    print('two additional low coordinates',count,'sum states',sizes,'increments',flush=True)
if __name__=='__main__':
    single('private',Q(3,2),Q(23,10),Q(23,10))
    single('triangle',Q(6,5),Q(17,10),Q(17,10))
    single('mixed',Q(73,50),Q(11,5),Q(193,100))
    mixed()
    two()
    print('PASS')
