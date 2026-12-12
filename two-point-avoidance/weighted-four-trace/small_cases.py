"""Independent enumeration for the three-point census and four-point trace inequality."""

def check(ok, message):
    if not ok:
        raise AssertionError(message)

def closed(rows):return all(x|y in rows for x in rows for y in rows)
def enumerate3():
    for f in range(256):
        rows={i for i in range(8) if f>>i&1}
        if not closed(rows):continue
        columns=[{i for i in rows if i&bit} for bit in (1,2,4)]
        if not all(c and (rows-{0})-c for c in columns):continue
        x=columns[0]
        if max(map(len,columns))>len(x):continue
        score=min(2*len(rows-(x|y))+abs(len(x)-len(y)) for y in columns[1:])
        yield f,2*score-len(rows)
fs=list(enumerate3())
check((len(fs),sum(f%2 for f,_ in fs),sum(t==0 for _,t in fs),max(t for _,t in fs))==(32,16,7,0),'3-bit check')
n=eq=0
for m in range(16384):
    rows={0,15}|{i for i in range(1,15) if m>>(i-1)&1}
    if not closed(rows):continue
    n+=1
    surplus=5*sum(i.bit_count() for i in rows)-8*len(rows)
    check(surplus>=0,'4-bit check')
    eq+=surplus==0
check((n,eq)==(2271,6),'4-bit counts')
print('Independent sets: 32 eligible, 7 equality. 2271 closed fibres with endpoints, 6 equality.')
