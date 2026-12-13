"""Note 21. Integral test of positive vectors on all trace preorders of order 7."""
from fractions import Fraction as F
from collections import Counter

def check(t,*details):
    if not t:raise ArithmeticError(details)

def types(n):
    if n==0:
        yield ()
        return
    for k in range(1,n+1):
        for tail in types(n-k):
            yield (k,)+tail

def ideals(n):
    if n==0:
        yield ()
        return
    for P in ideals(n-1):
        for m in range(1<<(n-1)):
            if all(not(m>>j&1) or (m&v)==v for j,v in enumerate(P)):
                yield P+(m|1<<(n-1),)

def match(c,P):
    # Mv bounded by T(v)/64, v constant on each class.
    t=[sum(b for a,b in zip(P,c) if (a>>i)&1) for i in range(len(c))]
    lower=[64 >> (max(3,k)-1) for k in t]
    rows=[]
    for i,Li in enumerate(P):
        a=[];u=[]
        for j,Lj in enumerate(P):
            diff=Li & ~Lj
            if diff:
                p=min(b for k,b in enumerate(lower) if diff>>k&1)
            else:
                p=32
                if i!=j or c[i]>1:u.append(j)
            a.append(c[j]*p+32*(i==j))
        rows.append((a,u))
    v=[1]*len(c)
    for step in range(3):
        w=[sum(a*b for a,b in zip(row,v))+16*max((v[k] for k in upper),default=0)
           for row,upper in rows]
        if all(y<=224*x for x,y in zip(v,w)):
            return step,max(F(y,64*x) for x,y in zip(v,w))
        v=w
    raise ArithmeticError((c,P))

def main():
    totals=Counter()
    largest=F(0)
    for c in types(7):
        for P in ideals(len(c)):
            if c[0]>=3 and all(v&1 for v in P):
                totals['common']+=1
            elif max(c)>=5:
                totals['large']+=1
            else:
                step,rho=match(c,P)
                totals['iterate '+str(step)]+=1
                if rho>largest:largest=rho;arg=(c,P)
    print('all',sum(totals.values()),dict(sorted(totals.items())))
    print('maximum certified ratio',largest,'at',arg)
    check(largest<=F(7,2))
    # beta_5 >= 3/5 and beta_6 >= 1/3
    check(20**5>8*13**5 and 8**3>2*5**3)
    for b,v,beta,alpha in [(5,F(41,60),F(3,5),F(7,4)),(6,F(5,6),F(1,3),F(2))]:
        w=(F(1,2)-v/b)/(1-F(1,b))
        a=(v-w)*(6+beta)+w*(6+alpha)
        rest=F(1,6)+(F(3,20) if b==5 else 0)
        check(0<=w<=v and a>=b and v+rest<=1)
        print('class',b,'v',v,'w',w,'lower',a,'remaining',rest)
    print('PASS')
if __name__=='__main__':main()
