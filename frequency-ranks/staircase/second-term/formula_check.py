# R = C Σ_{T≠∅} 2^{-|B_T|},  D_i = C Σ_{T∋i} 2^{-|B_T|} を総当たりと照合
import itertools, random
from fractions import Fraction
def brute(h,Bs):
    s=len(Bs); R=0; D=[0]*s
    for A in range(1<<h):
        us=[i for i,b in enumerate(Bs) if A&b==b]; u=len(us)
        R+=2**u-1
        for i in us: D[i]+=2**(u-1)
    return R,D
def formula(h,Bs):
    s=len(Bs); C=1<<h; R=Fraction(0); D=[Fraction(0)]*s
    for t in range(1,s+1):
        for T in itertools.combinations(range(s),t):
            U=0
            for i in T: U|=Bs[i]
            w=Fraction(1,2**bin(U).count('1'))
            R+=w
            for i in T: D[i]+=w
    return R*C,[d*C for d in D]
random.seed(7); ok=0
for trial in range(300):
    h=random.randint(3,9); s=random.randint(1,6)
    Bs=[random.getrandbits(h)&random.getrandbits(h) for _ in range(s)]
    a=brute(h,Bs); b=formula(h,Bs)
    assert a[0]==b[0] and all(x==y for x,y in zip(a[1],b[1])),(h,Bs,a,b)
    ok+=1
print("formula OK on",ok,"random instances")
