"""Directed finite-game signs on either side of each reported transition."""
from functools import lru_cache
from budget_lp import Game, np
from certify_records import I, Dec, h, ln, ln2, prepare
from interval_arithmetic import hp

DEN = 10**14


class DirectedGame:
    def __init__(self, p):
        self.p = I(p)
        self.m = m = 1-self.p
        self.g = 2*m-1
        self.a = [I(1)/2**j for j in range(2,19)]+[I(0)]
        self.da = [self.g-2*m*a for a in self.a]
        self.H = [h(m*m+2*a*m*(1-m))-h(m) for a in self.a]
        self.d0=h(m*m)-h(m)
        self.game=Game(float(p),True,71)
        # Enclose the genuine implicit last grid point before interpolating the grid.
        approx=Dec(str(self.game.q[-1]+1e-7))
        gap=Dec('5e-12')
        lo,hi=I(approx-gap),I(approx+gap)
        assert (m*h(lo)/lo).lo>Dec('.295') and (m*h(hi)/hi).hi<Dec('.295')
        assert hi.hi<Dec('.858')
        end=I(lo.lo,hi.hi)-I('1e-7')
        self.data=[]
        for i in range(71):
            q=m+i*(end-m)/70
            bu,cm,ret,_=prepare(m,q)
            ff=ret[:17]+[bu]
            b=m/q
            t=2*m*q/(m+q)
            orient=-2*b*h(q)+2*m*(1-m)*ln2+bu+b*h(q)+b*b*(1-q*q)*h(2*q/(1+q))+(1-b*b)*h(t)
            late=[f-(1-h(a)/ln2)*orient for f,a in zip(ff,self.a)]
            cp=[b*cm*(1-2*a) for a in self.a]
            self.data.append((bu,cm,ff,late,cp))

    def timing(self,t):
        m=self.m
        theta=I(t)
        r=1-theta
        y=m*m
        if t==1:
            jr=h(m)-h(y)-(m-y)*hp(m)
        else:
            jr=(h(m-r*(m-y))-h(m))/r+h(m)-h(y)
        return theta,r,jr

    def row(self,idx,time,unit):
        t,r,jr=time
        if idx==0:
            base=self.d0
            common=self.d0+jr
            ordinary=self.H
            hybrid=[I(0)]*len(self.da)
        else:
            bu,cm,ff,late,cp=self.data[(idx-1)%71]
            if idx<=71:
                base,common,ordinary,hybrid=bu,cm,ff,cp
            else:
                base=t*self.d0+r*bu
                common=jr+bu
                ordinary=[t*ho+r*f for ho,f in zip(self.H,ff)]
                hybrid=late
        cols=[v+k*r*common for v,k in zip(ordinary,self.da)]
        if unit:
            cols += [v+k*common for v,k in zip(hybrid,self.da)]
        return cols+[base+self.g*r*common]

    def lower(self,charge):
        game=Game(float(self.p.lo),False,71)
        _,t=game.best(charge)
        time=self.timing(Dec(str(t)))
        prices=game.solve(t,charge,certificate=True)[2]
        x=[round(float(v)*DEN) for v in prices[:-1]]
        beta=I(round(float(prices[-1])*DEN))/DEN
        # Move a few rounding units into the B ray to preserve T feasibility.
        x[-1]+=20
        assert min(x)>=0 and (sum(k*w for k,w in zip(self.da,x[:-1]))+self.g*x[-1]).lo>=0
        c=I(str(charge))
        value=min((sum(w*v for w,v in zip(x,self.row(i,time,False)) if w)/sum(x)
                   + beta*((c if i else I(0))-self.p)).lo for i in range(143))
        assert value>0
        return t,value

    def upper(self,charge):
        c=Dec(str(charge))
        @lru_cache(None)
        def endpoint(t):
            mu,lam,_=self.game.solve(float(t),charge,certificate=True)
            ww=[int(max(0,v)*DEN) for v in mu]
            imax=1+int(np.argmax(ww[1:]))
            allowed=DEN if not c else min(DEN,int(self.p.lo*DEN/c))
            ww[imax]-=max(0,sum(ww[1:])-allowed)
            ww[0]=DEN-sum(ww[1:])
            assert min(ww)>=0 and c*sum(ww[1:])<=self.p.lo*DEN
            l=round(lam*DEN)
            time=self.timing(t)
            _,r,_=time
            coeff=[r*k for k in self.da]+self.da+[r*self.g]
            total=[l*v for v in coeff]
            for i,w in enumerate(ww):
                if w:
                    total=[a+w*b for a,b in zip(total,self.row(i,time,True))]
            val=max((a/DEN).hi for a in total)
            assert val<0, (t,val)
            return ww,l,val

        queue=[(Dec(0),Dec(1))]
        count,worst=0,Dec(-1)
        while queue:
            a,b=queue.pop()
            wa,la,va=endpoint(a)
            wb,lb,vb=endpoint(b)
            movement=sum(abs(x-y) for x,y in zip(wa,wb))
            width=I(b-a)
            error=width*width/8+width*(10*movement+abs(la-lb))/(4*DEN)
            bound=(I(max(va,vb))+error).hi
            if bound<0:
                count+=1
                worst=max(worst,bound)
            else:
                assert b-a>Dec('1e-10')
                mid=(a+b)/2
                queue.extend([(a,mid),(mid,b)])
        return count,worst


if __name__=='__main__':
    for c,lo,hi in [(0,'.38910081','.38910086'),(.5,'.38914769','.38914774'),(1,'.38963486','.38963492')]:
        print('charge',c,'lower p',lo,'cut and rigorous lower',*DirectedGame(lo).lower(c),flush=True)
        print('charge',c,'upper p',hi,'all-cut cells and rigorous upper',*DirectedGame(hi).upper(c),flush=True)
