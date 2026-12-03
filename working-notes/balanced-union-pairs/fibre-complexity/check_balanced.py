"""Find mixed minima inaccessible from one pair of trace classes, under exact balance."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
from check_seeds import group_sizes, minima, submasks
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"rank-barrier"))
from check_channels import small_pairs


def sweep():
    first=None
    for size in range(2,9):
        out=Counter()
        for a,b,n in small_pairs(size):
            j={x|y for x,y in product(a,b)}
            minimal=minima(j)
            out["pairs"]+=1
            out["several minima"]+=len(minimal)>1
            # If every minimum has its own output trace, choose a class generating that minimum.
            for t in submasks((1<<n)-1):
                if len({z&t for z in minimal})==len(minimal):
                    out["all cuts"]+=1
                    continue
                results=group_sizes(a,b,t,j)
                out["all cuts"]+=1
                out["one arbitrarily chosen pair per trace insufficient"]+=results[0]
                if results[0]:
                    item=(n,len(a),tuple(sorted(a)),tuple(sorted(b)),t,tuple(sorted(minimal)))
                    if first is None or item<first:
                        first=item
        print(size,dict(out),"smallest witness so far",first,flush=True)


if __name__=="__main__":
    sweep()
