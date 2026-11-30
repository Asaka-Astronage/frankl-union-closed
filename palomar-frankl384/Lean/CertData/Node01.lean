module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node01Ids : List ℕ := [20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]
private theorem node01At020 : (nodeOKAt) 20 = true := by decide +kernel
private theorem node01At021 : (nodeOKAt) 21 = true := by decide +kernel
private theorem node01At022 : (nodeOKAt) 22 = true := by decide +kernel
private theorem node01At023 : (nodeOKAt) 23 = true := by decide +kernel
private theorem node01At024 : (nodeOKAt) 24 = true := by decide +kernel
private theorem node01At025 : (nodeOKAt) 25 = true := by decide +kernel
private theorem node01At026 : (nodeOKAt) 26 = true := by decide +kernel
private theorem node01At027 : (nodeOKAt) 27 = true := by decide +kernel
private theorem node01At028 : (nodeOKAt) 28 = true := by decide +kernel
private theorem node01At029 : (nodeOKAt) 29 = true := by decide +kernel
private theorem node01At030 : (nodeOKAt) 30 = true := by decide +kernel
private theorem node01At031 : (nodeOKAt) 31 = true := by decide +kernel
private theorem node01At032 : (nodeOKAt) 32 = true := by decide +kernel
private theorem node01At033 : (nodeOKAt) 33 = true := by decide +kernel
private theorem node01At034 : (nodeOKAt) 34 = true := by decide +kernel
private theorem node01At035 : (nodeOKAt) 35 = true := by decide +kernel
private theorem node01At036 : (nodeOKAt) 36 = true := by decide +kernel
private theorem node01At037 : (nodeOKAt) 37 = true := by decide +kernel
private theorem node01At038 : (nodeOKAt) 38 = true := by decide +kernel
private theorem node01At039 : (nodeOKAt) 39 = true := by decide +kernel
theorem node01Pass : node01Ids.all (nodeOKAt) = true := by
  simp only [node01Ids,List.all_cons,List.all_nil,node01At020,node01At021,node01At022,node01At023,node01At024,node01At025,node01At026,node01At027,node01At028,node01At029,node01At030,node01At031,node01At032,node01At033,node01At034,node01At035,node01At036,node01At037,node01At038,node01At039,Bool.and_self]

end Frankl.Certificate.Data
