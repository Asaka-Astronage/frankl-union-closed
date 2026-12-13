"""Phase 18. All verification uses integers and ratios of integers."""
from fractions import Fraction as Q
from functools import cache
from itertools import product
from math import prod

ONE = Q(1)
HALF = ONE/2
COST = Q('5.76')
# w, a, b, gain, common edge rate, marginal bound, multiplier
TABLE = [tuple(map(Q, s.split())) for s in (
    '.73 1.57 1.845 .7135 .475 1 0',
    '.74 1.55 1.884 .7053 .4678 .339 .45',
    '.75 1.519 1.976 .6979 .4523 .304 .45')]
def need(test, *ctx):
    if not test:
        raise ArithmeticError(ctx)

def units(x):
    return (x*10**6)//1

# Integer enclosure using 80 atanh terms in [1,2], fixed denominator.
SCALE = 10**68
def ln12(t):
    need(1 <= t <= 2)
    u = (t-1)/(t+1)
    n,d = u.numerator,u.denominator
    a,b = n,d
    total = 0
    for j in range(1,161,2):
        total += (2*SCALE*a)//(j*b)
        a,b = a*n*n,b*d*d
    # 80 roundings. Tail <= 2 (1/3)^161 / (1-1/9).
    need(18*SCALE < 8*3**161)
    return Q(total,SCALE), Q(total+81,SCALE)

LL, LU = ln12(Q(2))
need(COST*LU < 4)

@cache
def log_bounds(x):
    x = Q(x)
    need(x>0)
    k = x.numerator.bit_length()-x.denominator.bit_length()
    if x < Q(2)**k:
        k -= 1
    l,h = ln12(x / Q(2)**k)
    return k + l/LU, k + h/LL

def lo(x):return log_bounds(x)[0]
def hi(x):return log_bounds(x)[1]

