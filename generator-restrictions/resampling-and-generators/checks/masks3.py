"""Integer certificate for the triangular entropy inequalities in Note 20.

The unit of every capitalized integer bound is 1/S. All comparisons
use integers. Transcendental functions are enclosed by rational bounds.
"""
from functools import cache
from math import isqrt
from itertools import product

S = 10**10
N = 24
J = range(3)

def check(t, *context):
    if not t:
        raise ArithmeticError(context)

def up(n, d):
    return -(-n // d)

@cache
def lnpart(a, b):
    # a/b in [1,2], v=(a-b)/(a+b). ln(a/b)=2*atanh(v)
    check(0 < b <= a <= 2*b)
    h, k = a-b, a+b
    t = sum((2*S*h**u)//(u*k**u) for u in range(1, 32, 2))
    # 16 downward roundings, 2*(1/3)^33/(1-1/9) < 1/S
    return t, t+17

LL, LU = lnpart(2,1)
check(2*S*9 < 8*3**33)
check(69*S < 100*LL and 10*LU < 7*S)

@cache
def lg(a, b):
    # log2(a/b) for a/b >= 1
    check(a >= b > 0)
    k = a.bit_length()-b.bit_length()
    k -= (a < (b << k))
    lo, hi = lnpart(a, b << k)
    return k*S+lo*S//LU, k*S+up(hi*S, LL)

@cache
def root(a, b):
    return isqrt(a*S*S//b)

def phi_step(a, b):
    # a,b are scaled lower bounds on weight and continuation.
    # Return a lower bound on a*(1-log2(1+2^(-b/a))).
    if not a or not b:
        return 0
    z = min(16*S, b*LL//a)
    v = r = S
    for j in range(1, 29):
        r = r*z//(j*S)
        v += r
    return a*(S-lg(v+S,v)[1])//S

@cache
def ent_phi(v):
    check(sum(v)==N)
    h = sum(a*lg(N,a)[0] for a in v if a)//N
    d = 5*S
    for a in reversed(v):
        w = sum(root(a*b,N*N) for b in v)
        d = phi_step(w, d)
    return h+d

def grid():
    for a in range(N):
        for b in range(N-a):
            c=N-a-b
            p,q=(a+1,b,c-1),(a,b+1,c-1)
            yield ((a,b,c),p,q)
            if c>=2:
                yield ((a+1,b+1,c-2),p,q)

def models():
    # r entries are multiplied by 24. k->j means I_{kj}.
    for t in product((0,1), repeat=3):
        ba, ca, cb = t
        if ba and cb and not ca:   # core inclusion is transitive
            continue
        aa = 15 if ca and cb else 18
        r = ((0,6,6),(18 if ba else 12,0,6),
             (aa if ca else 12,aa if cb else 12,0))
        # Use each private part at most once.
        p = [(1,0)]*ba + ([(2,0)] if ca else [(2,1)]*cb)
        yield 'distinct '+' '.join(map(str,t)),r,p
    for u,v in [(12,12),(18,12),(16,16)]:
        r=((0,6,6),(6,0,u),(6,v,0))
        p=[(1,2)]*(u>12)+[(2,1)]*(v>12)
        yield f'tie {u}/24 {v}/24',r,p

def coeff(m, r, j):
    # Tangent to Q + sum of homogeneous binary entropies at the centroid.
    q=sum(root(a,m[j])+1 for a in m)
    g=0
    for k in J:
        if k!=j:
            a,b=m[j]*r[k][j],m[k]*r[j][k]
            g+=r[k][j]*lg(a+b,a)[1]
    return q+up(g,24)

def certificate(tri,r,p):
    m=tuple(map(sum,zip(*tri)))
    grad=[coeff(m,r,j) for j in J]
    for v in tri:
        # product interpolation error <= 1/(4*N^2)
        priv = 41*S*sum((24-r[k][j])*(4*v[j]*v[k]-1)
                          for k,j in p)//(100*24*4*N*N)
        cost = up(sum(a*b for a,b in zip(grad,v)), N)
        yield 3*S+ent_phi(v)-cost+priv

def block_constants():
    # phi(1,1,1) and the slope for the private term
    check(lg(256,225)[0]*100 > 18*S)
    check(lg(2*S+LL,2*S)[0]*100 > 41*S)
    def above(a,d=1):
        check(a*100 >= 164*S*d, a,d)
    above(5*S+lg(3,1)[0],4)
    above(3*lg(3,1)[0]+2*S,4)
    above(3*lg(3,1)[0]+4*lg(3,2)[0],4)
    above(9*lg(3,1)[0]+8*lg(7,4)[0],12)
    above(15*S+8*lg(5,3)[0],12)
    print('block constants passed')

def main():
    block_constants()
    total=0
    for name,r,p in models():
        n=0; val=10*S
        check(len({k for k,j in p})==len(p))
        for tri in grid():
            for k in certificate(tri,r,p):
                val=min(k,val);n+=1
                check(k>S,name,tri,k)
        check(n==3*N*N)
        print(name, 'checks', n,'lower bound',str(val//S)+'.'+str(val%S).zfill(10))
        total+=n
    print('PASS', total, 'vertex tests, N =',N)
if __name__=='__main__':
    main()
