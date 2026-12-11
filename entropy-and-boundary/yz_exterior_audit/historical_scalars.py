"""Reconstruct the two missing lower-cap scalar comparisons from their proof texts."""
from scalar_checks import *
from low_profile import div
def root():
    s0=I('.61266');sp=I('.612685360206');p=1-s0;gg=2*s0-1
    B=h(I('.5'));b=I('1.2375')*(sp-s0)
    c=I('.2243')/(gg-I('.2243'));h0=B-h(sp)+(1+c)*b/gg
    K=2/I('.00455');assert K.lo>(4/I('.0177')).hi and K.lo>(p*c/gg).hi
    diff=s0*(B-h(s0))-I('.00111')-(p/gg+K)*b-h0/(8*B*(K-1))
    assert (2*sp*((1+s0)/s0).log()+2*(B-h(sp))).hi<D('1.2375') and diff.lo>D('.0007044')
    print('e475631a91a0e121 final contradiction',diff)
def donor():
    c,s,B,sd=I('.3875'),I('.6125'),h(I('.5')),I('.0401');g=B-h(s);j=h(s)-h(s.sq())
    for txt,ah,high in [('.3875','2.317','0'),('.400','2.103','.000469'),('.425','1.750','.00376')]:
        a=I(txt);alpha=I(ah);z=(I('.5')-s*a)/c
        assert a.hi<z.lo and z.hi<(1-(1-a).sq()*(1-a)).lo
        assert max(((1-z).log()/(1-a).log()).hi,(3*z.log()/a.log()).hi)<alpha.lo
        def bias(u):return div(u,c)+(1+(alpha-1)*u)*div(u,a)
        v=bias(c) if txt!='.3875' else I(0)
        sec=(bias(I('.125'))-v)/(c-I('.125'))
        assert sec.hi<D('1.64') and v.hi<=D(high)
        print('a56de07c532b5737 bias,secant',txt,v,sec)
    xl,xm=I('.001'),I('.804')
    wl,wm=c/(1-xl),s/xm
    el,em=wl*h(xl),wm*h(xm)
    vl=(2*s-1)-wl*(2*xl*h(xl)-h(xl.sq()))/h(xl)
    vm=wm*h(xm.sq())/h(xm)-1
    H_l=(j-vm*(g+sd))/(vl-vm);H_m=g+sd-H_l
    assert el.hi<D('.09') and em.hi<D('.379') and 0<vm.lo and min(H_l.lo,H_m.lo)>0
    room=H_l*(1-h(2*xl.sq())/h(xl))-vm*H_m-g
    r0=c+c.sq()*s
    before=c*sd+(1+c)*div(c,1/(1+c+(1+c.sq()).root()))-(B-h(r0))-s*g
    after=s*g-c*sd
    assert room.lo>D('.0005') and before.lo>D('.00010292') and after.lo>D('.00009869')
    print('common surplus, before and after',room,before,after)
if __name__=='__main__':root();donor()
