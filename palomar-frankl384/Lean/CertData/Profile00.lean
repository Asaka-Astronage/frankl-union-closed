module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile00Ids : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]
private theorem profile00At000 : (profileOKAt) 0 = true := by decide +kernel
private theorem profile00At001 : (profileOKAt) 1 = true := by decide +kernel
private theorem profile00At002 : (profileOKAt) 2 = true := by decide +kernel
private theorem profile00At003 : (profileOKAt) 3 = true := by decide +kernel
private theorem profile00At004 : (profileOKAt) 4 = true := by decide +kernel
private theorem profile00At005 : (profileOKAt) 5 = true := by decide +kernel
private theorem profile00At006 : (profileOKAt) 6 = true := by decide +kernel
private theorem profile00At007 : (profileOKAt) 7 = true := by decide +kernel
private theorem profile00At008 : (profileOKAt) 8 = true := by decide +kernel
private theorem profile00At009 : (profileOKAt) 9 = true := by decide +kernel
private theorem profile00At010 : (profileOKAt) 10 = true := by decide +kernel
private theorem profile00At011 : (profileOKAt) 11 = true := by decide +kernel
private theorem profile00At012 : (profileOKAt) 12 = true := by decide +kernel
private theorem profile00At013 : (profileOKAt) 13 = true := by decide +kernel
private theorem profile00At014 : (profileOKAt) 14 = true := by decide +kernel
private theorem profile00At015 : (profileOKAt) 15 = true := by decide +kernel
private theorem profile00At016 : (profileOKAt) 16 = true := by decide +kernel
private theorem profile00At017 : (profileOKAt) 17 = true := by decide +kernel
private theorem profile00At018 : (profileOKAt) 18 = true := by decide +kernel
private theorem profile00At019 : (profileOKAt) 19 = true := by decide +kernel
theorem profile00Pass : profile00Ids.all (profileOKAt) = true := by
  simp only [profile00Ids,List.all_cons,List.all_nil,profile00At000,profile00At001,profile00At002,profile00At003,profile00At004,profile00At005,profile00At006,profile00At007,profile00At008,profile00At009,profile00At010,profile00At011,profile00At012,profile00At013,profile00At014,profile00At015,profile00At016,profile00At017,profile00At018,profile00At019,Bool.and_self]

end Frankl.Certificate.Data
