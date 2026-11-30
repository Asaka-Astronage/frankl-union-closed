module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product09Ids : List ℕ := [108,109,110,111,112,113,114,115,116,117,118,119]
private theorem product09At108 : (productOKAt) 108 = true := by decide +kernel
private theorem product09At109 : (productOKAt) 109 = true := by decide +kernel
private theorem product09At110 : (productOKAt) 110 = true := by decide +kernel
private theorem product09At111 : (productOKAt) 111 = true := by decide +kernel
private theorem product09At112 : (productOKAt) 112 = true := by decide +kernel
private theorem product09At113 : (productOKAt) 113 = true := by decide +kernel
private theorem product09At114 : (productOKAt) 114 = true := by decide +kernel
private theorem product09At115 : (productOKAt) 115 = true := by decide +kernel
private theorem product09At116 : (productOKAt) 116 = true := by decide +kernel
private theorem product09At117 : (productOKAt) 117 = true := by decide +kernel
private theorem product09At118 : (productOKAt) 118 = true := by decide +kernel
private theorem product09At119 : (productOKAt) 119 = true := by decide +kernel
theorem product09Pass : product09Ids.all (productOKAt) = true := by
  simp only [product09Ids,List.all_cons,List.all_nil,product09At108,product09At109,product09At110,product09At111,product09At112,product09At113,product09At114,product09At115,product09At116,product09At117,product09At118,product09At119,Bool.and_self]

end Frankl.Certificate.Data
