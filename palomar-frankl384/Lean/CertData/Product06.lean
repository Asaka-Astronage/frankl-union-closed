module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product06Ids : List ℕ := [72,73,74,75,76,77,78,79,80,81,82,83]
private theorem product06At072 : (productOKAt) 72 = true := by decide +kernel
private theorem product06At073 : (productOKAt) 73 = true := by decide +kernel
private theorem product06At074 : (productOKAt) 74 = true := by decide +kernel
private theorem product06At075 : (productOKAt) 75 = true := by decide +kernel
private theorem product06At076 : (productOKAt) 76 = true := by decide +kernel
private theorem product06At077 : (productOKAt) 77 = true := by decide +kernel
private theorem product06At078 : (productOKAt) 78 = true := by decide +kernel
private theorem product06At079 : (productOKAt) 79 = true := by decide +kernel
private theorem product06At080 : (productOKAt) 80 = true := by decide +kernel
private theorem product06At081 : (productOKAt) 81 = true := by decide +kernel
private theorem product06At082 : (productOKAt) 82 = true := by decide +kernel
private theorem product06At083 : (productOKAt) 83 = true := by decide +kernel
theorem product06Pass : product06Ids.all (productOKAt) = true := by
  simp only [product06Ids,List.all_cons,List.all_nil,product06At072,product06At073,product06At074,product06At075,product06At076,product06At077,product06At078,product06At079,product06At080,product06At081,product06At082,product06At083,Bool.and_self]

end Frankl.Certificate.Data
