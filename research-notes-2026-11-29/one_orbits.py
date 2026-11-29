"""Independent orbit census for the one-peel construction."""
from itertools import product
from math import comb, prod
from one import r,v,k,b,e,g,s,m,z,M,census

def certificate():
    # columns: rows, occurrence of one W in C, one W outside C, and one B.
    whole=[0]*4
    gone=[0]*4
    def record(count,wc,wo,bb,minimum=False):
        vals=(count,wc,wo,bb)
        for i,x in enumerate(vals):
            whole[i]+=x
            if minimum:gone[i]+=x

    # Local lower boxes, conditioned on the exact number of omissions.
    for group in range(r):
        for u in range(1,k+1):
            for j in range(e+1):
                pieces=comb(v,u)*comb(b,j)
                w=comb(v-1,u)*comb(b,j) if group==0 else pieces
                bb=comb(v,u)*comb(b-1,j) if group==0 else 0
                record(pieces,w,w,bb,u==k and j==e)
    # W is full. -1 denotes an empty B-block.
    for choices in product(range(-1,e+1),repeat=r):
        ways=[1 if j<0 else comb(b,j) for j in choices]
        n=prod(ways)
        bb=0 if choices[0]<0 else comb(b-1,choices[0])*prod(ways[1:])
        record(n,n,n,bb,all(j==-1 for j in choices))

    # Verify maximal tag omissions in the actual finite interval of masks.
    maxima=[a for a in range(1,M+1) if all(a>>i&1 or (a|1<<i)>M for i in range(z))]
    upper=0
    for tag in range(-1,g):
        multiples=1 if tag==-1 else M
        nfree=g*s if tag==-1 else m*s
        cfree=tag==-1 or any((tag+j)%g==0 for j in range(m))
        for h in range(nfree+1):
            ways=comb(nfree,h)*multiples
            wc=comb(nfree-1,h-1)*multiples if cfree and h else 0
            record(ways,wc,0,ways)
            upper+=ways
        if tag>=0:
            gone[0]+=len(maxima)
            gone[3]+=len(maxima)
        # Dense W projections with full B, disjoint from every sparse box.
        record(multiples,multiples,multiples,multiples)
        upper+=multiples
        for group in range(r):
            for u in range(1,k+1):
                ways=multiples*comb(v,u)
                incl=multiples*comb(v-1,u) if group==0 else ways
                record(ways,incl,incl,ways)
                upper+=ways
    after=[a-bb for a,bb in zip(whole,gone)]
    assert len(maxima)>0 and r*v-k>g*s
    assert 2*whole[3]<whole[0] and 2*upper<whole[0]
    assert max(2*after[1],2*after[2])<after[0]
    direct=census()
    assert [whole[0],after[0],whole[3],after[1],after[2],upper]==[
        direct[x] for x in ('F','D','whole_B','peeled_C','peeled_W_out','H')]
    print('maximal tag omissions',len(maxima))
    print('whole',whole,'peeled',after,'upper',upper)

if __name__=='__main__':certificate()
