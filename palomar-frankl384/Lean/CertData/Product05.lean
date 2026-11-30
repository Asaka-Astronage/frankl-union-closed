module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product05Ids : List ℕ := [60,61,62,63,64,65,66,67,68,69,70,71]
private theorem product05At060 : (productOKAt) 60 = true := by decide +kernel
private theorem product05At061 : (productOKAt) 61 = true := by decide +kernel
private theorem product05At062 : (productOKAt) 62 = true := by decide +kernel
private theorem product05At063 : (productOKAt) 63 = true := by decide +kernel
private theorem product05At064 : (productOKAt) 64 = true := by decide +kernel
private theorem product05At065 : (productOKAt) 65 = true := by decide +kernel
private theorem product05At066 : (productOKAt) 66 = true := by decide +kernel
private theorem product05At067 : (productOKAt) 67 = true := by decide +kernel
private theorem product05At068 : (productOKAt) 68 = true := by decide +kernel
private theorem product05At069 : (productOKAt) 69 = true := by decide +kernel
private theorem product05At070 : (productOKAt) 70 = true := by decide +kernel
private theorem product05At071 : (productOKAt) 71 = true := by decide +kernel
theorem product05Pass : product05Ids.all (productOKAt) = true := by
  simp only [product05Ids,List.all_cons,List.all_nil,product05At060,product05At061,product05At062,product05At063,product05At064,product05At065,product05At066,product05At067,product05At068,product05At069,product05At070,product05At071,Bool.and_self]

end Frankl.Certificate.Data
