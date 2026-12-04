"""Compare size and log product layers in one labelled five-coordinate family."""
from fractions import Fraction
from power_counts import evaluate
F={1,3,5,6,7,15,23,31}
assert all(a|b in F for a in F for b in F)
for layer,want in [('size',4),('log',3)]:
    ratios=[]
    for x in range(5):
        h,g,_=evaluate(F,5,1,x,layer)
        ratios.append(Fraction(h,g))
    assert max(ratios)==want
    print(layer,ratios,'maximum',want)
