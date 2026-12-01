"""Outward rational bounds for all scalar estimates in the fourth-rank certificate."""
from fractions import Fraction as F

def ln_bounds(x):
    power=0
    while x>=2:
        x/=2
        power+=1
    while x<1:
        x*=2
        power-=1
    def series(u):
        v=(u-1)/(u+1)
        lo=2*sum(v**(2*j+1)/(2*j+1) for j in range(24))
        return lo,lo+2*v**49/(49*(1-v*v))
    lo,hi=series(x)
    a,b=series(F(2))
    return lo+min(power*a,power*b),hi+max(power*a,power*b)

def entropy_interval(x):
    a,b=ln_bounds(1/x)
    c,d=ln_bounds(1/(1-x))
    return x*a+(1-x)*c,x*b+(1-x)*d

def power_log(k, scale=1024):
    x=k**scale
    return x.bit_length()-1,(x-1).bit_length()

ell=F(56079,50000)
p=F(4,13)
assert entropy_interval(2*p-p*p)[0]>ell*entropy_interval(p)[1]
bl,bh=[ell*6*x/5 for x in ln_bounds(F(6))]
el=ell*ln_bounds(F(8))[0]-7*bh/8
eh=ell*ln_bounds(F(8))[1]-7*bl/8
assert 0<el<=eh
rhs=bh-1-ln_bounds(bl)[0]+eh*bh/7+eh**2/2
margin=(ell-1)*ln_bounds(F(182))[0]-rhs
assert margin>F(1,5000)
print('lambda > 56079/50000; (ell-1)ln(182) minus upper bound > 1/5000; integer M<=181, d<=55')

for path, scale, limit in [('log_bounds.txt',1024,1000), ('direct_logs.txt',4096,599)]:
    with open(path,'w') as f:
        for k in range(1,limit+1):
            print(*power_log(k,scale),file=f)
n=128
head_entropy=[]
for left in range(n):
    # Endpoint nearer 1/2 maximizes binary entropy on the closed interval.
    k=left+1 if left<n//2 else left
    lost=sum(i*power_log(i)[0] for i in (k,n-k) if i)
    head_entropy.append(1024*7-lost//n)
peak=max((j+1)*head_entropy[i]+(i+1)*head_entropy[j]
         for i in range(n) for j in range(n))
assert 4*peak<=5*n*1024
assert 1618**2-1618*1000-1000**2<0
print('p h(q)+q h(p) <=',F(peak,n*1024),'<=5/4 on 128^2 closed intervals; phi>1618/1000')
