from gen_affine import R,module,table
import json
def tree(xs,key='i',lo=0):
    if len(xs)==1:return xs[0]
    n=len(xs)//2
    return f'(if {key}<{lo+n} then {tree(xs[:n],key,lo)} else {tree(xs[n:],key,lo+n)})'
def main():
    m=json.loads((R/'.work/common.json').read_text());imports=[];dispatch=[]
    for c,rows in enumerate(m):
        for a in range(0,len(rows),6):
            name=f'CompactData.Common{c}_{a:03}';body=[];imports.append(name)
            for i in range(a,min(a+6,len(rows))):
                vals=table(rows[i]);q=f'row{c}_{i}'
                body += [f'private def {q}Tab : Table := {vals}',f'def {q} : CommonRow := ⟨{c},{i},{q}Tab,by decide +kernel,by decide +kernel⟩']
            module(name,['CommonKernel'],body)
        dispatch += [f'private def select{c} (i : ℕ) : CommonRow := '+tree([f'row{c}_{i}' for i in range(141)])]
    body=dispatch+['def commonRow (b i : ℕ) : CommonRow := '+tree([f'select{c} i' for c in range(4)],'b'),
        'theorem common_indices : ∀ (b : Fin 4) (i : N), (commonRow b i).block=b.val ∧ (commonRow b i).index=i.val := by decide +kernel']
    module('CompactData.CommonRows',imports,body)
if __name__=='__main__':main()
