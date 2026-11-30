module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma200Ids : List ℕ := [0,1,2,3,4]
private theorem gamma200At000 : (gammaTest 2) 0 = true := by decide +kernel
private theorem gamma200At001 : (gammaTest 2) 1 = true := by decide +kernel
private theorem gamma200At002 : (gammaTest 2) 2 = true := by decide +kernel
private theorem gamma200At003 : (gammaTest 2) 3 = true := by decide +kernel
private theorem gamma200At004 : (gammaTest 2) 4 = true := by decide +kernel
theorem gamma200Pass : gamma200Ids.all (gammaTest 2) = true := by
  simp only [gamma200Ids,List.all_cons,List.all_nil,gamma200At000,gamma200At001,gamma200At002,gamma200At003,gamma200At004,Bool.and_self]

end Frankl.Certificate.Data
