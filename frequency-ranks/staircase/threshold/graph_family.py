"""Exact counts for the complete-graph construction; choose its best small parameters."""
from fractions import Fraction
from math import comb
from pathlib import Path
import json


def counts(q, r, u):
    partial = (1 << r)-1
    R = sum(comb(q,j)*partial**(q-j)*((1 << comb(j,2))-1) for j in range(q+1))
    D = sum(comb(q-2,j-2)*partial**(q-j)*(1 << (comb(j,2)-1)) for j in range(2,q+1))
    return R << u, D << u


def best(h):
    best_key = None
    for q in range(3,h+1):
        s = comb(q,2)
        for r in range(1,h//q+1):
            for u in range(h-q*r+1):
                R,D = counts(q,r,u)
                slope = Fraction(D-s,R-D-1)
                b = max(s,((1<<h)+1)*slope.numerator//slope.denominator+1)
                key = (b,slope,R)
                if best_key is None or key < best_key:
                    best_key = key
                    spec = dict(h=h,q=q,r=r,u=u,b=b,R=R,D=D)
    return spec


if __name__ == '__main__':
    specs = [best(h) for h in range(4,12)]
    Path(__file__).with_name('graph_results.json').write_text(json.dumps(specs,indent=2)+'\n')
    for spec in specs:
        print(spec)
    print('q r h floor(10000*h*b/C)')
    for q in (8,16,32,64,128,256):
        r = (q+2)//2 + 2*(q-1).bit_length()
        h, s = q*r, comb(q,2)
        C = 1 << h
        R,D = counts(q,r,0)
        b = max(s,1+(C+1)*(D-s)//(R-D-1))
        a = 1 << (h-2*r)
        assert b*(R-D-1) > (C+1)*(D-s)
        assert R >= s*a and (q-1)*D <= q*a
        print(q,r,h,10000*h*b//C)
