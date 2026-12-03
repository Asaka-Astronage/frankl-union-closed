"""Exact parameter audit for the six-phase quadratically sized Fibonacci construction."""
from fractions import Fraction as F
from math import comb

def fibonacci(n):
    a,b=0,1
    for _ in range(n):a,b=b,a+b
    return a

for m in (160,512,1024):
    N=2*fibonacci(m+1)-1;g=(N-1).bit_length();h=3*g
    d=2048*(1<<20)*g;C0=2*d-2*h+2
    main=6*g*N;n=main+3*C0;P=main**2//2
    arm_count=3*(m+1)+2
    # For one or two corrective roles the join is specified by a mask of possible
    # optional points, together with its role set. Include no or three roles, plus six phases.
    correction_patterns=2+6*(1+32*(m+1))
    high=64*correction_patterns
    J=high*comb(arm_count,2)*2**(g//16)
    assert J<n//100
    cap=F(comb(2048*g,g//16+1)*comb(arm_count,2),(1<<20)**(g//16+1))
    assert cap<1
    lo=n-1-10*J;hi=(2*n+10*J)*fibonacci(m)
    assert lo>N and hi>lo and P>N
    for amt in (lo,hi,P):
        s=(amt.bit_length()-1)//8
        assert 4<=s<2*g and 1024*s+h<=2048*g
        assert 2**(7*s)<amt<=comb(1024*s,s)
    assert F(7,25)+F((n+1+J)*(n//2+1),2*P)<1
    # Correction contribution to total row count uses sum w=N, not number of rows times max w.
    upper=2*P+3*(2*n+10*J)*N+J+n+1
    assert main**2<=upper and upper<=2*n*n
    print('m,N bit length,g,n bit length,mixed-row bound bits,minimum correction > N, mean <= n/2:',
          m,N.bit_length(),g,n.bit_length(),J.bit_length(),True,True)
