"""Exact closed-form bounds for every fixed probing row."""
from fractions import Fraction as Q


def counts(kind, t, k, s):
    b = 2**k
    if kind == 'A':
        single = b
        m = t*b + 2**t-1-t + t*s
        d = m-b//2
        w = b + 2**(t-1)-1 + t*s-1
    else:
        single = b**(t-1)
        ordinary = (b+1)**t-b**t
        active = (b+1)**(t-1)
        m = ordinary+t*s
        d = (ordinary+active)//2 + t*s
        w = active + t*s-1
    return m, single, d, w


def bounds(kind, t, k, s, n, c):
    m, a, d, w = counts(kind,t,k,s)
    alpha, pd, pw = Q(a,m), Q(d,m), Q(w,m)
    if kind == 'A':
        good = (t-1)*alpha
        pos = max(Q(1), Q(n*t*k,s))/((n+1)*alpha)
        neg = 1-good + good*Q(k,k+s)
        upper_data = pd - (1-c)*good + (1-c)*max(pos,neg)
    else:
        pos = max(Q(1),Q(n*k,s))/(n*alpha)
        neg = Q(k,s)
        upper_data = pd - (1-c)*alpha*(1-max(pos,neg))
    return pd, pw, pos, neg, max(upper_data,pw/c)


if __name__ == '__main__':
    for kind,t,k,s,n,c in [('A',12,20,16384,80,Q(1,4)),('B',6,9,256,26,Q(34,100)),
                            ('B',12,8,1024,80,Q(1,4)),
                            ('B',64,12,8192,512,Q(1,4))]:
        p,w,plus,minus,upper = bounds(kind,t,k,s,n,c)
        assert w < p and upper < Q(1,2)
        print(kind,'t k s N c',t,k,s,n,c,'points',n*t*(s+k),
              'factor size',counts(kind,t,k,s)[0])
        for key,v in [('p*',p),('pW',w),('eta+',plus),('eta-',minus),('upper',upper)]:
            # An outward-rounded ceiling for the last displayed decimal.
            print(key, float(v), 'ceil times 10^9', -((-v.numerator*10**9)//v.denominator))
