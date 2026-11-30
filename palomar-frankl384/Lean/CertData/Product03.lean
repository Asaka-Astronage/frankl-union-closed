module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product03Ids : List ℕ := [36,37,38,39,40,41,42,43,44,45,46,47]
private theorem product03At036 : (productOKAt) 36 = true := by decide +kernel
private theorem product03At037 : (productOKAt) 37 = true := by decide +kernel
private theorem product03At038 : (productOKAt) 38 = true := by decide +kernel
private theorem product03At039 : (productOKAt) 39 = true := by decide +kernel
private theorem product03At040 : (productOKAt) 40 = true := by decide +kernel
private theorem product03At041 : (productOKAt) 41 = true := by decide +kernel
private theorem product03At042 : (productOKAt) 42 = true := by decide +kernel
private theorem product03At043 : (productOKAt) 43 = true := by decide +kernel
private theorem product03At044 : (productOKAt) 44 = true := by decide +kernel
private theorem product03At045 : (productOKAt) 45 = true := by decide +kernel
private theorem product03At046 : (productOKAt) 46 = true := by decide +kernel
private theorem product03At047 : (productOKAt) 47 = true := by decide +kernel
theorem product03Pass : product03Ids.all (productOKAt) = true := by
  simp only [product03Ids,List.all_cons,List.all_nil,product03At036,product03At037,product03At038,product03At039,product03At040,product03At041,product03At042,product03At043,product03At044,product03At045,product03At046,product03At047,Bool.and_self]

end Frankl.Certificate.Data
