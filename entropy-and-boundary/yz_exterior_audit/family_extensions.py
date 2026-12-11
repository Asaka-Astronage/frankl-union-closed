"""Direct single-site inequalities, using the literal four-atom B/B switch problem."""
from functools import lru_cache
from itertools import product
import numpy as np
from math import log
from scipy.special import xlogy
def entropy(p):return -xlogy(p,p)-xlogy(1-p,1-p)
def step(x):return max((v for z,v in zip([.5,.55,.59,.62,.66,.69,.708],[.2,.32,.43,.50,.75,.90,1]) if x>=z),default=0)
@lru_cache(maxsize=4000)
def endpoint(x,y):
    # Inputs represent omission probabilities.
    if x in (0,1) or y in (0,1):return 0.
    law=np.array([x*y,x*(1-y),(1-x)*y,(1-x)*(1-y)])
    t=np.array([0,1,1,1])
    first=np.array([0,0,1,1]);second=np.array([0,1,0,1])
    pT=np.where(t,1-x*y,x*y)
    choices=[]
    for i,o,r in [(first,second,x),(second,first,y)]:
        ct=np.where(o,1,np.where(i,1-r,r))
        choices.append([np.zeros(4),np.log(ct/pT),np.log(ct/np.where(i,1-r,r))])
    values=[]
    for i,j in product(range(3),repeat=2):
        score=choices[0][i]+choices[1][j]
        prices=[np.dot(law,np.exp(score-choices[0][l]-choices[1][m])) for l in ([1,2] if i else [0]) for m in ([1,2] if j else [0])]
        values.append(np.dot(law,score)-log(max(prices)))
    return max(values)
def independent_gate(q):
    g=np.sqrt(entropy(q*q))
    return max(np.mean(g*(q>=t))**2+np.mean(g*(q<t))**2/max(1e-100,1-np.mean(q*(q>=t))) for t in [*np.unique(q),2])
def site_checks(q,m,e,di,tier,selected,check):
    gate=independent_gate(q)
    vals,num=np.unique(q,return_counts=True)
    end=0.
    for x,nx in zip(vals,num):
        for y,ny in zip(vals,num):
            jp=endpoint(x,y);end+=jp*nx*ny/len(q)**2
            kernel=x*entropy(y)+y*entropy(x)-entropy(x*y)
            check('S11 affine pointwise',.1898*np.sqrt(entropy(x*x)*entropy(y*y))+.1259*jp-kernel)
            check('B2 band support',jp-2*step(x)*step(y)*np.sqrt((1-x)*(1-y)*entropy(x)*entropy(y)))
    f=np.sqrt(np.maximum(0,2*q*entropy(q)-entropy(q*q)))
    check('B2 Gram bound',f.mean()**2-di)
    check('B2 D nonnegative',di)
    if m>=.61 and e<=.09:check('S15 first tier',.192*gate-di)
    if m>=.61120 and tier in (1,2):
        omega=.21576 if tier==1 else .215668
        source=.61135 if tier==1 else .61128
        check('B2 transported D/P tier '+str(tier),omega*max(1,(1-m)/(1-source))*gate-di)
    if m>=.61120 and tier<=2:
        em=0 if tier==0 else end
        val=2*(9.55+.12875*(1-.2224)/.2224+.12875)*(m-.6112)*e+2.12392*gate-(9.55+.12875*(1-.2224)/.2224)*di+.12875*em+.97*selected[0]
        if tier==0:target=.20388892*gate
        elif m>=.61230:target=(.00397453 if tier==1 else .00480046)*gate
        else:target=.0000040593 if tier==1 else .000012375161
        check('B2 site payment tier '+str(tier),val-target)
    return end,gate
