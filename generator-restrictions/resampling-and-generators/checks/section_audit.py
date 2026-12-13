"""Independent finite checks of the section argument. No theorem or other checker imported.
All union-closed families on a fixed labelled ground set of size 1 to 4, including
ones with missing ground points. For the tagged words, all visible bit strings
of length 4 are allowed. This does not verify the resampling theorem itself.
"""
from itertools import product, combinations_with_replacement
from collections import defaultdict
from math import prod

def need(p):
    if not p: raise ArithmeticError("check failed")

def sections(n):
    families = count = varying = rare = flat = equal = 0
    points=range(n)
    rows=range(1 << n)
    for h in range(1,1 << (1 << n)):
        F={r for r in rows if (h >> r)&1}
        if any((r|s) not in F for r,s in combinations_with_replacement(F,2)): continue
        families+=1
        N=len(F)
        freq=[sum((r>>i)&1 for r in F) for i in points]
        for S in rows:
            count+=1
            D=defaultdict(set)
            for r in F: D[r&S].add(r&~S)
            if len(D)==N:continue
            varying+=1
            M=max(freq[i] for i in points if not (S>>i)&1)
            K=prod(len(X)**len(X) for X in D.values())
            J=1
            for a,b in combinations_with_replacement(D,2):
                X,Y=D[a],D[b]
                cross={x|y for x in X for y in Y}
                need(cross<=D[a|b])
                J*=len(cross)**(len(X)*len(Y)*(1 if a==b else 2))
            # Natural logarithms: N L=log K and N^2 times mean log support=log J.
            target=K**(2*(N-M))
            need(J>=target)
            equal+=J==target
            if J<=K**N:
                need(2*M>=N)
                flat+=1
            if 100000*M<=40111*N:
                rare+=1
                need(J>K**N)
    print(n,families,count,varying,rare,flat,equal)
def labels(fixed):
    # One of three disjoint tags per class, class 0 below, 1 above, 2 fixed.
    words=[(t,x) for t in range(9) for x in (range(16) if t<6 else [fixed])]
    pairs=defaultdict(list)
    for a,b in product(words,repeat=2):
        pairs[((1<<a[0])|(1<<b[0]),a[1]|b[1])].append((a,b))
    counts=[0,0,0]
    for (_,g),bucket in pairs.items():
        for P,Q in product(bucket,repeat=2):
            need(sorted(a[0] for a in P)==sorted(a[0] for a in Q))
            kind=sum(t>=6 for t,x in P)
            counts[kind]+=1
            cross=[(a//3,b//3,x|y) for (a,x),(b,y) in product(P,Q)]
            if kind==0:
                lower=sum(t//3==0 for t,x in P)
                need(sum(a==b==0 for a,b,z in cross)==lower**2)
                # Sum of four cross scores minus sum over four arms,
                # at least half the total number of mixed pairs per bit.
                for i in range(4):
                    total=sum((z>>i)&1 for a,b,z in cross)
                    arms=sum((x>>i)&1 for t,x in P+Q)
                    mixed=sum(((a[1]^b[1])>>i)&1 for a,b in (P,Q))
                    need(2*(total-arms)>=mixed)
            elif kind==1:
                normal=[(a,b,z) for a,b,z in cross if a<2 and b<2]
                need(len(normal)==1 and normal[0][0]==normal[0][1])
                if fixed:
                    need(g==15 and all(z==15 for a,b,z in cross if max(a,b)==2))
                else:
                    need(all(x==g for t,x in P+Q if t<6))
                    need(all(z==(0 if min(a,b)==2 else g) for a,b,z in cross))
            else:
                need(g==fixed and all(z==fixed for a,b,z in cross))
    print('fixed',fixed,'tagged quadruples ordinary/mixed/fixed',*counts)
if __name__=='__main__':
    print('n families projections varying rare nonexpanding equality')
    for n in range(1,5):sections(n)
    for x in (0,15):labels(x)
    print('PASS')
