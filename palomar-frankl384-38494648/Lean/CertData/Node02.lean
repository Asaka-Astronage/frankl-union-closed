module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def node02Ids : List ℕ := [40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59]
private theorem node02At040 : (nodeOKAt) 40 = true := by decide +kernel
private theorem node02At041 : (nodeOKAt) 41 = true := by decide +kernel
private theorem node02At042 : (nodeOKAt) 42 = true := by decide +kernel
private theorem node02At043 : (nodeOKAt) 43 = true := by decide +kernel
private theorem node02At044 : (nodeOKAt) 44 = true := by decide +kernel
private theorem node02At045 : (nodeOKAt) 45 = true := by decide +kernel
private theorem node02At046 : (nodeOKAt) 46 = true := by decide +kernel
private theorem node02At047 : (nodeOKAt) 47 = true := by decide +kernel
private theorem node02At048 : (nodeOKAt) 48 = true := by decide +kernel
private theorem node02At049 : (nodeOKAt) 49 = true := by decide +kernel
private theorem node02At050 : (nodeOKAt) 50 = true := by decide +kernel
private theorem node02At051 : (nodeOKAt) 51 = true := by decide +kernel
private theorem node02At052 : (nodeOKAt) 52 = true := by decide +kernel
private theorem node02At053 : (nodeOKAt) 53 = true := by decide +kernel
private theorem node02At054 : (nodeOKAt) 54 = true := by decide +kernel
private theorem node02At055 : (nodeOKAt) 55 = true := by decide +kernel
private theorem node02At056 : (nodeOKAt) 56 = true := by decide +kernel
private theorem node02At057 : (nodeOKAt) 57 = true := by decide +kernel
private theorem node02At058 : (nodeOKAt) 58 = true := by decide +kernel
private theorem node02At059 : (nodeOKAt) 59 = true := by decide +kernel
theorem node02Pass : node02Ids.all (nodeOKAt) = true := by
  simp only [node02Ids,List.all_cons,List.all_nil,node02At040,node02At041,node02At042,node02At043,node02At044,node02At045,node02At046,node02At047,node02At048,node02At049,node02At050,node02At051,node02At052,node02At053,node02At054,node02At055,node02At056,node02At057,node02At058,node02At059,Bool.and_self]

end Frankl.Certificate.Data
