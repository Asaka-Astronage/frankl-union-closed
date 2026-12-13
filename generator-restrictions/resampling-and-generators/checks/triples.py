"""Integer certificates for note 16. Run with python3 -IB. No external packages."""
from fractions import Fraction as Q
from itertools import product
from math import prod

def require(test,*info):
    if not test:raise ArithmeticError(info)

def zero_external():
    # Two-edge path: weights log2(3)/2, log2(4/3) on the two pairs of labels.
    masks=[3,5,2,4]
    for missed in range(16):
        u=len({tuple(bool(t&m) for j,m in enumerate(masks) if missed>>j&1)
               for t in range(1,8)})
        a=(missed&3).bit_count();b=(missed>>2).bit_count()
        require(u*u>=3**a*Q(4,3)**(2*b),missed,u)
    print('no external groups: 16 path patterns passed')

def one_external(mode,c,x,y):
    # t=1, A external, b and c internal flags. h is the extra flag at the full A value.
    # n = total count of forced rows off the full A value.
    opts=tuple(product(range(2),repeat=2))
    def cost(a,b):
        if mode=='triangle':return 2**(a+b+h)
        if mode=='private' and a+b==2 and not h:return max(x,y)
        return x**a*y**b
    # The largest multiplier is below 30; n>=30 implies the quadratic bound.
    cases=ties=0
    require(c*x*y*(2 if mode=='triangle' else 1)<=30)
    for a0,b0 in opts:
        for h in range(2):
            if mode=='mixed' and h:continue
            if mode=='private' and h and a0+b0<2:continue
            u=1+a0+b0+h
            states={0:cost(a0,b0)}
            for n in range(30):
                if n not in states:continue
                cases+=1
                require(states[n]<=(n+u)**2,mode,n,a0,b0,h,states[n])
                ties+=states[n]==(n+u)**2
                for a,b in opts:
                    if mode=='mixed' and b>b0:continue
                    if mode=='private' and (a>a0 or b>b0):continue
                    j=n+1+a+b
                    states[j]=max(states.get(j,0),states[n]+c*cost(a,b))
    if mode=='private':require(c**2*x**3>4**4 and x==y)
    if mode=='mixed':require((c*x)**4*y**3>4**8)
    if mode=='triangle':require(2**4==4**2)
    print('one external group:',mode,'states',cases,'ties',ties)

def two_external():
    # a and b are the numbers of nonfull values on the two axes.
    # Each extra nonfull/nonfull pair has factor (12/5)^2 times 4,2,1.
    # For an upper bound insert the largest ones first.
    c=Q(12,5);limit=23
    require(c**2*4<=limit+1 and c**4*2**3>4**4)
    count=ties=0
    for a in range(limit):
        for b in range(limit-a):
            for ha,hb,i,j in product(range(a+1),range(b+1),[0,1],[0,1]):
                base=a+b+1
                u=base+ha+hb+int(i or j)
                w=2**(i+j)+c*((a+ha)*2**j+(b+hb)*2**i)
                for extra in range(min(a*b,limit-base)+1):
                    if extra:
                        if extra<=ha*hb: coeff=4
                        elif extra<=ha*b+hb*a-ha*hb: coeff=2
                        else:coeff=1
                        w+=c*c*coeff
                    count+=1;ties+=w==(u+extra)**2
                    require(w<=(u+extra)**2,a,b,ha,hb,i,j,extra)
    print('two external groups: cases',count,'ties',ties)

def three_external():
    c=Q(13,5)
    require(c**3>=16 and c<=3)
    # Coefficients after writing z=1+t in (1+3z+3z^2)^2 - (1+c z)^3.
    cert=(49-(1+c)**3,126-3*c*(1+c)**2,123-3*c*c*(1+c),54-c**3,9)
    require(min(cert)>0)
    print('three external groups: polynomial',*[str(x) for x in cert])

if __name__=='__main__':
    zero_external()
    one_external('private',3,Q(31,10),Q(31,10))
    one_external('mixed',3,Q(5,2),Q(11,4))
    one_external('triangle',2,2,2)
    two_external();three_external()
    print('PASS')
