from collections import Counter
from fractions import Fraction
from itertools import product

def phases(q):
    # Each coordinate on the left is fixed to 1 on the right, and conversely.
    mask=(1<<q)-1
    left={1|(mask<<2)|(u<<(q+2)) for u in range(mask+1)}
    right={2|(mask<<(q+2))|(u<<2) for u in range(mask+1)}
    return left,right

def cells(left,right,common,tag_count=2):
    modes=1<<tag_count
    mask=modes-1
    return {(x<<tag_count)|1 for x in left}|{(y<<tag_count)|(mask^1) for y in right}|{
        (z<<tag_count)|s for z in common for s in range(modes)}

def play():
    for q in (1,2,3,4):
        a,b=phases(q)
        c={x|y for x in a for y in b}
        f=cells(a,b,c)
        meets={x&y for x in a for y in b}
        witnessed=sum(any(z&x&y==z for z in c) for x in a|c for y in b|c)
        print('q,pure,raw meets,common,true lower pairs,all pairs:',q,len(a),len(meets),len(c),witnessed,(len(a)+len(c))**2)
        for k in (2,3,4):
            g=cells(a,b,c,k)
            x=2
            tag=sum(1 for row in g if row&1)
            d=sum(1 for row in g if row>>(k+x)&1)
            print('tags,total,tag frequency,data frequency:',k,len(g),Fraction(tag,len(g)),Fraction(d,len(g)))
    for k in (2,3,4):
        for n in (1,3,7):
            block=1+(1<<n)
            mult=block**(k-1)
            ranked=Fraction(1<<(n-1),block)
            print('Das-Wu blocks,free bits,M,rank:',k-1,n,mult,ranked)
if __name__=='__main__':
    play()
