module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile06Ids : List ℕ := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139]
private theorem profile06At120 : (profileOKAt) 120 = true := by decide +kernel
private theorem profile06At121 : (profileOKAt) 121 = true := by decide +kernel
private theorem profile06At122 : (profileOKAt) 122 = true := by decide +kernel
private theorem profile06At123 : (profileOKAt) 123 = true := by decide +kernel
private theorem profile06At124 : (profileOKAt) 124 = true := by decide +kernel
private theorem profile06At125 : (profileOKAt) 125 = true := by decide +kernel
private theorem profile06At126 : (profileOKAt) 126 = true := by decide +kernel
private theorem profile06At127 : (profileOKAt) 127 = true := by decide +kernel
private theorem profile06At128 : (profileOKAt) 128 = true := by decide +kernel
private theorem profile06At129 : (profileOKAt) 129 = true := by decide +kernel
private theorem profile06At130 : (profileOKAt) 130 = true := by decide +kernel
private theorem profile06At131 : (profileOKAt) 131 = true := by decide +kernel
private theorem profile06At132 : (profileOKAt) 132 = true := by decide +kernel
private theorem profile06At133 : (profileOKAt) 133 = true := by decide +kernel
private theorem profile06At134 : (profileOKAt) 134 = true := by decide +kernel
private theorem profile06At135 : (profileOKAt) 135 = true := by decide +kernel
private theorem profile06At136 : (profileOKAt) 136 = true := by decide +kernel
private theorem profile06At137 : (profileOKAt) 137 = true := by decide +kernel
private theorem profile06At138 : (profileOKAt) 138 = true := by decide +kernel
private theorem profile06At139 : (profileOKAt) 139 = true := by decide +kernel
theorem profile06Pass : profile06Ids.all (profileOKAt) = true := by
  simp only [profile06Ids,List.all_cons,List.all_nil,profile06At120,profile06At121,profile06At122,profile06At123,profile06At124,profile06At125,profile06At126,profile06At127,profile06At128,profile06At129,profile06At130,profile06At131,profile06At132,profile06At133,profile06At134,profile06At135,profile06At136,profile06At137,profile06At138,profile06At139,Bool.and_self]

end Frankl.Certificate.Data
