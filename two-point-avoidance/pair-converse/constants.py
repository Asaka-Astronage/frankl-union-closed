"""Outward log tests for entropy lemmas and interval checker."""
from arithmetic import F, log
from stages import C
def check():
    c=F('1.61803398')
    assert c*c<1+c and c*(2*log(c)[0]+c)>4
    l,r=log(2)
    assert F('.69314718055994')<l<=r<F('.69314718055995')
    assert 2*F(1,3)**35/(35*(1-F(1,9)))<F(1,10**14)
    assert log(1000)[0]>F('6.9')
    w=F('.58'); t=F('1.04');m=F('.999')
    assert w*(1-F('.001')**2+2*F('6.9'))-t*F('7.9')-F('.08')>F('.2')
    assert w*2>t
    assert 2*m*w*(1+F('6.9')-r-F('.002'))-t*F('7.9')/m>F('.10')
    assert F('.74')*c>t+F('.08')
    for j,k in C.items():
        delta=F('.001')
        assert (j-k)*F('6.9')>k
        assert j*m**(j-1)*(1+F('6.9')-log(j)[1]-j*delta)>k*F('7.9')/m
        def fun(x):
            l,r=log(x);a,b=log(1-x)
            return -r-(1-x)*b/x,-l-(1-x)*a/x
        def cover(x,y,dep=0):
            if fun(y**j)[0]>k*fun(x)[1]:return 1
            assert dep<33
            z=(x+y)/2
            return cover(x,z,dep+1)+cover(z,y,dep+1)
        print('arity',j,'constant',k,'intervals',cover(delta,m))
if __name__=='__main__': check()
