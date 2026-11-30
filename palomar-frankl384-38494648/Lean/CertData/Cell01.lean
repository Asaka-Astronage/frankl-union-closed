module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell01Ids : List ℕ := [20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]
private theorem cell01At020 : (cellOKAt) 20 = true := by decide +kernel
private theorem cell01At021 : (cellOKAt) 21 = true := by decide +kernel
private theorem cell01At022 : (cellOKAt) 22 = true := by decide +kernel
private theorem cell01At023 : (cellOKAt) 23 = true := by decide +kernel
private theorem cell01At024 : (cellOKAt) 24 = true := by decide +kernel
private theorem cell01At025 : (cellOKAt) 25 = true := by decide +kernel
private theorem cell01At026 : (cellOKAt) 26 = true := by decide +kernel
private theorem cell01At027 : (cellOKAt) 27 = true := by decide +kernel
private theorem cell01At028 : (cellOKAt) 28 = true := by decide +kernel
private theorem cell01At029 : (cellOKAt) 29 = true := by decide +kernel
private theorem cell01At030 : (cellOKAt) 30 = true := by decide +kernel
private theorem cell01At031 : (cellOKAt) 31 = true := by decide +kernel
private theorem cell01At032 : (cellOKAt) 32 = true := by decide +kernel
private theorem cell01At033 : (cellOKAt) 33 = true := by decide +kernel
private theorem cell01At034 : (cellOKAt) 34 = true := by decide +kernel
private theorem cell01At035 : (cellOKAt) 35 = true := by decide +kernel
private theorem cell01At036 : (cellOKAt) 36 = true := by decide +kernel
private theorem cell01At037 : (cellOKAt) 37 = true := by decide +kernel
private theorem cell01At038 : (cellOKAt) 38 = true := by decide +kernel
private theorem cell01At039 : (cellOKAt) 39 = true := by decide +kernel
theorem cell01Pass : cell01Ids.all (cellOKAt) = true := by
  simp only [cell01Ids,List.all_cons,List.all_nil,cell01At020,cell01At021,cell01At022,cell01At023,cell01At024,cell01At025,cell01At026,cell01At027,cell01At028,cell01At029,cell01At030,cell01At031,cell01At032,cell01At033,cell01At034,cell01At035,cell01At036,cell01At037,cell01At038,cell01At039,Bool.and_self]

end Frankl.Certificate.Data
