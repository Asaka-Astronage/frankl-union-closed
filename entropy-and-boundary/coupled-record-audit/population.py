"""Paired-order restrictions on the population of hidden records.
Analytical bounds, cross-check the binomial calculation in double precision.
"""
from math import sqrt,log,comb,exp
from scipy.stats import binom
from records import h,kl,row
m=.610895; cut=.541116
gap=.10
print('pointwise h, G vs X bit KL',h(m),kl(m*m,m))
for q in [.6845,.8554,.6873,.85236]:
    print('q, e, h(m)-e',q,row(m,q)[2],h(m)-row(m,q)[2])
    assert h(m)-row(m,q)[2]>gap
print('mass fixed pattern',cut**8*(1-cut)**8/(81*comb(80,64)))
# If prior u close to 1, early t=cut*u and late t=1-(1-cut)*u.
# KL<=Bernoulli chi squared, Pinsker, p_l(1-p_l)>=.18 for u>=.8.
# TV <= sqrt((n-1)/.36)*(1-u).
# Nested nonnegative entropy drop bounded by log 2 times TV.
print('n; rigorous formula for missing mass, numerical binomial TV at window midpoint, per-site R lower if m as given')
for n in [2,4,8,16,64,512,4096,65536,10**6,10**9]:
    w=min(.2,.6*gap/(log(2)*sqrt(n-1)))
    u=1-w/2
    a,b=cut*u,1-(1-cut)*u
    # LR threshold
    k=int((n-1)*log((1-a)/(1-b))/log(b*(1-a)/(a*(1-b))))
    tv=binom.cdf(k,n-1,a)-binom.cdf(k,n-1,b)
    assert tv*log(2)<gap/2+1e-7
    print(n,w/2,tv,kl(m*m,m)/n)
# Expected copied,late entropy drop on a two-bit chain and paired receiver lower
from itertools import product
for q in [.6845,.8554]:
    p={0:m,1:m/q-m,3:1-m/q}
    def entropy(law):return -sum(a*log(a) for a in law.values() if a)
    def proj(law,mask):return {x:sum(w for y,w in law.items() if y&mask==x) for x in {y&mask for y in law}}
    G={z:sum(p[x]*p[y] for x,y in product(p,repeat=2) if x|y==z) for z in p}
    D=sum(G[x]*log(G[x]/p[x]) for x in p)
    for first in [1,2]:
        second=3-first
        cond=entropy(p)-entropy(proj(p,second))
        forder=entropy(proj(p,first))
        assert forder>=cond
        print('target bit mask',first,'q',q,'early and late averaged conditional entropies',
              forder-cut/2*(forder-cond),forder-(1+cut)/2*(forder-cond),
              'sum R (two-bit order)',D)
        assert D>=kl(m*m,m)-1e-12
# Choose independent global cut in [a,a+L]. The same panel must work at every cut.
# Use drop bound ln2 * (1-u)/(u L) and integrate positive part exactly
from math import log1p
for width in [.002,.01,.04,.10,.20,1.]:
    z=gap*width/log(2)
    print('random cut width, uniform missing fraction (all n)',width,1-log1p(z)/z)
