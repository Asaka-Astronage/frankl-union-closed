"""Note 33. Scalar and recurrence bounds, using only exact rational arithmetic."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('quartet.py')))
need,lo,hi=m['check'],m['lo'],m['hi']
def axis():
    c=Q('2.428')
    need((1+c)**9<2**16)
    for k in range(11):
        need((2*(1+c*k))**9<(k+2)**16)
    need(16*(1+10*c)>9*c*12)
    need(Q(9,16)*(lo(c)/2+Q(1,4))>Q(1,2))
    need(2*lo(Q(3))>3)
    print('one, zero external coordinates passed')
K=[Q(0),Q(1),Q('1.415'),Q('1.75'),Q('2.11')]
M=K[:]
def step(m,k,n):
    need(n>=k and n**3*(n-k)>=m**4,m,k,n)
def rec():
    need(K[2]**2>2)
    for a in range(1,5):
        for b in range(1,5):
            step(M[a],K[b],M[a+b] if a+b<5 else Q(a+b,2))
        step(M[a],Q(5,2),Q(5+a,2))
    for a in [1,2,3]:step(M[a],K[4-a],Q('2.066'))
    for b in range(1,5):step(Q(5,2),K[b],Q(5+b,2))
    print('prefix and monotone transitions passed')
def scalar():
    need(m['discounts'](Q('.71'))[1]>Q('.093'))
    need(Q('.066')/(8*Q('.69'))<Q('.093')/7)
    need(Q(1,4)-Q(7,128)/Q('.69')-Q(1,7)>Q('.093')/7)
    # 2^{-R} <= 1-(ln 2)R/(1+(ln 2)R)
    need(Q('2.066')/(8*(1+Q('.70')*Q('.093')))>Q(1,7))
    print('tangent, large h and quartet discount passed')
if __name__=='__main__':
    axis()
    rec()
    scalar()
    print('PASS')
