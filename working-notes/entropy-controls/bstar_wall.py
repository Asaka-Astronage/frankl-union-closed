# Sub-problem b*(k): how far can ANY coupling of ANY number of samples push the
# entropy multiplier used in the independent-sample frequency bound?
# One-coordinate cap: union bit has entropy <= log 2, input bit (constant rate t) has e(t).
# So within "one-letter multiplier" arguments  Lambda <= log2/e(t).  We recompute the
# 'new' column (independent r samples) in floating point and compare with the cap.
# Floating point only: this is a sanity estimate, not a certificate.
import math
def e(p): return 0.0 if p<=0 or p>=1 else -p*math.log(p)-(1-p)*math.log(1-p)
def tau(r):
    lo,hi=0.0,1.0
    for _ in range(200):
        m=(lo+hi)/2
        if (1-m)**r>m: lo=m
        else: hi=m
    return lo
def kappa(r,t):
    tr=tau(r)
    return e((1-t)**r)/e(t) if t<=tr else ((1-t)/(1-tr))**(r-1)
def m_lower(k,b):
    h=k-1; C=2**h; best=None
    for s in range(2,C+b+5):
        den=b*(s-1)-C-1
        if den<=0: continue
        d=s*(s-1)-(s-2)*2**(s-1)-1
        rhs=b*(1-d)
        x=max(0, rhs//den+1) if rhs>=0 else 0
        M=max(2**s-1,((C+b+1)*(b+x))//b+1)
        if 2**s-1>2**(h+b+1) and best is not None: break
        best=M if best is None else min(best,M)
    return best
def excluded(k,b,Lam):
    h=k-1; C=2**h
    if Lam<=1: return False
    m=m_lower(k,b)
    if m is None: return True
    if m>2**(h+b): return True
    V=Lam*C*math.log(C)/(C-1)
    return (Lam-1)*math.log(m) > V-1-math.log(V)
def bound(k,mode):
    b=1
    while True:
        h=k-1; C=2**h; t=b/(C+b+1)
        if mode=="indep": Lam=max(kappa(r,t) for r in range(2,60))
        elif mode=="two":  # iterated two-sample telescopes to powers of two
            Lam=max(kappa(r,t) for r in (2,4,8,16,32))
        else: Lam=math.log(2)/e(t)
        if not excluded(k,b,Lam): return b,t,Lam
        b+=1
        if b>5000: return None
print("k  indep-r(new col.)  cap log2/e(t)   [t, Lambda at first non-excluded b]")
for k in range(5,15):
    a=bound(k,"indep"); c=bound(k,"cap")
    print(k,a[0],c[0]," indep t=%.5f L=%.5f | cap t=%.5f L=%.5f"%(a[1],a[2],c[1],c[2]))
