"""An explicit moderate-size P3 counterexample. Output one decimal mask per member."""
def instance():
    w=(1<<7)-1
    private=((1<<13)-1)<<7
    stem=((1<<15)-1)<<20
    context=((1<<7)-1)<<35
    def subsets(mask):
        v=mask
        while v:
            yield v
            v=(v-1)&mask
        yield 0
    rows={w|v for v in subsets(private)}
    for i in range(7):
        holes=sum(1<<(7+j) for j in range(i,13,7))
        rows.update((w^(1<<i))|v for v in subsets(private^holes))
    coat=[w^(1<<i) for i in range(7)]
    for j in range(1,16):
        base=private|(((1<<j)-1)<<20)
        rows.update(base|v for v in [0,*coat,w])
    for k in range(3):
        base=private|stem|(((1<<k)-1)<<42)
        rows.update(base|context|v for v in subsets(w))
        for i in range(7):
            fixed=base|(context^(1<<(35+i)))
            rows.update(fixed|v for v in [*subsets(coat[i]),*coat,w])
    return rows
if __name__=='__main__':
    for mask in sorted(instance()):print(mask)
