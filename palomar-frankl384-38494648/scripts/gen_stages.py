from gen_affine import module,table,R,D,X
from gen_common import tree
from columns import low,up
import json
def main():
    a=json.loads((R/'.work/columns.json').read_text())
    l=['open Frankl.Packed (Table)','open Frankl.Reduction']
    def vec(lines,name,values):
        lines.append(f'private def {name}Tab : Table := '+table(values))
        lines.append(f'private def {name} : Vec := Vec.table {name}Tab (by decide +kernel)')
    for k,xs in enumerate(D['squares']):vec(l,f'mark{k}',xs)
    tr=['false','true']
    for m in range(2):
        for t,xs in enumerate([[(61505352-x)*10**10 for x in X],[(x-10**8)*10**10 for x in X],[(9 if m else 38)*10**16-y for y in up],[y-((38*10**16) if m else (693148*10**12)) for y in low]]):vec(l,f'field{m}_{t}',xs)
    l += ['def axes : Axes where','  marks t := '+tree([f'mark{k}' for k in range(3)],'t.val'),
          '  fields m t := if m then '+tree([f'field1_{t}' for t in range(4)],'t.val')+' else '+tree([f'field0_{t}' for t in range(4)],'t.val'),
          '  valid := by decide +kernel','def posVec := Vec.table locations locations_valid']
    module('CompactData.ColumnAxes',['ColumnModel','CompactData.Banks'],l)
    dispatch=[];allimp=[]
    for b in range(97):
        l=['open Frankl.Reduction']
        vec(l,'aff'+str(b),a['acc'][b]);vec(l,'node'+str(b),a['node'][b])
        for t in range(4):vec(l,f'wt{b}_{t}',a['loc'][b][t])
        e0,e1,e2=a['eqs'][b]
        l += [f'private def ws{b} : Weights where',f'  same0 := {e0}',f'  same1 := {e1}',f'  same2 := {e2}',
              '  squares t := '+tree(list(map(str,a['sq'][b])),'t.val'),
              '  localWeight t := '+tree([f'wt{b}_{t}' for t in range(4)],'t.val'),
              '  nonneg := by decide +kernel',
              f'def stage{b} : StageData where',f'  stage := {b}',f'  price := {a["prices"][b]}',f'  affine := aff{b}',f'  nodal := node{b}',
              '  down := by decide +kernel',f'  weights := ws{b}',f'  floor := {a["floors"][b]}']
        name=f'CompactData.Stage{b:02}';module(name,['CompactData.ColumnAxes'],l);allimp.append(name)
        dispatch.append(f'stage{b}')
    module('CompactData.Stages',allimp,['def stageData (b : Frankl.Reduction.Stage) : StageData := '+tree(dispatch,'b.val'),
        'theorem stageId : ∀ b, (stageData b).stage=b := by decide +kernel'])
    # Keep the common-kernel dependencies by block local for the 13,677 packed comparisons.
    for b in range(97):
        k=b//32
        mod=f'CompactData.Floor{b:02}'
        l=[f'theorem floor{b} : ∀ i : N, floorOK axes stage{b} i',
           f'    (Vec.table (commonRow {k} i).tab (commonRow {k} i).valid) posVec=true := by decide +kernel']
        module(mod,[f'CompactData.Stage{b:02}','CompactData.CommonRows'],l)
    module('CompactData.Floors',['CompactData.Stages']+[f'CompactData.Floor{b:02}' for b in range(97)],
      ['theorem allFloors (b : Frankl.Reduction.Stage) : ∀ i : N, floorOK axes (stageData b) i',
       '    (Vec.table (commonRow (Frankl.Reduction.profileStage b) i).tab (commonRow (Frankl.Reduction.profileStage b) i).valid) posVec=true := by',
       '  fin_cases b']+[f'  · exact floor{b}' for b in range(97)])
    for b in range(96):
        module(f'CompactData.Payment{b:02}',['CompactData.AllCuts',f'CompactData.Stage{b:02}'],[
            f'theorem pay{b} : (book.col {b}).eqOK stage{b}.affine=true := by decide +kernel',
            f'theorem active{b} : book.active {b}=stage{b}.price := by decide +kernel'])
    mod=['theorem allPay (b : High) : (book.col b).fn=(stageData b.castSucc).affine.fn := by',
         '  apply Vec.eq_of_pass','  fin_cases b']+[f'  · exact pay{b}' for b in range(96)]
    mod+=['theorem allActive (b : High) : book.active b=(stageData b.castSucc).price := by','  fin_cases b']+[f'  · exact active{b}' for b in range(96)]
    mod+=['theorem bookPrice : book.price=10786498279 := by decide +kernel','theorem bookLoss : book.loss=234 := by decide +kernel',
          'theorem midPrice : (stageData 96).price=10786498279 := by decide +kernel','theorem midAffine (i : N) : (stageData 96).affine.fn i=0 := (show ∀ i : N,(stageData 96).affine.fn i=0 by decide +kernel) i']
    module('CompactData.Payments',['CompactData.Stages']+[f'CompactData.Payment{b:02}' for b in range(96)],mod)
if __name__=='__main__':main()
