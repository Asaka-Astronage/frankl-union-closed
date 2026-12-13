"""Exact local certificates for Note 24. Python standard library only.
Run this with masks3.py in the same folder. No optimization is used.
"""
from fractions import Fraction as Q
from pathlib import Path
import runpy

mod=runpy.run_path(str(Path(__file__).with_name("masks3.py")))
S,LL,LU,lg,phi_step,check=(mod[k] for k in ('S','LL','LU','lg','phi_step','check'))

def loglo(n):
    return Q(lg(n,1)[0],S)

def F(w,a):
    # F_w(s) is increasing in s, and F_w(-s)=F_w(s)-s.
    if a<0:return a+F(w,-a)
    return Q(phi_step(int(w*S),int(a*S)),S)

def d(w,b,m=1):
    # min_{k integer>=m} w log k + b/k, rounded down
    check(w>0 and b>=0)
    lo=max(m,int(b*LL/(S*w)))
    hi=max(m,int(b*LU/(S*w))+1)
    return min(w*loglo(k)+b/k for k in range(lo,hi+1))

def leaf(par,t):
    x,B,C,D=par;y=1-x
    w=x/t;v=y/(1-t)
    check(0<x<1 and min(B,C,D)>=0)
    costs=[]
    for i in (0,1):
        costs.append(d(x,B+i*D)+D*(1-i)+d(y,B*i+C*(1+i),4))
        for n in range(1+i,4):
            for k in range(1,n+1-i):
                a,r=divmod(n,k)
                g=((k-r)*a*loglo(a)+r*(a+1)*loglo(a+1))/n
                costs.append(x*g+y*loglo(n)+(B*(k+i)+C*(1+i)+D*i*k)/n+D*(1-i))
    return min(costs)-B/2-C/4-D/2-w-v+F(v,F(w,B+D)-D/2)

def two(par,t):
    x,B,b,D=par;y=1-x
    w=x/t;v=y/(1-t)
    check(0<x<1 and 0<b<1 and B>=D>=0)
    a=F(w,B);c=F(w,D)
    # Preserve the order of the two lower bounds.
    c=min(a,c)
    g=(3*d(x,B+D)+d(x,B*b+D))/4+(d(y,B)+d(y,B*(1-b)))/2
    return g-(B+D)/2-w-v+c/2+F(v,a-c)

LEAF=[
  (Q(1, 2),Q(4607, 8192),(2755045, 5488511, 46812243, 12250018)),
  (Q(4607, 8192),Q(2559, 4096),(5737676, 18048612, 17049607, 10299936)),
  (Q(2559, 4096),Q(5629, 8192),(7909271, 23094394, 8362918, 7957628)),
  (Q(5629, 8192),Q(1535, 2048),(8686368, 24535917, 5254527, 6713503)),
  (Q(1535, 2048),Q(3581, 4096),(9403242, 26569693, 1, 6433570)),
  (Q(3581, 4096),Q(14835, 16384),(9699744, 30103995, 408, 3939924)),
  (Q(14835, 16384),Q(7673, 8192),(9805363, 31589855, 0, 2824761)),
  (Q(7673, 8192),Q(31203, 32768),(9876662, 32700221, 0, 1964641)),
  (Q(31203, 32768),Q(15857, 16384),(9919394, 33426891, 60, 1387950)),
  (Q(15857, 16384),Q(63939, 65536),(9948416, 33961709, 2085, 954992)),
  (Q(63939, 65536),Q(32225, 32768),(9965622, 34298038, 1, 679054)),
  (Q(32225, 32768),Q(129411, 131072),(9977431, 34544860, 0, 473677)),
  (Q(129411, 131072),Q(64961, 65536),(9984617, 34703686, 1, 340072)),
  (Q(64961, 65536),Q(260355, 262144),(9989580, 34819018, 0, 242161)),
  (Q(260355, 262144),Q(130433, 131072),(9992645, 34893559, 0, 178376)),
  (Q(130433, 131072),Q(522243, 524288),(9994792, 34947954, 0, 131517)),
  (Q(522243, 524288),Q(261377, 262144),(9996138, 34983326, 0, 100868)),
  (Q(261377, 262144),Q(1046019, 1048576),(9997094, 35009298, 32, 78253)),
  (Q(1046019, 1048576),Q(523265, 524288),(9997706, 35026336, 0, 63358)),
  (Q(523265, 524288),Q(1047041, 1048576),(9998290, 35043065, 0, 48685)),
  (Q(1047041, 1048576),Q(2094593, 2097152),(9998708, 35055381, 0, 37834)),
  (Q(2094593, 2097152),Q(1023, 1024),(9998976, 35063473, 3, 30682)),
]
TWO=[
  (Q(1, 2),Q(23, 40),(6130724, 30532427, 4012539, 1355)),
  (Q(23, 40),Q(49, 80),(6372771, 30810630, 4136689, 144)),
  (Q(49, 80),Q(13, 20),(7435151, 27614487, 5384964, 0)),
  (Q(13, 20),Q(11, 16),(8044488, 26751952, 5640238, 1482365)),
  (Q(11, 16),Q(29, 40),(8822371, 24615370, 7613071, 6349169)),
  (Q(29, 40),Q(4, 5),(9569019, 21378281, 8702002, 12206823)),
]

def main():
    for rows,fun,end in [(TWO,two,Q(4,5)),(LEAF,leaf,Q(1023,1024))]:
        minimum=Q(1)
        last=Q(1,2)
        for lo,hi,p in rows:
            check(lo==last and hi>lo)
            par=[Q(i,10**7) for i in p]
            f=min(fun(par,t) for t in [lo,hi])
            check(f>0,lo,hi,f)
            minimum=min(f,minimum)
            last=hi
        check(last==end)
        print(fun.__name__,len(rows),'intervals, min margin * 10^6 >=',int(minimum*10**6))
    # Singleton low charge with two other neighbors.
    z=d(Q(1),Q(7,2))-Q(7,4)-Q(5,4)+F(Q(5,4),Q(7,4))/2
    check(z>0)
    print('t < 4/5, margin * 10^6 >=',int(z*10**6))
    # Integer chord and far end u<=2^-10.
    check(loglo(3)-1>Q(7,12))
    check(F(Q(1),Q(7,2)*Q(1023,1024))>Q(5,6))
    check(2*LL*3>4*S and Q(99,100)*10<Q(1021,1024)*(10-Q(1,100)))
    check(Q(1021,1024)**100>Q(1,2))
    check(Q(1,2)-Q(18,5*1024)>Q(49,100))
    check(Q(99,100)*10-Q(149,100)>Q(51,100)*Q(6,5)*Q(23,2))
    c0=Q(6,5)*Q(23,2)
    check(1+c0<2**10/c0)
    print('large leaf coefficients passed')
    print('PASS')
if __name__=='__main__':main()
