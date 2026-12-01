module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product11Ids : List ℕ := [132,133,134,135,136,137,138,139,140]
private theorem product11At132 : (productOKAt) 132 = true := by decide +kernel
private theorem product11At133 : (productOKAt) 133 = true := by decide +kernel
private theorem product11At134 : (productOKAt) 134 = true := by decide +kernel
private theorem product11At135 : (productOKAt) 135 = true := by decide +kernel
private theorem product11At136 : (productOKAt) 136 = true := by decide +kernel
private theorem product11At137 : (productOKAt) 137 = true := by decide +kernel
private theorem product11At138 : (productOKAt) 138 = true := by decide +kernel
private theorem product11At139 : (productOKAt) 139 = true := by decide +kernel
private theorem product11At140 : (productOKAt) 140 = true := by decide +kernel
theorem product11Pass : product11Ids.all (productOKAt) = true := by
  simp only [product11Ids,List.all_cons,List.all_nil,product11At132,product11At133,product11At134,product11At135,product11At136,product11At137,product11At138,product11At139,product11At140,Bool.and_self]

end Frankl.Certificate.Data
