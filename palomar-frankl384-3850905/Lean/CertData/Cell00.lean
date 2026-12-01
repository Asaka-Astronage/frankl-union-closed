module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell00Ids : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]
private theorem cell00At000 : (cellOKAt) 0 = true := by decide +kernel
private theorem cell00At001 : (cellOKAt) 1 = true := by decide +kernel
private theorem cell00At002 : (cellOKAt) 2 = true := by decide +kernel
private theorem cell00At003 : (cellOKAt) 3 = true := by decide +kernel
private theorem cell00At004 : (cellOKAt) 4 = true := by decide +kernel
private theorem cell00At005 : (cellOKAt) 5 = true := by decide +kernel
private theorem cell00At006 : (cellOKAt) 6 = true := by decide +kernel
private theorem cell00At007 : (cellOKAt) 7 = true := by decide +kernel
private theorem cell00At008 : (cellOKAt) 8 = true := by decide +kernel
private theorem cell00At009 : (cellOKAt) 9 = true := by decide +kernel
private theorem cell00At010 : (cellOKAt) 10 = true := by decide +kernel
private theorem cell00At011 : (cellOKAt) 11 = true := by decide +kernel
private theorem cell00At012 : (cellOKAt) 12 = true := by decide +kernel
private theorem cell00At013 : (cellOKAt) 13 = true := by decide +kernel
private theorem cell00At014 : (cellOKAt) 14 = true := by decide +kernel
private theorem cell00At015 : (cellOKAt) 15 = true := by decide +kernel
private theorem cell00At016 : (cellOKAt) 16 = true := by decide +kernel
private theorem cell00At017 : (cellOKAt) 17 = true := by decide +kernel
private theorem cell00At018 : (cellOKAt) 18 = true := by decide +kernel
private theorem cell00At019 : (cellOKAt) 19 = true := by decide +kernel
theorem cell00Pass : cell00Ids.all (cellOKAt) = true := by
  simp only [cell00Ids,List.all_cons,List.all_nil,cell00At000,cell00At001,cell00At002,cell00At003,cell00At004,cell00At005,cell00At006,cell00At007,cell00At008,cell00At009,cell00At010,cell00At011,cell00At012,cell00At013,cell00At014,cell00At015,cell00At016,cell00At017,cell00At018,cell00At019,Bool.and_self]

end Frankl.Certificate.Data
