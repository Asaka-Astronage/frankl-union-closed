module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product00Ids : List ℕ := [0,1,2,3,4,5,6,7,8,9,10,11]
private theorem product00At000 : (productOKAt) 0 = true := by decide +kernel
private theorem product00At001 : (productOKAt) 1 = true := by decide +kernel
private theorem product00At002 : (productOKAt) 2 = true := by decide +kernel
private theorem product00At003 : (productOKAt) 3 = true := by decide +kernel
private theorem product00At004 : (productOKAt) 4 = true := by decide +kernel
private theorem product00At005 : (productOKAt) 5 = true := by decide +kernel
private theorem product00At006 : (productOKAt) 6 = true := by decide +kernel
private theorem product00At007 : (productOKAt) 7 = true := by decide +kernel
private theorem product00At008 : (productOKAt) 8 = true := by decide +kernel
private theorem product00At009 : (productOKAt) 9 = true := by decide +kernel
private theorem product00At010 : (productOKAt) 10 = true := by decide +kernel
private theorem product00At011 : (productOKAt) 11 = true := by decide +kernel
theorem product00Pass : product00Ids.all (productOKAt) = true := by
  simp only [product00Ids,List.all_cons,List.all_nil,product00At000,product00At001,product00At002,product00At003,product00At004,product00At005,product00At006,product00At007,product00At008,product00At009,product00At010,product00At011,Bool.and_self]

end Frankl.Certificate.Data
