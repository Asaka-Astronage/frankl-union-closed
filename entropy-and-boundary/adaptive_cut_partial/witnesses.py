"""Directed row scores, one-bit obstruction and a within-coordinate mixture."""
from fractions import Fraction as F
from certify_game import I, Dec, prepare, h, ln, g0

def rat(x):
    return I(x.numerator)/x.denominator

def scores(p,q,t,T,j):
    m=1-I(p);g=2*m-1;t=I(t);T=I(T);q=I(q);r=1-t
    a=I(1)/2**j
    B=T+2*m*a/g-1;L=g*T
    assert B.lo>=0
    d0=h(m*m)-h(m)
    J=h(t*m+r*m*m)-t*h(m)-r*h(m*m)
    bu,cm,Fj,Hj=prepare(m,q)
    f0=Hj[j-2];f=Fj[j-2]
    return (B*d0+L*(J+r*d0)+f0,
            B*bu+L*r*cm+f,
            B*(t*d0+r*bu)+L*(J+r*bu)+t*f0+r*f)

def record_examples():
    vals=[]
    for q in ['.6845','.8500']:
        vals.extend(scores('.389105',q,'.5411','4.5483',4))
    print('exactly rounded two-rate menu, static min lower',min(x.lo for x in vals))
    assert min(x.lo for x in vals)>Dec('.000015')
    vals=[]
    for q in ['.6845','.85545']:
        high=scores('.389105',q,'.99','1.9774',3)
        low=scores('.389105',q,'.01','1.9774',3)
        vals.extend([high[0],low[1],high[2]])
    print('separate copied/unexposed densities, common prices, min lower',min(x.lo for x in vals))
    assert min(x.lo for x in vals)>Dec('.0026')
    vals=[]
    for q in ['.6845','.8551']:
        high=scores('.390',q,'.99','1.9774',3)
        low=scores('.390',q,'.01','1.9774',3)
        vals.extend([high[0],low[1],high[2]])
    print('separate copied/unexposed densities at .390, min lower',min(x.lo for x in vals))
    assert min(x.lo for x in vals)>Dec('.00032')
    for p,hi in [('.389105','.85545'),('.391','.85489')]:
        vals=[]
        for q,T in [('.6845','.89'),(hi,'50')]:
            hom,cp,un=scores(p,q,'.50',T,3)
            if q=='.6845':vals.append(hom)
            vals.extend([cp,un])
            print('label-specific T',p,q,T,'copied/unexposed',cp,un)
        print('label-specific T including homogeneous with T=.89, min lower',min(x.lo for x in vals))
        assert min(x.lo for x in vals)>Dec('.0037')

def single_site():
    for m,label in [(F(4,5),'code143'),(F(31,50),'lift')]:
        g=m*(1-m)
        logodds=ln(rat(m/(1-m)))
        upper=-rat(g/2)*logodds
        print(label,'m',m,'u',g,'ordinary / unordered uniform upper',upper)
        assert upper.hi<0
        p=F(77821,200000)
        abar=(1-2*p)/(2*(1-p))
        w2=(abar-F(1,8))/(F(1,4)-F(1,8))
        assert 0<=w2<=1 and w2/4+(1-w2)/8==abar
        sharp=-rat(g*p/(1-p))*logodds
        print(label,'sharp priced singleton supremum',sharp,'w2',w2,'w3',1-w2)


def same_site():
    m=F(122179,200000);qs=[F(1369,2000),F(17109,20000)]
    law={}
    # Word bits in order selector, live, target. Omission is target bit 0.
    for s,q in enumerate(qs):
        b=m/q
        law[s|4]=(1-b)/2
        law[s|2]=b*q/2
        law[s|2|4]=b*(1-q)/2
    assert sum(law.values())==1 and all(x|y in law for x in law for y in law)
    for s,q in enumerate(qs):
        assert sum(v for x,v in law.items() if x&1==s and not x&4)==m/2
        assert law[s|2]/(law[s|2]+law[s|6])==q
    q0,q1=qs
    nested={4:1-m/q0,5:m/q0-m/q1,3:m,7:m/q1-m}
    assert sum(nested.values())==1 and all(x|y in nested for x in nested for y in nested)
    for flag,q in zip([1,2],qs):
        live=sum(v for x,v in nested.items() if x&flag)
        assert nested[3]/live==q and live*q==m
    print('one target at two shared public depths, nested rational law',nested)
    mixed=sum(rat(m*m/(a*b*4))*h(rat(a*b)) for a in qs for b in qs)
    whole=sum(rat(m*m/(a*a*2))*h(rat(a*a)) for a in qs)
    print('single target: selector/live/target rational law',law)
    print('independent arms fine union entropy',mixed,'shared selector',whole,'difference',mixed-whole)
    assert (mixed-whole).lo>0 or (mixed-whole).hi<0

if __name__=='__main__':
    single_site()
    family={a|b for a in (0,1,2,3,7) for b in (0,8)}
    assert len(family)==10 and all(x|y in family for x in family for y in family)
    m=F(4,5)
    print('nonempty count cut, late unordered fibre at j=3',rat(m**3-m)*ln(4))
    record_examples()
    same_site()
