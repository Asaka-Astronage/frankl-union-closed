module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell06Ids : List ℕ := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139]
private theorem cell06At120 : (cellOKAt) 120 = true := by decide +kernel
private theorem cell06At121 : (cellOKAt) 121 = true := by decide +kernel
private theorem cell06At122 : (cellOKAt) 122 = true := by decide +kernel
private theorem cell06At123 : (cellOKAt) 123 = true := by decide +kernel
private theorem cell06At124 : (cellOKAt) 124 = true := by decide +kernel
private theorem cell06At125 : (cellOKAt) 125 = true := by decide +kernel
private theorem cell06At126 : (cellOKAt) 126 = true := by decide +kernel
private theorem cell06At127 : (cellOKAt) 127 = true := by decide +kernel
private theorem cell06At128 : (cellOKAt) 128 = true := by decide +kernel
private theorem cell06At129 : (cellOKAt) 129 = true := by decide +kernel
private theorem cell06At130 : (cellOKAt) 130 = true := by decide +kernel
private theorem cell06At131 : (cellOKAt) 131 = true := by decide +kernel
private theorem cell06At132 : (cellOKAt) 132 = true := by decide +kernel
private theorem cell06At133 : (cellOKAt) 133 = true := by decide +kernel
private theorem cell06At134 : (cellOKAt) 134 = true := by decide +kernel
private theorem cell06At135 : (cellOKAt) 135 = true := by decide +kernel
private theorem cell06At136 : (cellOKAt) 136 = true := by decide +kernel
private theorem cell06At137 : (cellOKAt) 137 = true := by decide +kernel
private theorem cell06At138 : (cellOKAt) 138 = true := by decide +kernel
private theorem cell06At139 : (cellOKAt) 139 = true := by decide +kernel
theorem cell06Pass : cell06Ids.all (cellOKAt) = true := by
  simp only [cell06Ids,List.all_cons,List.all_nil,cell06At120,cell06At121,cell06At122,cell06At123,cell06At124,cell06At125,cell06At126,cell06At127,cell06At128,cell06At129,cell06At130,cell06At131,cell06At132,cell06At133,cell06At134,cell06At135,cell06At136,cell06At137,cell06At138,cell06At139,Bool.and_self]

end Frankl.Certificate.Data
