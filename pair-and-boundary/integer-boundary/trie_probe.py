from structural import *
@cache
def trie(f,n):
    if len(f)<=1:return 0,0.,0
    scores=[]
    for i in range(n):
        a,b=slice_i(f,i)
        s=list(map(sum,zip(trie(a,n-1),trie(b,n-1))))
        scores.append([u+(len(f) if a and b else 0) for u in s])
    return min(s[0] for s in scores),sum(s[1] for s in scores)/n,max(s[2] for s in scores)
if __name__=='__main__':
    for n in range(2,7):
        counts=Counter()
        ex={}
        for mask,gap,_ in json.loads(Path(f'census{n}.json').read_text())['rows']:
            f=frozenset(rows(mask))
            for i,v in enumerate(trie(f,n)):
                if v>bound(len(f))+gap+1e-7:
                    counts[i]+=1
                    if i not in ex or len(f)<len(ex[i][0]):ex[i]=sorted(f),v
        print(n,counts,ex,flush=True)
