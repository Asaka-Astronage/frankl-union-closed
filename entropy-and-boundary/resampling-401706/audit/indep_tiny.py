"""Reconstruct the Bernstein vectors by exact collocation, and bound the tiny loss."""
from decimal import Decimal, getcontext
from fractions import Fraction as Q
from math import comb, factorial, isqrt

getcontext().prec = 80

def require(ok):
    if not ok:
        raise ArithmeticError('tiny check failed')

def bernstein_at_degree(deg, function):
    # Recover all coordinates from deg+1 interior samples. Invert with rational pivots.
    samples = []
    for i in range(1, deg+2):
        x = Q(i, deg+2)
        samples.append([comb(deg,j)*x**j*(1-x)**(deg-j) for j in range(deg+1)] + [function(x)])
    for j in range(deg+1):
        row = samples[j]
        require(row[j] != 0)
        samples[j] = [y/row[j] for y in row]
        for i, r in enumerate(samples):
            if i != j:
                samples[i] = [p-r[j]*s for p,s in zip(r,samples[j])]
    result = [r[-1] for r in samples]
    for x in [Q(1), Q(1,2), Q(1,100000)]:
        require(function(x) == sum(c*comb(deg,j)*x**j*(1-x)**(deg-j) for j,c in enumerate(result)))
    return result

def calculus(x):
    n = 12 + x*x*(6+x*x*(5*x*x-1))
    m = 4*(2+x**3)
    return 125*(1+x**2)*(n-m)**2-72*n*(2*n-3*m)/x

def binary(x):
    z = x/2
    v = z*z*(3-2*z)
    return (1+v*(Q(1,2)+v/3))*(3-2*z)

a14, a7 = bernstein_at_degree(14,calculus), bernstein_at_degree(7,binary)
require(min(a14)==Q(175844,1001) and min(a7)==Q(8,3))
print('Bernstein min/index',min(a14),a14.index(min(a14)),min(a7),a7.index(min(a7)))
# Use the direct log(2) series sum 1/(j 2^j), with geometric majorant.
lo = sum(Q(1,j*2**j) for j in range(1,70))
hi = lo + Q(1,70*2**69)
require(Q('.693') < lo < hi < Q('.694'))
step = Q('1.05132')
exp_sum = sum(Q(1,20**j*factorial(j)) for j in range(10))
require(exp_sum + Q(1,20**10*factorial(10))*Q(220,219) < step and step**46 < 10)
require(Q(5,2)**2>5 and Q(1)+Q(1,20)+Q(1,760)<step)
for r,t in [(Q('0.1'),Q('2.3')),(Q('0.5'),Q('.693'))]:
    require(r*((t+1-r)**2+t+Q('.693')+1-r/2)>Q('1.388'))
    require(-2*t-1+3*r<0)
require(Q('1.65')>2*hi and Q('.81')-hi>Q('.1'))
require((1-2*Q('.81')/Q('1.9'))/(1-Q('.81'))**2>4)
q, U, V = Q('.5982945'), Q('2.1'), Q('1.8')
alpha = Q('1.514')
require(alpha*(1+U*U+V*V)<Q('3.62')**2)
require(U*U*8*(1-q)>Q('2.06')**2*3*(1+q)*Q('.694'))
require(V*V*Q('.04')>Q('.432')**2*Q('.694'))
require(2*Q('.694')<Q('1.18')**2 and Q('3.62')<Q('3.7'))
require(Q('1.56')**2 < Q('.432')**2*Q('14.1'))
# Replace the square root by an exact rational lower approximation.
bounds = []
for i in range(23,140):
    t = Q(i,10)
    z = (t+Q('.1'))*10**80
    lower = Q(isqrt(z.numerator//z.denominator),10**40)
    require(lower**2 <= t+Q('.1'))
    factor = max(0,Q('1.56')-Q('.432')*lower)
    bound = factor*Q('1.18')*step**(i+1)/(t+Q('.9'))
    require(bound<Q('3.7'))
    bounds.append((bound,i))
worst,idx = max(bounds)
print('tiny bins',len(bounds),'tail zero, worst bin',idx,'upper ~',Decimal(worst.numerator)/worst.denominator)
reserve = 2*q*alpha-Q('3.7')**2*Q('.0001')-Q('1.81025')
excess = reserve-Q(26550632383127709,10400000000000000000000)
require(excess==Q(147607767616872291,10400000000000000000000)>0)
print('tiny excess above D',reserve,'above target',excess)
