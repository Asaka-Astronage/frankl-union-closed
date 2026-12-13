"""Arithmetic in high.md. The proof for unbounded k is in section 3."""
from fractions import Fraction as F
from random import Random
from collections import defaultdict
rng=Random(20300413)
trials=0
for k in range(8,129):
    assert F(k-1,3)-F(k-3,8)==F(5*k+1,24)
    assert -F(1,8*k)+F(3,8*(5*k+1))<0
    assert F(k-1,2**k)<=F(1,4)
    for _ in range(4):
        # Simulate an arbitrary preorder transversal using masks with a
        # 3-bit high part and a 4-bit low part. No graph hypothesis.
        C=[rng.randint(0,127) for j in range(k)]
        T=[c>>4 for c in C]
        b=max(T.count(t) for t in T)
        if b>k-7:continue
        z=[rng.randint(1,30) for j in range(k)]
        w=[r*r for r in z]
        den=sum(w)
        Q=F(sum(z)**2,den)
        V=F(sum(r*r for r in w),den**2)-F(1,k)
        assert k-Q>=(k-1)*V
        num=0
        for r in range(k):
            u=sum(C[r]&~v==0 for v in C)
            total=0
            for j in range(k):
                if j==r:total+=w[j]*2**max(2,u)
                else:total+=w[j]*((2-(T[r]&~T[j]!=0))*2**(max(2,u)-2)+(C[r]&~C[j]==0)*2**(max(2,u)-u))
            num+=w[r]*F(total,2**max(2,u))
        P=num/den**2
        upper=F(3,8)+(F(1,2)+F(b,8))*(V+F(1,k))+F(max(w),4*den)
        assert P<=upper<F(1,2)+(k-Q)/3
        trials+=1
print('k = 8..128, 121 arithmetic checks; admissible samples',trials,'PASS')
