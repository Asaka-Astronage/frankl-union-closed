from math import comb

def tail(n, lo):
    x = comb(n,lo)
    total = 0
    for j in range(lo,n+1):
        total += x
        x = x*(n-j)//(j+1)
    return total

f = {x for x in range(64) if x & 7 == 7 or x & 56 == 56}
assert len(f)==15 and all(sum(x>>j&1 for x in f)==11 for j in range(6))
assert all(63^(1<<j) in f for j in range(6))
assert len([x for x in f if min((x^7).bit_count(),(x^56).bit_count())<=2])==14
ball = {x for x in f if x&7==7 and (x^7).bit_count()<=2}
assert len(ball)==7 and any(x|y not in ball for x in ball for y in ball)
print('six-point regular witness, rows, covered rows, degree, truncated fiber: 15 14 11 7')
for k in (128,512,2048,8192):
    w=1
    while w**3<k*k: w+=1
    s=k//2-w-1
    t=k//2+w
    assert s>=k//4 and k-s>=2*(k//5)
    full=(1<<(2*k))-1
    first=(1<<k)-1
    center=(1<<s)-1 | (((1<<t)-1)<<k)
    q=(1<<(k//4))-1
    part=(1<<(k//5))-1
    z=full^q
    x=z^(part<<s)
    y=z^(part<<(s+k//5))
    assert x|y==z
    assert (x&first).bit_count()>=s and (y&first).bit_count()>=s
    assert min((x>>k).bit_count(),(y>>k).bit_count())>=t
    r=11*k//10
    assert max((x^center).bit_count(),(y^center).bit_count())<=r<(z^center).bit_count()
    volume=tail(k,s)*tail(k,t)
    bad=tail(2*k,r+1)
    if k==8192: assert 1000*bad<volume
    print('actual core dimension, radius, input distance, union distance:',2*k,r,(x^center).bit_count(),(z^center).bit_count())
print('k=8192: both pure arms have more than 999/1000 of their rows in their own ball')
