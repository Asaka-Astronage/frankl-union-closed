"""Exact interval proof of the quadratic estimates. No external libraries.
Numbers in first/second: 2u, 2k, 100m, 100K. These numbers are witnesses,
not assumptions; each exponential envelope is verified by this program.
"""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
from runpy import run_path
lib=run_path(str(Path(__file__).with_name('frequency.py')))
U,L,c,a,ck,dplus=(lib[name] for name in ['U','L','c','a','check','dplus'])
side=Q(2,5)
first=\
[
(16,10,140,4480),(16,10,220,4880),(16,10,250,5109),
(20,14,140,8320),(20,14,220,8481),(20,14,250,8545),
(24,18,140,14834),(24,18,220,15023),(24,18,250,15096),
(27,21,140,22478),(27,21,220,22687),(27,21,250,22766),
(28,23,140,23234),(28,23,220,23502),(28,23,250,23603),
(29,24,140,26581),(29,24,220,26854),(29,24,250,26957),
(30,25,140,30380),(30,25,220,30658),(30,25,250,30764),
(30,26,140,27691),(30,26,220,28020),(30,26,250,28145),
(31,27,140,31595),(31,27,220,31929),(31,27,250,32056),
(32,28,140,36023),(32,28,220,36362),(32,28,250,36490),
(34,30,140,46731),(34,30,220,47080),(34,30,250,47211),
(35,31,140,53179),(35,31,220,53532),(35,31,250,53665),
(36,32,140,60485),(36,32,220,60843),(36,32,250,60978),
(39,36,140,80992),(39,36,220,81412),(39,36,250,81570),
(42,40,140,108299),(42,40,220,108779),(42,40,250,108960),
(45,44,140,144597),(45,44,220,145136),(45,44,250,145339),
(49,49,140,217934),(49,49,220,218537),(49,49,250,218763),
(53,54,140,327537),(53,54,220,328201),(53,54,250,328451),
]
second=\
[
(8,3,110,1072),(8,3,135,1134),(8,3,150,1171),
(10,4,110,1612),(10,4,135,1694),(10,4,150,1744),
(12,6,110,2343),(12,6,135,2466),(12,6,150,2540),
(14,8,110,3193),(14,8,135,3337),(14,8,150,3436),
(16,10,110,4449),(16,10,135,4488),(16,10,150,4512),
(17,11,110,5221),(17,11,135,5264),(17,11,150,5290),
(18,12,110,6106),(18,12,135,6153),(18,12,150,6181),
(19,13,110,7120),(19,13,135,7169),(19,13,150,7199),
(20,14,110,8278),(20,14,135,8330),(20,14,150,8362),
(22,16,110,11108),(22,16,135,11165),(22,16,150,11200),
(23,17,110,12826),(23,17,135,12886),(23,17,150,12923),
(24,19,110,13333),(24,19,135,13414),(24,19,150,13463),
(25,20,110,15340),(25,20,135,15423),(25,20,150,15473),
(26,21,110,17622),(26,21,135,17707),(26,21,150,17759),
(27,22,110,20216),(27,22,135,20303),(27,22,150,20355),
(28,23,110,23162),(28,23,135,23251),(28,23,150,23304),
(30,25,110,30305),(30,25,135,30398),(30,25,150,30453),
(33,27,110,50032),(33,27,135,50114),(33,27,150,50163),
(35,29,110,64974),(35,29,135,65060),(35,29,150,65111),
(37,30,110,94469),(37,30,135,94543),(37,30,150,94587),
]
def verify_exp(u,k,m,K,j):
    D=m*k*Q(87 if not j else 187,100 if not j else 200)/Q(57,100)
    ck(k>0 and u>0 and m>0 and K>=u*u/2+D)
    if j: ck(u>=Q(6,5)*k)
    A=K-Q(3,5)*D
    ck(A>0)
    # On [0,.6] verify ln(polynomial)-quadratic >=0.
    # Its derivative has the sign of Q0+Q1 y+Q2 y^2+Q3 y^3 for y>0.
    coeff=[2*A+2*k-u*u,3*D-u*A+2*k*u,2*k*A-u*D,2*k*D]
    def f(y):
        return u*y-k*y*y
    def logpoly(y):
        return L(1+u*y+A*y*y+D*y*y*y)
    count=0
    stack=[(Q(0),Q(3,5))]
    while stack:
        l,r=stack.pop()
        ck(r-l>Q(1,10**13))
        qlo=sum(v*(l if v>=0 else r)**i for i,v in enumerate(coeff))
        qhi=sum(v*(r if v>=0 else l)**i for i,v in enumerate(coeff))
        if qlo>=0:
            ck(logpoly(l)>=f(l))
        elif qhi<=0:
            ck(logpoly(r)>=f(r))
        elif logpoly(l)<f(min(r,max(l,u/(2*k)))):
            mid=(l+r)/2
            stack.extend([(l,mid),(mid,r)])
            continue
        count+=1
    return count

def prepare():
    output=[[],[]]; n=0
    for j,table in enumerate((first,second)):
        for i,h,v,w in table:
            u,k,m,K=Q(i,2),Q(h,2),Q(v,100),Q(w,100)
            n+=verify_exp(u,k,m,K,j)
            output[j].append((u/(1+j),k/(1+j),1-U(m)-1/m,u/m,K/m))
    print('quadratic envelopes',len(first),len(second),'intervals',n,flush=True)
    return output

