module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node06Ids : List ℕ := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139]
private theorem node06At120 : (nodeOKAt) 120 = true := by decide +kernel
private theorem node06At121 : (nodeOKAt) 121 = true := by decide +kernel
private theorem node06At122 : (nodeOKAt) 122 = true := by decide +kernel
private theorem node06At123 : (nodeOKAt) 123 = true := by decide +kernel
private theorem node06At124 : (nodeOKAt) 124 = true := by decide +kernel
private theorem node06At125 : (nodeOKAt) 125 = true := by decide +kernel
private theorem node06At126 : (nodeOKAt) 126 = true := by decide +kernel
private theorem node06At127 : (nodeOKAt) 127 = true := by decide +kernel
private theorem node06At128 : (nodeOKAt) 128 = true := by decide +kernel
private theorem node06At129 : (nodeOKAt) 129 = true := by decide +kernel
private theorem node06At130 : (nodeOKAt) 130 = true := by decide +kernel
private theorem node06At131 : (nodeOKAt) 131 = true := by decide +kernel
private theorem node06At132 : (nodeOKAt) 132 = true := by decide +kernel
private theorem node06At133 : (nodeOKAt) 133 = true := by decide +kernel
private theorem node06At134 : (nodeOKAt) 134 = true := by decide +kernel
private theorem node06At135 : (nodeOKAt) 135 = true := by decide +kernel
private theorem node06At136 : (nodeOKAt) 136 = true := by decide +kernel
private theorem node06At137 : (nodeOKAt) 137 = true := by decide +kernel
private theorem node06At138 : (nodeOKAt) 138 = true := by decide +kernel
private theorem node06At139 : (nodeOKAt) 139 = true := by decide +kernel
theorem node06Pass : node06Ids.all (nodeOKAt) = true := by
  simp only [node06Ids,List.all_cons,List.all_nil,node06At120,node06At121,node06At122,node06At123,node06At124,node06At125,node06At126,node06At127,node06At128,node06At129,node06At130,node06At131,node06At132,node06At133,node06At134,node06At135,node06At136,node06At137,node06At138,node06At139,Bool.and_self]

end Frankl.Certificate.Data
