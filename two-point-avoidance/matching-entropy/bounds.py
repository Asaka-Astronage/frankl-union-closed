"""Self-contained constants. The other two one-point inputs affect only the last table."""
from fractions import Fraction as R
from functools import cache
from math import ceil,floor
from collections import Counter
from thresholds import log
C=R('1.61803398')
K=R('.618033989')
@cache
def ln(t):
    a=log(t);return R(floor(a.l*10**17),10**17),R(ceil(a.h*10**17),10**17)
def cert_kernel():
    assert R('1.61803399')**2>1+R('1.61803399')
    assert C*C<C+1 and K*K+K>1
    assert ln(2)[0]>R('0.693147180559') and ln(2)[1]<R('0.693147180560')
    assert C*(2*ln(C)[0]+C)>4
    assert ln(1000)[0]>R('6.9') and ln(1000)[1]<R('6.91')
    assert (2*R('.6094')-R('1.013'))*R('6.9')-R('1.013')>R('.3')
    # t>=.999, (1-t)=d
    assert R('.6094')*R('1.999')*(1+R('6.9')-R('.694')-R('.002'))-R('1.013')*(1+R('6.9'))/R('.999')>R('.1')
    assert K<R('.619') and ln(2)[1]<R('.694')
    assert 2*R(1,3)**31/(31*(1-R(1,9)))<R(1,10**12)
    assert R('.9')*ln(9)[0]>ln(7)[1]
    def f(t):
        l,h=ln(t);a,b=ln(1-t)
        return (-h-b*(1-t)/t,-l-a*(1-t)/t)
    for j,k in [(3,R('2.14')),(4,R('2.61')),(5,R('3.05'))]:
        assert (j-k)*R('6.9')>k
        assert j*R('.999')**(j-1)*(1+R('6.9')-ln(j)[1]-R('.005'))>k*(1+R('6.9'))/R('.999')
        def cover(x,y):
            if f(y**j)[0]>k*f(x)[1]:return 1
            assert (y-x)>R(1,10**7)
            z=(x+y)/2
            return cover(x,z)+cover(z,y)
        print('scalar arity',j,'factor',k,'intervals',cover(R('.001'),R('.999')))
def verify_kl():
    def prod(t):return t*(1-t)
    def split(p,q,u,v):
        w=1-q
        if w*u>q:return 1
        z=1-w*u/q
        step=min(2*w*u,(1-z)*(2*w*u+p*z))/(2-p)
        value=2*(prod(p)**2+w*w*min(prod(u),prod(v))**2+p*(2-p)*step**2)
        if value>=R('.215'):return 1
        assert q-p>R(1,10**6)
        if (q-p)*4>v-u:
            t=(q+p)/2
            return split(p,t,u,v)+split(t,q,u,v)
        t=(v+u)/2
        return split(p,q,u,t)+split(p,q,t,v)
    assert R('.215')>4*(1-R('.585')*C)
    print('KL .215 at cap .415 boxes',split(1-K,R('.415'),1-K,R(1)))
def majority():
    A=128;B=R('.368034')
    # Prove even the 0.368034 line, no external one-point or small-N theorem.
    assert 2*((1-K)*K)**2>R('.11')
    assert (K-R('.5'))*ln(A)[0]>R('.867')*K and R('.867')**2>R(3,4)
    assert K-R('.25')<B and (1+6*K)/13<B
    @cache
    def freq(n):
        assert n>=2
        t=1-K+K*R('.11')/ln(n)[1]
        return ceil(n*min(t,R('.5')))
    stats=Counter()
    def test(a,b):
        J=ceil(2*a+b-2*B*(a+b))-1
        if max(3*freq(a)+1,freq(b))>J:return 'counts'
        Z=3*a+b;r=R(3*a,Z)
        gap=(1-R(J,Z))/K*(r*ln(a)[0]+(1-r)*ln(b)[0])-r*r*ln(a)[1]-(1-r*r)*ln(b)[1]
        if gap>0:return 'entropy'
        def prod(t):return t*(1-t)
        l=R(freq(a),a)
        x=min(prod(l),prod(min(1,R((J-1)//3,a))))
        y=min(prod(R(freq(b),b)),prod(min(1,R(J,b))))
        z=l*(1-min(1,R(J-3*freq(a),b)))
        assert gap+2*(r*r*x*x+2*r*(1-r)*z*z+(1-r)**2*y*y)>0,(a,b,J)
        return 'divergences'
    for a in range(2,A):
        for b in range(a,12*a):stats[test(a,b)]+=1
    print('zero-input majority',B,stats)
    for c in [1-K,R('.3850905'),R('.3888')]:
        assert (1-c)**2>B
        print('one point',c,'square',(1-c)**2,'majority Q',(1-c)/2,'plain critical p',1-R(1,3)/(1-c))
    assert R('.37356544')==(1-R('.3888'))**2
    assert R('.37811369319025')==(1-R('.3850905'))**2
    assert 8**8==256**3
    assert R('1.61803399')*R('.6094')+R('.026')<R('1.013')
    assert R(1,3)>(1+14*K)/29
if __name__=='__main__':
    cert_kernel()
    verify_kl()
    majority()
