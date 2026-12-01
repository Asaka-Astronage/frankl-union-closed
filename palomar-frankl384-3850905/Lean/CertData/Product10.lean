module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product10Ids : List ℕ := [120,121,122,123,124,125,126,127,128,129,130,131]
private theorem product10At120 : (productOKAt) 120 = true := by decide +kernel
private theorem product10At121 : (productOKAt) 121 = true := by decide +kernel
private theorem product10At122 : (productOKAt) 122 = true := by decide +kernel
private theorem product10At123 : (productOKAt) 123 = true := by decide +kernel
private theorem product10At124 : (productOKAt) 124 = true := by decide +kernel
private theorem product10At125 : (productOKAt) 125 = true := by decide +kernel
private theorem product10At126 : (productOKAt) 126 = true := by decide +kernel
private theorem product10At127 : (productOKAt) 127 = true := by decide +kernel
private theorem product10At128 : (productOKAt) 128 = true := by decide +kernel
private theorem product10At129 : (productOKAt) 129 = true := by decide +kernel
private theorem product10At130 : (productOKAt) 130 = true := by decide +kernel
private theorem product10At131 : (productOKAt) 131 = true := by decide +kernel
theorem product10Pass : product10Ids.all (productOKAt) = true := by
  simp only [product10Ids,List.all_cons,List.all_nil,product10At120,product10At121,product10At122,product10At123,product10At124,product10At125,product10At126,product10At127,product10At128,product10At129,product10At130,product10At131,Bool.and_self]

end Frankl.Certificate.Data
