"""Note 25: exact recurrence for groups of equal traces."""
from fractions import Fraction as Q
from math import comb
def check(ok,*a):
    if not ok:raise ArithmeticError(a)

def M(m,B):
    if m==1:return Q(1)
    if m==2:return Q(7,5) if B==1 else Q(13,8)
    return Q(m,2)+Q(3,16)*max(0,4-m+B)

def K(b,h):
    if h==1:return Q(1) if b==1 else Q(139,100) if b==2 else Q(b,2)
    return Q(13,8) if b==2 else Q(b,2)+Q(3,4)

def step(m,k,n):
    check(n>=k and n**3*(n-k)>=m**4,m,k,n)
def poly(a,b,c):
    # (x+a)^3 (x+b) - (x+c)^4, x>=0
    vals=[]
    for i in range(5):
        u=comb(3,i)*a**(3-i)*b if i<=3 else 0
        v=comb(3,i-1)*a**(4-i) if i>=1 else 0
        vals.append(u+v-comb(4,i)*c**(4-i))
    check(min(vals)>=0,vals)
    return vals

def main():
    check(Q(14,25)**3*Q(13,8)**4>=1)
    check(Q(11,25)*Q(13,8)**2>=1)
    tests=0
    for b in range(1,5):
        for h in sorted({1,b}):
            step(0,K(b,h),M(b,h))
            for m in range(1,4):
                for B in range(1,m+1):
                    step(M(m,B),K(b,h),M(m+b,max(B,h)))
                    tests+=1
    print('prefix tests',tests)
    for b in range(1,4):
        inc=Q(5*b,16)
        step(Q(2),K(b,b),Q(2)+inc)
    vals=poly(Q(4),Q(5,4),Q(11,4))
    print('big step polynomial coefficients',[str(x) for x in vals])
    # Separate upper bound by direct dynamic programming (integer grid).
    unit=100000
    states=[{} for _ in range(41)]
    states[0][1]=0
    n=0
    for m in range(40):
        for B,x in states[m].items():
            for b in range(1,41-m):
                for h in sorted({1,b}):
                    k=int(K(b,h)*unit)
                    lo=k-1;hi=k+x
                    while hi-lo>1:
                        a=(lo+hi)//2
                        if a**3*(a-k)>=x**4:hi=a
                        else:lo=a
                    y=max(h,B)
                    check(hi<=M(m+b,y)*unit,m,B,b,h,hi)
                    states[m+b][y]=max(states[m+b].get(y,0),hi)
                    n+=1
    print('independent rounded transitions up to 40 rows',n)
    print('PASS')
if __name__=='__main__':main()
