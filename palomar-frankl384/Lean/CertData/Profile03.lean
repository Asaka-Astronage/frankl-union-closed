module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile03Ids : List ℕ := [60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79]
private theorem profile03At060 : (profileOKAt) 60 = true := by decide +kernel
private theorem profile03At061 : (profileOKAt) 61 = true := by decide +kernel
private theorem profile03At062 : (profileOKAt) 62 = true := by decide +kernel
private theorem profile03At063 : (profileOKAt) 63 = true := by decide +kernel
private theorem profile03At064 : (profileOKAt) 64 = true := by decide +kernel
private theorem profile03At065 : (profileOKAt) 65 = true := by decide +kernel
private theorem profile03At066 : (profileOKAt) 66 = true := by decide +kernel
private theorem profile03At067 : (profileOKAt) 67 = true := by decide +kernel
private theorem profile03At068 : (profileOKAt) 68 = true := by decide +kernel
private theorem profile03At069 : (profileOKAt) 69 = true := by decide +kernel
private theorem profile03At070 : (profileOKAt) 70 = true := by decide +kernel
private theorem profile03At071 : (profileOKAt) 71 = true := by decide +kernel
private theorem profile03At072 : (profileOKAt) 72 = true := by decide +kernel
private theorem profile03At073 : (profileOKAt) 73 = true := by decide +kernel
private theorem profile03At074 : (profileOKAt) 74 = true := by decide +kernel
private theorem profile03At075 : (profileOKAt) 75 = true := by decide +kernel
private theorem profile03At076 : (profileOKAt) 76 = true := by decide +kernel
private theorem profile03At077 : (profileOKAt) 77 = true := by decide +kernel
private theorem profile03At078 : (profileOKAt) 78 = true := by decide +kernel
private theorem profile03At079 : (profileOKAt) 79 = true := by decide +kernel
theorem profile03Pass : profile03Ids.all (profileOKAt) = true := by
  simp only [profile03Ids,List.all_cons,List.all_nil,profile03At060,profile03At061,profile03At062,profile03At063,profile03At064,profile03At065,profile03At066,profile03At067,profile03At068,profile03At069,profile03At070,profile03At071,profile03At072,profile03At073,profile03At074,profile03At075,profile03At076,profile03At077,profile03At078,profile03At079,Bool.and_self]

end Frankl.Certificate.Data
