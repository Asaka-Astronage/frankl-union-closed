"""Audit complete counts and compare to an independently built sharp example."""
from pathlib import Path
import sys
from fractions import Fraction as F
folder=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent
def require(ok):
    if not ok: raise ArithmeticError("failed check")
def read(name,termination,values):
    lines=(folder/(name+'.log')).read_text().splitlines()
    require(lines[-1]==termination)
    out=dict(w.split('=') for w in lines[-2].split())
    observed=tuple(int(out[k]) for k in 'processed nodes attempts steps pivots eq tight violations unfair nonboolean'.split())
    require(observed==values+(0,0,0))
    require(observed[1]==observed[0]+observed[3])
    print(name,*observed)
    return observed
def examples(k):
    # Experiment over all possible sizes of A via direct construction of the rows.
    x=1<<(k-1)
    for r in range(1,k):
        A=(1<<r)-1
        fam={0}
        for g in [A]+[x|(1<<j) for j in range(k-1)]:
            fam|={s|g for s in fam}
        require(fam=={0,A}|set(range(x+1,x*2)))
        deg=[sum(1 for s in fam if s>>j&1) for j in range(k)]
        require(max(deg)==deg[-1])
        losses=[F(2*sum(1 for s in fam if not s&(x|(1<<j)))+abs(deg[-1]-deg[j]),2*len(fam)) for j in range(k-1)]
        require(min(losses)==F(x,4*(x+1)))
    print("sharp example",k,min(losses))
def main():
    suffix=" mod=1 rem=0 range=[0,100000000)"
    read('plain7','DONE k=7'+suffix,(16252,20072454,340183500,20056202,384247725,1421124,127))
    read('fast7','DONE k=7'+suffix,(16252,191714,4816877,175462,3801858,14641,127))
    a=read('first8','DONE k=8 mod=1 rem=0 range=[0,1)',(1,2627740,180510381,2627739,17805881,23113,0))
    b=read('rest8','DONE k=8 mod=1 rem=0 range=[1,294007)',(294006,14280879,957894402,13986873,135802218,95068,255))
    print('total8',*(i+j for i,j in zip(a,b)))
    read('audit8','DONE k=8'+suffix,(467227,17170774,1143203612,16703547,364411259,119219,255))
    for k in [7,8,9]: examples(k)
    print('PASS: search for 7, 8. For 9 this script checks only the example.')
if __name__=='__main__':main()
