module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def cell02Ids : List ℕ := [40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59]
private theorem cell02At040 : (cellOKAt) 40 = true := by decide +kernel
private theorem cell02At041 : (cellOKAt) 41 = true := by decide +kernel
private theorem cell02At042 : (cellOKAt) 42 = true := by decide +kernel
private theorem cell02At043 : (cellOKAt) 43 = true := by decide +kernel
private theorem cell02At044 : (cellOKAt) 44 = true := by decide +kernel
private theorem cell02At045 : (cellOKAt) 45 = true := by decide +kernel
private theorem cell02At046 : (cellOKAt) 46 = true := by decide +kernel
private theorem cell02At047 : (cellOKAt) 47 = true := by decide +kernel
private theorem cell02At048 : (cellOKAt) 48 = true := by decide +kernel
private theorem cell02At049 : (cellOKAt) 49 = true := by decide +kernel
private theorem cell02At050 : (cellOKAt) 50 = true := by decide +kernel
private theorem cell02At051 : (cellOKAt) 51 = true := by decide +kernel
private theorem cell02At052 : (cellOKAt) 52 = true := by decide +kernel
private theorem cell02At053 : (cellOKAt) 53 = true := by decide +kernel
private theorem cell02At054 : (cellOKAt) 54 = true := by decide +kernel
private theorem cell02At055 : (cellOKAt) 55 = true := by decide +kernel
private theorem cell02At056 : (cellOKAt) 56 = true := by decide +kernel
private theorem cell02At057 : (cellOKAt) 57 = true := by decide +kernel
private theorem cell02At058 : (cellOKAt) 58 = true := by decide +kernel
private theorem cell02At059 : (cellOKAt) 59 = true := by decide +kernel
theorem cell02Pass : cell02Ids.all (cellOKAt) = true := by
  simp only [cell02Ids,List.all_cons,List.all_nil,cell02At040,cell02At041,cell02At042,cell02At043,cell02At044,cell02At045,cell02At046,cell02At047,cell02At048,cell02At049,cell02At050,cell02At051,cell02At052,cell02At053,cell02At054,cell02At055,cell02At056,cell02At057,cell02At058,cell02At059,Bool.and_self]

end Frankl.Certificate.Data
