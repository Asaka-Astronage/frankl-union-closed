module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell03Ids : List ℕ := [60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79]
private theorem cell03At060 : (cellOKAt) 60 = true := by decide +kernel
private theorem cell03At061 : (cellOKAt) 61 = true := by decide +kernel
private theorem cell03At062 : (cellOKAt) 62 = true := by decide +kernel
private theorem cell03At063 : (cellOKAt) 63 = true := by decide +kernel
private theorem cell03At064 : (cellOKAt) 64 = true := by decide +kernel
private theorem cell03At065 : (cellOKAt) 65 = true := by decide +kernel
private theorem cell03At066 : (cellOKAt) 66 = true := by decide +kernel
private theorem cell03At067 : (cellOKAt) 67 = true := by decide +kernel
private theorem cell03At068 : (cellOKAt) 68 = true := by decide +kernel
private theorem cell03At069 : (cellOKAt) 69 = true := by decide +kernel
private theorem cell03At070 : (cellOKAt) 70 = true := by decide +kernel
private theorem cell03At071 : (cellOKAt) 71 = true := by decide +kernel
private theorem cell03At072 : (cellOKAt) 72 = true := by decide +kernel
private theorem cell03At073 : (cellOKAt) 73 = true := by decide +kernel
private theorem cell03At074 : (cellOKAt) 74 = true := by decide +kernel
private theorem cell03At075 : (cellOKAt) 75 = true := by decide +kernel
private theorem cell03At076 : (cellOKAt) 76 = true := by decide +kernel
private theorem cell03At077 : (cellOKAt) 77 = true := by decide +kernel
private theorem cell03At078 : (cellOKAt) 78 = true := by decide +kernel
private theorem cell03At079 : (cellOKAt) 79 = true := by decide +kernel
theorem cell03Pass : cell03Ids.all (cellOKAt) = true := by
  simp only [cell03Ids,List.all_cons,List.all_nil,cell03At060,cell03At061,cell03At062,cell03At063,cell03At064,cell03At065,cell03At066,cell03At067,cell03At068,cell03At069,cell03At070,cell03At071,cell03At072,cell03At073,cell03At074,cell03At075,cell03At076,cell03At077,cell03At078,cell03At079,Bool.and_self]

end Frankl.Certificate.Data
