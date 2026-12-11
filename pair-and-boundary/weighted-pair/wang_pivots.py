"""Track each maximum separately, including the distinguished tag in a twist."""
import itertools
import json
from collections import Counter
from fractions import Fraction
from hunt import ROOT, closure, assess, columns, wang

class Pivots:
    def __init__(self):
        self.stats=Counter()
        self.minima={}
    def visit(self,kind,n,gs,name):
        rows=closure(gs)
        if assess(rows,n) is None: return
        N=len(rows);c=columns(rows,n);d=[a.bit_count() for a in c]
        self.stats['eligible']+=1
        for i in range(n):
            if d[i]!=max(d): continue
            score=max(N-4*(N-(c[i]|c[j]).bit_count())-2*(d[i]-d[j]) for j in range(n) if j!=i)
            roles=['any_maximum']
            if not name.endswith(',raw') and i==n-1: roles.append('tag_at_maximum')
            for role in roles:
                self.stats[role]+=1
                self.stats[role+'_negative']+=score<0
                if role not in self.minima or Fraction(score,N)<Fraction(*self.minima[role]['ratio']):
                    self.minima[role]=dict(n=n,name=name,pivot=i,ratio=[score,N],gens=gs)
    def save(self,unused):
        (ROOT/'wang_pivots.json').write_text(json.dumps(dict(counts=self.stats,minima=self.minima),indent=1)+'\n')
if __name__=='__main__': wang(Pivots())
