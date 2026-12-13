"""Adaptive charge for leaves, Note 34."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('quartet.py')))
check,F,lo,hi=m['check'],m['F'],m['lo'],m['hi']
def main():
    for w,b in [(Q('.5'),Q('.87')),(Q('.625'),Q('.75'))]:
        check(6*w>=2*w+b)
        for k in range(2,8):
            r=Q(k-1,k)
            ent=r*lo(1/r)+lo(Q(k))/k
            check(w*lo(Q(k))+(1-w)*ent>=(2*w+b)*r)
        print('integer bounds',w,b,'passed')
    check(F(1,Q('1.87'))>Q('.65') and F(1,Q(2))>Q('.675'))
    check(Q('.215')*Q('.31')>Q('.065'))
    check(Q('.6')*(Q('.215')*Q('.2')-Q('.065'))+Q('.4')*Q('.30')*Q('.2')>0)
    for s,h in [(Q('.2'),Q('.75')),(Q('.31'),Q('.90'))]:
        check(s*hi(1/s)+(1-s)*hi(1/(1-s))<h)
    print('PASS')
if __name__=='__main__':main()
