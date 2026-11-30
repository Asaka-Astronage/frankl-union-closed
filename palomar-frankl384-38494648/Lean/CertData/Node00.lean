module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node00Ids : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]
private theorem node00At000 : (nodeOKAt) 0 = true := by decide +kernel
private theorem node00At001 : (nodeOKAt) 1 = true := by decide +kernel
private theorem node00At002 : (nodeOKAt) 2 = true := by decide +kernel
private theorem node00At003 : (nodeOKAt) 3 = true := by decide +kernel
private theorem node00At004 : (nodeOKAt) 4 = true := by decide +kernel
private theorem node00At005 : (nodeOKAt) 5 = true := by decide +kernel
private theorem node00At006 : (nodeOKAt) 6 = true := by decide +kernel
private theorem node00At007 : (nodeOKAt) 7 = true := by decide +kernel
private theorem node00At008 : (nodeOKAt) 8 = true := by decide +kernel
private theorem node00At009 : (nodeOKAt) 9 = true := by decide +kernel
private theorem node00At010 : (nodeOKAt) 10 = true := by decide +kernel
private theorem node00At011 : (nodeOKAt) 11 = true := by decide +kernel
private theorem node00At012 : (nodeOKAt) 12 = true := by decide +kernel
private theorem node00At013 : (nodeOKAt) 13 = true := by decide +kernel
private theorem node00At014 : (nodeOKAt) 14 = true := by decide +kernel
private theorem node00At015 : (nodeOKAt) 15 = true := by decide +kernel
private theorem node00At016 : (nodeOKAt) 16 = true := by decide +kernel
private theorem node00At017 : (nodeOKAt) 17 = true := by decide +kernel
private theorem node00At018 : (nodeOKAt) 18 = true := by decide +kernel
private theorem node00At019 : (nodeOKAt) 19 = true := by decide +kernel
theorem node00Pass : node00Ids.all (nodeOKAt) = true := by
  simp only [node00Ids,List.all_cons,List.all_nil,node00At000,node00At001,node00At002,node00At003,node00At004,node00At005,node00At006,node00At007,node00At008,node00At009,node00At010,node00At011,node00At012,node00At013,node00At014,node00At015,node00At016,node00At017,node00At018,node00At019,Bool.and_self]

end Frankl.Certificate.Data
