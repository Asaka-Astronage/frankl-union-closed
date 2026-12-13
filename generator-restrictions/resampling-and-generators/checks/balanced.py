"""Note 23. Exact low-vertex score and conditional entropy test."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter
from functools import cache
from math import factorial

def need(v,*why):
    if not v:raise ArithmeticError(why)

def parts(n,m=2):
    if not n:yield ()
    for k in range(m,n+1):
        if k>2 and k%2==0:continue
        for tail in parts(n-k,k):yield (k,)+tail

@cache
def block(k):
    if k==2:return Counter({0:3,2:1})
    t={(0,0,0):1,(1,1,0):1}
    for _ in range(1,k):
        v=Counter()
        for (i,j,s),a in t.items():
            for z in (0,1):v[i,z,s+j*z]+=a
        t=v
    v=Counter()
    for (i,j,s),a in t.items():v[s+i*j]+=a
    return v

@cache
def distribution(p):
    if not p:return Counter({0:1})
    t=Counter()
    for x,a in block(p[0]).items():
        for y,b in distribution(p[1:]).items():t[x+y]+=a*b
    return t

def bonus(p):
    n=sum(p);edges=[];offset=0
    for k in p:
        if k==2:edges.append((offset,offset+1,2))
        else:edges.extend((offset+i,offset+(i+1)%k,1) for i in range(k))
        offset+=k
    for i,j,_ in edges:
        for a,v in [(i,j),(j,i)]:
            for b in range(n+1):
                if b in [a,v]:continue
                rows=[]
                for h in range(2 if b==n else 1):
                    c=Counter()
                    for bits in product((0,1),repeat=n):
                        s=sum(w*bits[x]*bits[y] for x,y,w in edges)
                        c[7*s+n*bits[a]*(bits+(h,))[b]]+=1
                    rows.append(c)
                yield rows

@cache
def ent(f):
    if not f:return Q(0)
    # -f log2 f, using log2(1/f), iterated squaring downwards
    S=1<<48
    a=S*f.denominator//f.numerator;v=0
    while a>=2*S:a//=2;v+=1
    for _ in range(24):
        a=a*a//S;v*=2
        if a>=2*S:a//=2;v+=1
    return f*v/(1<<24)

def points(n,c):
    t=y=0;yield Q(0),Q(0),Q(0)
    for k,x in sorted(c.items()):
        t+=x;y+=k*x;f=Q(t,1<<n)
        yield f,Q(y,2*n*(1<<n)),ent(f)
    need(t==1<<n)

def chords(n,rows):
    pp=[list(points(n,r)) for r in rows]
    if len(pp)==1:yield pp[0]
    else:
        need(len(pp)==2)
        for i in range(2):
            for b in pp[1-i]:
                yield [tuple((a[k]+b[k])/2 for k in range(3)) for a in pp[i]]

def verify(n,rows,extra,small=False):
    const=Q(61,50)+extra/2 if not small else Q(47,50)+extra/2
    avg=((Q(7,2) if not small else Q(72,25))+extra)/4
    low=Q(9);count=0
    for pp in (chords(n,rows) if not small else rows):
        for i,(x,y,z) in enumerate(pp):
            if x>Q(1,2):break
            for u,v,w in pp[i+1:]:
                A=4*(w-z)/(u-x)/n
                B=4*z/n-A*x+(v-y)/(u-x)-const
                C=y-avg-(v-y)*x/(u-x)+const
                end=min(u,Q(1,2))
                ts=[x,end]
                if A>0 and x< -B/(2*A)<end:ts.append(-B/(2*A))
                for t in ts:
                    f=(A*t+B)*t+C
                    need(f>=0,n,rows,x,u,t,f)
                    low=min(f,low);count+=1
    return low,count

def small_checks():
    slope=Q(72,25)
    need(sum(Q(25,36)**k/factorial(k) for k in range(7))>2)
    for n in (2,4):
        # If the first pair has a leaf or one sole common external neighbor,
        # the discarded set cannot have only 00, 01, 10 with other bits fixed.
        best={}
        for seq in product((a for a in range(16) if a!=7),repeat=1<<(n-2)):
            t=sum(a.bit_count() for a in seq)
            sy=sum((a>>3)+int(j==3)*a.bit_count() for j,a in enumerate(seq))
            best[t]=min(best.get(t,100),sy)
        pp=[(Q(t,1<<n),slope*Q(2*y,n*(1<<n)),ent(Q(t,1<<n))) for t,y in sorted(best.items())]
        w,k=verify(n,[pp],Q(0),True)
        print('small',n,'restricted patterns',k,'margin >=',w*10**6//1)
    # Without leaves, both ends of each matched edge have other neighbors.
    for n,alternatives in [(2,[(2,3)]),(4,[(2,),(4,)])]:
        for alt in alternatives:
            high=max(0,max(alt)+1-n)
            pp=[]
            for h in product((0,1),repeat=high):
                costs=[]
                for t in product((0,1),repeat=n):
                    u=t+h
                    cost=slope*Q(2*sum(t[j]*t[j+1] for j in range(0,n,2)),n)
                    cost+=Q(sum(u[j]*u[v] for j,v in enumerate(alt)),len(alt))
                    costs.append(cost)
                row=[(Q(0),Q(0),Q(0))]
                f=y=Q(0)
                for cost,m in sorted(Counter(costs).items()):
                    f+=Q(m,1<<n);y+=cost*Q(m,1<<n)
                    row.append((f,y,ent(f)))
                pp.append(row)
            lists=[]
            for j,r in enumerate(pp):
                for fixed in product(*(pp[:j]+pp[j+1:])):
                    lists.append([tuple((pt[k]+sum(a[k] for a in fixed))/len(pp)
                                        for k in range(3)) for pt in r])
            w,k=verify(n,lists,Q(1),True)
            print('small',n,'neighbors',alt,'tests',k,'margin >=',w*10**6//1)

def main():
    need(sum(Q(1,factorial(k)) for k in range(8))>Q(2718,1000))
    need(sum(Q(2,i*3**i) for i in range(1,12,2))>Q(6931,10000))
    need((Q(8,7)/Q(2718,1000)/Q(6931,10000))**25*2**18<1)
    need(Q(3,8*35)<Q(10355,100000)**2 and 8*Q(35355,100000)**2<1)
    print('tangent and variance thresholds passed')
    small_checks()
    for n in range(3,35):
        if n==4:continue
        worst=Q(9);cases=steps=0
        for p in parts(n):
            c=distribution(p)
            need(sum(c.values())==1<<n and sum(a*b for a,b in c.items())==n*(1<<(n-2)))
            if n>=22:
                rest=1<<(n-1);total=0
                for a,b in sorted(c.items(),reverse=True):
                    x=min(b,rest);total+=a*x;rest-=x
                need(not rest and 8*total**2<(n*(1<<(n-1)))**2,n,p)
                cases+=1
                continue
            ext=p in [(2,2,2),(2,2,3)]
            for rows in (bonus(p) if ext else [[Counter({7*k:a for k,a in c.items()})]]):
                w,t=verify(n,rows,Q(1,2) if ext else Q(0))
                worst=min(worst,w);steps+=t;cases+=1
        if n<22:print('n',n,'profiles incl. bonuses',cases,'tests',steps,'margin >=',Q(worst*10**6//1,10**6))
        else:print('n',n,'upper tails',cases)
    print('PASS')
if __name__=='__main__':main()
