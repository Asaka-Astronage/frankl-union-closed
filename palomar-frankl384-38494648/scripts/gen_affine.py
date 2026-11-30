from pathlib import Path
from collections import defaultdict
from fractions import Fraction
import sys,json
from tail_witness import R,D,X,U,values,phase
L=R/'Lean'; sys.set_int_max_str_digits(0) if hasattr(sys,'set_int_max_str_digits') else None
def table(xs):
    xs=list(xs);bias=max(0,-min(xs)); bound=max(map(abs,xs))
    data=sum((v+bias)<<(128*i) for i,v in enumerate(xs))
    return f'⟨{hex(data)}, {bias}, {bound}⟩'
def module(name,imports,body):
    f=L/(name.replace('.','/')+'.lean');f.parent.mkdir(parents=True,exist_ok=True)
    f.write_text('\n'.join(['import '+i for i in imports]+['','namespace Frankl.Compact.Data','open Frankl.Packed (Table)','open Frankl.GridRounding','set_option maxHeartbeats 0','set_option maxRecDepth 16000','set_option exponentiation.threshold 30000','noncomputable section','']+body+['','end','end Frankl.Compact.Data','']))
def ints(xs):return '['+','.join(map(str,xs))+']'
def genbanks():
    b=['open Frankl.Certificate.Data Frankl.Grid']
    for k in range(11):
        wire=D['finiteGlobal'][k][1]; axes=wire['v']
        q=[2*c*U-sum(z*z for z in zs) for c,*zs in zip(wire['c'],*axes)]
        axesnames=[]
        for i,ax in enumerate(axes):
            name=f'ax{k}_{i}';axesnames.append(name)
            b+= [f'private def {name} : Table := '+table(ax)]
        b += [f'private def quad{k} : Table := '+table(q),
              f'def bank{k} : FinBank {k} where',f'  quad := quad{k}','  axes := ['+','.join(axesnames)+']',
              '  registered := by decide +kernel','  validQuad := by decide +kernel',
              '  validAxes := List.all_eq_true.mp (by decide +kernel)','  cAt := by decide +kernel','  vAt := by decide +kernel']
    for k in [73,74,79]:
        b += [f'private def phase{k} : Table := '+table(phase(k)),f'def phaseBank{k} : PhaseBank {k} where',f'  features := phase{k}','  registered := by decide +kernel','  valid := by decide +kernel','  aligned := by decide +kernel']
    b += ['def locations : Table := '+table(X),'theorem locations_valid : locations.valid=true := by decide +kernel',
          'theorem locations_aligned : ∀ i : N, locations.get i = (pt i).x := by decide +kernel']
    module('CompactData.Banks',['Candidate'],b)
def main():
    genbanks()
    w=json.loads((R/'.work/tail.json').read_text())
    active=sorted({k for _,_,k,_,_ in w['rows']}|{a for k,c,g in w['arts'] for _,a,_,_ in g})
    mapping={}
    for start in range(0,len(active),24):
        batch=active[start:start+24];m=f'CompactData.Candidates{start//24:03}';b=[]
        for k in batch:
            mapping[k]=m; tag,*arg=D['affines'][k]
            b += [f'private def v{k} : Table := '+table(values(k)),f'private theorem ok{k} : v{k}.valid = true := by decide +kernel']
            if tag=='zero': pr=f'zero_lower ok{k} (by decide +kernel)'
            elif tag=='finite': pr=f'bank{arg[0]}.lower ok{k} {ints(arg[1])} (by decide +kernel) (by decide +kernel)'
            else:
                z=Fraction(arg[1])*10**9;assert z.denominator==1
                pr=f'phaseBank{arg[0]}.lower ok{k} {z.numerator} (by decide +kernel)'
            b += [f'def cand{k} : Candidate := ⟨v{k}, ok{k}, {pr}⟩']
        module(m,['CompactData.Banks'],b)
    (R/'.work/candidate_ids.json').write_text(json.dumps(mapping))
    print('certified candidate sources',len(mapping))
if __name__=='__main__':main()
