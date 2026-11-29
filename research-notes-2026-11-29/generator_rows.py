"""Generate all nonempty finite unions of a list of hexadecimal point masks."""
from pathlib import Path
import sys
def generated(generators):
    family=set()
    for a in generators:
        new={a|x for x in family}
        family.update(new)
        family.add(a)
    return family
if __name__=='__main__':
    gens=[int(x,16) for x in Path(sys.argv[1]).read_text().split()]
    for x in sorted(generated(gens)):print(x)
