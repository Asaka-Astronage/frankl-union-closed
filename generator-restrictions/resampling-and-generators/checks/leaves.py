"""Note 26. Rational checks for the star inequality and output counts."""
from fractions import Fraction as Q
from math import factorial
from itertools import combinations

def need(x,*a):
    if not x:raise ArithmeticError(a)

def constants():
    # B/2 - (1-c) >= 3/10. B+D=7(1-c)/2.
    for c in [Q(0),Q(1,5)]:
        B=Q(7,2)-Q(13,2)*c;D=3*c
        need(B/2-(1-c)>=Q(3,10))
        need(B+D==Q(7,2)*(1-c))
    need(3**12>2**19) # log2(3)>19/12
    ln2=sum(Q(2,(2*i+1)*3**(2*i+1)) for i in range(5))
    e=sum(Q(1,factorial(i)) for i in range(8))
    need(ln2>Q(2,3) and e*ln2/2>Q(47,50))
    # f=1-log2(9/8)-2/5. For k>=6, f>=1/2.
    need(9**4<2*8**4)
    # log(1+2^{-kf}) / c < 16/5 when k=2, < 3 for k=3..5.
    # Bound 2^(1/5) below and above via integer fifth powers.
    lo=Q(11486,10000);hi=Q(11487,10000)
    need(lo**5<2<hi**5)
    for k in range(2,6):
        z=1+(Q(9,8)/lo**3)**k
        if k==2:need(z**25<2**16)
        else:need(z**5<2**3)
        # log(k B e ln(2)/(2c)) - k/2
        z=k*11*Q(47,50)
        if k==2:need(z**10>2**(32+5*k))
        else:need(z**2>2**(6+k))
    need(Q(47,50)*6*Q(11,5)>2**3)
    print('integer chord, endpoint k=2, k=3..5, k>=6 passed')

def subsets(s):
    return (frozenset(t) for n in range(len(s)+1) for t in combinations(s,n))
def count():
    cases=0
    # Fix the outer row and possible private omissions. Each supplemental
    # class has one additional missing private point made by moving a leaf.
    for k in range(2,14):
        for j in range(k+1):
            for b in range(j+1):
                out=set(subsets(range(b)))
                for i in range(b,j):
                    out.update(u|{i} for u in subsets(range(b)))
                z=sum(map(len,out))
                need(2*z==b*(1<<b)+(j-b)*(2+b)*(1<<b))
                need(2*z>=j*(1<<b))
                cases+=1
    print('output count comparisons up to 13 leaves',cases)
if __name__=='__main__':
    constants()
    count()
    print('PASS')
