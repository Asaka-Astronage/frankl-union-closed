"""Two-dimensional rational certificate using the same kernel in both budgets."""
from fractions import Fraction as Q
from verify_kernel import verify
import verify_fiber as original
from verify_two_orders import prepare

BETA=Q(11,4)
V=Q(186085,100000)
NU=-Q(3502,100000)
RATIO=Q(4236,1000)
# Piecewise linear entropy transfer: (hundredths of a, millionths of shift).
SHIFTS=[(50,1000),(55,1040),(58,7632),(60,17686),(62,16226),(65,13154),
        (68,10500),(70,8207),(74,5176),(78,2593),(81,715),(83,74),(86,0),
        (90,121),(94,10398),(97,18746),(100,27093)]
CUTS=[(Q(61,100),Q(19177,100000)),(Q(62,100),Q(2473,100000))]


def tighter_lines():
    from verify_exponent import entropy, log, verify_lines
    nodes=[Q(m,1000) for m in range(625,991,5)]
    nodes += [Q(m,10000) for m in range(9920,10000,10)]
    nodes += [1-Q(1,k) for k in (2000,5000,10000,30000,100000)]
    def midpoint(interval):
        return (interval.lo+interval.hi)/2
    rows=[]
    for x in nodes:
        h=midpoint(entropy(x))
        hp=midpoint(log((1-x)/x))
        log_minus=midpoint(log(1-x))
        log_plus=midpoint(log(1+x))
        d=(1-x)**2*log_minus+(1-x*x)*log_plus
        dp=-2*(1-x)*log_minus-2*x*log_plus
        slope=Q(round(10**8*(dp*h-d*hp)/h**2),10**8)
        intercept=Q(round(10**8*(d/h-x*slope))+16,10**8)
        rows.append((x,slope,intercept))
    verify_lines([original.ALL_LINES[0]]+rows)
    original.ALL_LINES=original.ALL_LINES+rows
    original.coeffs.cache_clear()
    original.linear_upper.cache_clear()


if __name__=='__main__':
    assert (RATIO-2)**2<5
    prepare()
    tighter_lines()
    print('entropy upper slopes',original.coeffs())
    minimum=verify(BETA,V,NU,SHIFTS,CUTS)
    margin=Q(588780,10**12)
    assert minimum>=margin
    gamma=1/(1/BETA-margin/2)
    eta=sum(weight for cut,weight in CUTS)
    assert V-1/gamma+eta/2<2 and gamma>BETA+Q(1,500000)
    print('uniform positive margin',margin,'finite regular exponent',gamma)
    print('finite regular base n/(32D); fixed-width exponent > 2.750002')
    print('PASS beta',BETA)
