"""Note 35, equal weights on stars with one or two spokes."""
from collections import Counter
from functools import cache
from itertools import product
from pathlib import Path
from fractions import Fraction as Q
import runpy
p=runpy.run_path(str(Path(__file__).with_name('stars.py')))
R,need,logs,scale,lamlog,chords=[p[x] for x in ('R','need','logs','scale','LAMS','chords')]
@cache
def addstars(k):
    if k==0:return {0:1}
    out=Counter()
    for i,r in [(0,5),(3,2),(6,1)]:
        for j,s in addstars(k-1).items():out[i+j]+=r*s
    return out
def dist(k,t):
    out=Counter()
    for i,r in addstars(k).items():
        for j,s in R['distribution'](t).items():out[i+2*j]+=r*s
    return out
@cache
def path(lam):
    out=Counter()
    for a,b,c,d,e in product(range(2),repeat=5):
        out[(7500*lam+250000)*(a*b+d*e)+(5000*lam+500000)*c*(b+d)]+=1
    return out
def run():
    p['basics']()
    need((3*logs(Q(3))[0]/4-Q(1,2))*scale>688720)
    need(3**2>2**3)
    need(Q(688720,3*scale)+Q(1913920,2*scale)-1>Q(186,1000))
    need(44*Q(186,1000)**2>16*Q(3,32))
    N=K=0
    for n in range(5,44):
        M=1<<n;num=tot=0
        for k in range(1,(n-2)//3+1):
            for t in R['parts'](n-3*k-2):
                num+=1
                G=688720*k+250000*(n-3*k)
                if n>=27:
                    v=dist(k,(2,)+t)
                    need(sum(v.values())==M)
                    u=M//2;z=0
                    for i,r in sorted(v.items(),reverse=True):
                        b=min(u,r);z+=b*i;u-=b
                        if u==0:break
                    need(u==0 and (G-n*scale+lamlog[400]*n//2)*M>=2*z*scale,n,k,t)
                    continue
                lam=310 if n==5 else 345 if n<10 else 370 if n<14 else 400
                ext=1500000 if n<=12 else 0
                if ext:
                    v=Counter()
                    for i,r in path(lam).items():
                        for j,s in dist(k-1,t).items():v[i+2500*lam*j]+=r*s
                else:v={2500*lam*i:r for i,r in dist(k,(2,)+t).items()}
                mean=(5000*n*lam+ext)//4
                Z=G-n*scale+lamlog[lam]*n//2+ext//2
                tot+=chords(v,M,mean,Z)
        N+=num;K+=tot
        if num:print('n',n,'profiles',num,'chords',tot)
    print('PASS',N,'profiles',K,'chords')
if __name__=='__main__':run()
