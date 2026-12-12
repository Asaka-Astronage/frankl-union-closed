from decimal import Decimal, localcontext
with localcontext() as ctx:
    ctx.prec=35
    print(0)
    for i in range(2,32769):
        v=Decimal(i).ln()
        k=int(v*10**7)
        assert k<v.next_minus()*10**7<v.next_plus()*10**7<k+1
        print(k)
from fractions import Fraction as F
a=F('.9697');b=(1-a)/3
assert b+a*F('.585')>F('.577351') and b+a/3==F(1,3)
for j in range(2,33):
    print(int(10**5*(a/(a+b)**j-1)))
