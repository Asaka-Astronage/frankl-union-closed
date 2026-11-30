module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product02Ids : List ℕ := [24,25,26,27,28,29,30,31,32,33,34,35]
private theorem product02At024 : (productOKAt) 24 = true := by decide +kernel
private theorem product02At025 : (productOKAt) 25 = true := by decide +kernel
private theorem product02At026 : (productOKAt) 26 = true := by decide +kernel
private theorem product02At027 : (productOKAt) 27 = true := by decide +kernel
private theorem product02At028 : (productOKAt) 28 = true := by decide +kernel
private theorem product02At029 : (productOKAt) 29 = true := by decide +kernel
private theorem product02At030 : (productOKAt) 30 = true := by decide +kernel
private theorem product02At031 : (productOKAt) 31 = true := by decide +kernel
private theorem product02At032 : (productOKAt) 32 = true := by decide +kernel
private theorem product02At033 : (productOKAt) 33 = true := by decide +kernel
private theorem product02At034 : (productOKAt) 34 = true := by decide +kernel
private theorem product02At035 : (productOKAt) 35 = true := by decide +kernel
theorem product02Pass : product02Ids.all (productOKAt) = true := by
  simp only [product02Ids,List.all_cons,List.all_nil,product02At024,product02At025,product02At026,product02At027,product02At028,product02At029,product02At030,product02At031,product02At032,product02At033,product02At034,product02At035,Bool.and_self]

end Frankl.Certificate.Data
