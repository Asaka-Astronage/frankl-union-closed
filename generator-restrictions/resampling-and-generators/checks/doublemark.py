"""Note 39. Integer power comparisons and outward log bounds. Python 3.9+."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('triad.py')))
need,lo,hi,F=[m['m'][k] for k in ('check','lo','hi','F')]
E=10000
table=[(710,16545,14830),(715,16364,14789),(720,16187,14749),
       (725,16014,14685),(730,15844,14622),(735,15678,14559),
       (740,15515,14497),(745,15355,14438),(750,15198,14379)]
def check_weights(t,a,b,priv):
    p=1/t
    m['ge'](Q(128),Q(a*b,E**2)**2,p-1)
    # Maximum numerator over each integer lower bound on u, denominator E^4.
    mx=[0]*128
    for A in range(127):
        for j in range(A+1):
            v=j*j//4
            R=min(A*A//4,v+j*(A-j))
            for i in (0,1):
                if priv and not i and j:continue
                u=A+1+i+j
                if u>=128:continue
                c=b if i else E
                if priv:
                    head=c*c*E*E+a*E*(E*E*A+(b*b-E*E)*j)
                else:
                    head=c*c*E*E+a*c*E*(A*E+(b-E)*j)
                for q in range(min(127-u,A*A//4)+1):
                    if priv:
                        tail=E*E*q+(b*b-E*E)*min(q,v)
                    else:
                        tail=E*E*q+(b-E)*(E*min(q,R)+b*min(q,v))
                    mx[u+q]=max(mx[u+q],head+a*a*tail)
    for n in range(1,128):
        m['ge'](Q(n),Q(mx[n],E**4),p)
def bound(t,x):
    f=F(1,Q('5.7'))
    a=F(1,x);b=F(1,x+f)
    if t==Q('.71'):return a+F(1,b-a)
    w=t-Q('.005')
    s=Q(1,2)
    for i in range(23):
        D=Q(i,20);B=7*w/2-D
        r=F(1,B);u=F(1,D)
        need(B>D and r>u)
        if r/2>1-w:s=min(s,(1-w-u/2)/(r-u))
    need(0<s<Q('.4') and 0<=b-a<=Q('.5') and Q('1.5')**2>2)
    return 1-m['m']['entropy'](s)+(1-s)*a+s*b
def run():
    u,_,c,_,_,e,d,_=m['nums'](m['table'][-1])
    need(u==Q('.75'))
    g=u*(lo(c)/2+min(7*lo(e)/8,3*lo(d)/4))
    need(g+bound(Q('.71'),Q(0))>1)
    print('one axis lower bound x 10^6',int((g+bound(Q('.71'),Q(0)))*10**6))
    print('t x 1000; lower bounds x 10^6 for two internal, mixed, private')
    for T,A,B in table:
        t=Q(T,1000);a=Q(A,E);b=Q(B,E)
        check_weights(t,A,B,True)
        check_weights(t,A,14000,False)
        y=t*lo(Q('1.4'));z=t*lo(b)
        need(y>Q('.34') and 2*z>Q('.4'))
        vals=(y+bound(t,0),y/2+bound(t,Q('.34')),
              Q(3,8)*(2*z-Q('.4'))+bound(t,Q('.4')))
        vals=[v+t*lo(a) for v in vals]
        need(min(vals)>1,T,vals)
        print(T,*[int(v*10**6) for v in vals])
    print('PASS')
if __name__=='__main__':run()
