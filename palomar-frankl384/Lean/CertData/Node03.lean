module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node03Ids : List ℕ := [60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79]
private theorem node03At060 : (nodeOKAt) 60 = true := by decide +kernel
private theorem node03At061 : (nodeOKAt) 61 = true := by decide +kernel
private theorem node03At062 : (nodeOKAt) 62 = true := by decide +kernel
private theorem node03At063 : (nodeOKAt) 63 = true := by decide +kernel
private theorem node03At064 : (nodeOKAt) 64 = true := by decide +kernel
private theorem node03At065 : (nodeOKAt) 65 = true := by decide +kernel
private theorem node03At066 : (nodeOKAt) 66 = true := by decide +kernel
private theorem node03At067 : (nodeOKAt) 67 = true := by decide +kernel
private theorem node03At068 : (nodeOKAt) 68 = true := by decide +kernel
private theorem node03At069 : (nodeOKAt) 69 = true := by decide +kernel
private theorem node03At070 : (nodeOKAt) 70 = true := by decide +kernel
private theorem node03At071 : (nodeOKAt) 71 = true := by decide +kernel
private theorem node03At072 : (nodeOKAt) 72 = true := by decide +kernel
private theorem node03At073 : (nodeOKAt) 73 = true := by decide +kernel
private theorem node03At074 : (nodeOKAt) 74 = true := by decide +kernel
private theorem node03At075 : (nodeOKAt) 75 = true := by decide +kernel
private theorem node03At076 : (nodeOKAt) 76 = true := by decide +kernel
private theorem node03At077 : (nodeOKAt) 77 = true := by decide +kernel
private theorem node03At078 : (nodeOKAt) 78 = true := by decide +kernel
private theorem node03At079 : (nodeOKAt) 79 = true := by decide +kernel
theorem node03Pass : node03Ids.all (nodeOKAt) = true := by
  simp only [node03Ids,List.all_cons,List.all_nil,node03At060,node03At061,node03At062,node03At063,node03At064,node03At065,node03At066,node03At067,node03At068,node03At069,node03At070,node03At071,node03At072,node03At073,node03At074,node03At075,node03At076,node03At077,node03At078,node03At079,Bool.and_self]

end Frankl.Certificate.Data
