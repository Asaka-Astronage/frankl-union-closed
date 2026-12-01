module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def profile02Ids : List ℕ := [40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59]
private theorem profile02At040 : (profileOKAt) 40 = true := by decide +kernel
private theorem profile02At041 : (profileOKAt) 41 = true := by decide +kernel
private theorem profile02At042 : (profileOKAt) 42 = true := by decide +kernel
private theorem profile02At043 : (profileOKAt) 43 = true := by decide +kernel
private theorem profile02At044 : (profileOKAt) 44 = true := by decide +kernel
private theorem profile02At045 : (profileOKAt) 45 = true := by decide +kernel
private theorem profile02At046 : (profileOKAt) 46 = true := by decide +kernel
private theorem profile02At047 : (profileOKAt) 47 = true := by decide +kernel
private theorem profile02At048 : (profileOKAt) 48 = true := by decide +kernel
private theorem profile02At049 : (profileOKAt) 49 = true := by decide +kernel
private theorem profile02At050 : (profileOKAt) 50 = true := by decide +kernel
private theorem profile02At051 : (profileOKAt) 51 = true := by decide +kernel
private theorem profile02At052 : (profileOKAt) 52 = true := by decide +kernel
private theorem profile02At053 : (profileOKAt) 53 = true := by decide +kernel
private theorem profile02At054 : (profileOKAt) 54 = true := by decide +kernel
private theorem profile02At055 : (profileOKAt) 55 = true := by decide +kernel
private theorem profile02At056 : (profileOKAt) 56 = true := by decide +kernel
private theorem profile02At057 : (profileOKAt) 57 = true := by decide +kernel
private theorem profile02At058 : (profileOKAt) 58 = true := by decide +kernel
private theorem profile02At059 : (profileOKAt) 59 = true := by decide +kernel
theorem profile02Pass : profile02Ids.all (profileOKAt) = true := by
  simp only [profile02Ids,List.all_cons,List.all_nil,profile02At040,profile02At041,profile02At042,profile02At043,profile02At044,profile02At045,profile02At046,profile02At047,profile02At048,profile02At049,profile02At050,profile02At051,profile02At052,profile02At053,profile02At054,profile02At055,profile02At056,profile02At057,profile02At058,profile02At059,Bool.and_self]

end Frankl.Certificate.Data
