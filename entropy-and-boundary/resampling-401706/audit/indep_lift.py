"""Rebuild the lift by counting type incidences and summing each experiment."""
from decimal import getcontext, Decimal
from fractions import Fraction as Q
from math import comb
getcontext().prec=80

def check(b):
    if not b:
        raise ArithmeticError('lift')

def display(x):
    return Decimal(x.numerator)/x.denominator

c = Q(4017055,10**7)
rates = [(1,Q('0.764')),(Q('0.025'),Q('.85'))]
budget = sum(w*(k+1) for w,k in rates)
slope = budget-sum(w for w,k in rates)/2
eps = Q(26550632383127709,104*10**20)
normal = (slope-eps)/slope
fixed = 1-normal
check((budget,slope)==(Q(7241,4000),Q(5191,4000)) and 0<fixed<c<normal<1)
for b in [1,0]:
    f4,f5 = [Q(comb(10,h-1),comb(11,h)) for h in [4,5]]
    fraction = ((c-fixed*b)/normal-f4)/(f5-f4)
    check(0<fraction<1 and normal*((1-fraction)*f4+fraction*f5)+fixed*b==c)
    print('five probability for fixed bit',b,fraction)
for count in range(3):
    full_first = count>0
    empty_second = count==2
    check(int(full_first)+int(empty_second)==count and 2*5<11 and 4>0)
prob = [normal**2, 2*normal*fixed, fixed**2]
cross = sum(p*(1-Q(j*j,4)) for j,p in enumerate(prob))
original = sum(prob[0:2])
check(cross==normal*(1+fixed/2) and original==normal*(1+fixed))
check(sum(w*(cross+k*original) for w,k in rates)==normal*(budget+eps))
check(rates[0][1]*prob[0]>0)
limit = c/normal
check(limit==Q(5421658451300000000000,13496573449367616872291))
base = Q('.40166')
old_budget = 1+Q('.764')+Q('.022')*Q('1.85')
old_slope = old_budget-Q('1.022')/2
long = base*(1+Q('.000005')/old_budget)
note = base*old_slope/(old_slope-Q('.000005'))
check(long==base*Q(360941,360940) and note==Q(259813771,646847500))
check(limit>note>long)
for name,z in [('p >',limit),('Long gain',limit-long),('Note 42 gain',limit-note)]:
    print(name,z,display(z))