def C(r,upper):
    if r==0:return Q(0)
    log=U if upper else L
    if r==1:return log(3)
    return r*log(3/r)+(1-r)*log(1/(1-r))

M=2048
def label_table():
    out=[Q(0)]*M
    for i in range(M-1,-1,-1):
        l=Q(i,M); r=Q(i+1,M)
        top=C(max(l,min(r,Q(3,4))),True)
        bot1=min(C(l*l,False),C(r*r,False))
        bot2=min(C(l*(1+l)/2,False),C(r*(1+r)/2,False))
        out[i]=top-(3*bot1+4*bot2)/7
        if i<M-1:out[i]=max(out[i],out[i+1])
    print('label cost, strict upper estimate',-(-out[0]*10**6//1),'/1000000',flush=True)
    ck(out[0]<Q(367,1000))
    return out

def correction(l,r,P,par):
    b=1-l; gap=P-l
    # independent bound in the low region and as fallback
    ratio=gap/b
    low=(3*dplus(l,ratio)+4*dplus(l/2,ratio))/7
    if l<side:return low
    mu=l*(1-l)
    W=r*(1-r)/3+r*(r-Q(1,3))/2
    def cost(col):
        return max(max(u*mu-k*W+d-e*gap-h*(b*gap) for u,k,d,e,h in col),Q(0))
    return max(low,(3*cost(par[0])+4*cost(par[1]))/7)

def verify(Hlo,Hhi,P,par,prices=None,pl=None,pr=None):
    ck(c<=P<=Q(43,100))
    if prices and P>c:
        ck(0<pl<pr<=Q(2,3))
        z0=3*(1-pr)/(3-2*pr)
        z1=3*(1-pl)/(3-2*pl)
        ck(Q(1,2)<z0<=z1)
        ck(P>=(4-3*pl)/(9-6*pl))
        top=Hhi+U(3-2*pl)
    else:top=Hhi
    boxes=[(Q(0),side),(side,c)]
    if P>c:boxes.append((c,P))
    best=Q(1000)
    n=0
    while boxes:
        l,r=boxes.pop()
        ck(l<r)
        d=U((1-l)/(1-P))
        A=Q(0);Clo=Q(0)
        if prices and P==c:A=prices[0]
        if prices and P>c:
            # r0 in [z0,z1], decreasing r0(1-r0) there
            v=z0*(1-z0)*(P-l)/(1-P)
            err=Q(1+isqrt(v*10**16//1),10**8)
            rr=max(Q(0),z0-err)
            A=prices[rr*M//1]
            Clo=min(C(rr,False),C(Q(1),False))
        if r<=c:
            main=(a*(c-r)*Hlo-(1-l)*d)/(1-c)-A
            if prices:main-=(c-l)*U(4)/(1-c)
        else:
            ck(l>=c)
            main=a*(c-r)*(top-Clo)/c-(1+a*(c-l)/c)*d-A
        value=main
        if value<=0:value+=correction(l,r,P,par)
        if value>0:
            n+=1;best=min(value,best)
        else:
            if r-l<Q(1,10**10):
                raise ArithmeticError('insufficient',Hlo,Hhi,P,pl,pr,l,r,value)
            mid=(l+r)/2
            boxes.extend([(l,mid),(mid,r)])
    ck(best>Q(1,10**12))
    return n,int(best*10**12)

def run():
    par=prepare(); prices=label_table()
    for H,p in [(25,'0.4285'),(30,'0.4255'),(35,'0.4232'),(36,'0.4229'),
                (45,'0.4197'),(60,'0.4161'),(90,'0.4122'),(100,'0.41135'),
                (150,'0.4086'),(200,'0.40705'),(231,'0.4064'),(300,'0.4054')]:
        print('ordinary H<=',H,'P',p,'leaves and floor margin (1e-12)',verify(Q(H,2),H,Q(p),par),flush=True)
    ck(L(1097)>7 and 15*U(10)<35 and 100*U(10)<231 and 22*U(10)<51 and 38*U(10)<88)
    t=Q(39001,59334)
    ck((4-3*t)/(9-6*t)==c)
    print('marked p >=',t,'H>=7',verify(7,None,c,par,prices),flush=True)
    edges=['.42265','.425','.43','.44','.45','.46','.47','.48','.49','.50','.505','.51','.52','.53','.54','.55','.56','.57','.58','.60','.62','.64','.658']
    ck(Q(edges[0])<Q('.4232') and Q(edges[-1])>Q(39001,59334))
    for sl,sr in zip(edges,edges[1:]):
        pl,pr=Q(sl),Q(sr)
        hi=35 if pl<Q('.5') else 51 if pl<Q('.56') else 88
        P=(4-3*pl)/(9-6*pl)
        if P<=c: P=c+Q(1,10**8)
        print('marked',sl,sr,'7<=H<=',hi,'leaves and floor margin (1e-12)',verify(7,hi,P,par,prices,pl,pr),flush=True)
    print('All exact checks passed.')
if __name__=='__main__':run()
