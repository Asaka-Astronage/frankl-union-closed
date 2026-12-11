"""Disjoint point blow-ups of the triangle, with final-segment upper fibres."""
from collections import Counter
import itertools
import json
from pathlib import Path
from sparse import closure,score,bound

def main():
    out={}
    for n in range(7,21):
        for j in (1,2,3):
            c=Counter()
            best=None
            for extra in range(j,j+3):
                for parts in itertools.combinations_with_replacement(range(1,extra+2),3):
                    if sum(parts)!=3+extra:continue
                    for partial in (0,1):
                        t=n-sum(parts)-partial
                        if t<0:continue
                        start=0;blocks=[]
                        for size in parts:
                            blocks.append(((1<<size)-1)<<start);start+=size
                        gs=[u|v for u,v in itertools.combinations(blocks,2)]
                        gs.extend(1<<i for i in range(start,n-partial))
                        base=closure(n-partial,gs)
                        cuts=[None] if not partial else [0,1,3,5,7,9,12,14,15]
                        for cut in cuts:
                            if cut is None:f=base
                            else:
                                h=(cut*(1<<(n-1)))//16
                                upper=(base>>h)<<h
                                f=base|(upper<<(1<<(n-1)))
                            for switch in (0,1):
                                # A coatom can always be adjoined if the top is present.
                                g=f if not switch else f|(1<<((1<<n)-2))
                                N,C=score(n,g)
                                if n-N.bit_length()-1!=j:continue
                                gap=C-bound(N)
                                c['in_window']+=1;c['partial']+=partial
                                c['proper_upper']+=int(partial and upper!=base and bool(upper))
                                c['coatom_changed']+=g!=f
                                c['bad']+=gap<0;c['plain_bad']+=gap<0 and (1<<C)<N**N
                                c['equality']+=gap==0
                                if best is None or gap<best[0]:best=[gap,N,C,parts,t,cut,switch]
            out[f'{n}/{j}']=dict(counts=c,best=best)
    Path('triangle_blocks.json').write_text(json.dumps(out,indent=1)+'\n')
if __name__=='__main__':main()
