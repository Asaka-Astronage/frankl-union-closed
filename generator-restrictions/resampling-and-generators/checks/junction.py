"""Note 36. Lower bounds for a low center and two assigned neighbors.
All entries are rational. No optimizers are used.
"""
from fractions import Fraction as Q
from pathlib import Path
from functools import cache
from itertools import combinations_with_replacement
import runpy
p=runpy.run_path(str(Path(__file__).with_name('four.py')))
nums,need,d,up,F,ent,report=[p[k] for k in ('nums','need','d','up','F','ent','report')]
logs=p['mod']['logs']
c=Q('.29');one=Q(1);h=one/2
@cache
def lg(k):return logs(Q(k))
@cache
def hb(k):
    return (0,0) if k==1 else tuple(lg(k)[i]-Q(k-1,k)*lg(k-1)[1-i] for i in (0,1))
@cache
def dm(a,B,R):
    w=1-a;t=a-c
    need(0<=t and w>=h and B>=0 and R>=0)
    def at(k,i):return w*lg(k)[i]+B/k+min(0,t*hb(k)[i]-R*Q(k-1,k))
    lo,hi=[min(at(k,i) for k in range(1,32)) for i in (0,1)]
    # For k >= 32 the expression is at least 5 w - R.
    need(5*w-R>=lo and 0<=lo<=hi)
    return lo,hi
# a range, B, B(1-b), D, g, x, P, M, R (a negative entry means 2(a-c)).
table=[
'.29 .29 2.50 .25 0 1 0 0 0 0',
'.29 .34 2.06 .29 .65 .64 .05 .19 0 -1',
'.34 .38 1.76 .29 1.04 .52 .10 .07 0 -1',
'.38 .42 1.35 .29 1.07 .37 .13 0 0 -1',
'.42 .47 1.17 .29 1.31 .25 .20 0 0 -1',
'.47 .50 1.03 .29 1.50 .45 .42 0 1.25 .26']
# Same, followed by U,V,Y. E means B(1-b) as above.
leafrows=[
'.29 .40 1.9 .9 1.1 .50 .11 0 0 -1 1.5 1 .25',
'.40 .50 1.3 1 1.6 .50 .27 0 .50 .28 1.8 .95 .1']
def rows(tab):
    last=c
    for row in tab:
        l,r,*values=nums(row)
        need(last==l<=r)
        for a in sorted({l,r}):
            v=values[:]
            if v[7]<0:v[7]=2*(a-c)
            yield (a,*v)
        last=r
    need(last==h)
def prepare(t):
    a,B,E,D,g,x,P,M,R=t[:9]
    need(0<=E<=B and 0<=g<=1 and min(D,x,P,M,R)>=0)
    u,uh=dm(a,B+D,R)
    l,lh=dm(a,B-E+D,R)
    m,mh=dm(a,B-E+g*D,R)
    d0=max(0,u-lh);d0h=uh-l;dh=lh-m
    if x:
        k=d(x,D+M)
        A=B+k-up(x,(1-g)*D+M)
        Ah=B+up(x,D+M)-d(x,(1-g)*D+M)
    else:
        need(M==D==0 and a==c)
        A=Ah=B;k=0
    need(Ah>=A>0)
    base=u+k-(Ah+d0h-R)/2-(dh+M)/4-x/a
    return base,A,d0,x/a,uh
def boost(t,s):
    a,B,E,D,g,x,P,M,R=t
    V=s[1]
    gap=max(0,d(c,E+V)-up(c/2,E)-up(c/2,V))
    # Gain when the first outside part is full, the second is not.
    return max(0,dm(a,B+D+gap,R)[0]-dm(a,B+D,R)[1])
def part(t,s):
    a,B,E,D,g,x,P,M,R=t
    base,A,_,v,_=prepare(t)
    r=d(c/2,B)
    T=D+r-up(c/2,E);Th=D+up(c/2,B)-d(c/2,E)
    A0=A+R+prepare(s)[2]
    T0=T+boost(s,t)
    need(x or A0>=T0)
    return base+r-Th/2-Q(3,2)+boost(t,s)/2+ent(A0,T0,one,h,v,P)
def leaf(t):
    a,B,E,D,g,x,P,M,R,U,V,Y=t
    base,A,d0,v,_=prepare(t)
    need(v>0 and min(U,V,Y)>=0)
    val=[]
    for i in (0,1):
        for j in (0,1):
            m=U*i+(B if not j else E)*(1+i)
            val.append(d(1-c,U+V*i)+V*(1-i)+d(c,m,2)+Y*j)
            if not i:val.append(U+V+m+Y*j)
    L=F(one,U+V+d0)-V/2
    return base+min(val)-(D+Y+U+V)/2-3+ent(A+R,D+Y,one,one,v,P,L)
def run():
    tests=[part(t,s)+part(s,t) for t,s in combinations_with_replacement(rows(table),2)]
    report('two nonleaves, '+str(len(tests))+' endpoint pairs',min(tests),Q('.0127'))
    tests=[leaf(t) for t in rows(leafrows)]
    report('leaf plus nonleaf, '+str(len(tests))+' endpoints',min(tests),Q('.038'))
    print('PASS')
if __name__=='__main__':run()
