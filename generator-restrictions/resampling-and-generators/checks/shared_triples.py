"""Exact extra inequalities for note 17, standard library only."""
from itertools import product
from fractions import Fraction as Q

def check(ok,*data):
    if not ok:raise ArithmeticError(data)

def split():
    # One external group, no AB/AC edge, a BC edge. A nonfull external value
    # has weight factor 3 and all other indicators have factor 2.
    count=ties=0
    for b0,c0,h in product([0,1],repeat=3):
        u=1+b0+c0+h
        states={0:2**(b0+c0+h)}
        for n in range(24):
            if n not in states:continue
            check(states[n]<=(u+n)**2,n,b0,c0,h)
            count+=1;ties+=states[n]==(u+n)**2
            for b,c in product(range(b0+1),range(c0+1)):
                j=n+1+b+c
                states[j]=max(states.get(j,0),states[n]+3*2**(b+c+h))
    check(3**2*2**5>4**4)
    check(3**2*Q(5,2)**3*Q(11,4)>4**4)
    print('one external group, internal BC edge: states',count,'ties',ties)

def zero():
    for missed in range(16):
        r=missed.bit_count()
        masks=(1,2,4,6)
        u=len({tuple(int(bool(v&m)) for k,m in enumerate(masks) if missed>>k&1)
                  for v in range(1,8)})
        check(u**3>=4**r,missed,r,u)
    print('three singleton labels and one pair label: 16 patterns passed')

if __name__=='__main__':
    split();zero();print('PASS')
