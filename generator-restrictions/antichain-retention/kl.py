"""Exact variational formula evaluated by certified rational bracketing.
The printed endpoints are integer millionths, rounded outward.
"""
from itertools import combinations_with_replacement
from math import prod
from fractions import Fraction as Q
from certify import HALF, ONE, LL, LU, expneg, lo, hi, need

def root(caps,k,upper):
    def rhs(d):
        return k*prod(min(HALF,c+(1-c)*d) for c in caps)
    a,b=Q(0),ONE/8
    for _ in range(80):
        t=(a+b)/2
        if t<=rhs(t):
            a=t
        else:
            b=t
    need(a<=rhs(a) and rhs(b)<=b)
    return b if upper else a

def bound(caps,sharp):
    if sharp:
        L,H=expneg(Q(4))
    else:
        L,H=expneg(Q('5.7')*LU)[0],expneg(Q('5.7')*LL)[1]
    a,b=root(caps,1-H,False),root(caps,1-L,True)
    need(a<=b)
    l,h=3-hi(1-a),3-lo(1-b)
    for c in caps:
        x=min(HALF,c+(1-c)*a)
        y=min(HALF,c+(1-c)*b)
        l+=lo(1-y)
        h+=hi(1-x)
        if c:
            l+=c*lo(x/(1-x))
            h+=c*hi(y/(1-y))
    need(0<=h-l<ONE/10**20)
    return l,h

def main():
    caps=[ONE,Q('.381'),Q('.363'),Q('.339'),Q('.304')]
    print('KL only, bounds in millionths for 5.7 and 4/ln(2)')
    seen={}
    for triple in combinations_with_replacement(caps,3):
        for sharp in (False,True):
            l,h=bound(triple,sharp)
            pair=(int(l*10**6),-((-h*10**6)//1))
            seen[triple,sharp]=pair
        if len(set(triple)-{ONE})<=1:
            print(*[int(c*1000) for c in triple],seen[triple,False],seen[triple,True])
    need(len(seen)==70)
    for sharp in (False,True):
        for t in (tuple([ONE]*j+[caps[i]]*(3-j)) for i in range(1,5) for j in (1,2)):
            need(seen[t,sharp][1]<seen[t[1:]+(t[-1],),sharp][0])
    print('PASS: 35 cap triples at both penalties')
if __name__=='__main__':
    main()
