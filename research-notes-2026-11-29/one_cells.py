"""Independent integer census. Classify actual rows by occupied or omitted cells."""
from itertools import product
from math import comb, prod
from one_baseline import r,g,u,c,k,b,e,z,M,census,baseline
G=(1<<g)-1
v=g*(u+c)
def sum_bins(a,n):return sum(comb(a,i) for i in range(min(n,a)+1))
def census_cells():
    # [number of rows, incidences on C, incidences on W minus C, incidences on B]
    whole=[0]*4
    minima=[0]*4
    def record(count,nc,nd,nb,minimal=False):
        for i,val in enumerate((count,nc,nd,nb)):
            whole[i]+=val
            if minimal:minima[i]+=val
    for group in range(r):
        for i in range(1,k+1):
            for j in range(e+1):
                cnt=comb(v,i)*comb(b,j)
                cw=cnt if group else comb(v-1,i)*comb(b,j)
                cb=0 if group else comb(v,i)*comb(b-1,j)
                record(cnt,cw,cw,cb,i==k and j==e)
    for a in product(range(-1,e+1),repeat=r):
        ways=[comb(b,j) if j>=0 else 1 for j in a]
        n=prod(ways)
        nb=0 if a[0]<0 else comb(b-1,a[0])*prod(ways[1:])
        record(n,n,n,nb,all(j<0 for j in a))
    low=whole[0]
    # Each high-mode witness may take a free subset of the C cells outside its own cell.
    # A sparse point with support s can be generated iff some permitted union of modes has that support available.
    for mode in range(-1,g):
        mult=1 if mode<0 else M
        modes=range(g) if mode<0 else [mode]
        boxes=set()
        for J in range(1,1<<len(modes)):
            bd=fc=0
            for t,j in enumerate(modes):
                if J>>t&1:bd|=baseline[j];fc|=G^(1<<j)
            boxes.add((bd,fc))
        # Distinct B-free whole/partial choices are counted by their actual C-support.
        for bd in {a for a,f in boxes}:
            for s in range(G+1):
                if not any(a==bd and (s&f)==s for a,f in boxes):continue
                ways=((1<<(r*c))-1)**s.bit_count()
                cways=0 if not s&1 else (1<<(r*c-1))*((1<<(r*c))-1)**(s.bit_count()-1)
                record(mult*ways,mult*cways,mult*ways*(bd&1),mult*ways)
        # Dense rows: choose entire sites hit by omissions of a single W-group.
        # Inclusion-exclusion within those sites enforces nonempty omissions at each site.
        for group in range(r):
            for hit in range(G+1):
                if not any(not (hit&baseline[j]) for j in modes):continue
                if not hit and (G,G) in boxes:continue  # already in sparse census
                def possibilities(force):
                    # force=0 no marked omission, 1 a particular C point, 2 a non-C point in cell 0
                    if force==2 and not hit&1:return 0
                    required=hit & ~(1 if force==2 else 0)
                    n=0
                    t=required
                    while True:
                        avail=g*c+u*(hit.bit_count()-t.bit_count())-int(bool(force))
                        n+=(-1)**t.bit_count()*sum_bins(avail,k-int(bool(force)))
                        if not t:break
                        t=(t-1)&required
                    return n-int(not hit and not force)
                count=possibilities(0)
                ac=possibilities(1) if group==0 else 0
                ad=possibilities(2) if group==0 else 0
                record(mult*count,mult*(count-ac),mult*(count-ad),mult*count)
        if (G,G) not in boxes:record(mult,mult,mult,mult)
    # Maximal tag omissions in the binary interval. An omitted non-top bit can
    # be added iff its place value is <= M-mask. The least absent bit suffices.
    maxima=sum((x+((~x)&(x+1)))>M for x in range(1,M+1))
    minima[0]+=g*maxima;minima[2]+=sum(bd&1 for bd in baseline)*maxima;minima[3]+=g*maxima
    after=[x-y for x,y in zip(whole,minima)]
    out=[whole[0],after[0],whole[3],whole[0]-low,after[1],after[2]]
    exact=census()
    assert out==[exact[x] for x in ['F','D','B','Z_upper','W_C_after','W_nonC_after']]
    assert 2*max(out[2:4])<out[0] and 2*max(out[4:])<out[1]
    # In the 1344-point realization, a full-W row is counted twice precisely
    # when its B0 omission fits the lower rule. Count actual allowed masks.
    overlap=1+sum(1 for j in range(g) for a in range(1,M+1) if a.bit_count()<=e)
    direct=[whole[0]-overlap,after[0]-overlap,whole[3]-overlap,after[1]-overlap,after[2]-overlap]
    assert direct[0]>2*direct[2] and direct[1]>2*max(direct[3:])
    print('embedded points',r*(v+b),'overlap',overlap,'F D maxB C Dpoint',direct)
    print('tag maxima per mode',maxima)
    print('whole',whole,'minimal',minima,'peeled',after,'upper',whole[0]-low)
if __name__=='__main__':census_cells()
