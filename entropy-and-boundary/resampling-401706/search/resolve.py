"""Locate continuous dual optimum for the two-law relaxation."""
from dual import *
from scipy.optimize import root
L=np.log(2)
def evaluate(q,x,w,y,t,ind):
    p=q/x;v=(1-p)**2;P=p*p;E=p*h(x)
    Y=2**y+2*t+t*t;T=Y-1
    g=x*x if ind else 1/(1+np.sqrt(T))*(P+v)/P
    a=P*g;u=P-a
    c=L*p*(1-p)/(2*E)
    f=(2*P*h(g)+(u+v)*np.log(T/(u+v)**2)+2*u*np.log(u)+2*v*np.log(v/t))/E
    d=(u+v)*2**y*L/(T*E)
    tiny=2*q*(1+.75*y)*ind
    return np.array([f+c*y-(1+w)*(1+y)+w*tiny,d+c-(1+w)+w*1.5*q*ind,(1+t)*(u+v)/T-v/t])
def system(arg):
    q,x,w,y,t,Y,T=arg
    def one(x):return evaluate(q,x,w,y,t,1)
    def two(x):return evaluate(q,x,w,Y,T,0)
    r=(2*q*(1+.75*y)-1-y)/(1+Y)
    def loss(x):return one(x)[0]+r*two(x)[0]
    return np.r_[one(x),two(x),(loss(x+1e-6)-loss(x-1e-6))/2e-6]
if __name__=='__main__':
 sol=root(system,[.59821,.6437,.00795,1/.7656,.0145,1/.975,.0119],tol=1.e-10)
 print(sol.fun)
 print(list(map(float,sol.x)))
 q,x,w,y,t,Y,T=sol.x
 for q1 in [q,.598211,.59821]:
    print(q1,evaluate(q1,x,w,y,t,1),evaluate(q1,x,w,Y,T,0))
 print('k0,k1,s,g',1/y,1/Y,(2*q*(1/y+.75)-1-1/y)/(1+1/Y),(q*q+(x-q)**2)/q**2/(1+np.sqrt(2**Y+2*T+T*T-1)))