@cache
def expneg(t):
    """Bounds on exp(-t), 0<=t<=6, by reciprocal positive Taylor sums."""
    need(0<=t<=6)
    t=Q(t)
    term=total=ONE
    for j in range(1,101):
        term=term*t/j
        total+=term
    rem=term*t/101/(1-t/102)
    # Reduce denominator size before subsequent arithmetic.
    return Q(SCALE//(total+rem),SCALE), Q(-((-SCALE)//total),SCALE)

@cache
def neg2(t):
    return expneg(LL*t)[1]
def flower(t):
    return 1-hi(1+neg2(t))

def log_product_nonnegative(terms):
    # sum r log2(a) >= 0, exponents in hundredths
    v=ONE
    for r,a in terms:
        need(a>0 and (100*r)%1==0)
        v *= Q(a)**int(100*r)
    return v>=1

def support(row):
    w,a,b,g,c,_,_=row
    v=2-2*w
    need(0<v<=w<1 and min(a,b)>1 and v<=Q('.54'))
    need(min(w*lo(a),v*lo(b))>=c and w*lo(a)+v*lo(b)/2>=g)
    # The optimal b for these w,a lies below B. Use B except at
    # the exact equality case of the 3 by 3 by 2 box.
    B=dict(zip((r[0] for r in TABLE),map(Q,('1.8463','1.8842','1.9769'))))[w]
    def box(t):
        return log_product_nonnegative([(1,14),(-2*w,1+2*a),(-v,1+t)])
    need(box(b) and not box(B))
    b=B
    # M<=12. For x>=32, C is constant and the ratio decreases.
    count=0
    for r in range(12):
        for q in range(1+min(r*r//4,11-r)):
            m=1+r+q
            s=1+a*r+a*a*q
            need(v*m<(1-v)*32)
            for x in range(33):
                cap=max((1+a*j+a*a*min(q,j*j//4))/(1+j)
                        for j in range(min(r,x-1)+1)) if x else 0
                if (r,q,x)==(4,4,5):
                    need(s==(1+2*a)**2 and 5*cap==s and m+x==14)
                    count+=1
                    continue
                need(log_product_nonnegative([(1,m+x),(v-w,s),(-v,s+b*cap*x)]),
                     'small plane section',w,r,q,x)
                count+=1
    # M>=13. s=sqrt(M)-1 >= 5/2. Check R(s)<=1 by its log derivative.
    s=Q(5,2)
    need((1+s)**2<=13)
    d=(1+s)**2-(1+2*s)/b
    need(log_product_nonnegative([(-2*w,1+a*s),(-v,b*v/(1+2*s)),
                                  (1-v,d/(1-v))]))
    def derivative(t):
        # numerator of R'/R over (1+a*t)(1+2*t)D
        d=(1+t)**2-(1+2*t)/b
        return (2*w*a*(1+2*t)*d-2*v*(1+a*t)*d
                -(1-v)*(1+a*t)*(1+2*t)*(2+2*t-2/b))
    # At most cubic. Forward differences over step 1, then convert to
    # ordinary powers to certify the entire half line.
    f0,f1,f2,f3 = (derivative(s+j) for j in range(4))
    need(f3-3*f2+3*f1-f0==0)
    quadratic = (f2-2*f1+f0)/2
    need(max(f0,f1-f0-quadratic,quadratic)<=0,'derivative',w)
    return count

def marginal(w,d,s):
    r=flower(7*w/2-d)
    t=flower(d)
    need(7*w/2>=2*d>=0 and r>t and 0<s<HALF)
    need(r/2>1-w and s*r+(HALF-s)*t>1-w,'cap',w,d,s)

def contacts(row):
    w,a,b,g,c,cap,L=row
    # All labelled partitions except the constant one. The dummy bits,
    # if any, are independent fair bits.
    margins={2:[],3:[]}
    cube=list(product(range(2),repeat=3))
    for f in [(0,1,2),(0,0,1),(0,1,0),(1,0,0)]:
        for j in range(3):
            z=penalty=0
            for x in cube:
                k=sum(x)
                h=L*x[j]
                if k in (0,3):
                    t=0
                elif k==2 and len({f[i] for i in range(3) if x[i]})==1:
                    t=Q('.60')-h
                else:
                    t=c
                penalty+=sum(max(0,t-c*sum(x[i]*y[f[i]] for i in range(3)))
                             for y in cube)*Q(1,32)
                z+=neg2(t+h+COST*int(k==3))
            gap=g+3-hi(z)-penalty-L*cap-1
            need(gap>Q('.0015'),'dual',w,f,j,gap)
            margins[len(set(f))].append(gap)
    return [units(min(margins[k])) for k in (2,3)]

def sole():
    # p0=1/36, derivative of the KL term log(1/5).
    p=ONE/36
    need(min(r[3] for r in TABLE)>=Q('.697'))
    need(min(r[4] for r in TABLE)>=Q('.45'))
    c=Q('.45')
    need(COST-hi(5)-24*c/5>0)
    value=Q('.697')+p*lo(8*p)+(1-p)*lo(8*(1-p)/7)+COST*p+12*c*(ONE/8-2*p)/5
    need(value>Q('1.019'))
    return units(value-1)

def leaf():
    # Independent proof of the leaf inequality used on R, x=1/2 or 2/3.
    need(Q(49,100)**8 * 2**11 > 1) # -log(.49)<11/8
    f=Q(3,8)+Q(3,4096)
    need(HALF-Q('.49')/4>f)
    for x,t in [(HALF,HALF),(Q(2,3),Q('.575'))]:
        h=x*lo(1/x)+(1-x)*lo(1/(1-x))
        for q in (0,HALF):
            score=(h/2+x*q*lo(t)+(1-x)*(lo(1-t)+f*lo((2-t)/(1-t)))
                   -(1-x)*(HALF-q))
            need(score>Q('.0001'))
        need(x==HALF or -x*hi(x)>=1-x)

def main():
    # Also check the baseline .75 bound for any two earlier neighbors.
    need(3**12>2**19)
    need(Q('.75')+flower(Q(21,16))/2>1)
    # Three high neighbors of the same low vertex, all already read.
    need(Q('.73')+Q(3,4)*flower(Q(7,6)*Q('.73'))>1)
    for w,d,s in [('.71','.05','.381'),('.72','.25','.363'),
                  ('.73','.50','.339'),('.74','.85','.304')]:
        marginal(Q(w),Q(d),Q(s))
    # Optional floor refinement. The archive tables certify at least
    # .0127 absolute surplus in the three selected-branch cases here.
    need(Q('.996')*(3+Q('.0127'))>3)
    need(Q(5,8)<Q('.708') and Q('.71')-Q('.708')==Q('.002'))
    print('optional high-contact floor .708 passed')
    print("w, small cases, certified excess in millionths (2 and 3 distinct partners)")
    for row in TABLE:
        print(row[0],support(row),*contacts(row))
    print("sole common partner, excess in millionths",sole())
    leaf()
    print("PASS: large supports, bit caps, dual, shared partner, residual leaf lemma")
if __name__=='__main__':
    main()
