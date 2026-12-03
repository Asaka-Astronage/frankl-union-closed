"""Partition product words into disjoint balanced batches, including a fixed marker."""
from itertools import product


def batches(letters,t):
    d=len(letters)
    for tail in product(range(d),repeat=t-1):
        yield [tuple(letters[(v+r)%d] for v in (0,)+tail) for r in range(d)]


def main():
    trials=words=0
    for d in range(1,8):
        for t in range(1,5):
            aa=list(batches(tuple(range(d)),t))
            flat=[w for box in aa for w in box]
            assert len(set(flat))==len(flat)==d**t
            assert all(sorted(w[i] for w in box)==list(range(d)) for box in aa for i in range(t))
            trials+=1
            words+=len(flat)
    print('alphabet lengths 1..7, exponents 1..4:',trials,'partitions;',words,'words')
    # Two reverse 3-stage markers/data blocks. The nonmarker slot has a full chain.
    A=(0,1,3)
    B=(0,2,3)
    for t in (1,2,3,4,5):
        n=2*t+2
        top=(1<<n)-1
        assembled=[]
        for arm in (A,B):
            sections=[]
            for marker in arm:
                alphabet=tuple(v for v in arm if (marker,v)!=(3,3))
                sections.append([[(marker<<(2*t))|sum(v<<(2*i) for i,v in enumerate(w)) for w in box]
                                 for box in batches(alphabet,t)])
            count=min(map(len,sections))
            boxes=[sum((section[j] for section in sections),[]) for j in range(count)]
            flat=[x for box in boxes for x in box]
            assert top not in flat and len(set(flat))==len(flat)
            assembled.append(boxes)
        for left,right in zip(*assembled):
            assert len(left)==len(right)==8
            for i in range(n):
                assert sum(x>>i & 1 for x in left+right)-len(left)==-1
        print('reverse marker and',t,'data slots:',count,'disjoint batches;',len(flat),'distinct extra traces per arm')


if __name__=='__main__':
    main()

def marker_readers():
    # In the full-marker section the distributed extras avoid full letters in every slot.
    # For u zero in the data, a reader has a singleton target if it has both a full
    # packet and a non-full resulting packet. Test u with several missing-data patterns.
    A=(0,1,3)
    count=0
    for t in range(1,6):
        readers=list(product(A,repeat=t))
        for u in product(A,repeat=t):
            exact=sum(any(v==3 for v in y) and any((x|v)!=3 for x,v in zip(u,y)) for y in readers)
            nonfull=sum(x!=3 for x in u)
            # Each nonfull u is missed at least by the reader 0.
            floor=len(readers)-2**t-3**(t-nonfull)*2**nonfull
            assert exact>=floor
            count+=1
    print('full-marker singleton targets, exact physical packet tests',count)


if __name__=='__main__':
    marker_readers()
