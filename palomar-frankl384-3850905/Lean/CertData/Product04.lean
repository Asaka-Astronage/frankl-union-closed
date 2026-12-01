module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product04Ids : List ℕ := [48,49,50,51,52,53,54,55,56,57,58,59]
private theorem product04At048 : (productOKAt) 48 = true := by decide +kernel
private theorem product04At049 : (productOKAt) 49 = true := by decide +kernel
private theorem product04At050 : (productOKAt) 50 = true := by decide +kernel
private theorem product04At051 : (productOKAt) 51 = true := by decide +kernel
private theorem product04At052 : (productOKAt) 52 = true := by decide +kernel
private theorem product04At053 : (productOKAt) 53 = true := by decide +kernel
private theorem product04At054 : (productOKAt) 54 = true := by decide +kernel
private theorem product04At055 : (productOKAt) 55 = true := by decide +kernel
private theorem product04At056 : (productOKAt) 56 = true := by decide +kernel
private theorem product04At057 : (productOKAt) 57 = true := by decide +kernel
private theorem product04At058 : (productOKAt) 58 = true := by decide +kernel
private theorem product04At059 : (productOKAt) 59 = true := by decide +kernel
theorem product04Pass : product04Ids.all (productOKAt) = true := by
  simp only [product04Ids,List.all_cons,List.all_nil,product04At048,product04At049,product04At050,product04At051,product04At052,product04At053,product04At054,product04At055,product04At056,product04At057,product04At058,product04At059,Bool.and_self]

end Frankl.Certificate.Data
