"""Exact orientation and one-survivor fibre witnesses, plus rationally directed signs."""
from fractions import Fraction as F
from itertools import product
import numpy as np
from games import h as hf
from certify_records import I,h,ln,ln2
from finite import law_tables,Ledger

def xlog(x):return x*ln(x)
def interval(v):return I(v.numerator)/v.denominator
def main():
    p=list(map(F,[41,21,21,17]))
    p=[x/100 for x in p]
    d=2*(p[0]*p[3]+p[1]*p[2]);q=2*p[0]*p[3]/d
    t=interval(q);dI=interval(d);o=ln2-h(t)
    j=3;a=I(1)/8;z=(t/2)*(t/2)*(t/2)
    empty=2*h(a)+xlog(z)+2*xlog(a-z)+xlog(1-2*a+z)
    x=t*t*t; y=(1-t)*(1-t)*(1-t)
    g=h((x+y)/2)-(h(x)+h(y))/2
    theta=I('.9');r=1-theta
    k=dI*(2*theta*r*(o-g)+r*r*(o-empty))
    lower=(2*theta*g+r*empty)/((1+theta)*o)
    print('rational 2-bit projection',p,'double split',d,'diagonal-given-double-split',q)
    print('Gamma_extra=0; public unit-price K',k,'necessary late price at .9',lower,'fixed singleton ratio',g/o)
    assert k.hi<0 and lower.lo>1
    # Uniform UC lift; every private tag omitted by exactly one member.
    full=(1<<96)-1; fam=[]; idx=0
    for word,c in enumerate([41,21,21,17]):
        fam.append((full<<2)|word)
        for _ in range(c-1):
            fam.append(((full^(1<<idx))<<2)|word);idx+=1
    fs=set(fam);assert len(fs)==100 and all(x|y in fs for x,y in product(fs,repeat=2))
    # At a nontrivial count, private tags all return 1, otherwise the high word is fixed.
    assert all(((x|y)>>2)==full for x,y in product(fs,repeat=2) if (x^y)&3)
    px=np.array(p,float);chain=Ledger(2,px)
    tt=law_tables(range(4),px,2,'high')
    val=sum(.9**c.bit_count()*.1**(2-c.bit_count())*np.mean([chain.evaluate(tt[c],u,[bool(c>>i&1) for i in u])[3]
          for u in ((0,1),(1,0)) if c in (0,3) or c==(1<<u[0])]) for c in range(4))
    assert abs(val-float(k.lo))<1e-14
    print('direct entropy',val,'UC members and private coordinates',len(fs),idx)
    f=(0,1,3,5,6,7)
    groups={}
    for x,y in product(f,repeat=2):
        if (x^y)&3==3:groups.setdefault((x|y)>>2,[]).append(x&3)
    w=sum(map(len,groups.values()))
    z=sum(F(len(v),w)*F(v.count(0),len(v))**3 for v in groups.values())
    print('235, V=3 both omitted at double split and empty cut',z,'independent value',F(1,64))
    assert z==F(5,144)
    for m in [I(5)/8]:
        for j in (2,3,4,6,12):
            t=I('.53');mu=m
            for _ in range(j-1):mu*=m
            print('one-survivor common',j,'theta=.53 C_W-H_E',(1-t)*(mu-m)*ln(I(5)/3))
if __name__=='__main__':main()
