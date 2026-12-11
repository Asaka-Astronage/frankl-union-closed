"""Fixed-order single-record obstruction at every interior cut for the W2 common channel."""
from certify_unit import I,Dec,h,prepare
def main():
    m=I('.610895');q=I('.70');b=m/q;e=b*h(q)
    base,_,F,_=prepare(m,q)
    assert base.hi<0 and max(x.hi for x in F)<0 and e.lo>Dec('.350')
    worst=-1
    for i in range(1024):
        t=I(Dec(i)/1024,Dec(i+1)/1024)
        v=b*b+t*(m+(b-m)*(b-m)/(1-m)-b*b)
        z=m*m+t*(m-m*m)
        c=v*h(z/v)-e
        worst=max(worst,c.hi)
    assert worst<0
    print('fixed m,q',m,q,'e',e,'base',base,'largest ordinary column',max(x.hi for x in F),
          'largest upper common-flag bound in 1024 cut intervals',worst)
if __name__=='__main__':main()
