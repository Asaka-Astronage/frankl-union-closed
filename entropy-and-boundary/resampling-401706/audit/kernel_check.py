"""Cross-check all bucket boundaries and a reproducible stratified log/root sample."""
from decimal import Decimal, getcontext
from math import isqrt
from random import Random
from subprocess import run
getcontext().prec = 80
random = Random(19703)
S = 2**48
numbers = {k*2**36+j for k in range(4096,8193) for j in (-1,0,1)}
for e in range(61):
    numbers.update([2**e,2**(e+1)-1])
    numbers.update(random.randrange(2**e,2**(e+1)) for _ in range(64))
numbers.add(2**61)
lines = run(['./indep_verify','--kernel'],input=''.join(f'{x}\n' for x in sorted(numbers)),
            check=True,capture_output=True,text=True).stdout.splitlines()
width = 0
for v,line in zip(sorted(numbers),lines,strict=True):
    x,lo,hi,r = map(int,line.split())
    actual = (Decimal(x)/S).ln()*S
    if x!=v or r!=isqrt(x*S) or not lo<=actual<=hi:
        raise ArithmeticError(line)
    width=max(width,hi-lo)
print('log/root controls',len(lines),'max log interval width',width,'at 2^48')
