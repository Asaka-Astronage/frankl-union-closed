module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile01Ids : List ℕ := [20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]
private theorem profile01At020 : (profileOKAt) 20 = true := by decide +kernel
private theorem profile01At021 : (profileOKAt) 21 = true := by decide +kernel
private theorem profile01At022 : (profileOKAt) 22 = true := by decide +kernel
private theorem profile01At023 : (profileOKAt) 23 = true := by decide +kernel
private theorem profile01At024 : (profileOKAt) 24 = true := by decide +kernel
private theorem profile01At025 : (profileOKAt) 25 = true := by decide +kernel
private theorem profile01At026 : (profileOKAt) 26 = true := by decide +kernel
private theorem profile01At027 : (profileOKAt) 27 = true := by decide +kernel
private theorem profile01At028 : (profileOKAt) 28 = true := by decide +kernel
private theorem profile01At029 : (profileOKAt) 29 = true := by decide +kernel
private theorem profile01At030 : (profileOKAt) 30 = true := by decide +kernel
private theorem profile01At031 : (profileOKAt) 31 = true := by decide +kernel
private theorem profile01At032 : (profileOKAt) 32 = true := by decide +kernel
private theorem profile01At033 : (profileOKAt) 33 = true := by decide +kernel
private theorem profile01At034 : (profileOKAt) 34 = true := by decide +kernel
private theorem profile01At035 : (profileOKAt) 35 = true := by decide +kernel
private theorem profile01At036 : (profileOKAt) 36 = true := by decide +kernel
private theorem profile01At037 : (profileOKAt) 37 = true := by decide +kernel
private theorem profile01At038 : (profileOKAt) 38 = true := by decide +kernel
private theorem profile01At039 : (profileOKAt) 39 = true := by decide +kernel
theorem profile01Pass : profile01Ids.all (profileOKAt) = true := by
  simp only [profile01Ids,List.all_cons,List.all_nil,profile01At020,profile01At021,profile01At022,profile01At023,profile01At024,profile01At025,profile01At026,profile01At027,profile01At028,profile01At029,profile01At030,profile01At031,profile01At032,profile01At033,profile01At034,profile01At035,profile01At036,profile01At037,profile01At038,profile01At039,Bool.and_self]

end Frankl.Certificate.Data
