"""A size counterexample using existing lower coordinates as upper tags."""
from kalai24 import subsets
def rows():
    w,b,pad=5,10,7
    W,B=(1<<w)-1,(1<<b)-1
    holes=[7,56,960]
    tags=[9,8,6,7,None]
    choices=[0xe8003333,0xe80000ff,0xef0f0f0f,0xe8550055,0xffffffff]
    low={W|(s<<w) for s in subsets(B)}
    for i,hole in enumerate(holes):
        low.update((W^(1<<i))|(s<<w) for s in subsets(B^hole))
    for tag,choice in zip(tags,choices):
        base=(B if tag is None else B^(1<<tag))<<w
        base|=((1<<pad)-1)<<(w+b)
        low.update(base|s for s in range(W+1) if choice>>s&1)
    return low
if __name__=='__main__':
    for s in sorted(rows()):print(s)
