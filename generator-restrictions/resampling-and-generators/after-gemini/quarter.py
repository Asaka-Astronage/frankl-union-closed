"""Finite part of Note 43, conditional on the union-closed sets conjecture.
Run python3 -IB quarter.py. Pass --direct for a second arithmetic path.
No data files, numerical libraries, search timeout, or untrusted certificates.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
import sys

DIRECT = '--direct' in sys.argv
tests = Counter()

def require(result,*data):
    if not result:
        raise ArithmeticError(data)

def ratio_boxes():
    # For T in [m/1000,(m+1)/1000], check
    # T*(20-T)/((T+1)*(T+3)) * log(T) < log(13).
    # Round the exponent up. Bases and exponents are nonnegative.
    for m in range(1000,20000):
        num = (m+1)*(20000-m)*1000
        den = (m+1000)*(m+3000)
        t = (num+den-1)//den
        require(pow(m+1,t) < pow(1000,t)*P13,m,t)
    print('T windows proved with powers',19000)

P13 = 13**1000
S = 10**22

def series(t):
    # t = (u-1)/(u+1), 1<=u<=2. Enclose S*log(u).
    require(0<=t<=Q(1,3))
    p = S*2*sum(t**j/j for j in range(1,54,2))
    return int(p), int(p+2*S*t**55/(55*(1-t*t)))+1

lg2 = series(Q(1,3))
@lru_cache(None)
def bounds(v):
    e = v.bit_length()-1
    z = series(Q(v-2**e, v+2**e))
    return z[0]+e*lg2[0],z[1]+e*lg2[1]

def nonnegative(vals,coefs):
    if not DIRECT:
        lo=hi=0
        for v,c in zip(vals,coefs):
            if v>1 and c:
                a,b=bounds(v)
                lo += c*(a if c>0 else b)
                hi += c*(b if c>0 else a)
        if lo>=0:return True
        if hi<0:return False
    pos=neg=1
    for v,c in zip(vals,coefs):
        if v>1:
            if c>0:pos *= v**c
            if c<0:neg *= v**(-c)
    return pos>=neg

def necessary(L,H,J):
    """Weighted one-draw vs. two-draw inequality at a chosen projection.
    Entries in L,H count rows. Ignore zero labels. A missing join is fatal.
    """
    n=len(L)
    require(len(H)==n and n&(n-1)==0)
    v=L+H
    require(min(v)>=0)
    active=[(i,s*(3 if i<n else 1)) for i,s in enumerate(v) if s]
    z=sum(w for i,w in active)
    tests[n]+=1
    c=[0]*(2*n)
    for i,w in active:
        c[i]-=2*(z-J)*w
        for j,r in active:
            if not v[i|j]:return False
            c[i|j]+=w*r
    return nonnegative(v,c)

def lower_families(a):
    # All finite lattices labelled in linear extension order. Principal ideals
    # are closed under intersection, and include a bottom and a top.
    def visit(rows):
        i=len(rows)
        if i==a-1:
            yield rows+[(1<<a)-1]
            return
        for s in range(1,1<<i,2):
            if all((r&s)==r if (s>>k)&1 else (r&s) in rows
                   for k,r in enumerate(rows)):
                yield from visit(rows+[s+(1<<i)])
    yield from visit([1])

def odd_shapes(a):
    k=(a+1)//2
    counts=Counter()
    for rows in lower_families(a):
        counts['all']+=1
        # Every row with just one cover requires an incidence column missing
        # exactly that principal ideal. Columns are complements of ideals.
        for i,u in enumerate(rows[:-1]):
            up=[t for t in rows[i+1:] if t>>i&1]
            if all(t&up[0]==up[0] for t in up) and a-u.bit_count()>k:
                break
        else:
            if any(sum(t>>i&1 for t in rows)>=k for i in range(1,a)):
                counts['row']+=1
            else:
                require(a==5 and rows==[1,3,5,9,31],rows)
                counts['diamond']+=1
    print('lower order',a,dict(counts))

def push(h,mask):
    # Project onto the coordinates in mask, preserving their order.
    ids=[1<<i for i in range(mask.bit_length()) if mask>>i&1]
    out=[0]*(1<<len(ids))
    for i,x in enumerate(h):
        if x:
            loc=sum(1<<j for j,bit in enumerate(ids) if bit&i)
            out[loc]+=x
    return tuple(out)

def block(a,b,J,l):
    # B is a nonempty lower row. Every member of B has exactly the same
    # l lower occurrences. Choose the next column that cuts the most zeros.
    cap=J-3*l
    seen=Counter()
    @lru_cache(None)
    def test(h):
        return necessary((a-l,)+(0,)*(len(h)-2)+(l,),h,J)
    def dfs(h,left):
        n=len(h)
        seen[n.bit_length()-1]+=1
        if n>1:require(h[0]>h[-1],'unresolved',a,b,J,h)
        # Split each current cell. Both a new zero-cell hit and an all-one
        # hit are mandatory. The all-one hit follows from the upper top.
        indices=[i for i,z in enumerate(h) if z]
        parts=[0]*n
        def extend(t,rem):
            if t==len(indices):
                g=tuple(x-y for x,y in zip(h,parts))+tuple(parts)
                if not test(g):return
                # Other projections containing the new point must also pass.
                for s in range(n-1):
                    if not test(push(g,s|n)):return
                dfs(g,parts[0])
                return
            i=indices[t]
            top=min(h[i],rem,left if i==0 else rem)
            bottom=int(i==0 or i==n-1)
            for z in range(bottom,top+1):
                parts[i]=z
                extend(t+1,rem-z)
        extend(0,cap)
    dfs((b,),b)
    return seen

def diamond(b,J,laws):
    # a=5. Every point of the lower support occurs three times in L.
    # Pair one such y with an arbitrary point absent in L.
    require(all(l==3 and d*2<b for l,d in laws))
    possible=set()
    for _,d in laws:
        for t in range(1,J+1):
            for u in range(max(1,t+d-b),min(t,d)+1):
                if necessary((2,3,0,0),(b-d-t+u,d-u,t-u,u),J):
                    possible.add((d,t,u))
    print('diamond',b,J,'outside possibilities',sorted(possible))
    if not possible:return
    require((b,J)==(30,20) and possible=={(11,20,8)})
    joins=[]
    # Inside each y-cell split by two exterior coordinates, each having the
    # prescribed counts. x=0 top layer uses the same lower labels as before.
    for k in range(5,9):
        for m in range(5,13):
            H=(m-5,k-5,12-m,8-k,12-m,8-k,m,k)
            if necessary((2,3,0,0,0,0,0,0),H,J):
                joins.append((k,m))
                require(2*(20-m-k)<10,H)
    require(2*(11-8)<10)
    print('two exterior columns, simultaneous counts',joins)

def main():
    print('arithmetic', 'integer powers' if DIRECT else 'rational log bounds + exact ties')
    ratio_boxes()
    for a in (3,5,7):odd_shapes(a)
    kept=Counter()
    depth=Counter()
    for a in range(2,13):
        groups=[]
        for b in range(a,20*a):
            J=(10*a+3*b)//7
            if not necessary((a,),(b,),J):continue
            kept['pivot']+=1
            # Under Frankl some lower column has count at least ceil(a/2).
            laws=[]
            for l in range((a+1)//2,a+1):
                for d in range(1,min(b,J-3*l)+1):
                    if necessary((a-l,l),(b-d,d),J):laws.append((l,d))
            if not laws:continue
            require(max(l for l,d in laws)==(a+1)//2,a,b,laws)
            kept['one point']+=1
            if a%2==0 and a&(a-1):
                kept['even nonpower']+=1
                continue
            require(a in (2,3,4,5,7,8))
            groups.append(b)
            if a==5:diamond(b,J,laws)
            depth.update(block(a,b,J,(a+1)//2))
        if groups:print('a',a,'remaining b before row test',groups)
    print('size pairs after filters',dict(kept))
    print('prefix visits by depth',dict(sorted(depth.items())))
    print('table tests by lower array size',dict(sorted(tests.items())))
    print('PASS no unresolved case under the stated hypothesis')

if __name__=='__main__':main()
