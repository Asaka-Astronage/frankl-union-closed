"""Propose affine lower bounds and supporting lines using integer arithmetic."""
from decimal import Decimal, localcontext
from fractions import Fraction
from functools import lru_cache
from pathlib import Path
from math import isqrt
from collections import Counter
import json,hashlib
R=Path(__file__).resolve().parents[1]
D=json.loads((R/'inputs/frankl-38494648.json').read_text())
X=D['grid']; U=D['unit']; S=10**10; F=10**14
@lru_cache(None)
def phase(k):
    a=Fraction(D['amps'][k-1])
    with localcontext() as ctx:
        ctx.prec=90
        def val(x):
            q=Fraction(x,U); q=q*q+min((1-a)*q/a,1-q)**2
            if q==0 or q==1:return 0
            t=Decimal(q.numerator)/Decimal(q.denominator)
            h=-t*t.ln()-(1-t)*(1-t).ln()
            return isqrt(int(h*F)*F)
        return [val(x) for x in X]
@lru_cache(None)
def values(k):
    tag,*args=D['affines'][k]
    if tag=='zero':return [0]*len(X)
    if tag=='phase':
        ix,t=args;t=Fraction(t)
        return [int((S*(2*t*Fraction(v,F)-t*t))//1) for v in phase(ix)]
    ix,z=args;wire=D['finiteGlobal'][ix][1]
    return [(2*c*U-sum((a-b)**2 for a,b in zip(v,z)))*S//(U*U) for c,*v in zip(wire['c'],*wire['v'])]
def hull(Y):
    vs=[]
    for i in range(len(X)):
        while len(vs)>=2:
            a,b=vs[-2:]
            if (Y[b]-Y[a])*(X[i]-X[b]) < (Y[i]-Y[b])*(X[b]-X[a]):break
            vs.pop()
        vs.append(i)
    vals=Y.copy();lines=[None]*(len(X)-1)
    for a,b in zip(vs,vs[1:]):
        for i in range(a,b):
            vals[i]=Y[a]+(Y[b]-Y[a])*(X[i]-X[a])//(X[b]-X[a]);lines[i]=(a,b)
    return vals,lines
@lru_cache(None)
def witnesses(k,alts):
    base=values(k)
    hs=[hull([v-u for v,u in zip(values(a),base)]) for a in alts]+[([0]*len(X),[(0,140)]*140)]
    best=[max(range(len(hs)),key=lambda j:hs[j][0][i]) for i in range(len(X))]
    top=[hs[j][0][i] for i,j in enumerate(best)]
    err=[0]*len(X); picks=[]
    for i,(a,b) in enumerate(zip(best,best[1:])):
        dl=top[i]-hs[b][0][i]; dr=top[i+1]-hs[a][0][i+1]
        gap=min(dl,dr)
        err[i]=max(err[i],gap);err[i+1]=max(err[i+1],gap)
        q=b if dl<=dr else a
        l,r=hs[q][1][i]
        picks.append((alts[q],l,r) if q<len(alts) else (k,0,140))
    corr=[v-e for v,e in zip(top,err)]
    groups=[]
    for i,w in enumerate(picks):
        if i==0 or w!=picks[i-1]:groups.append((i,*w))
    return corr,groups

def main():
    from time import monotonic
    start=monotonic()
    rows=[(t,w) for t,w in D['leq'] if t[0]=='affineTail']
    used={}; freq=Counter(); tot=0; skips=0; arts=[]
    for (_,j,b,k,alts),v in rows:
        if j:
            rowkey=(k,tuple(alts))
            if rowkey not in used:
                corr,groups=witnesses(*rowkey)
                used[rowkey]=len(arts);arts.append((k,corr,groups));freq[len(groups)]+=1
                tot+=len(groups)
        else:skips+=1
    active=set([k for _,_,_,k,_ in (t for t,w in rows)]+[w[1] for k,c,g in arts for w in g])
    print('tail rows',len(rows),'unique corrections',len(arts),'no previous stage',skips,'distinct active witnesses',len(active),'groups',tot,'mean groups',tot/len(arts),'maximum',max(freq),'elapsed',monotonic()-start,flush=True)
    folder=R/'.work';folder.mkdir(exist_ok=True)
    (folder/'tail.json').write_text(json.dumps(dict(arts=arts,rows=[(j,b,k,used[(k,tuple(alts))] if j else -1,v) for (_,j,b,k,alts),v in rows]),separators=(',',':')))
if __name__=='__main__':main()
