"""Integer/rational verification for Note 29. No optimizer or third-party package."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
import itertools

mod=runpy.run_path(str(Path(__file__).with_name("stars.py")))
d,up,F0,need=[mod[k] for k in ('d','dhi','F','need')]
zero=Q(0);one=Q(1)
def nums(s):
    return list(map(Q,s.split()))
def F(w,a):
    need(w>=0)
    return F0(w,a) if w else min(zero,a)
def join(w,a,b):
    # minimum of w(1-H(p))+(1-p)a+p*b, increasing in a,b
    return a+F(w,b-a)
def ent(A,T,f=one,y=Q(1,2),v=zero,P=zero,L=zero):
    # Without prior H, do not condition the entropy of C on H.
    if not v:
        u=F(f,T)
        need(A>=T and F(f,A)+L>=u)
        return join(y,u,F(f,A)+L)-u/2
    # Bits in the order H, C, i, with penalty P (1_{00} - 1/2).
    l=join(y,P,F(f,A)+L)
    r=join(y,F(f,T),F(f,A+T)+L)
    return join(v,l,r)-P/2
def report(name,m,threshold=zero):
    print(name,'margin * 10^6 >=',int(m*10**6)-(1 if m<0 else 0))
    need(m>threshold,name,m)
def big():
    B,D,g,x,P=nums('.58 1.94 .935 .063 .354')
    l=d(x,D);a=B+l-up(x,D*(1-g))
    ah=B+up(x,D)-d(x,D*(1-g))
    t=[]
    for w in nums('.71 .75'):
        v=x/(1-w)
        u=(d(w,B+D)+d(w,B+g*D))/2
        t.append(u+l-(ah+D)/2-1-v+ent(a,D,y=zero,v=v,P=P))
    report('large t',min(t))
def leaf():
    for line in ['.29 2/3 1 3 0 .775 0 1.42 1.07 .46',
                 '.25 1.38 138/71 4 .85 .88 0 1.51 1.12 .48']:
        c,w,f,B,D,b,P,U,V,Y=nums(line)
        u=d(w,B+D)
        dl=u-up(w,b*B+D);dh=up(w,B+D)-d(w,b*B+D)
        m=[]
        for i,j in itertools.product([0,1],repeat=2):
            a=U*i+B*(1-b*j)*(1+i)
            l=d(1-c,U+i*V)+V*(1-i)+d(c,a,2)
            if not i:l=min(l,U+V+a)
            m.append(l+Y*j)
        L=F(one,U+V+dl)-V/2
        score=u+min(m)-(B+D+Y+dh+U+V)/2-2-f+ent(B,D+Y,f,one,zero,P,L)
        report('leaf c='+str(c),score)
def plain():
    w,c,B,b=nums('.71 .29 2.5 .9')
    y=c/2
    u=d(w,B);v=d(w,B*b);r=d(y,B);s=d(y,B*(1-b))
    delta=2*d(y,B*(1-b/2))-up(y,B)-up(y,B*(1-b))
    gain=d(w,B+delta)-up(w,B)
    need(delta>0 and gain>0)
    A=B+u-up(w,B*b);T=r-up(y,B*(1-b))+gain
    a=F(one,A);t=F(one,T)
    need(a>=t>=0)
    report('two ordinary',u+v+r+s+gain-B-3+t+F(one,2*(a-t)))
def parts(a,y,line):
    B,D,b,x,P,M=nums(line)
    c=Q('.29');w=1-a;v=x/a
    u=d(w,B+D);l=d(w,b*B+D)
    need(u-up(w,b*B+D)>Q('.105'))
    r=d(c*y,B);T=D+r-up(c*y,B*(1-b))
    Th=D+up(c*y,B)-d(c*y,B*(1-b))
    k=d(x,D+M) if x else zero
    A=B+k-up(x,M) if x else B
    Ah=B+up(x,D+M)-d(x,M) if x else B
    return ((u+l)/2+r+k-(Ah+Th)/2-M/8-1-y-v
            +ent(A+Q('.105'),T,one,y,v,P))
def caps():
    s=parts(Q('.29'),Q('.58'),'2.828 0 .881 0 0 0')
    report('ordinary in mixed pair',s,-Q('.035'))
    rows=[('.29 .31','1.60 1.17 .8 .135 0 1.065'),
          ('.31 1/3','1.50 1.30 .72 .20 0 1.8')]
    for y in nums('.42 .5'):
        margin=min(parts(a,y,p) for ran,p in rows for a in nums(ran))
        report('adjacent high y='+str(y),margin,Q('.0359') if y<Q('.5') else zero)
        if y<Q('.5'):report('mixed pair',margin+s)
if __name__=='__main__':
    big()
    leaf()
    plain()
    caps()
    print('PASS')
